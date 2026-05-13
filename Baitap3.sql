-- =====================================================
-- 1. XÁC ĐỊNH THAM SỐ
-- =====================================================
/*
INPUT:
- p_total_cost      DECIMAL(18,2) : Tổng chi phí khám chữa bệnh
- p_patient_type    VARCHAR(20)   : Diện bệnh nhân ('BHYT', 'VIP', 'THUONG')

OUTPUT:
- p_final_amount    DECIMAL(18,2) : Số tiền cuối cùng phải thu
- p_message         VARCHAR(100)  : Thông báo kết quả

=> Sử dụng:
- IN  : nhận dữ liệu đầu vào
- OUT : trả kết quả ra ngoài
*/


-- =====================================================
-- 2. XÓA PROCEDURE CŨ (NẾU CÓ)
-- =====================================================
DROP PROCEDURE IF EXISTS CalculateFinalPayment;


-- =====================================================
-- 3. TẠO PROCEDURE
-- =====================================================
DELIMITER //

CREATE PROCEDURE CalculateFinalPayment(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    -- Kiểm tra chi phí không hợp lệ
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    -- Bệnh nhân BHYT: chỉ trả 20%
    ELSEIF p_patient_type = 'BHYT' THEN
        SET p_final_amount = p_total_cost * 0.2;
        SET p_message = 'Đã tính toán xong';

    -- Bệnh nhân VIP: giảm 10%
    ELSEIF p_patient_type = 'VIP' THEN
        SET p_final_amount = p_total_cost * 0.9;
        SET p_message = 'Đã tính toán xong';

    -- Bệnh nhân thường: trả 100%
    ELSE
        SET p_final_amount = p_total_cost;
        SET p_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;


-- =====================================================
-- 4. KIỂM THỬ
-- =====================================================

-- Test 1: BHYT (1.000.000 -> 200.000)
CALL CalculateFinalPayment(1000000, 'BHYT', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

-- Test 2: VIP (1.000.000 -> 900.000)
CALL CalculateFinalPayment(1000000, 'VIP', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

-- Test 3: THUONG (1.000.000 -> 1.000.000)
CALL CalculateFinalPayment(1000000, 'THUONG', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;

-- Test 4: Chi phí âm
CALL CalculateFinalPayment(-500000, 'BHYT', @amount, @msg);
SELECT @amount AS final_amount, @msg AS message;