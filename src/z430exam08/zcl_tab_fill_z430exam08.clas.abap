CLASS zcl_tab_fill_z430exam08 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_tab_fill_z430exam08 IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.

  DATA lt_material TYPE STANDARD TABLE OF zexam08_acmat
                   WITH EMPTY KEY.
  DATA lv_timestamp TYPE timestampl.

  GET TIME STAMP FIELD lv_timestamp.
  DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

  lt_material = VALUE #(
    unit_meas            = 'M3'
    created_by           = lv_user
    created_at           = lv_timestamp
    last_changed_by      = lv_user
    last_changed_at      = lv_timestamp
    local_last_changed_at = lv_timestamp

    ( matid = 'MAT001' factory_warehouse = '1010'
      quant_warehouse = 100 )
    ( matid = 'MAT002' factory_warehouse = '1010'
      quant_warehouse = 200 )
    ( matid = 'MAT003' factory_warehouse = '1020'
      quant_warehouse = 300 )
    ( matid = 'MAT004' factory_warehouse = '1010'
      quant_warehouse = 400 )
    ( matid = 'MAT005' factory_warehouse = '1030'
      quant_warehouse = 500 )
    ( matid = 'MAT006' factory_warehouse = '1030'
      quant_warehouse = 600 )
    ( matid = 'MAT007' factory_warehouse = '1030'
      quant_warehouse = 700 )
    ( matid = 'MAT008' factory_warehouse = '1040'
      quant_warehouse = 700 )
    ( matid = 'MAT009' factory_warehouse = '1020'
      quant_warehouse = 700 )
    ( matid = 'MAT010' factory_warehouse = '1040'
      quant_warehouse = 700 )
  ).

  MODIFY zexam08_acmat FROM TABLE @lt_material.

  IF sy-subrc = 0.
    DATA(lv_count) = sy-dbcnt.
    COMMIT WORK.
    out->write( |{ lv_count } Datensätze gespeichert.| ).
  ELSE.
    ROLLBACK WORK.
    out->write( 'Fehler beim Speichern.' ).
  ENDIF.

ENDMETHOD.


ENDCLASS.
