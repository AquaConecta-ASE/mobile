import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_iot/profiles/application/resident_use_case.dart';
import 'package:mobile_iot/profiles/infrastructure/repositories/resident_repository_impl.dart';
import 'package:mobile_iot/profiles/infrastructure/service/resident_api_service.dart';
import 'package:mobile_iot/shared/helpers/secure_storage_service.dart';

/// Pantalla de prueba para verificar la conexión con Auth0 y el backend
/// Muestra el token y el perfil del residente
class Auth0TestScreen extends StatefulWidget {
  const Auth0TestScreen({Key? key}) : super(key: key);

  @override
  State<Auth0TestScreen> createState() => _Auth0TestScreenState();
}

class _Auth0TestScreenState extends State<Auth0TestScreen> {
  String? _token;
  Map<String, dynamic>? _profile;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final secureStorage = SecureStorageService();
      final token = await secureStorage.getToken();

      if (token == null) {
        setState(() {
          _error = 'No token found. Please login first.';
          _loading = false;
        });
        return;
      }

      setState(() {
        _token = token;
      });

      // Intentar obtener el perfil
      final residentUseCase = ResidentUseCase(
        ResidentRepositoryImpl(ResidentApiService()),
      );

      final resident = await residentUseCase.getProfile(token);

      setState(() {
        if (resident != null) {
          _profile = {
            'id': resident.id,
            'username': resident.username,
          };
        }
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _copyToken() {
    if (_token != null) {
      Clipboard.setData(ClipboardData(text: _token!));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Token copied to clipboard')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Auth0 Test'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadData,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    title: 'Access Token',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_token != null) ...[
                          Text(
                            '${_token!.substring(0, 50)}...',
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: _copyToken,
                            icon: const Icon(Icons.copy, size: 18),
                            label: const Text('Copy Full Token'),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Token length: ${_token!.length} chars',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ] else
                          const Text('No token available'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: 'Resident Profile',
                    child: _profile != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInfoRow('ID', _profile!['id'].toString()),
                              _buildInfoRow('Username',
                                  _profile!['username']?.toString() ?? 'N/A'),
                            ],
                          )
                        : const Text('No profile loaded'),
                  ),
                  const SizedBox(height: 24),
                  if (_error != null)
                    _buildSection(
                      title: 'Error',
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.error_outline,
                                    color: Colors.red.shade700),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _error!,
                                    style: TextStyle(
                                      color: Colors.red.shade700,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Troubleshooting:',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '• Check that Auth0 audience is configured\n'
                              '• Verify backend accepts Auth0 JWT tokens\n'
                              '• Check console logs for detailed error\n'
                              '• Verify endpoint: /api/mobile/residents/me/profile',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: 'Instructions',
                    child: const Text(
                      '1. Login with Auth0\n'
                      '2. This screen shows your token and profile\n'
                      '3. If you see a 403 error, check CONFIGURACION_AUTH0_BACKEND.md\n'
                      '4. Copy the token to test it with Postman/curl',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

