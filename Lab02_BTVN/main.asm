.data
main_string10: .asciiz "Chon chuong trinh (0.Exit .1:Kiem tra i va j. 2: Tang Sum. 3: Kiem tra ky tu. 4: Tong hieu tich thuong)"
main_string20: .asciiz "Chuong trinh 1"
main_string30: .asciiz "Chuong trinh 2"
main_string40: .asciiz "Chuong trinh 3"
main_string50: .asciiz "Chuong trinh 4"
main_error_msg: .asciiz "\n[Loi] Lua chon khong hop le, chon lai \n"
main_exit_msg: .asciiz "\n Thoat chuong trinh\n"
main_line: .asciiz "\n"
# ----------------------------- st?trt chuonh tinh ------------
.text
main_start:

main_loop:
li $v0, 4
la $a0, main_string10
syscall

li $v0, 5
syscall
move $s0, $v0

beq $s0, 0, main_exit_tagggg
beq $s0, 1, main_mips2a
beq $s0, 2, main_mips2b
beq $s0, 3, main_mips3a
beq $s0, 4, main_mips3b

li $v0, 4
la $a0, main_error_msg
syscall
j main_loop

main_mips2a:
jal _startmips2a
j main_loop

main_mips2b:
jal _startmips2b
j main_loop

main_mips3a:
jal _startmips3a
j main_loop

main_mips3b:
jal _startmips3b
j main_loop

main_exit_tagggg:
li $v0, 4
la $a0, main_exit_msg
syscall

li $v0, 10
syscall

.include "mips2.asm"
.include "mips2b.asm"
.include "mips3a.asm"
.include "mips3b.asm"