// ============================================
// CRUD API EXAMPLE
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Contoh lengkap CRUD (Create, Read, Update, Delete) dengan API.
// Menggunakan API lokal dari project-api-v2 (localhost:8000).
// Endpoint: /night/handphones dan /night/colors
// Dilengkapi dengan Debug Panel untuk melihat request/response API.

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'api_constants.dart';
import 'models/handphone_model.dart';
import 'models/color_model.dart';

/// Model untuk menyimpan log API request/response
class ApiLog {
  final DateTime timestamp;
  final String method;
  final String url;
  final Map<String, String> headers;
  final String? requestBody;
  final int? statusCode;
  final String? responseBody;
  final String? error;
  final Duration? duration;

  ApiLog({
    required this.timestamp,
    required this.method,
    required this.url,
    required this.headers,
    this.requestBody,
    this.statusCode,
    this.responseBody,
    this.error,
    this.duration,
  });

  bool get isSuccess =>
      statusCode != null && statusCode! >= 200 && statusCode! < 300;
  bool get isError =>
      error != null || (statusCode != null && statusCode! >= 400);
}

/// Halaman CRUD Handphone dengan Debug Panel
class CrudApiExamplePage extends StatefulWidget {
  const CrudApiExamplePage({super.key});

  @override
  State<CrudApiExamplePage> createState() => _CrudApiExamplePageState();
}

class _CrudApiExamplePageState extends State<CrudApiExamplePage> {
  List<Handphone> _handphoneList = [];
  List<ColorModel> _colorList = [];
  bool _isLoading = false;
  String? _error;

  // Debug Panel State
  final List<ApiLog> _apiLogs = [];
  bool _showDebugPanel = true;
  double _debugPanelHeight = 250;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  // ============================================
  // API LOGGING HELPER
  // ============================================

