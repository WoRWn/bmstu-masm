	.file	"task1.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNKSt5ctypeIcE8do_widenEc,"axG",@progbits,_ZNKSt5ctypeIcE8do_widenEc,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt5ctypeIcE8do_widenEc
	.type	_ZNKSt5ctypeIcE8do_widenEc, @function
_ZNKSt5ctypeIcE8do_widenEc:
.LFB1839:
	.cfi_startproc
	endbr64
	movl	%esi, %eax
	ret
	.cfi_endproc
.LFE1839:
	.size	_ZNKSt5ctypeIcE8do_widenEc, .-_ZNKSt5ctypeIcE8do_widenEc
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"Float (C++): "
.LC5:
	.string	" ms"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.globl	_Z14test_cpp_floatv
	.type	_Z14test_cpp_floatv, @function
_Z14test_cpp_floatv:
.LFB2819:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	flds	.LC0(%rip)
	fstps	(%rsp)
	flds	.LC1(%rip)
	fstps	4(%rsp)
	fldz
	fstps	8(%rsp)
	fld1
	fstps	12(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	movq	%rax, %rbp
	movl	$10000000, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L4:
	flds	(%rsp)
	flds	4(%rsp)
	flds	8(%rsp)
	fxch	%st(2)
	faddp	%st, %st(1)
	faddp	%st, %st(1)
	fstps	8(%rsp)
	flds	(%rsp)
	flds	4(%rsp)
	flds	12(%rsp)
	fxch	%st(2)
	fmulp	%st, %st(1)
	fmulp	%st, %st(1)
	fstps	12(%rsp)
	subl	$1, %eax
	jne	.L4
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	leaq	_ZSt4cout(%rip), %r12
	movl	$13, %edx
	leaq	.LC4(%rip), %rsi
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rcx
	movq	%r12, %rdi
	movabsq	$4835703278458516699, %rax
	subq	%rbp, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$18, %rdx
	subq	%rcx, %rdx
	movq	%rdx, %rsi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movl	$3, %edx
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %rbp
	testq	%rbp, %rbp
	je	.L10
	cmpb	$0, 56(%rbp)
	je	.L6
	movsbl	67(%rbp), %esi
.L7:
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%rax, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	_ZNSo5flushEv@PLT
.L6:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	0(%rbp), %rax
	movl	$10, %esi
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	je	.L7
	movq	%rbp, %rdi
	call	*%rax
	movsbl	%al, %esi
	jmp	.L7
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	_Z14test_cpp_floatv.cold, @function
_Z14test_cpp_floatv.cold:
.LFSB2819:
.L10:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	call	_ZSt16__throw_bad_castv@PLT
	.cfi_endproc
.LFE2819:
	.text
	.size	_Z14test_cpp_floatv, .-_Z14test_cpp_floatv
	.section	.text.unlikely
	.size	_Z14test_cpp_floatv.cold, .-_Z14test_cpp_floatv.cold
.LCOLDE7:
	.text
.LHOTE7:
	.section	.rodata.str1.1
.LC10:
	.string	"Double (C++): "
	.section	.text.unlikely
.LCOLDB13:
	.text
.LHOTB13:
	.p2align 4
	.globl	_Z15test_cpp_doublev
	.type	_Z15test_cpp_doublev, @function
_Z15test_cpp_doublev:
.LFB2821:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	fldl	.LC8(%rip)
	fstpl	(%rsp)
	fldl	.LC9(%rip)
	fstpl	8(%rsp)
	fldz
	fstpl	16(%rsp)
	fld1
	fstpl	24(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	movq	%rax, %rbp
	movl	$10000000, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L13:
	fldl	(%rsp)
	fldl	8(%rsp)
	fldl	16(%rsp)
	fxch	%st(2)
	faddp	%st, %st(1)
	faddp	%st, %st(1)
	fstpl	16(%rsp)
	fldl	(%rsp)
	fldl	8(%rsp)
	fldl	24(%rsp)
	fxch	%st(2)
	fmulp	%st, %st(1)
	fmulp	%st, %st(1)
	fstpl	24(%rsp)
	subl	$1, %eax
	jne	.L13
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	leaq	_ZSt4cout(%rip), %r12
	movl	$14, %edx
	leaq	.LC10(%rip), %rsi
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rcx
	movq	%r12, %rdi
	movabsq	$4835703278458516699, %rax
	subq	%rbp, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$18, %rdx
	subq	%rcx, %rdx
	movq	%rdx, %rsi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movl	$3, %edx
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %rbp
	testq	%rbp, %rbp
	je	.L19
	cmpb	$0, 56(%rbp)
	je	.L15
	movsbl	67(%rbp), %esi
.L16:
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%rax, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	_ZNSo5flushEv@PLT
.L15:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	0(%rbp), %rax
	movl	$10, %esi
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	je	.L16
	movq	%rbp, %rdi
	call	*%rax
	movsbl	%al, %esi
	jmp	.L16
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	_Z15test_cpp_doublev.cold, @function
_Z15test_cpp_doublev.cold:
.LFSB2821:
.L19:
	.cfi_def_cfa_offset 64
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	call	_ZSt16__throw_bad_castv@PLT
	.cfi_endproc
.LFE2821:
	.text
	.size	_Z15test_cpp_doublev, .-_Z15test_cpp_doublev
	.section	.text.unlikely
	.size	_Z15test_cpp_doublev.cold, .-_Z15test_cpp_doublev.cold
.LCOLDE13:
	.text
.LHOTE13:
	.section	.rodata.str1.1
.LC14:
	.string	"Float (ASM): "
	.section	.text.unlikely
.LCOLDB15:
	.text
.LHOTB15:
	.p2align 4
	.globl	_Z14test_asm_floatv
	.type	_Z14test_asm_floatv, @function
_Z14test_asm_floatv:
.LFB2822:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	flds	.LC0(%rip)
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	fstps	8(%rsp)
	flds	.LC1(%rip)
	fstps	12(%rsp)
	fldz
	fstps	16(%rsp)
	fld1
	fstps	20(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	movq	%rax, %rbp
	movl	$10000000, %eax
	.p2align 4
	.p2align 3
.L22:
#APP
# 52 "task1.cpp" 1
	flds 8(%rsp)
	fadds 12(%rsp)
	fadds 16(%rsp)
	fstps 16(%rsp)
	flds 8(%rsp)
	fmuls 12(%rsp)
	fmuls 20(%rsp)
	fstps 20(%rsp)
	
# 0 "" 2
# 52 "task1.cpp" 1
	flds 8(%rsp)
	fadds 12(%rsp)
	fadds 16(%rsp)
	fstps 16(%rsp)
	flds 8(%rsp)
	fmuls 12(%rsp)
	fmuls 20(%rsp)
	fstps 20(%rsp)
	
# 0 "" 2
#NO_APP
	subl	$2, %eax
	jne	.L22
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	leaq	_ZSt4cout(%rip), %r12
	movl	$13, %edx
	leaq	.LC14(%rip), %rsi
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rcx
	movq	%r12, %rdi
	movabsq	$4835703278458516699, %rax
	subq	%rbp, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$18, %rdx
	subq	%rcx, %rdx
	movq	%rdx, %rsi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movl	$3, %edx
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %rbp
	testq	%rbp, %rbp
	je	.L31
	cmpb	$0, 56(%rbp)
	je	.L25
	movsbl	67(%rbp), %esi
.L26:
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	movq	%rax, %rdi
	call	_ZNSo5flushEv@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L33
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L25:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	0(%rbp), %rax
	movl	$10, %esi
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	je	.L26
	movq	%rbp, %rdi
	call	*%rax
	movsbl	%al, %esi
	jmp	.L26
.L33:
	call	__stack_chk_fail@PLT
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	_Z14test_asm_floatv.cold, @function
_Z14test_asm_floatv.cold:
.LFSB2822:
.L31:
	.cfi_def_cfa_offset 64
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
	call	_ZSt16__throw_bad_castv@PLT
.L34:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2822:
	.text
	.size	_Z14test_asm_floatv, .-_Z14test_asm_floatv
	.section	.text.unlikely
	.size	_Z14test_asm_floatv.cold, .-_Z14test_asm_floatv.cold
.LCOLDE15:
	.text
.LHOTE15:
	.section	.rodata.str1.1
.LC16:
	.string	"Double (ASM): "
	.section	.text.unlikely
.LCOLDB17:
	.text
.LHOTB17:
	.p2align 4
	.globl	_Z15test_asm_doublev
	.type	_Z15test_asm_doublev, @function
_Z15test_asm_doublev:
.LFB2823:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	fldl	.LC8(%rip)
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	fstpl	8(%rsp)
	fldl	.LC9(%rip)
	fstpl	16(%rsp)
	fldz
	fstpl	24(%rsp)
	fld1
	fstpl	32(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	movq	%rax, %rbp
	movl	$10000000, %eax
	.p2align 4
	.p2align 3
.L36:
#APP
# 82 "task1.cpp" 1
	fldl 8(%rsp)
	faddl 16(%rsp)
	faddl 24(%rsp)
	fstpl 24(%rsp)
	fldl 8(%rsp)
	fmull 16(%rsp)
	fmull 32(%rsp)
	fstpl 32(%rsp)
	
# 0 "" 2
# 82 "task1.cpp" 1
	fldl 8(%rsp)
	faddl 16(%rsp)
	faddl 24(%rsp)
	fstpl 24(%rsp)
	fldl 8(%rsp)
	fmull 16(%rsp)
	fmull 32(%rsp)
	fstpl 32(%rsp)
	
# 0 "" 2
#NO_APP
	subl	$2, %eax
	jne	.L36
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	leaq	_ZSt4cout(%rip), %r12
	movl	$14, %edx
	leaq	.LC16(%rip), %rsi
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rcx
	movq	%r12, %rdi
	movabsq	$4835703278458516699, %rax
	subq	%rbp, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$18, %rdx
	subq	%rcx, %rdx
	movq	%rdx, %rsi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movl	$3, %edx
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %rbp
	testq	%rbp, %rbp
	je	.L45
	cmpb	$0, 56(%rbp)
	je	.L39
	movsbl	67(%rbp), %esi
.L40:
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	movq	%rax, %rdi
	call	_ZNSo5flushEv@PLT
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L47
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L39:
	.cfi_restore_state
	movq	%rbp, %rdi
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	0(%rbp), %rax
	movl	$10, %esi
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	je	.L40
	movq	%rbp, %rdi
	call	*%rax
	movsbl	%al, %esi
	jmp	.L40
.L47:
	call	__stack_chk_fail@PLT
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	_Z15test_asm_doublev.cold, @function
_Z15test_asm_doublev.cold:
.LFSB2823:
.L45:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L48
	call	_ZSt16__throw_bad_castv@PLT
.L48:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2823:
	.text
	.size	_Z15test_asm_doublev, .-_Z15test_asm_doublev
	.section	.text.unlikely
	.size	_Z15test_asm_doublev.cold, .-_Z15test_asm_doublev.cold
.LCOLDE17:
	.text
.LHOTE17:
	.section	.rodata.str1.1
.LC18:
	.string	"\320\230\321\202\320\265\321\200\320\260\321\206\320\270\320\271: "
.LC19:
	.string	"\n\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2824:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC18(%rip), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$10000000, %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	leaq	.LC19(%rip), %rsi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	call	_Z14test_cpp_floatv
	call	_Z15test_cpp_doublev
	call	_Z14test_asm_floatv
	call	_Z15test_asm_doublev
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2824:
	.size	main, .-main
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1066192077
	.align 4
.LC1:
	.long	1074580685
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC8:
	.long	-1717986918
	.long	1072798105
	.align 8
.LC9:
	.long	-1717986918
	.long	1073846681
	.ident	"GCC: (Ubuntu 14.2.0-19ubuntu2) 14.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
