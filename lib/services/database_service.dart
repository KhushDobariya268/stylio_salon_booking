import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. Add New Salon (Admin -> Firestore 'salons' collection)
  static Future<void> addSalon({
    required String salonName,
    required String ownerName,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String pinCode,
  }) async {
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
    });
  }

  // Stream Salons List
  static Stream<QuerySnapshot> getSalonsStream() {
    return _db.collection('salons').snapshots();
  }

  // 2. Add New Offer (Admin -> Firestore 'offers' collection)
  static Future<void> addOffer({
    required String offerTitle,
    required String discountType,
    required String discountValue,
    required String startDate,
    required String endDate,
    required String description,
  }) async {
    await _db.collection('offers').add({
      'offerTitle': offerTitle,
      'discountType': discountType,
      'discountValue': discountValue,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Stream Offers List
  static Stream<QuerySnapshot> getOffersStream() {
    return _db.collection('offers').snapshots();
  }

  // 3. Submit Review (User -> Firestore 'reviews' collection)
  static Future<void> submitReview({
    required String userName,
    required String salonName,
    required int rating,
    required String reviewText,
    required bool isRecommended,
  }) async {
    await _db.collection('reviews').add({
      'userName': userName,
      'salonName': salonName,
      'rating': rating,
      'reviewText': reviewText,
      'isRecommended': isRecommended,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Stream Reviews List
  static Stream<QuerySnapshot> getReviewsStream({required String salonName}) {
    return _db
        .collection('reviews')
        .where('salonName', isEqualTo: salonName)
        .snapshots();
  }

  // 4. Create Booking (User -> Firestore 'bookings' collection)
  static Future<void> createBooking({
    required String userName,
    required String salonName,
    required List<String> services,
    required String date,
    required String time,
    required int totalAmount,
    String paymentMethod = 'Cash at Salon',
  }) async {
    await _db.collection('bookings').add({
      'userName': userName,
      'salonName': salonName,
      'services': services,
      'date': date,
      'time': time,
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      'status': 'Upcoming',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Stream Bookings List
  static Stream<QuerySnapshot> getBookingsStream() {
    return _db.collection('bookings').snapshots();
  }

  // Stream Users List (Admin -> Firestore 'users' collection)
  static Stream<QuerySnapshot> getUsersStream() {
    return _db.collection('users').snapshots();
  }
}
