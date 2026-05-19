import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient supabase = Supabase.instance.client;

  Future<void> addService({
    required String name,
    required String price,
    required String description,
  }) async {
    try {
      await supabase.from('services').insert({
        'name': name,
        'price': price,
        'description': description,
      });
    } catch (e) {
      throw Exception('Failed to add service: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getServices() async {
    try {
      final response = await supabase
          .from('services')
          .select()
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw Exception('Failed to fetch services: $e');
    }
  }

  Future<void> updateService({
    required int id,
    required String name,
    required String price,
    required String description,
  }) async {
    try {
      await supabase
          .from('services')
          .update({'name': name, 'price': price, 'description': description})
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to update service: $e');
    }
  }

  Future<void> deleteService(int id) async {
    try {
      await supabase.from('services').delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete service: $e');
    }
  }

  Future<void> addAppointment({
    required String serviceName,
    required String stylistName,
    required String bookingDate,
    required String bookingTime,
  }) async {
    try {
      await supabase.from('appointments').insert({
        'service_name': serviceName,
        'stylist_name': stylistName,
        'booking_date': bookingDate,
        'booking_time': bookingTime,
        'status': 'Upcoming',
      });
    } catch (e) {
      throw Exception('Failed to book appointment: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getAppointments() async {
    try {
      final response = await supabase
          .from('appointments')
          .select()
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw Exception('Failed to fetch appointments: $e');
    }
  }

  Future<void> updateAppointment({
    required int id,
    required String serviceName,
    required String stylistName,
    required String bookingDate,
    required String bookingTime,
  }) async {
    try {
      await supabase
          .from('appointments')
          .update({
            'service_name': serviceName,
            'stylist_name': stylistName,
            'booking_date': bookingDate,
            'booking_time': bookingTime,
          })
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to update appointment: $e');
    }
  }

  Future<void> deleteAppointment(int id) async {
    try {
      await supabase.from('appointments').delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete appointment: $e');
    }
  }
}
