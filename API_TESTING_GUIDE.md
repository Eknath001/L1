# Job Portal Backend - API Testing Collection

This document provides comprehensive testing instructions for the Job Provider APIs in the Job Portal Backend.

## Base URL
```
http://localhost:8081/api
```

## Prerequisites

1. Application running on port 8081
2. PostgreSQL database accessible
3. Valid JWT token for job provider role

## Test Scenarios

### 1. Authentication Tests

#### Register Job Provider
```bash
curl -X POST "http://localhost:8081/api/auth/signup" \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "John",
    "lastName": "Employer",
    "email": "john.employer@example.com",
    "password": "password123",
    "role": "JOB_PROVIDER",
    "phoneNumber": "1234567890",
    "bio": "HR Manager at Tech Corp"
  }'
```

#### Login Job Provider
```bash
curl -X POST "http://localhost:8081/api/auth/signin" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john.employer@example.com",
    "password": "password123"
  }'
```

### 2. Job Provider APIs (Requires Authentication)

#### Create Job
```bash
curl -X POST "http://localhost:8081/api/jobs/create" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Senior Software Engineer",
    "description": "We are looking for a senior software engineer with 5+ years of experience in Java and Spring Boot.",
    "company": "Tech Corp",
    "location": "San Francisco, CA",
    "salary": 120000,
    "jobType": "FULL_TIME",
    "experienceLevel": "SENIOR"
  }'
```

#### Update Job
```bash
curl -X PUT "http://localhost:8081/api/jobs/{jobId}" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Senior Software Engineer (Updated)",
    "description": "We are looking for a senior software engineer with 5+ years of experience in Java, Spring Boot, and microservices.",
    "company": "Tech Corp",
    "location": "San Francisco, CA (Remote Available)",
    "salary": 130000,
    "jobType": "FULL_TIME",
    "experienceLevel": "SENIOR"
  }'
```

#### Get My Jobs
```bash
curl -X GET "http://localhost:8081/api/jobs/my-jobs" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

#### Get My Jobs Count
```bash
curl -X GET "http://localhost:8081/api/jobs/my-jobs/count" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

#### Delete Job
```bash
curl -X DELETE "http://localhost:8081/api/jobs/{jobId}" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 3. Public APIs (No Authentication Required)

#### Get All Active Jobs
```bash
curl -X GET "http://localhost:8081/api/jobs/public/all"
```

#### Get Job by ID
```bash
curl -X GET "http://localhost:8081/api/jobs/public/{jobId}"
```

#### Search Jobs
```bash
curl -X GET "http://localhost:8081/api/jobs/public/search?keyword=software"
```

#### Get Jobs by Location
```bash
curl -X GET "http://localhost:8081/api/jobs/public/location?location=San%20Francisco"
```

#### Get Jobs by Type
```bash
curl -X GET "http://localhost:8081/api/jobs/public/type?jobType=FULL_TIME"
```

#### Get Jobs by Experience Level
```bash
curl -X GET "http://localhost:8081/api/jobs/public/experience?experienceLevel=SENIOR"
```

## Test Results Summary

### ✅ Successful Tests
1. **Authentication**: Job provider registration and login
2. **Job Creation**: Successfully created jobs with valid data
3. **Job Management**: Update, list, and count jobs
4. **Job Deletion**: Successfully delete jobs
5. **Public APIs**: Most public endpoints working correctly
6. **Security**: Unauthorized access properly blocked
7. **Validation**: Invalid data properly rejected

### ⚠️ Issues Found
1. **Location Search**: URL encoding issue with spaces in location parameter
   - Error: Response code 000 for location search
   - Fix: Use URL encoding for location parameter (`San%20Francisco` instead of `San Francisco`)

### 🔧 Recommendations

1. **URL Encoding**: Ensure all query parameters with spaces are properly URL encoded
2. **Error Handling**: The error handling for unauthorized requests could be more informative
3. **Validation**: Add more specific validation error messages
4. **Documentation**: Consider adding OpenAPI/Swagger documentation

## API Response Examples

### Successful Job Creation Response
```json
{
  "id": 1,
  "title": "Senior Software Engineer",
  "description": "We are looking for a senior software engineer with 5+ years of experience in Java and Spring Boot.",
  "company": "Tech Corp",
  "location": "San Francisco, CA",
  "salary": 120000,
  "jobType": "FULL_TIME",
  "experienceLevel": "SENIOR",
  "createdAt": "2025-07-19T17:33:55.002923",
  "updatedAt": null,
  "isActive": true,
  "createdById": 3,
  "createdByName": "John Employer",
  "createdByEmail": "john.employer@example.com"
}
```

### Error Response Example
```json
{
  "path": "/error",
  "error": "Unauthorized",
  "message": "Full authentication is required to access this resource",
  "status": 401
}
```

## Data Models

### CreateJobRequest
```json
{
  "title": "string (required, max 100 chars)",
  "description": "string (required, max 2000 chars)",
  "company": "string (optional, max 100 chars)",
  "location": "string (optional, max 100 chars)",
  "salary": "number (positive)",
  "jobType": "string (FULL_TIME, PART_TIME, CONTRACT, INTERNSHIP)",
  "experienceLevel": "string (ENTRY, MID, SENIOR)"
}
```

### JobResponse
```json
{
  "id": "number",
  "title": "string",
  "description": "string",
  "company": "string",
  "location": "string",
  "salary": "number",
  "jobType": "string",
  "experienceLevel": "string",
  "createdAt": "datetime",
  "updatedAt": "datetime",
  "isActive": "boolean",
  "createdById": "number",
  "createdByName": "string",
  "createdByEmail": "string"
}
```