  /// Log API request dan execute
  Future<http.Response> _loggedRequest({
    required String method,
    required Uri url,
    required Map<String, String> headers,
    String? body,
  }) async {
    final startTime = DateTime.now();

    // Add log entry (pending)
    setState(() {
      _apiLogs.insert(
        0,
        ApiLog(
          timestamp: startTime,
          method: method,
          url: url.toString(),
          headers: headers,
          requestBody: body,
        ),
      );
    });

    try {
      http.Response response;
      switch (method) {
        case 'GET':
          response = await http.get(url, headers: headers);
          break;
        case 'POST':
          response = await http.post(url, headers: headers, body: body);
          break;
        case 'PUT':
          response = await http.put(url, headers: headers, body: body);
          break;
        case 'DELETE':
          response = await http.delete(url, headers: headers);
          break;
        default:
          throw Exception('Unsupported method: $method');
      }

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);

      // Update log with response
      setState(() {
        _apiLogs[0] = ApiLog(
          timestamp: startTime,
          method: method,
          url: url.toString(),
          headers: headers,
          requestBody: body,
          statusCode: response.statusCode,
          responseBody: response.body,
          duration: duration,
        );
      });

      return response;
    } catch (e) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);

      // Update log with error
      setState(() {
        _apiLogs[0] = ApiLog(
          timestamp: startTime,
          method: method,
          url: url.toString(),
          headers: headers,
          requestBody: body,
          error: e.toString(),
          duration: duration,
        );
      });

      rethrow;
    }
  }

  // ============================================
  // API METHODS
  // ============================================

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await _fetchColors();
      await _fetchHandphones();
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchColors() async {
    final url = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.listColors}');
    final response = await _loggedRequest(
      method: 'GET',
      url: url,
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      _colorList = data
          .map((json) => ColorModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load colors: ${response.statusCode}');
    }
  }

  Future<void> _fetchHandphones() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.listHandphones}',
    );
    final response = await _loggedRequest(
      method: 'GET',
      url: url,
      headers: ApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      setState(() {
        _handphoneList = data
            .map((json) => Handphone.fromJson(json as Map<String, dynamic>))
            .toList();
      });
    } else {
      throw Exception('Failed to load handphones: ${response.statusCode}');
    }
  }

  Future<bool> _createHandphone(Handphone handphone) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.addHandphone}',
      );
      final body = jsonEncode(handphone.toJson());
      final response = await _loggedRequest(
        method: 'POST',
        url: url,
        headers: ApiConstants.headers,
        body: body,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        return responseBody['message'] != null &&
            responseBody['handphone'] != null;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> _updateHandphone(Handphone handphone) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.updateHandphone}',
      );
      final body = jsonEncode(handphone.toJson());
      final response = await _loggedRequest(
        method: 'PUT',
        url: url,
        headers: ApiConstants.headers,
        body: body,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        return responseBody['message'] != null &&
            responseBody['handphone'] != null;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> _deleteHandphone(int id) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.deleteHandphone(id)}',
      );
      final response = await _loggedRequest(
        method: 'DELETE',
        url: url,
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['message'] != null;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // ============================================
  // UI METHODS
  // ============================================

  String _getColorName(int colorId) {
    final color = _colorList.firstWhere(
      (c) => c.id == colorId,
      orElse: () => ColorModel(name: 'Unknown'),
    );
    return color.name;
  }

  void _showAddDialog() {
    _showHandphoneDialog(null);
  }

  void _showEditDialog(Handphone handphone) {
    _showHandphoneDialog(handphone);
  }

  void _showHandphoneDialog(Handphone? handphone) {
    if (_colorList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Tidak ada data warna. Tambahkan warna terlebih dahulu.',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final isEdit = handphone != null;
    final nameController = TextEditingController(text: handphone?.name ?? '');
    int? selectedColorId = handphone?.colorId ?? _colorList.first.id;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Edit Handphone' : 'Tambah Handphone'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Handphone',
                  hintText: 'Contoh: iPhone 15 Pro',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                initialValue: selectedColorId,
                decoration: const InputDecoration(
                  labelText: 'Warna',
                  border: OutlineInputBorder(),
                ),
                items: _colorList.map((color) {
                  return DropdownMenuItem<int>(
                    value: color.id,
                    child: Text(color.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setDialogState(() {
                    selectedColorId = value;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama handphone tidak boleh kosong'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final newHandphone = Handphone(
                  id: handphone?.id,
                  name: nameController.text.trim(),
                  colorId: selectedColorId!,
                );

                final messenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);

                bool success;
                if (isEdit) {
                  success = await _updateHandphone(newHandphone);
                } else {
                  success = await _createHandphone(newHandphone);
                }

                if (mounted) {
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        success
                            ? '${isEdit ? 'Update' : 'Tambah'} berhasil!'
                            : '${isEdit ? 'Update' : 'Tambah'} gagal!',
                      ),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );

                  if (success) {
                    _fetchData();
                  }
                }
              },
              child: Text(isEdit ? 'Update' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(Handphone handphone) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Handphone'),
        content: Text('Yakin ingin menghapus "${handphone.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);

              final success = await _deleteHandphone(handphone.id!);

              if (mounted) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Hapus berhasil!' : 'Hapus gagal!'),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );

                if (success) {
                  _fetchData();
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _showLogDetail(ApiLog log) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) =>
            _LogDetailSheet(log: log, scrollController: scrollController),
      ),
    );
  }

  void _clearLogs() {
    setState(() {
      _apiLogs.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CRUD Handphone'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _fetchData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Data',
          ),
          IconButton(
            onPressed: () {
              setState(() {
                _showDebugPanel = !_showDebugPanel;
              });
            },
            icon: Icon(
              _showDebugPanel ? Icons.bug_report : Icons.bug_report_outlined,
            ),
            tooltip: _showDebugPanel ? 'Sembunyikan Debug' : 'Tampilkan Debug',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // Info banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.orange.shade50,
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.orange.shade700,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'API: ${ApiConstants.baseUrl}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange.shade700,
                      fontFamily: 'monospace',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(child: _buildContent()),

          // Debug Panel
          if (_showDebugPanel) _buildDebugPanel(),
        ],
      ),
    );
  }

  Widget _buildDebugPanel() {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() {
          _debugPanelHeight = (_debugPanelHeight - details.delta.dy).clamp(
            100.0,
            500.0,
          );
        });
      },
      child: Container(
        height: _debugPanelHeight,
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          border: Border(top: BorderSide(color: Colors.grey.shade700)),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                border: Border(bottom: BorderSide(color: Colors.grey.shade700)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade500,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.terminal, color: Colors.white70, size: 18),
                  const SizedBox(width: 8),
                  const Text(
                    'API Debug Console',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_apiLogs.length} requests',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _clearLogs,
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.delete_outline,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Logs
            Expanded(
              child: _apiLogs.isEmpty
                  ? Center(
                      child: Text(
                        'Belum ada request API',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: _apiLogs.length,
                      itemBuilder: (context, index) {
                        final log = _apiLogs[index];
                        return _buildLogItem(log);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(ApiLog log) {
    final methodColor = _getMethodColor(log.method);
    final statusColor = log.isError
        ? Colors.red
        : log.isSuccess
        ? Colors.green
        : Colors.orange;

    return InkWell(
      onTap: () => _showLogDetail(log),
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D2D),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: log.isError
                ? Colors.red.withValues(alpha: 0.3)
                : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Method badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: methodColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    log.method,
                    style: TextStyle(
                      color: methodColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Status code
                if (log.statusCode != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${log.statusCode}',
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        fontFamily: 'monospace',
                      ),
                    ),
                  )
                else if (log.error != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'ERROR',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 10,
                          height: 10,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.orange,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'PENDING',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(width: 8),
                // Duration
                if (log.duration != null)
                  Text(
                    '${log.duration!.inMilliseconds}ms',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 11,
                      fontFamily: 'monospace',
                    ),
                  ),
                const Spacer(),
                // Timestamp
                Text(
                  '${log.timestamp.hour.toString().padLeft(2, '0')}:${log.timestamp.minute.toString().padLeft(2, '0')}:${log.timestamp.second.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 10,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // URL
            Text(
              log.url,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontFamily: 'monospace',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // Error message
            if (log.error != null) ...[
              const SizedBox(height: 4),
              Text(
                log.error!,
                style: const TextStyle(color: Colors.redAccent, fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getMethodColor(String method) {
    switch (method) {
      case 'GET':
        return Colors.green;
      case 'POST':
        return Colors.blue;
      case 'PUT':
        return Colors.orange;
      case 'DELETE':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Memuat data...'),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Gagal memuat data',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _fetchData,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (_handphoneList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.phone_android, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Belum ada data handphone',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _showAddDialog,
              icon: const Icon(Icons.add),
              label: const Text('Tambah Handphone'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchData,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _handphoneList.length,
        itemBuilder: (context, index) {
          final handphone = _handphoneList[index];
          return _HandphoneCard(
            handphone: handphone,
            colorName: _getColorName(handphone.colorId),
            onEdit: () => _showEditDialog(handphone),
            onDelete: () => _showDeleteConfirmation(handphone),
          );
        },
      ),
    );
  }
}

// ============================================
// LOG DETAIL SHEET
// ============================================

class _LogDetailSheet extends StatelessWidget {
  final ApiLog log;
  final ScrollController scrollController;

  const _LogDetailSheet({required this.log, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade600,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Header
          Row(
            children: [
              _buildMethodBadge(log.method),
              const SizedBox(width: 8),
              if (log.statusCode != null) _buildStatusBadge(log.statusCode!),
              if (log.error != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'ERROR',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const Spacer(),
              if (log.duration != null)
                Text(
                  '${log.duration!.inMilliseconds}ms',
                  style: TextStyle(color: Colors.grey.shade400),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // URL Section
          _buildSection(
            title: 'URL',
            icon: Icons.link,
            content: log.url,
            copyable: true,
            context: context,
          ),

          // Headers Section
          _buildSection(
            title: 'Request Headers',
            icon: Icons.http,
            content: const JsonEncoder.withIndent('  ').convert(log.headers),
            copyable: true,
            context: context,
          ),

          // Request Body Section
          if (log.requestBody != null)
            _buildSection(
              title: 'Request Body',
              icon: Icons.upload,
              content: _formatJson(log.requestBody!),
              copyable: true,
              context: context,
            ),

          // Response Section
          if (log.responseBody != null)
            _buildSection(
              title: 'Response Body',
              icon: Icons.download,
              content: _formatJson(log.responseBody!),
              copyable: true,
              context: context,
            ),

          // Error Section
          if (log.error != null)
            _buildSection(
              title: 'Error',
              icon: Icons.error,
              content: log.error!,
              isError: true,
              context: context,
            ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildMethodBadge(String method) {
    Color color;
    switch (method) {
      case 'GET':
        color = Colors.green;
        break;
      case 'POST':
        color = Colors.blue;
        break;
      case 'PUT':
        color = Colors.orange;
        break;
      case 'DELETE':
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        method,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
    );
  }

  Widget _buildStatusBadge(int statusCode) {
    Color color;
    if (statusCode >= 200 && statusCode < 300) {
      color = Colors.green;
    } else if (statusCode >= 400) {
      color = Colors.red;
    } else {
      color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$statusCode',
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required String content,
    bool copyable = false,
    bool isError = false,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isError
              ? Colors.red.withValues(alpha: 0.3)
              : Colors.grey.shade700,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF363636),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(7),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isError ? Colors.red : Colors.white70,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    color: isError ? Colors.red : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                if (copyable)
                  InkWell(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: content));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('$title disalin ke clipboard'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.copy, color: Colors.white54, size: 16),
                    ),
                  ),
              ],
            ),
          ),
          // Content
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: SelectableText(
              content,
              style: TextStyle(
                color: isError ? Colors.redAccent : Colors.white70,
                fontFamily: 'monospace',
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatJson(String jsonString) {
    try {
      final decoded = jsonDecode(jsonString);
      return const JsonEncoder.withIndent('  ').convert(decoded);
    } catch (e) {
      return jsonString;
    }
  }
}

// ============================================
// HANDPHONE CARD WIDGET
// ============================================

class _HandphoneCard extends StatelessWidget {
  final Handphone handphone;
  final String colorName;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _HandphoneCard({
    required this.handphone,
    required this.colorName,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _getColorFromName(colorName),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.phone_bluetooth_speaker,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    handphone.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _getColorFromName(colorName),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        colorName,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'ID: ${handphone.id}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[400],
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  tooltip: 'Edit',
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: 'Hapus',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'hitam':
      case 'black':
        return Colors.black87;
      case 'putih':
      case 'white':
        return Colors.grey.shade400;
      case 'merah':
      case 'red':
        return Colors.red;
      case 'biru':
      case 'blue':
        return Colors.blue;
      case 'hijau':
      case 'green':
        return Colors.green;
      case 'kuning':
      case 'yellow':
        return Colors.amber;
      case 'silver':
      case 'abu-abu':
      case 'grey':
        return Colors.blueGrey;
      case 'pink':
        return Colors.pink;
      case 'ungu':
      case 'purple':
        return Colors.purple;
      case 'gold':
      case 'emas':
        return Colors.amber.shade700;
      default:
        return Colors.orange;
    }
  }
}
