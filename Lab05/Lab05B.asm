#Part 4:
#int a, b, c, d;
# a= 6

.data

a: .word 
b: .word 
c: .word
d: .word
.text

la $t0, a
la $t1, b
la $t2, c
la $t3, d

addi $s0, $zero, 6 #a=6 meaning: a = $s0
sw $s0, 0($t0)
addi $s1, $zero, 5 #b=5 meaning: b = $s1
sw $s1, 0($t1)
sub $s2, $s0, $s1 #c=a-b meaning: c=$s2
sw $s2, 0($t2)
add $s3, $s0, $s1 #d=a+b meaning: d=$s3
sw $s3, 0($t3)

li $v0, 10
syscall

