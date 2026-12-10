.data
prompt: .asciiz "Enter one number: "
result: .asciiz "The result of value+1 "

.text
main:
	jal get_int #nhay den ham get_int. luu dia chi pc+4 vao $ra, $pc nhan gia tri dia chi cua get_int
	move $s0, $v0 #chuyen gia tri tu $v0 sang $s0
	jal show_int
	j exit
	
get_int:
	li $v0, 4
	la $a0, prompt
	syscall
	
	li $v0, 5 #gia tri nhap luu vao $v0
	syscall
	jr $ra
show_int:
	li $v0, 4
	la $a0, result
	syscall
	
	addi $s0, $s0, 1
	
	li $v0, 1
	move $a0, $s0
	syscall
	jr $ra
	
	
	
exit:
	li $v0, 10
	syscall
	