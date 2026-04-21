@RestResource(urlMapping='/undeleteCase/*')
global class UndeleteCaseAPI {
    
    @HttpPost
    global static String undeleteCase(String caseId) {
        try {
            // Query for the deleted case
            List<Case> deletedCases = [SELECT Id FROM Case WHERE Id = :caseId AND IsDeleted = true ALL ROWS];
            
            if (deletedCases.isEmpty()) {
                return JSON.serialize(new Map<String, Object>{
                    'success' => false,
                    'error' => 'Case not found in Recycle Bin'
                });
            }
            
            // Undelete the case
            undelete deletedCases;
            
            return JSON.serialize(new Map<String, Object>{
                'success' => true,
                'message' => 'Case restored successfully',
                'caseId' => caseId
            });
            
        } catch (Exception e) {
            return JSON.serialize(new Map<String, Object>{
                'success' => false,
                'error' => e.getMessage()
            });
        }
    }
}