.data
    msg:     .asciiz "The factorial of 10 is "
    newline: .asciiz "\n"

.text
main:
    # Truy?n tham s? n = 10 vào $a0 và g?i hàm fact(10)
    li   $a0, 10
    jal  fact
    
    # L?u k?t qu? tr? v? t? $v0 sang $t0 tr??c khi g?i syscall
    move $t0, $v0

    # In chu?i "The factorial of 10 is "
    li   $v0, 4
    la   $a0, msg
    syscall

    # In k?t qu? 10! = 3628800
    li   $v0, 1
    move $a0, $t0
    syscall

    # In xu?ng dòng (\n)
    li   $v0, 4
    la   $a0, newline
    syscall

    # Thoát ch??ng trình an toàn
    li   $v0, 10
    syscall

# Hàm ?? quy: int fact(int n)
fact:
    # 1. C?p phát 8 byte trên Stack ?? l?u $ra và $a0 (n)
    addi $sp, $sp, -8
    sw   $ra, 4($sp)        # L?u ??a ch? tr? v?
    sw   $a0, 0($sp)        # L?u giá tr? n hi?n t?i

    # 2. Ki?m tra ?i?u ki?n d?ng: if (n < 1)
    slti $t0, $a0, 1        # N?u $a0 < 1 thì $t0 = 1, ng??c l?i $t0 = 0
    beq  $t0, $zero, L1     # N?u $a0 >= 1 thì nh?y xu?ng nhánh else (L1)

    # Nhánh if: return 1
    li   $v0, 1             # Giá tr? tr? v? = 1
    addi $sp, $sp, 8        # Gi?i phóng 8 byte Stack (không c?n pop vì ch?a g?i ?? quy)
    jr   $ra                # Quay v? hàm g?i tr??c ?ó

L1:
    # Nhánh else: return n * fact(n - 1)
    addi $a0, $a0, -1       # Gi?m tham s?: n = n - 1
    jal  fact               # G?i ?? quy fact(n - 1) -> ghi ?è $ra m?i

    # 3. Khôi ph?c n và $ra t? Stack sau khi fact(n - 1) ch?y xong
    lw   $a0, 0($sp)        # L?y l?i giá tr? n ban ??u c?a t?ng này
    lw   $ra, 4($sp)        # L?y l?i ??a ch? tr? v? c?a t?ng này
    addi $sp, $sp, 8        # Gi?i phóng 8 byte Stack

    # 4. Tính phép nhân: n * fact(n - 1)
    mul  $v0, $a0, $v0      # $v0 = n * k?t qu? tr? v? t? fact(n - 1)
    jr   $ra                # Tr? k?t qu? v? t?ng g?i phía trên