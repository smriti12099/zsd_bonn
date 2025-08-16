CLASS ztest_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZTEST_CLASS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA(migo) = '5000006958'.
    DATA(purchaseorder) = '3000000084'.
    DATA(update_line) = ''.
    IF update_line = 'X'.
      UPDATE zinv_mst SET migo_processed = 1, migo_no = @migo, error_log = ''
                WHERE po_no = @purchaseorder.
    ENDIF.



    DATA(plant) = '1000'.
    DATA(from_date) = '20231001'.
    DATA(to_date) = '20231031'.

    DATA(update_po) = ''.
    IF update_po = 'X'.
      UPDATE zinv_mst SET po_tobe_created = 2
      WHERE plant = @plant AND imdate BETWEEN @from_date AND @to_date AND po_tobe_created = 1.
    ENDIF.

    DATA(reverse_po) = ''.
    IF reverse_po = 'X'.
      UPDATE zinv_mst SET po_tobe_created = 1
      WHERE plant = @plant AND imdate BETWEEN @from_date AND @to_date.
    ENDIF.


*    DATA(clear_stock) = ''.
*    IF clear_stock = 'X'.
*
*      DELETE FROM zcurrentstock WHERE plant IS NOT INITIAL.
*
*      DATA(clear_log) = ''.
*      IF clear_log = 'X'.
*        DELETE FROM zcurrentstocklog WHERE plant IS NOT INITIAL.
*      ENDIF.
*
*      DATA(clear_batch) = ''.
*
*      IF clear_batch = 'X'.
*        DELETE FROM zbatchlog WHERE from_at_utc IS NOT INITIAL.
*      ENDIF.
*    ENDIF.
  ENDMETHOD.
ENDCLASS.
