SELECT
    appointment_id,
    patient_id,
    appointment_date,
    doctor_name,
    reason,
    status,
    created_at
FROM {{ source('INNO_DATA', 'APPOINTMENTS') }}