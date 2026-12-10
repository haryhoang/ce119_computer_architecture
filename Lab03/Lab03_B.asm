.data
array1: .word 5, 6, 7, 8, 1, 2, 3, 9, 10, 4
size1: .word 10
array2: .byte 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
size2: .word 16
array3: .space 8
size3: .word 8 #luu tru 8 phan tu kieu byte

noti1: .asciiz "Mang array 1: "
line: .asciiz "\n"
tab: .asciiz " "
noti2: .asciiz "Mang array 2: "

noti3: .asciiz "\nNhap mang (1, 2, 3) (Nhan 0 de thoat): "
noti4: .asciiz "Nhap chi so (index): "
noti_kq: .asciiz "Gia tri phan tu la: "

.text
__main:
# =====================================================================
la $s0, array1    # $s0=base array1
lw $s1, size1     # $s1=size1

la $s2, array2    # $s2=base rray2
lw $s3, size2     # $s3=size2
la $s4, array3    # $s4=base array3
lw $s5, size3     # $s5= size3
# =====================================================================

# ------------------- IN MANG 1 -------------------
li $v0, 4
la $a0, noti1
syscall 

addi $t1, $zero, 0    
loop1:
    slt $t2, $t1, $s1
    beq $t2, $zero, break_loop1 

    sll $t3, $t1, 2 
    add $t3, $s0, $t3  
    lw $t4, 0($t3) 

    li $v0, 1
    move $a0, $t4 
    syscall 

    li $v0, 4
    la $a0, tab
    syscall 

    addi $t1, $t1, 1
    j loop1

break_loop1: 

li $v0, 4
la $a0, line
syscall

# ------------------- IN MANG 2 -------------------
li $v0, 4
la $a0, noti2
syscall 

addi $t0, $zero, 0    # t0 ->i=0
loop2:
    slt $t1, $t0, $s3 
    beq $t1, $zero, break_loop2

    add $t2, $t0, $s2  
    lb $t3, 0($t2) 

    li $v0, 1
    move $a0, $t3 
    syscall 

    li $v0, 4
    la $a0, tab
    syscall

    addi $t0, $t0, 1 
    j loop2

break_loop2: 
li $v0, 4
la $a0, line
syscall

# ------------------- CHUONG TRÌNH 2: TÍNH ARRAY 3 -------------------
addi $t0, $zero, 0    #t0->i = 0
_loop3: 
    slt $t1, $t0, $s5     
    beq $t1, $zero, break_loop3

    add $t2, $t0, $s2 #load array2[i]
    lb $t3, 0($t2) 

    addi $t4, $s3, -1 #load array2[ ..]
    sub $t4, $t4, $t0 
    add $t4, $t4, $s2
    lb $t5, 0($t4) 

    add $t6, $t3, $t5
    add $t7, $t0, $s4
    sb $t6, 0($t7)

    addi $t0, $t0, 1
    j _loop3

break_loop3:


# ------------------- ---------CHUONG TRÌNH3---------------------- (In ph?n t? có index - i)
loop4:
    #Nhap mang
    li $v0, 4
    la $a0, noti3
    syscall 
     
    li $v0, 5        
    syscall
    move $s6, $v0 #choose

    beq $s6, $zero, exitmang
    
    li $v0, 4
    la $a0, noti4
    syscall 
     
    li $v0, 5        
    syscall
    move $s7, $v0    #index -> 7 
    
    li $t0, 1
    beq $s6, $t0, in_mang1
    li $t0, 2
    beq $s6, $t0, in_mang2
    li $t0, 3
    beq $s6, $t0, in_mang3
    j loop4
#incdex -> s7
in_mang1:
    sll $t0, $s7, 2   
    add $t0, $t0, $s0 
    lw $t1, 0($t0)    
    j in_ket_qua

in_mang2:
    add $t0, $s7, $s2 
    lb $t1, 0($t0)    
    j in_ket_qua

in_mang3:

    add $t0, $s7, $s4 
    lb $t1, 0($t0)    
    j in_ket_qua

in_ket_qua:
    li $v0, 4
    la $a0, noti_kq
    syscall

    li $v0, 1
    move $a0, $t1
    syscall
    
    li $v0, 4
    la $a0, line
    syscall

    j loop4         

exitmang:
    li $v0, 10     
    syscall
    
