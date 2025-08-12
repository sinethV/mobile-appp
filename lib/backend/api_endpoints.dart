/// API Endpoints Documentation for Student Management System
/// 
/// This file documents all available API endpoints for testing with tools like:
/// - Postman
/// - Insomnia
/// - curl
/// - Thunder Client (VS Code)

class ApiEndpoints {
  // Base URL configurations
  static const String mockApiDescription = "Mock API (for development/testing)";
  static const String httpApiDescription = "HTTP API (using JSONPlaceholder)";
  
  // Mock API endpoints (simulated in-memory)
  static const Map<String, dynamic> mockEndpoints = {
    "description": "Mock API - Simulated HTTP responses with realistic delays",
    "base_url": "Internal Mock API (no real HTTP)",
    "endpoints": {
      "GET /api/students": {
        "description": "Get all students",
        "method": "getAllStudents()",
        "response": "List<Student>",
        "delay": "500ms",
      },
      "GET /api/students/:id": {
        "description": "Get student by ID",
        "method": "getById(int id)",
        "response": "Student or null",
        "delay": "300ms",
      },
      "POST /api/students": {
        "description": "Create new student",
        "method": "create(Student student)",
        "response": "Student with ID",
        "delay": "800ms",
        "body": {
          "khmer_name": "string",
          "latin_name": "string", 
          "gender": "Male|Female",
          "date_of_birth": "ISO 8601 string",
          "address": "string",
          "telephone": "string"
        }
      },
      "PUT /api/students/:id": {
        "description": "Update existing student",
        "method": "update(Student student)",
        "response": "Updated Student",
        "delay": "700ms",
      },
      "DELETE /api/students/:id": {
        "description": "Delete student",
        "method": "delete(int id)",
        "response": "boolean",
        "delay": "400ms",
      },
      "GET /api/students/search?q=query": {
        "description": "Search students by name",
        "method": "searchByName(String query)",
        "response": "List<Student>",
        "delay": "400ms",
      },
      "GET /api/students/filter?gender=male": {
        "description": "Filter students by gender",
        "method": "getByGender(String gender)",
        "response": "List<Student>",
        "delay": "400ms",
      },
      "GET /api/students/stats": {
        "description": "Get student statistics",
        "method": "getStatistics()",
        "response": "Map<String, dynamic>",
        "delay": "300ms",
      },
      "POST /api/students/bulk": {
        "description": "Bulk create students",
        "method": "bulkCreate(List<Student> students)",
        "response": "List<Student>",
        "delay": "1200ms",
      },
    }
  };

  // HTTP API endpoints (real HTTP requests)
  static const Map<String, dynamic> httpEndpoints = {
    "description": "HTTP API - Real HTTP requests to JSONPlaceholder",
    "base_url": "https://jsonplaceholder.typicode.com",
    "endpoints": {
      "GET /users": {
        "description": "Get all users (converted to students)",
        "real_url": "https://jsonplaceholder.typicode.com/users",
        "method": "GET",
        "response": "List of users converted to Student objects",
      },
      "GET /users/:id": {
        "description": "Get user by ID (converted to student)",
        "real_url": "https://jsonplaceholder.typicode.com/users/1",
        "method": "GET",
        "response": "User converted to Student object",
      },
      "POST /users": {
        "description": "Create new user (student)",
        "real_url": "https://jsonplaceholder.typicode.com/users",
        "method": "POST",
        "headers": {"Content-Type": "application/json"},
        "body": {
          "khmer_name": "string",
          "latin_name": "string", 
          "gender": "Male|Female",
          "date_of_birth": "ISO 8601 string",
          "address": "string",
          "telephone": "string"
        },
        "response": "Created user with ID",
      },
      "PUT /users/:id": {
        "description": "Update existing user (student)",
        "real_url": "https://jsonplaceholder.typicode.com/users/1",
        "method": "PUT",
        "headers": {"Content-Type": "application/json"},
        "response": "Updated user",
      },
      "DELETE /users/:id": {
        "description": "Delete user (student)",
        "real_url": "https://jsonplaceholder.typicode.com/users/1",
        "method": "DELETE",
        "response": "200 or 204 status code",
      },
    }
  };

  // Testing instructions
  static const List<String> testingInstructions = [
    "## Testing with cURL",
    "",
    "# Get all students",
    "curl -X GET https://jsonplaceholder.typicode.com/users",
    "",
    "# Get student by ID",
    "curl -X GET https://jsonplaceholder.typicode.com/users/1",
    "",
    "# Create new student",
    '''curl -X POST https://jsonplaceholder.typicode.com/users \\
  -H "Content-Type: application/json" \\
  -d '{
    "khmer_name": "សុខា",
    "latin_name": "Sokha",
    "gender": "Male",
    "date_of_birth": "2005-03-15T00:00:00.000Z",
    "address": "Phnom Penh, Cambodia",
    "telephone": "+855 12 345 678"
  }' ''',
    "",
    "# Update student",
    '''curl -X PUT https://jsonplaceholder.typicode.com/users/1 \\
  -H "Content-Type: application/json" \\
  -d '{
    "id": 1,
    "khmer_name": "សុខា",
    "latin_name": "Sokha Updated",
    "gender": "Male",
    "date_of_birth": "2005-03-15T00:00:00.000Z",
    "address": "Siem Reap, Cambodia",
    "telephone": "+855 12 345 679"
  }' ''',
    "",
    "# Delete student",
    "curl -X DELETE https://jsonplaceholder.typicode.com/users/1",
    "",
    "## Testing with Postman",
    "",
    "1. Import the following collection:",
    "   - Base URL: https://jsonplaceholder.typicode.com",
    "   - Headers: Content-Type: application/json",
    "",
    "2. Create requests for each endpoint above",
    "",
    "3. Use the JSON body format for POST/PUT requests",
    "",
    "## Switch API Mode",
    "",
    "In lib/services/student_service.dart:",
    "- Set useMockApi = true for Mock API (development)",
    "- Set useMockApi = false for HTTP API (testing)",
  ];
}