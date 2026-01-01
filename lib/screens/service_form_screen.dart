import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/service_record.dart';
import '../models/client.dart';
import '../bloc/service_bloc.dart';
import '../bloc/service_event.dart';
import '../database/database_helper.dart';

class ServiceFormScreen extends StatefulWidget {
  final ServiceRecord? record;

  const ServiceFormScreen({Key? key, this.record}) : super(key: key);

  @override
  State<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends State<ServiceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _faultDescriptionController;
  late TextEditingController _resolutionController;
  late String _selectedStatus;
  
  List<Client> _clients = [];
  Client? _selectedClient;
  bool _isLoadingClients = true;

  final List<String> _statusOptions = [
    'Partial',
    'Awaiting Parts',
    'Access Required',
    'Completed',
  ];

  @override
  void initState() {
    super.initState();
    _faultDescriptionController = TextEditingController(
      text: widget.record?.faultDescription ?? '',
    );
    _resolutionController = TextEditingController(
      text: widget.record?.resolution ?? '',
    );
    _selectedStatus = widget.record?.status ?? _statusOptions[0];
    _loadClients();
  }

  Future<void> _loadClients() async {
    try {
      final clients = await DatabaseHelper.instance.readAllClients();
      setState(() {
        _clients = clients;
        _isLoadingClients = false;
        
        // If editing, find and select the matching client
        if (widget.record != null) {
          _selectedClient = clients.firstWhere(
            (c) => c.name == widget.record!.clientName && c.location == widget.record!.location,
            orElse: () => clients.isNotEmpty ? clients[0] : Client(name: '', location: '', createdAt: DateTime.now()),
          );
        }
      });
    } catch (e) {
      setState(() {
        _isLoadingClients = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load clients: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _faultDescriptionController.dispose();
    _resolutionController.dispose();
    super.dispose();
  }

  void _saveRecord() {
    if (_formKey.currentState!.validate()) {
      if (_selectedClient == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a client'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final record = ServiceRecord(
        id: widget.record?.id,
        clientName: _selectedClient!.name,
        location: _selectedClient!.location,
        faultDescription: _faultDescriptionController.text,
        resolution: _resolutionController.text,
        status: _selectedStatus,
        createdAt: widget.record?.createdAt ?? DateTime.now(),
      );

      if (widget.record == null) {
        context.read<ServiceBloc>().add(AddService(record));
      } else {
        context.read<ServiceBloc>().add(UpdateService(record));
      }

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.record == null ? 'Add Service' : 'Edit Service'),
        backgroundColor: Colors.blue,
      ),
      body: _isLoadingClients
          ? const Center(child: CircularProgressIndicator())
          : _clients.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.warning, size: 64, color: Colors.orange),
                      const SizedBox(height: 16),
                      const Text(
                        'No clients available',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Please create a client first in Client Management',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DropdownButtonFormField<Client>(
                          initialValue: _selectedClient,
                          decoration: const InputDecoration(
                            labelText: 'Select Client',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.business),
                          ),
                          items: _clients.map((Client client) {
                            return DropdownMenuItem<Client>(
                              value: client,
                              child: Text('${client.name} - ${client.location}'),
                            );
                          }).toList(),
                          onChanged: (Client? newValue) {
                            setState(() {
                              _selectedClient = newValue;
                            });
                          },
                          validator: (value) {
                            if (value == null) {
                              return 'Please select a client';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
              TextFormField(
                controller: _faultDescriptionController,
                decoration: const InputDecoration(
                  labelText: 'Fault Description',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.error_outline),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter fault description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _resolutionController,
                decoration: const InputDecoration(
                  labelText: 'Resolution',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.build),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter resolution';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
                ),
                items: _statusOptions.map((String status) {
                  return DropdownMenuItem<String>(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedStatus = newValue;
                    });
                  }
                },
              ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _saveRecord,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            widget.record == null ? 'Save' : 'Update',
                            style: const TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }
}
