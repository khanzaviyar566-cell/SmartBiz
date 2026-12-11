import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

// ====================================================================
// IMPORTANT: yahan apna admin email likho (jis se aap app mein login
// karte ho). Same email Firestore rules mein bhi likhna hai.
// ====================================================================
const List<String> adminEmails = [
  'khanzaviyar566@gmail.com',
];

bool isAdminUser(User? user) {
  final email = user?.email;
  if (email == null) return false;
  return adminEmails.map((e) => e.toLowerCase()).contains(email.toLowerCase());
}

const List<String> _statuses = ['Pending', 'Shipped', 'Delivered', 'Cancelled'];
const List<String> _filters = ['All', ..._statuses];

const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String _formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

Color _statusTextColor(String status) {
  switch (status) {
    case 'Shipped':
      return const Color(0xFF2B3FBF);
    case 'Delivered':
      return const Color(0xFF1E8E4A);
    case 'Cancelled':
      return const Color(0xFFC62828);
    default:
      return const Color(0xFFB77900);
  }
}

Color _statusBgColor(String status) {
  switch (status) {
    case 'Shipped':
      return const Color(0xFFDCE1FF);
    case 'Delivered':
      return const Color(0xFFD9F5E3);
    case 'Cancelled':
      return const Color(0xFFFDE0E0);
    default:
      return const Color(0xFFFFF1CC);
  }
}

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  String _filter = 'All';

  void _changeStatus(String orderId, String newStatus) {
    FirebaseFirestore.instance
        .collection('orders')
        .doc(orderId)
        .update({'status': newStatus}).catchError((e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Status change nahi hua: $e')));
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!isAdminUser(FirebaseAuth.instance.currentUser)) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Admin Orders'),
          backgroundColor: appPurple,
          foregroundColor: Colors.white,
        ),
        body: const Center(child: Text('Access denied')),
      );
    }

    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text(
          'Admin Orders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: appPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = _filters[index];
          final selected = tab == _filter;

          return GestureDetector(
            onTap: () => setState(() => _filter = tab),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? appPurple : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? appPurple : const Color(0xFFE3E0F0),
                ),
              ),
              child: Text(
                tab,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildList() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('orders').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Orders load nahi hue.\n${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: appPurple),
          );
        }

        final docs = snapshot.data!.docs.where((d) {
          final status = (d.data()['status'] ?? 'Pending').toString();
          return _filter == 'All' || status == _filter;
        }).toList()
          ..sort((a, b) => _dateOf(b.data()).compareTo(_dateOf(a.data())));

        if (docs.isEmpty) {
          return const Center(
            child: Text(
              'No orders',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 20),
          itemCount: docs.length,
          itemBuilder: (context, index) => _orderCard(docs[index]),
        );
      },
    );
  }

  DateTime _dateOf(Map<String, dynamic> data) {
    final created = data['createdAt'];
    return created is Timestamp ? created.toDate() : DateTime.now();
  }

  Widget _orderCard(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final status = (data['status'] ?? 'Pending').toString();
    final names = List<String>.from(
      (data['productNames'] as List? ?? []).map((e) => e.toString()),
    );
    final total = (data['total'] as num?)?.toDouble() ?? 0;

    final counts = <String, int>{};
    for (final n in names) {
      counts[n] = (counts[n] ?? 0) + 1;
    }

    return Card(
      color: Colors.white,
      elevation: 1.5,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '#${data['orderNumber'] ?? doc.id}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: _statusBgColor(status),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: _statusTextColor(status),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              'Placed on ${_formatDate(_dateOf(data))}',
              style: const TextStyle(color: Colors.black54, fontSize: 12.5),
            ),
            const Divider(height: 22),
            _info(Icons.person_outline, '${data['customerName'] ?? ''}'),
            _info(Icons.phone_outlined, '${data['phone'] ?? ''}'),
            _info(
              Icons.location_on_outlined,
              '${data['address'] ?? ''}, ${data['city'] ?? ''}',
            ),
            _info(Icons.payments_outlined, '${data['paymentMethod'] ?? ''}'),
            const Divider(height: 22),
            ...counts.entries.map(
                  (e) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text('${e.value} x ${e.key}'),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Total: Rs. ${total.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: appPurple,
              ),
            ),
            const Divider(height: 22),
            const Text(
              'Change status',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: _statuses.map((s) {
                final selected = s == status;

                return ChoiceChip(
                  label: Text(s),
                  selected: selected,
                  selectedColor: _statusBgColor(s),
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: selected ? _statusTextColor(s) : Colors.black87,
                  ),
                  onSelected: selected ? null : (_) => _changeStatus(doc.id, s),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.black54),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}