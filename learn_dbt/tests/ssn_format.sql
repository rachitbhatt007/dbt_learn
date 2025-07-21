select
      ssn 
    from patients
    where not
    regexp_like(ssn, '^\\d{3}-\\d{2}-\\d{4}$')
     ;