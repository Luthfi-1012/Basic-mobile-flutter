import 'package:dio/dio.dart';
import '../helpers/api_client.dart';
import '../model/poli.dart';

class PoliService {
  // Ambil semua data poli
  Future<List<Poli>> listData() async {
    final Response response = await ApiClient().get('poli');
    final List data = response.data as List;
    return data.map((json) => Poli.fromJson(json)).toList();
  }

  // Simpan data poli baru
  Future<Poli> simpan(Poli poli) async {
    final data = poli.toJson();
    final Response response = await ApiClient().post('poli', data);
    return Poli.fromJson(response.data);
  }

  // Ubah data poli berdasarkan ID
  Future<Poli> ubah(Poli poli, String id) async {
    final data = poli.toJson();
    final Response response = await ApiClient().put('poli/$id', data);
    return Poli.fromJson(response.data);
  }

  // Ambil data poli berdasarkan ID
  Future<Poli> getById(String id) async {
    final Response response = await ApiClient().get('poli/$id');
    return Poli.fromJson(response.data);
  }

  // Hapus data poli
  Future<void> hapus(String id) async {
    await ApiClient().delete('poli/$id');
  }
}
