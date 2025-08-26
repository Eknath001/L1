# Job Seeker APIs Test Documentation

This document provides comprehensive testing for all job seeker related APIs in the Job Portal Backend application.

## Test Coverage

### Job Seeker APIs (`/api/job-seeker/*`)
1. **Apply for Job** - `POST /api/job-seeker/apply`
2. **Get All Applications** - `GET /api/job-seeker/applications`
3. **Get Application by ID** - `GET /api/job-seeker/applications/{id}`
4. **Get Applications by Status** - `GET /api/job-seeker/applications/status/{status}`
5. **Search Applications** - `GET /api/job-seeker/applications/search`
6. **Get Dashboard Statistics** - `GET /api/job-seeker/dashboard`
7. **Withdraw Application** - `DELETE /api/job-seeker/applications/{id}`

### Job Provider Application Management APIs (`/api/job-provider/*`)
8. **Get All Applications for My Jobs** - `GET /api/job-provider/applications`
9. **Get Applications for Specific Job** - `GET /api/job-provider/jobs/{jobId}/applications`
10. **Update Application Status** - `PUT /api/job-provider/applications/{id}/status`
11. **Get Provider Dashboard** - `GET /api/job-provider/dashboard`

## Test Data Setup

### Users Created:
- **Job Provider**: jobprovider@example.com / provider123
- **Job Seeker**: jobseeker@example.com / seeker123
- **Additional Provider**: provider2@example.com / provider456 (for authorization testing)

### Jobs Created:
- **Job 1**: Software Engineer at Tech Corp (Full-time, Mid-level)
- **Job 2**: Senior Developer at Innovation Inc (Full-time, Senior)

## Test Scenarios

### Functional Tests (1-9)
1. **Apply for Job**: Tests job application creation
2. **Apply for Another Job**: Tests multiple applications
3. **Duplicate Application**: Tests duplicate prevention
4. **Get All Applications**: Tests application retrieval
5. **Get Application by ID**: Tests specific application lookup
6. **Get Applications by Status**: Tests status filtering
7. **Search Applications**: Tests job title search
8. **Dashboard Statistics**: Tests seeker dashboard
9. **Withdraw Application**: Tests application withdrawal

### Authorization Tests (10-11)
10. **Unauthorized Access**: Tests access without authentication
11. **Wrong Role Access**: Tests role-based authorization

### Job Provider Tests (12-15)
12. **Provider Applications**: Tests provider's application view
13. **Job-specific Applications**: Tests applications per job
14. **Update Application Status**: Tests status management
15. **Provider Dashboard**: Tests provider statistics

### Error Handling Tests (16-20)
16. **Non-existent Job**: Tests applying to invalid job
17. **Non-existent Application**: Tests accessing invalid application
18. **Invalid Application Data**: Tests validation
19. **Invalid Status Update**: Tests status validation
20. **Unauthorized Update**: Tests cross-provider security

## Expected Results

### Success Criteria:
- All applications can be created, retrieved, and managed
- Status transitions work correctly (PENDING → REVIEWED → ACCEPTED/REJECTED)
- Authorization prevents unauthorized access
- Search and filtering functions work
- Dashboard statistics are accurate
- Withdrawal functionality works

### Security Validations:
- JWT token authentication required
- Role-based access control enforced
- Cross-user data access prevented
- Input validation working

## Running the Tests

```bash
# Make the script executable
chmod +x test-job-seeker-apis.sh

# Run the tests
./test-job-seeker-apis.sh
```

## Application Status Flow

```
PENDING (Initial) → REVIEWED → ACCEPTED/REJECTED
                 ↘ WITHDRAWN (by seeker)
```

## API Response Examples

### Job Application Response
```json
{
  "id": 1,
  "jobId": 1,
  "jobTitle": "Software Engineer",
  "company": "Tech Corp",
  "applicantName": "Jane Seeker",
  "status": "PENDING",
  "coverLetter": "I am very interested...",
  "appliedAt": "2024-01-01T10:00:00"
}
```

### Dashboard Response (Seeker)
```json
{
  "totalApplications": 2,
  "pendingApplications": 1,
  "reviewedApplications": 1,
  "acceptedApplications": 0,
  "rejectedApplications": 0,
  "withdrawnApplications": 0
}
```

### Dashboard Response (Provider)
```json
{
  "totalApplicationsReceived": 5,
  "pendingReview": 3,
  "reviewed": 2,
  "accepted": 1,
  "rejected": 1
}
```

## Notes

- All endpoints require JWT authentication
- Role-based access control is strictly enforced
- Duplicate applications to the same job are prevented
- Applications can only be withdrawn by the applicant
- Application status can only be updated by the job owner
- Search functionality includes job title, company, and description
