CLASS lhc_LeaveRequest DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR LeaveRequest RESULT result.

    METHODS approve FOR MODIFY
      IMPORTING keys FOR ACTION LeaveRequest~approve RESULT result.

    METHODS reject FOR MODIFY
      IMPORTING keys FOR ACTION LeaveRequest~reject RESULT result.

    METHODS setInitialStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR LeaveRequest~setInitialStatus.

    METHODS validateDates FOR VALIDATE ON SAVE
      IMPORTING keys FOR LeaveRequest~validateDates.

    METHODS validateEmployeeName FOR VALIDATE ON SAVE
      IMPORTING keys FOR LeaveRequest~validateEmployeeName.

ENDCLASS.

CLASS lhc_LeaveRequest IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD approve.
    MODIFY ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
    ENTITY LeaveRequest
      UPDATE FIELDS ( Status )
      WITH VALUE #(
        FOR key IN keys
        ( %tky   = key-%tky
          Status = 'A' )
      ).

    READ ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
      ENTITY LeaveRequest
        ALL FIELDS
        WITH CORRESPONDING #( keys )
      RESULT DATA(leave_requests).

    result = VALUE #(
      FOR leave_request IN leave_requests
      ( %tky   = leave_request-%tky
        %param = leave_request )
    ).

  ENDMETHOD.

  METHOD reject.
    MODIFY ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
     ENTITY LeaveRequest
       UPDATE FIELDS ( Status )
       WITH VALUE #(
         FOR key IN keys
         ( %tky   = key-%tky
           Status = 'X' )
       ).

    READ ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
      ENTITY LeaveRequest
        ALL FIELDS
        WITH CORRESPONDING #( keys )
      RESULT DATA(leave_requests).

    result = VALUE #(
      FOR leave_request IN leave_requests
      ( %tky   = leave_request-%tky
        %param = leave_request )
    ).

  ENDMETHOD.

  METHOD setInitialStatus.
    MODIFY ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
      ENTITY LeaveRequest
        UPDATE FIELDS ( Status )
        WITH VALUE #(
          FOR key IN keys
          ( %tky   = key-%tky
            Status = 'R' )
        ).

  ENDMETHOD.

  METHOD validateDates.
    READ ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
    ENTITY LeaveRequest
      FIELDS ( StartDate EndDate )
      WITH CORRESPONDING #( keys )
    RESULT DATA(leave_requests).

    LOOP AT leave_requests INTO DATA(leave_request).

      IF leave_request-StartDate IS INITIAL
         OR leave_request-EndDate IS INITIAL
         OR leave_request-EndDate < leave_request-StartDate.

        APPEND VALUE #( %tky = leave_request-%tky ) TO failed-LeaveRequest.

        APPEND VALUE #(
          %tky = leave_request-%tky
          %msg = new_message(
            id       = 'ZMW_MSG'
            number   = '001'
            severity = if_abap_behv_message=>severity-error )
          %element-StartDate = if_abap_behv=>mk-on
          %element-EndDate   = if_abap_behv=>mk-on
        ) TO reported-LeaveRequest.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD validateEmployeeName.
    READ ENTITIES OF ZI_MW_LeaveRequest IN LOCAL MODE
      ENTITY LeaveRequest
        FIELDS ( EmployeeName )
        WITH CORRESPONDING #( keys )
      RESULT DATA(leave_requests).

    LOOP AT leave_requests INTO DATA(leave_request).
      IF leave_request-EmployeeName IS INITIAL.
        APPEND VALUE #( %tky = leave_request-%tky ) TO failed-LeaveRequest.
        APPEND VALUE #(
          %tky = leave_request-%tky
          %msg = new_message(
            id       = 'ZMW_MSG'
            number   = '002'
            severity = if_abap_behv_message=>severity-error )
          %element-EmployeeName = if_abap_behv=>mk-on
        ) TO reported-LeaveRequest.

      ENDIF.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
