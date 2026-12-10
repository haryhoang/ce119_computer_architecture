.data
prompt: .asciiz "Enter one number: "
result1: .asciiz "The result of (a+b)-(c+d) "
result2: .asciiz "The result of (a-b)+(c-d) "
tab: .asciiz "\n"
.text
main:
	jal get_int
	move $s0, $v0
	jal get_int
	move $s1, $v0
	jal get_int
	move $s2, $v0
	jal get_int
	move $s3, $v0
	#chuyen gia tri tu $s den doi so $a
	move $a0, $s0
	move $a1, $s1
	move $a2, $s2
	move $a3, $s3
	jal proc_example
	
	move $a0, $v0 #in value cua (a+b)-(c+d)
	li $v0, 1
	syscall
	
	li $v0, 4
	la $a0, tab
	syscall
	
	move $a0, $v1 #in value cua (a-b)+(c-d)
	li $v0, 1
	syscall
	
	j exit

get_int :
	li $v0, 4
	la $a0, prompt
	syscall
	li $v0, 5 
	syscall
	jr $ra

proc_example:
	addi $sp, $sp, -8
	sw  $s0, 0($sp)
	sw $s1, 4($sp)
	
	add $t0, $a0, $a1 #tinh toan cho (a+b)- (c+d)
	add $t1, $a2, $a3
	sub $s0, $t0, $t1 #su dung bien cuc bo $s0
	move $v0, $s0
	lw $s0, 0($sp) 
	
	sub $t0, $a0, $a1
	sub $t1, $a2, $a3
	add $s1, $t0, $t1
	move $v1, $s1 #su dung bien cuc bo $s1
	lw $s1, 4($sp)
	
	addi $sp, $sp, 8 #khoi phuc lai $sp
	jr $ra
	
exit:
	li $v0, 10
	syscall	