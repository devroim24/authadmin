import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/agents_controller.dart';
import '../models/agent.dart';

class AgentFormScreen extends StatelessWidget {
  final Agent? agent;

  final AgentsController agentsController = Get.find<AgentsController>();
  final _formKey = GlobalKey<FormState>();

  AgentFormScreen({super.key, this.agent});

  @override
  Widget build(BuildContext context) {
    final _hocodeController = TextEditingController(text: agent?.hocode ?? '');
    final _nameController = TextEditingController(text: agent?.name ?? '');
    final _rsserverController = TextEditingController(text: agent?.rsserver ?? '');
    final _ccserverController = TextEditingController(text: agent?.ccserver ?? '');
    final _dbserverController = TextEditingController(text: agent?.dbserver ?? '');
    final _activekeyController = TextEditingController(text: agent?.activekey ?? '');

    return Scaffold(
      appBar: AppBar(title: Text(agent == null ? 'Add New Agent' : 'Edit Agent')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _hocodeController,
                decoration: const InputDecoration(labelText: 'Hocode'),
                validator: (value) => value!.isEmpty ? 'Please enter a hocode' : null,
                readOnly: agent != null,
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              ),
              TextFormField(
                controller: _rsserverController,
                decoration: const InputDecoration(labelText: 'RSServer'),
                validator: (value) => value!.isEmpty ? 'Please enter RSServer' : null,
              ),
              TextFormField(
                controller: _ccserverController,
                decoration: const InputDecoration(labelText: 'CCServer'),
                validator: (value) => value!.isEmpty ? 'Please enter CCServer' : null,
              ),
              TextFormField(
                controller: _dbserverController,
                decoration: const InputDecoration(labelText: 'DBServer'),
                validator: (value) => value!.isEmpty ? 'Please enter DBServer' : null,
              ),
              TextFormField(
                controller: _activekeyController,
                decoration: const InputDecoration(labelText: 'Active Key'),
                validator: (value) => value!.isEmpty ? 'Please enter an Active Key' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newAgent = Agent(
                      hocode: _hocodeController.text,
                      name: _nameController.text,
                      rsserver: _rsserverController.text,
                      ccserver: _ccserverController.text,
                      dbserver: _dbserverController.text,
                      active: agent?.active ?? false,
                      activekey: _activekeyController.text,
                    );
                    if (agent == null) {
                      agentsController.createAgent(newAgent);
                    } else {
                      agentsController.updateAgent(newAgent.hocode, newAgent);
                    }
                  }
                },
                child: Text(agent == null ? 'Add Agent' : 'Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
