
SELECT
    patient_id,
    first_name,
    last_name,
    dob,
    gender,
    ssn,
    email,
    phone
FROM {{ source('INNO_DATA', 'PATIENTS') }}