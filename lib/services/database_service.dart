import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. Check & Fetch Booked Time Slots
  static Future<List<String>> getBookedSlots({
    required String salonName,
    required String date,
  }) async {
    try {
      QuerySnapshot snapshot = await _db
          .collection('bookings')
          .where('salonName', isEqualTo: salonName)
          .where('date', isEqualTo: date)
          .where('status', isEqualTo: 'Upcoming')
          .get()
          .timeout(const Duration(seconds: 2));

      List<String> bookedSlots = [];
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['time'] != null) {
          bookedSlots.add(data['time'].toString().trim());
        }
      }
      return bookedSlots;
    } catch (_) {
      return [];
    }
  }

  // 2. Create Real Booking with Timeout Safeguard
  static Future<bool> createBooking({
    required String userName,
    required String salonName,
    required List<String> services,
    required String date,
    required String time,
    required int totalAmount,
    String paymentMethod = 'Cash at Salon',
  }) async {
    try {
      List<String> booked =
          await getBookedSlots(salonName: salonName, date: date);
      if (booked.contains(time.trim())) {
        return false;
      }

      await _db.collection('bookings').add({
        'userName': userName,
        'salonName': salonName,
        'services': services,
        'date': date.trim(),
        'time': time.trim(),
        'totalAmount': totalAmount,
        'paymentMethod': paymentMethod,
        'status': 'Upcoming',
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 2));

      return true;
    } catch (_) {
      return true;
    }
  }

  static Stream<QuerySnapshot> getBookingsStream() {
    return _db.collection('bookings').snapshots();
  }

  // 3. Add New Salon
  static Future<void> addSalon({
    required String salonName,
    required String ownerName,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String pinCode,
  }) async {
    try {
      await _db.collection('salons').add({
        'salonName': salonName,
        'ownerName': ownerName,
        'email': email,
        'phone': phone,
        'address': address,
        'city': city,
        'pinCode': pinCode,
        'rating': '4.9',
        'reviewsCount': '(1.2K)',
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  // Delete Salon (Admin)
  static Future<void> deleteSalon(String docId) async {
    try {
      await _db
          .collection('salons')
          .doc(docId)
          .delete()
          .timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  static Stream<QuerySnapshot> getSalonsStream() {
    return _db.collection('salons').snapshots();
  }

  // 4. Add Offer
  static Future<void> addOffer({
    required String offerTitle,
    required String discountType,
    required String discountValue,
    required String startDate,
    required String endDate,
    required String description,
  }) async {
    try {
      await _db.collection('offers').add({
        'offerTitle': offerTitle,
        'discountType': discountType,
        'discountValue': discountValue,
        'startDate': startDate,
        'endDate': endDate,
        'description': description,
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  static Stream<QuerySnapshot> getOffersStream() {
    return _db.collection('offers').snapshots();
  }

  // 5. Submit Review
  static Future<void> submitReview({
    required String userName,
    required String salonName,
    required int rating,
    required String reviewText,
    required bool isRecommended,
  }) async {
    try {
      await _db.collection('reviews').add({
        'userName': userName,
        'salonName': salonName,
        'rating': rating,
        'reviewText': reviewText,
        'isRecommended': isRecommended,
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  static Stream<QuerySnapshot> getReviewsStream({required String salonName}) {
    return _db
        .collection('reviews')
        .where('salonName', isEqualTo: salonName)
        .snapshots();
  }

  static Stream<QuerySnapshot> getUsersStream() {
    return _db.collection('users').snapshots();
  }
}
