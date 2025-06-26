import "../networkmanager/dio_network_manager.dart";

class TriggerLogs {
  static void logApplicationId(String applicationId, String leadId) {
    APPLICATION_ID = applicationId.isNotEmpty ? applicationId : leadId;
  }

  static void logApplicationIdAsNull() {
    APPLICATION_ID = null;
  }
}
