.data
    msg:     .asciiz "The factorial of 10 is "
    newline: .asciiz "\n"

.text
	addi $s0, $zero, 10 #load gia tri n=10
	
	jal fact #goi ham fact
	
	li $v0, 4
	la $a0, msg
	syscall
	
	li $v0, 1
	move $a0, $s0
	syscall
	
	j exit
fact:
	addi $sp, $sp, -8
	sw $ra, 4($sp)
	sw $s0, 0($sp)
	
	slti $t0, $s0, 1
	beq $t0, $zero, loop
	
	addi $v0, $zero, 1 #truong hop dung cua de quy
	addi $sp, $sp, 8
	jr $ra #nhay ve ra1
	
loop:
	jal fact #xep chong ra10-s10, ra9,..
	lw $t0, 0($sp) #nap gia tri vd: s1
	lw $ra, 4($sp) 
	addi $sp, $sp, 8
	
	mul $v0, $t0, $v0
	jr $ra

exit:
	li $v0, 10
	syscall
	
