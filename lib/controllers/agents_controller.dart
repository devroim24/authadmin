import 'package:get/get.dart';
import '../models/agent.dart';
import '../services/agent_service.dart';

class AgentsController extends GetxController {
  var agents = <Agent>[].obs; // obs를 사용하여 반응형 변수로 만듭니다.
  final AgentService _agentService = AgentService();

  @override
  void onInit() {
    fetchAgents();
    super.onInit();
  }

  Future<void> fetchAgents() async {
    try {
      var fetchedAgents = await _agentService.getAgents();
      agents.assignAll(fetchedAgents); // agents 리스트를 업데이트합니다.
    } catch (e) {
      Get.snackbar('Error', 'Failed to load agents: $e');
    }
  }

  Future<void> toggleActiveStatus(String hocode, bool newStatus) async {
    try {
      await _agentService.toggleActiveStatus(hocode, newStatus);
      await fetchAgents(); // 상태 변경 후 목록을 새로고침
    } catch (e) {
      Get.snackbar('Error', 'Failed to update agent status: $e');
    }
  }

  Future<void> createAgent(Agent agent) async {
    try {
      await _agentService.createAgent(agent);
      await fetchAgents(); // 생성 후 목록 새로고침
      Get.back(); // 이전 화면으로 돌아갑니다.
      Get.snackbar('Success', 'Agent created successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create agent: $e');
    }
  }

  Future<void> updateAgent(String hocode, Agent agent) async {
    try {
      await _agentService.updateAgent(hocode, agent);
      await fetchAgents(); // 업데이트 후 목록 새로고침
      Get.back();
      Get.snackbar('Success', 'Agent updated successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update agent: $e');
    }
  }
}
