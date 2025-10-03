import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/agents_controller.dart';
import 'agent_form_screen.dart';

class AgentListScreen extends StatelessWidget {
  final AgentsController agentsController = Get.put(AgentsController());

  AgentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agent List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Get.to(() => AgentFormScreen()); // GetX 라우팅
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              // Obx 위젯 추가
              // agents 리스트가 비어 있을 경우 로딩 인디케이터를 표시
              if (agentsController.agents.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              // 데이터가 있을 경우 DataTable을 표시
              return SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Hocode')),
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('RSServer')),
                      DataColumn(label: Text('CCServer')),
                      DataColumn(label: Text('DBServer')),
                      DataColumn(label: Text('Active')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: agentsController.agents.map((agent) {
                      return DataRow(
                        cells: [
                          DataCell(Text(agent.hocode)),
                          DataCell(Text(agent.name)),
                          DataCell(Text(agent.rsserver)),
                          DataCell(Text(agent.ccserver)),
                          DataCell(Text(agent.dbserver)),
                          DataCell(
                            Switch(
                              value: agent.active,
                              onChanged: (newValue) {
                                agentsController.toggleActiveStatus(agent.hocode, newValue);
                              },
                            ),
                          ),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () {
                                    // ...
                                    Get.to(() => AgentFormScreen(agent: agent));
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                                  onPressed: () {
                                    // ...
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            }),
          ),
        ],
      ),

      // 여기에 FloatingActionButton을 추가합니다.
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 'Add New Agent' 페이지로 이동
          Get.to(() => AgentFormScreen());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
