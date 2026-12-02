# CalisPulse ERD
```mermaid
erDiagram
 USERS ||--o{ ASSESSMENTS : completes
 USERS ||--o{ TRAINING_PLANS : owns
 ASSESSMENTS ||--o{ TRAINING_PLANS : generates
 USERS ||--o{ WORKOUT_LOGS : records
 TRAINING_PLANS o|--o{ WORKOUT_LOGS : relates
 EXERCISES ||--o{ WORKOUT_LOGS : identifies
 USERS ||--o{ BOOKINGS : athlete
 USERS ||--o{ BOOKINGS : coach
```
See schema.sql for exact columns, types, constraints and indexes.
