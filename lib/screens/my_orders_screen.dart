import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

const List<String> _tabs = ['All', 'Pending', 'Shipped', 'Delivered'];

const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String _formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

class _StatusStyle {
  final Color text;
  final Color background;
  const _StatusStyle(this.text, this.background);
}

_StatusStyle _styleFor(String status) {
  switch (status) {
    case 'Shipped':
      return const _StatusStyle(Color(0xFF2B3FBF), Color(0xFFDCE1FF));
    case 'Delivered':
      return const _StatusStyle(Color(0xFF1E8E4A), Color(0xFFD9F5E3));
    case 'Cancelled':
      return const _StatusStyle(Color(0xFFC62828), Color(0xFFFDE0E0));
    default: // Pending
      return const _StatusStyle(Color(0xFFB77900), Color(0xFFFFF1CC));
  }
}

class _Order {
  final String id;
  final String orderNumber;
  final String customerName;
  final String phone;
  final String city;
  final String address;
  final List<int> productIds;
  final List<String> productNames;
  final double total;
  final String status;
  final String paymentMethod;
  final DateTime date;

  _Order({
    required this.id,
    required this.orderNumber,
    required this.customerName,
    required this.phone,
    required this.city,
    required this.address,
    required this.productIds,
    required this.productNames,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.date,
  });

  factory _Order.fromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final created = data['createdAt'];

    return _Order(
      id: doc.id,
      orderNumber: (data['orderNumber'] ?? doc.id).toString(),
      customerName: (data['customerName'] ?? '').toString(),
      phone: (data['phone'] ?? '').toString(),
      city: (data['city'] ?? '').toString(),
      address: (data['address'] ?? '').toString(),
      productIds: List<int>.from(
        (data['productIds'] as List? ?? []).map((e) => (e as num).toInt()),
      ),
      productNames: List<String>.from(
        (data['productNames'] as List? ?? []).map((e) => e.toString()),
      ),
      total: (data['total'] as num?)?.toDouble() ?? 0,
      status: (data['status'] ?? 'Pending').toString(),
      paymentMethod: (data['paymentMethod'] ?? 'Cash on Delivery').toString(),
      // serverTimestamp abhi null ho sakta hai (order abhi abhi place hua ho)
      date: created is Timestamp ? created.toDate() : DateTime.now(),
    );
  }
}

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  String _selectedTab = 'All';

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: appPurple,
        foregroundColor: Colors.white,
      ),
      body: user == null
          ? _message(Icons.lock_outline, 'Please login to see your orders')
          : Column(
        children: [
          _buildTabs(),
          Expanded(child: _buildList(user.uid)),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SizedBox(
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
        itemCount: _tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = _tabs[index];
          final selected = tab == _selectedTab;

          return GestureDetector(
            onTap: () => setState(() => _selectedTab = tab),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20),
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

  Widget _buildList(String uid) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('orders')
          .where('userId', isEqualTo: uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _message(
            Icons.error_outline,
            'Orders load nahi hue.\n${snapshot.error}',
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: appPurple),
          );
        }

        final orders = (snapshot.data?.docs ?? [])
            .map(_Order.fromDoc)
            .where((o) => _selectedTab == 'All' || o.status == _selectedTab)
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date));

        if (orders.isEmpty) {
          return _message(
            Icons.receipt_long_outlined,
            _selectedTab == 'All'
                ? 'No orders yet'
                : 'No $_selectedTab orders',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 20),
          itemCount: orders.length,
          itemBuilder: (context, index) => _orderCard(orders[index]),
        );
      },
    );
  }

  Widget _message(IconData icon, String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 70, color: appPurple),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    final style = _styleFor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: style.text,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _thumb(int productId) {
    final matches = smartBizProducts.where((p) => p.id == productId);
    final asset = matches.isEmpty ? null : matches.first.imageAsset;

    return Container(
      width: 44,
      height: 44,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEDE7FA),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: asset == null
          ? const Icon(Icons.shopping_bag_outlined, color: appPurple, size: 20)
          : Image.asset(
        asset,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.shopping_bag_outlined,
          color: appPurple,
          size: 20,
        ),
      ),
    );
  }

  Widget _orderCard(_Order order) {
    final uniqueIds = order.productIds.toSet().toList();
    final shown = uniqueIds.take(3).toList();
    final extra = uniqueIds.length - shown.length;

    return Card(
      color: Colors.white,
      elevation: 1.5,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _showDetails(order),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${order.orderNumber}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _statusBadge(order.status),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                'Placed on ${_formatDate(order.date)}',
                style: const TextStyle(color: Colors.black54, fontSize: 12.5),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        ...shown.map(_thumb),
                        if (extra > 0)
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0ECFA),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '+$extra',
                              style: const TextStyle(
                                color: appPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Rs. ${order.total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: appPurple,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${order.productNames.length} item(s)',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const Icon(Icons.chevron_right, color: Colors.black45),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetails(_Order order) {
    // Har product kitni baar order hua, wo count karo
    final counts = <String, int>{};
    for (final name in order.productNames) {
      counts[name] = (counts[name] ?? 0) + 1;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '#${order.orderNumber}',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _statusBadge(order.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Placed on ${_formatDate(order.date)}',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const Divider(height: 26),
                  const Text(
                    'Items',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...counts.entries.map(
                        (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text('${e.value} x ${e.key}'),
                    ),
                  ),
                  const Divider(height: 26),
                  _row('Name', order.customerName),
                  _row('Phone', order.phone),
                  _row('City', order.city),
                  _row('Address', order.address),
                  _row('Payment', order.paymentMethod),
                  _row('Total', 'Rs. ${order.total.toStringAsFixed(0)}'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}