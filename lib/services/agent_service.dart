import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/agent.dart';

class AgentService {
  final String _baseUrl = "http://54.249.40.102:7272/agents"; // Replace with your NestJS server IP

  Future<List<Agent>> getAgents() async {
    final response = await http.get(Uri.parse(_baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Agent.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load agents');
    }
  }

  Future<void> createAgent(Agent agent) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(agent.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create agent');
    }
  }

  Future<void> updateAgent(String hocode, Agent agent) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$hocode'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(agent.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update agent');
    }
  }

  Future<void> toggleActiveStatus(String hocode, bool newStatus) async {
    final agent = await getAgentByHocode(hocode);
    if (agent != null) {
      final updatedAgent = agent.toJson();
      updatedAgent['active'] = newStatus.toString();
      await http.put(
        Uri.parse('$_baseUrl/$hocode'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(updatedAgent),
      );
    }
  }

  // Add this method to fetch a single agent by hocode
  Future<Agent?> getAgentByHocode(String hocode) async {
    final response = await http.get(Uri.parse('$_baseUrl/code/$hocode'));
    if (response.statusCode == 200) {
      final dynamic data = json.decode(response.body);
      return Agent.fromJson(data);
    } else {
      return null;
    }
  }
}
