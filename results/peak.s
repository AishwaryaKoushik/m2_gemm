	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 5
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	w0, #33                         ; =0x21
	mov	w1, #0                          ; =0x0
	bl	_pthread_set_qos_class_self_np
	str	wzr, [sp, #28]
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
Lloh2:
	adrp	x1, l_.str.1@PAGE
Lloh3:
	add	x1, x1, l_.str.1@PAGEOFF
	bl	_fopen
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh4:
	adrp	x0, l_.str.2@PAGE
Lloh5:
	add	x0, x0, l_.str.2@PAGEOFF
	mov	w1, #39                         ; =0x27
	mov	w2, #1                          ; =0x1
	mov	x3, x19
	bl	_fwrite
Lloh6:
	adrp	x8, l_.str.6@PAGE
Lloh7:
	add	x8, x8, l_.str.6@PAGEOFF
Lloh8:
	adrp	x9, l_.str.5@PAGE
Lloh9:
	add	x9, x9, l_.str.5@PAGEOFF
Lloh10:
	adrp	x10, l_.str.4@PAGE
Lloh11:
	add	x10, x10, l_.str.4@PAGEOFF
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
Lloh12:
	adrp	x0, l_.str.3@PAGE
Lloh13:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi1EEdlP7__sFILERf
	fmov	d8, d0
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi2EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi4EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi8EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi12EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi16EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi24EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi28EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	bl	__Z3runILi32EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, x19
	b	LBB0_3
LBB0_2:
Lloh14:
	adrp	x8, l_.str.6@PAGE
Lloh15:
	add	x8, x8, l_.str.6@PAGEOFF
Lloh16:
	adrp	x9, l_.str.5@PAGE
Lloh17:
	add	x9, x9, l_.str.5@PAGEOFF
Lloh18:
	adrp	x10, l_.str.4@PAGE
Lloh19:
	add	x10, x10, l_.str.4@PAGEOFF
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
Lloh20:
	adrp	x0, l_.str.3@PAGE
Lloh21:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi1EEdlP7__sFILERf
	fmov	d8, d0
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi2EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi4EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi8EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi12EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi16EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi24EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi28EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
	bl	__Z3runILi32EEdlP7__sFILERf
	add	x2, sp, #28
	mov	w0, #49664                      ; =0xc200
	movk	w0, #3051, lsl #16
	mov	x1, #0                          ; =0x0
LBB0_3:
	bl	__Z3runILi36EEdlP7__sFILERf
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	str	d0, [sp]
Lloh22:
	adrp	x0, l_.str.7@PAGE
Lloh23:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #28]
	fcvt	d0, s0
	str	d0, [sp]
Lloh24:
	adrp	x0, l_.str.8@PAGE
Lloh25:
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	cbz	x19, LBB0_5
; %bb.4:
	mov	x0, x19
	bl	_fclose
LBB0_5:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.cfi_endproc
                                        ; -- End function
	.globl	__Z3runILi1EEdlP7__sFILERf      ; -- Begin function _Z3runILi1EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi1EEdlP7__sFILERf
	.p2align	2
__Z3runILi1EEdlP7__sFILERf:             ; @_Z3runILi1EEdlP7__sFILERf
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi1EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x22, x0
Ltmp0:
	mov	x21, #0                         ; =0x0
	mov	x0, x20
	bl	__Z9fma_chainILi1EEfl
Ltmp1:
; %bb.1:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp2:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp3:
; %bb.2:
	mov	x21, x0
	sub	x8, x23, x22
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp4:
	mov	x0, x20
	bl	__Z9fma_chainILi1EEfl
Ltmp5:
; %bb.3:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp6:
	mov	x25, x21
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp7:
; %bb.4:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x21]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp8:
	mov	x21, x22
	mov	x0, x20
	bl	__Z9fma_chainILi1EEfl
Ltmp9:
; %bb.5:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp10:
	mov	x25, x22
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp11:
; %bb.6:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x22, x0
Ltmp12:
	mov	x0, x20
	bl	__Z9fma_chainILi1EEfl
Ltmp13:
; %bb.7:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x22
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x21, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp14:
	mov	x0, x20
	bl	__Z9fma_chainILi1EEfl
Ltmp15:
; %bb.8:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp17:
	mov	x25, x21
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp18:
; %bb.9:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x21, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
Ltmp20:
	add	x2, sp, #31
	mov	x0, x22
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp21:
; %bb.10:
	scvtf	d0, x20
	fmov	d1, #8.00000000
	fmul	d0, d0, d1
	ldr	d1, [x22]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x22, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #1                          ; =0x1
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh26:
	adrp	x0, l_.str.9@PAGE
Lloh27:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh28:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh29:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh30:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB1_12
; %bb.11:
	stp	d9, d8, [sp, #8]
	mov	w8, #1                          ; =0x1
	str	x8, [sp]
Lloh31:
	adrp	x1, l_.str.10@PAGE
Lloh32:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB1_12:
	mov	x0, x22
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB1_13:
Ltmp22:
	mov	x19, x0
	b	LBB1_16
LBB1_14:
Ltmp19:
	mov	x19, x0
	mov	x22, x25
	b	LBB1_16
LBB1_15:
Ltmp16:
	mov	x19, x0
	mov	x22, x21
LBB1_16:
	cbz	x22, LBB1_18
; %bb.17:
	mov	x0, x22
	bl	__ZdlPv
LBB1_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh28, Lloh29, Lloh30
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpAdd	Lloh31, Lloh32
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp3-Ltmp2                    ;   Call between Ltmp2 and Ltmp3
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp5-Ltmp4                    ;   Call between Ltmp4 and Ltmp5
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp11-Ltmp10                  ;   Call between Ltmp10 and Ltmp11
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp15-Ltmp12                  ;   Call between Ltmp12 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Lfunc_end0-Ltmp21              ;   Call between Ltmp21 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi2EEdlP7__sFILERf      ; -- Begin function _Z3runILi2EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi2EEdlP7__sFILERf
	.p2align	2
__Z3runILi2EEdlP7__sFILERf:             ; @_Z3runILi2EEdlP7__sFILERf
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi2EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi2EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp23:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp24:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi2EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp25:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp26:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi2EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp27:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp28:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi2EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi2EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp29:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp30:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp32:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp33:
; %bb.5:
	scvtf	d0, x20
	fmov	d1, #16.00000000
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #2                          ; =0x2
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh33:
	adrp	x0, l_.str.9@PAGE
Lloh34:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh35:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh36:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh37:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB2_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #2                          ; =0x2
	str	x8, [sp]
Lloh38:
	adrp	x1, l_.str.10@PAGE
Lloh39:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB2_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB2_8:
Ltmp34:
	mov	x19, x0
	b	LBB2_10
LBB2_9:
Ltmp31:
	mov	x19, x0
	mov	x21, x25
LBB2_10:
	cbz	x21, LBB2_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB2_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh35, Lloh36, Lloh37
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh38, Lloh39
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp23-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp30-Ltmp23                  ;   Call between Ltmp23 and Ltmp30
	.uleb128 Ltmp31-Lfunc_begin1            ;     jumps to Ltmp31
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp33-Ltmp32                  ;   Call between Ltmp32 and Ltmp33
	.uleb128 Ltmp34-Lfunc_begin1            ;     jumps to Ltmp34
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp33              ;   Call between Ltmp33 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi4EEdlP7__sFILERf      ; -- Begin function _Z3runILi4EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi4EEdlP7__sFILERf
	.p2align	2
__Z3runILi4EEdlP7__sFILERf:             ; @_Z3runILi4EEdlP7__sFILERf
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi4EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi4EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp35:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp36:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi4EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp37:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp38:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi4EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp39:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp40:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi4EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi4EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp41:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp42:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp44:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp45:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4629700416936869888        ; =0x4040000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #4                          ; =0x4
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh40:
	adrp	x0, l_.str.9@PAGE
Lloh41:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh42:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh43:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh44:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB3_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #4                          ; =0x4
	str	x8, [sp]
Lloh45:
	adrp	x1, l_.str.10@PAGE
Lloh46:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB3_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB3_8:
Ltmp46:
	mov	x19, x0
	b	LBB3_10
LBB3_9:
Ltmp43:
	mov	x19, x0
	mov	x21, x25
LBB3_10:
	cbz	x21, LBB3_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB3_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh42, Lloh43, Lloh44
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpAdd	Lloh45, Lloh46
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp35-Lfunc_begin2            ; >> Call Site 1 <<
	.uleb128 Ltmp42-Ltmp35                  ;   Call between Ltmp35 and Ltmp42
	.uleb128 Ltmp43-Lfunc_begin2            ;     jumps to Ltmp43
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp45-Ltmp44                  ;   Call between Ltmp44 and Ltmp45
	.uleb128 Ltmp46-Lfunc_begin2            ;     jumps to Ltmp46
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp45              ;   Call between Ltmp45 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi8EEdlP7__sFILERf      ; -- Begin function _Z3runILi8EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi8EEdlP7__sFILERf
	.p2align	2
__Z3runILi8EEdlP7__sFILERf:             ; @_Z3runILi8EEdlP7__sFILERf
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi8EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi8EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp47:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp48:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi8EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp49:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp50:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi8EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp51:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp52:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi8EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi8EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp53:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp54:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp56:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp57:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #8                          ; =0x8
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh47:
	adrp	x0, l_.str.9@PAGE
Lloh48:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh49:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh50:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh51:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB4_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #8                          ; =0x8
	str	x8, [sp]
Lloh52:
	adrp	x1, l_.str.10@PAGE
Lloh53:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB4_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB4_8:
Ltmp58:
	mov	x19, x0
	b	LBB4_10
LBB4_9:
Ltmp55:
	mov	x19, x0
	mov	x21, x25
LBB4_10:
	cbz	x21, LBB4_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB4_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh49, Lloh50, Lloh51
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpAdd	Lloh52, Lloh53
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp47-Lfunc_begin3            ; >> Call Site 1 <<
	.uleb128 Ltmp54-Ltmp47                  ;   Call between Ltmp47 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin3            ;     jumps to Ltmp55
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin3            ;     jumps to Ltmp58
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp57              ;   Call between Ltmp57 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi12EEdlP7__sFILERf     ; -- Begin function _Z3runILi12EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi12EEdlP7__sFILERf
	.p2align	2
__Z3runILi12EEdlP7__sFILERf:            ; @_Z3runILi12EEdlP7__sFILERf
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi12EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi12EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp59:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp60:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi12EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp61:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp62:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi12EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp63:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp64:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi12EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi12EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp65:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp66:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp68:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp69:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4636455816377925632        ; =0x4058000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #12                         ; =0xc
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh54:
	adrp	x0, l_.str.9@PAGE
Lloh55:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh56:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh57:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh58:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB5_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #12                         ; =0xc
	str	x8, [sp]
Lloh59:
	adrp	x1, l_.str.10@PAGE
Lloh60:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB5_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB5_8:
Ltmp70:
	mov	x19, x0
	b	LBB5_10
LBB5_9:
Ltmp67:
	mov	x19, x0
	mov	x21, x25
LBB5_10:
	cbz	x21, LBB5_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB5_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh56, Lloh57, Lloh58
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpAdd	Lloh59, Lloh60
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp59-Lfunc_begin4            ; >> Call Site 1 <<
	.uleb128 Ltmp66-Ltmp59                  ;   Call between Ltmp59 and Ltmp66
	.uleb128 Ltmp67-Lfunc_begin4            ;     jumps to Ltmp67
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.uleb128 Ltmp70-Lfunc_begin4            ;     jumps to Ltmp70
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp69              ;   Call between Ltmp69 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi16EEdlP7__sFILERf     ; -- Begin function _Z3runILi16EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi16EEdlP7__sFILERf
	.p2align	2
__Z3runILi16EEdlP7__sFILERf:            ; @_Z3runILi16EEdlP7__sFILERf
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi16EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi16EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp71:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp72:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi16EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp73:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp74:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi16EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp75:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp76:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi16EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi16EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp77:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp78:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp80:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp81:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4638707616191610880        ; =0x4060000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #16                         ; =0x10
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh61:
	adrp	x0, l_.str.9@PAGE
Lloh62:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh63:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh64:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh65:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB6_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #16                         ; =0x10
	str	x8, [sp]
Lloh66:
	adrp	x1, l_.str.10@PAGE
Lloh67:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB6_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB6_8:
Ltmp82:
	mov	x19, x0
	b	LBB6_10
LBB6_9:
Ltmp79:
	mov	x19, x0
	mov	x21, x25
LBB6_10:
	cbz	x21, LBB6_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB6_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh63, Lloh64, Lloh65
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh66, Lloh67
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp71-Lfunc_begin5            ; >> Call Site 1 <<
	.uleb128 Ltmp78-Ltmp71                  ;   Call between Ltmp71 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin5            ;     jumps to Ltmp79
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin5            ;     jumps to Ltmp82
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp81-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp81              ;   Call between Ltmp81 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi24EEdlP7__sFILERf     ; -- Begin function _Z3runILi24EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi24EEdlP7__sFILERf
	.p2align	2
__Z3runILi24EEdlP7__sFILERf:            ; @_Z3runILi24EEdlP7__sFILERf
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi24EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi24EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp83:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp84:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi24EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp85:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp86:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi24EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp87:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp88:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi24EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi24EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp89:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp90:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp92:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp93:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4640959416005296128        ; =0x4068000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #24                         ; =0x18
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh68:
	adrp	x0, l_.str.9@PAGE
Lloh69:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh70:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh71:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh72:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB7_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #24                         ; =0x18
	str	x8, [sp]
Lloh73:
	adrp	x1, l_.str.10@PAGE
Lloh74:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB7_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB7_8:
Ltmp94:
	mov	x19, x0
	b	LBB7_10
LBB7_9:
Ltmp91:
	mov	x19, x0
	mov	x21, x25
LBB7_10:
	cbz	x21, LBB7_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB7_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh70, Lloh71, Lloh72
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpAdd	Lloh73, Lloh74
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp83-Lfunc_begin6            ; >> Call Site 1 <<
	.uleb128 Ltmp90-Ltmp83                  ;   Call between Ltmp83 and Ltmp90
	.uleb128 Ltmp91-Lfunc_begin6            ;     jumps to Ltmp91
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp92-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp93-Ltmp92                  ;   Call between Ltmp92 and Ltmp93
	.uleb128 Ltmp94-Lfunc_begin6            ;     jumps to Ltmp94
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp93-Lfunc_begin6            ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp93              ;   Call between Ltmp93 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi28EEdlP7__sFILERf     ; -- Begin function _Z3runILi28EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi28EEdlP7__sFILERf
	.p2align	2
__Z3runILi28EEdlP7__sFILERf:            ; @_Z3runILi28EEdlP7__sFILERf
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi28EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi28EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp95:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp96:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi28EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp97:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp98:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi28EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp99:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp100:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi28EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi28EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp101:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp102:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp104:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp105:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4642085315912138752        ; =0x406c000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #28                         ; =0x1c
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh75:
	adrp	x0, l_.str.9@PAGE
Lloh76:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh77:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh78:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh79:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB8_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #28                         ; =0x1c
	str	x8, [sp]
Lloh80:
	adrp	x1, l_.str.10@PAGE
Lloh81:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB8_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB8_8:
Ltmp106:
	mov	x19, x0
	b	LBB8_10
LBB8_9:
Ltmp103:
	mov	x19, x0
	mov	x21, x25
LBB8_10:
	cbz	x21, LBB8_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB8_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh77, Lloh78, Lloh79
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh80, Lloh81
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp95-Lfunc_begin7            ; >> Call Site 1 <<
	.uleb128 Ltmp102-Ltmp95                 ;   Call between Ltmp95 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin7           ;     jumps to Ltmp103
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp104-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp106-Lfunc_begin7           ;     jumps to Ltmp106
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp105-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp105             ;   Call between Ltmp105 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi32EEdlP7__sFILERf     ; -- Begin function _Z3runILi32EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi32EEdlP7__sFILERf
	.p2align	2
__Z3runILi32EEdlP7__sFILERf:            ; @_Z3runILi32EEdlP7__sFILERf
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi32EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi32EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp107:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp108:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi32EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp109:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp110:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi32EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp111:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp112:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi32EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi32EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp113:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp114:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp116:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp117:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4643211215818981376        ; =0x4070000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #32                         ; =0x20
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh82:
	adrp	x0, l_.str.9@PAGE
Lloh83:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh84:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh85:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh86:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB9_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #32                         ; =0x20
	str	x8, [sp]
Lloh87:
	adrp	x1, l_.str.10@PAGE
Lloh88:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB9_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB9_8:
Ltmp118:
	mov	x19, x0
	b	LBB9_10
LBB9_9:
Ltmp115:
	mov	x19, x0
	mov	x21, x25
LBB9_10:
	cbz	x21, LBB9_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB9_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh84, Lloh85, Lloh86
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh87, Lloh88
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp107-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp114-Ltmp107                ;   Call between Ltmp107 and Ltmp114
	.uleb128 Ltmp115-Lfunc_begin8           ;     jumps to Ltmp115
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp116-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.uleb128 Ltmp118-Lfunc_begin8           ;     jumps to Ltmp118
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Lfunc_end8-Ltmp117             ;   Call between Ltmp117 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z3runILi36EEdlP7__sFILERf     ; -- Begin function _Z3runILi36EEdlP7__sFILERf
	.weak_def_can_be_hidden	__Z3runILi36EEdlP7__sFILERf
	.p2align	2
__Z3runILi36EEdlP7__sFILERf:            ; @_Z3runILi36EEdlP7__sFILERf
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	bl	__Z9fma_chainILi36EEfl
	ldr	s1, [x21]
	fadd	s0, s0, s1
	str	s0, [x21]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi36EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
Ltmp119:
	mov	x25, #0                         ; =0x0
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp120:
; %bb.1:
	mov	x22, x0
	sub	x8, x23, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	d0, [x0]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi36EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp121:
	mov	x25, x22
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp122:
; %bb.2:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	d2, [x22]
	fdiv	d0, d0, d1
	stp	d2, d0, [x0]
	mov	x0, x22
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi36EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp123:
	mov	x25, x21
	mov	w0, #32                         ; =0x20
	bl	__Znwm
Ltmp124:
; %bb.3:
	mov	x22, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	fdiv	d0, d0, d8
	str	d0, [x0, #16]
	ldr	q0, [x21]
	str	q0, [x0]
	mov	x0, x21
	bl	__ZdlPv
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	mov	x0, x20
	bl	__Z9fma_chainILi36EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	scvtf	d0, x8
	fdiv	d0, d0, d8
	str	d0, [x22, #24]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x23, x0
	mov	x0, x20
	bl	__Z9fma_chainILi36EEfl
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp125:
	mov	x25, x22
	mov	w0, #64                         ; =0x40
	bl	__Znwm
Ltmp126:
; %bb.4:
	mov	x21, x0
	sub	x8, x24, x23
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d2, d0, d1
	add	x23, x0, #40
	ldp	d1, d0, [x22, #16]
	stp	d0, d2, [x0, #24]
	str	d1, [x0, #16]
	ldr	q0, [x22]
	str	q0, [x0]
	mov	x0, x22
	bl	__ZdlPv
Ltmp128:
	add	x2, sp, #31
	mov	x0, x21
	mov	x1, x23
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp129:
; %bb.5:
	scvtf	d0, x20
	mov	x8, #4643774165772402688        ; =0x4072000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	ldr	d1, [x21]
	fdiv	d1, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d2, x8
	fdiv	d8, d1, d2
	ldr	d1, [x21, #16]
	fdiv	d0, d0, d1
	fdiv	d9, d0, d2
	mov	w8, #36                         ; =0x24
	str	x8, [sp]
	stp	d9, d8, [sp, #8]
Lloh89:
	adrp	x0, l_.str.9@PAGE
Lloh90:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
Lloh91:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh92:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh93:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x19, LBB10_7
; %bb.6:
	stp	d9, d8, [sp, #8]
	mov	w8, #36                         ; =0x24
	str	x8, [sp]
Lloh94:
	adrp	x1, l_.str.10@PAGE
Lloh95:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	x0, x19
	bl	_fprintf
LBB10_7:
	mov	x0, x21
	bl	__ZdlPv
	fmov	d0, d8
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB10_8:
Ltmp130:
	mov	x19, x0
	b	LBB10_10
LBB10_9:
Ltmp127:
	mov	x19, x0
	mov	x21, x25
LBB10_10:
	cbz	x21, LBB10_12
; %bb.11:
	mov	x0, x21
	bl	__ZdlPv
LBB10_12:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh91, Lloh92, Lloh93
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh94, Lloh95
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp119-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp126-Ltmp119                ;   Call between Ltmp119 and Ltmp126
	.uleb128 Ltmp127-Lfunc_begin9           ;     jumps to Ltmp127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp130-Lfunc_begin9           ;     jumps to Ltmp130
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Lfunc_end9-Ltmp129             ;   Call between Ltmp129 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z9fma_chainILi1EEfl           ; -- Begin function _Z9fma_chainILi1EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi1EEfl
	.p2align	2
__Z9fma_chainILi1EEfl:                  ; @_Z9fma_chainILi1EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	cmp	x0, #1
	b.lt	LBB11_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	dup.4s	v1, w8
	mov	w8, #63858                      ; =0xf972
	movk	w8, #16255, lsl #16
	dup.4s	v2, w8
LBB11_2:                                ; =>This Inner Loop Header: Depth=1
	fmla.4s	v0, v2, v1
	subs	x0, x0, #1
	b.ne	LBB11_2
LBB11_3:
	fadd.4s	v0, v0, v0
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi2EEfl           ; -- Begin function _Z9fma_chainILi2EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi2EEfl
	.p2align	2
__Z9fma_chainILi2EEfl:                  ; @_Z9fma_chainILi2EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	cmp	x0, #1
	b.lt	LBB12_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	dup.4s	v2, w8
	mov	w8, #63858                      ; =0xf972
	movk	w8, #16255, lsl #16
	dup.4s	v3, w8
LBB12_2:                                ; =>This Inner Loop Header: Depth=1
	fmla.4s	v0, v3, v2
	fmla.4s	v1, v3, v2
	subs	x0, x0, #1
	b.ne	LBB12_2
LBB12_3:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi4EEfl           ; -- Begin function _Z9fma_chainILi4EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi4EEfl
	.p2align	2
__Z9fma_chainILi4EEfl:                  ; @_Z9fma_chainILi4EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	cmp	x0, #1
	b.lt	LBB13_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	dup.4s	v4, w8
	mov	w8, #63858                      ; =0xf972
	movk	w8, #16255, lsl #16
	dup.4s	v5, w8
LBB13_2:                                ; =>This Inner Loop Header: Depth=1
	fmla.4s	v0, v5, v4
	fmla.4s	v1, v5, v4
	fmla.4s	v2, v5, v4
	fmla.4s	v3, v5, v4
	subs	x0, x0, #1
	b.ne	LBB13_2
LBB13_3:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi8EEfl           ; -- Begin function _Z9fma_chainILi8EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi8EEfl
	.p2align	2
__Z9fma_chainILi8EEfl:                  ; @_Z9fma_chainILi8EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	cmp	x0, #1
	b.lt	LBB14_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	dup.4s	v16, w8
	dup.4s	v17, w9
LBB14_2:                                ; =>This Inner Loop Header: Depth=1
	fmla.4s	v0, v17, v16
	fmla.4s	v1, v17, v16
	fmla.4s	v2, v17, v16
	fmla.4s	v3, v17, v16
	fmla.4s	v4, v17, v16
	fmla.4s	v5, v17, v16
	fmla.4s	v6, v17, v16
	fmla.4s	v7, v17, v16
	subs	x0, x0, #1
	b.ne	LBB14_2
	b	LBB14_4
LBB14_3:
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
LBB14_4:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi12EEfl          ; -- Begin function _Z9fma_chainILi12EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi12EEfl
	.p2align	2
__Z9fma_chainILi12EEfl:                 ; @_Z9fma_chainILi12EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	movi.4s	v16, #65, lsl #24
	fmov.4s	v17, #9.00000000
	cmp	x0, #1
	b.lt	LBB15_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	fmov.4s	v18, #10.00000000
	dup.4s	v20, w8
	mov	w8, #63858                      ; =0xf972
	movk	w8, #16255, lsl #16
	fmov.4s	v19, #11.00000000
	dup.4s	v21, w8
LBB15_2:                                ; =>This Inner Loop Header: Depth=1
	fmla.4s	v0, v21, v20
	fmla.4s	v1, v21, v20
	fmla.4s	v2, v21, v20
	fmla.4s	v3, v21, v20
	fmla.4s	v4, v21, v20
	fmla.4s	v5, v21, v20
	fmla.4s	v6, v21, v20
	fmla.4s	v7, v21, v20
	fmla.4s	v16, v21, v20
	fmla.4s	v17, v21, v20
	fmla.4s	v18, v21, v20
	fmla.4s	v19, v21, v20
	subs	x0, x0, #1
	b.ne	LBB15_2
	b	LBB15_4
LBB15_3:
	fmov.4s	v18, #10.00000000
	fmov.4s	v19, #11.00000000
LBB15_4:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	fadd.4s	v0, v0, v16
	fadd.4s	v0, v0, v17
	fadd.4s	v0, v0, v18
	fadd.4s	v0, v0, v19
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi16EEfl          ; -- Begin function _Z9fma_chainILi16EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi16EEfl
	.p2align	2
__Z9fma_chainILi16EEfl:                 ; @_Z9fma_chainILi16EEfl
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	movi.4s	v16, #65, lsl #24
	fmov.4s	v17, #9.00000000
	fmov.4s	v18, #10.00000000
	fmov.4s	v19, #11.00000000
	fmov.4s	v20, #12.00000000
	fmov.4s	v21, #13.00000000
	fmov.4s	v22, #14.00000000
	cmp	x0, #1
	b.lt	LBB16_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v23, #15.00000000
LBB16_2:                                ; =>This Inner Loop Header: Depth=1
	dup.4s	v24, w8
	dup.4s	v25, w9
	fmla.4s	v0, v25, v24
	fmla.4s	v1, v25, v24
	fmla.4s	v2, v25, v24
	fmla.4s	v3, v25, v24
	fmla.4s	v4, v25, v24
	fmla.4s	v5, v25, v24
	fmla.4s	v6, v25, v24
	fmla.4s	v7, v25, v24
	fmla.4s	v16, v25, v24
	fmla.4s	v17, v25, v24
	fmla.4s	v18, v25, v24
	fmla.4s	v19, v25, v24
	fmla.4s	v20, v25, v24
	fmla.4s	v21, v25, v24
	fmla.4s	v22, v25, v24
	fmla.4s	v23, v25, v24
	subs	x0, x0, #1
	b.ne	LBB16_2
	b	LBB16_4
LBB16_3:
	fmov.4s	v23, #15.00000000
LBB16_4:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	fadd.4s	v0, v0, v16
	fadd.4s	v0, v0, v17
	fadd.4s	v0, v0, v18
	fadd.4s	v0, v0, v19
	fadd.4s	v0, v0, v20
	fadd.4s	v0, v0, v21
	fadd.4s	v0, v0, v22
	fadd.4s	v0, v0, v23
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi24EEfl          ; -- Begin function _Z9fma_chainILi24EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi24EEfl
	.p2align	2
__Z9fma_chainILi24EEfl:                 ; @_Z9fma_chainILi24EEfl
	.cfi_startproc
; %bb.0:
	cmp	x0, #1
	b.lt	LBB17_4
; %bb.1:
	stp	d9, d8, [sp, #-16]!             ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	.cfi_offset b8, -8
	.cfi_offset b9, -16
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	movi.4s	v16, #65, lsl #24
	fmov.4s	v17, #9.00000000
	fmov.4s	v18, #10.00000000
	fmov.4s	v19, #11.00000000
	fmov.4s	v20, #12.00000000
	fmov.4s	v21, #13.00000000
	fmov.4s	v22, #14.00000000
	fmov.4s	v23, #15.00000000
	fmov.4s	v24, #16.00000000
	fmov.4s	v25, #17.00000000
	fmov.4s	v26, #18.00000000
	fmov.4s	v27, #19.00000000
	fmov.4s	v28, #20.00000000
	fmov.4s	v29, #21.00000000
	fmov.4s	v30, #22.00000000
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v31, #23.00000000
LBB17_2:                                ; =>This Inner Loop Header: Depth=1
	dup.4s	v8, w8
	dup.4s	v9, w9
	fmla.4s	v0, v9, v8
	fmla.4s	v1, v9, v8
	fmla.4s	v2, v9, v8
	fmla.4s	v3, v9, v8
	fmla.4s	v4, v9, v8
	fmla.4s	v5, v9, v8
	fmla.4s	v6, v9, v8
	fmla.4s	v7, v9, v8
	fmla.4s	v16, v9, v8
	fmla.4s	v17, v9, v8
	fmla.4s	v18, v9, v8
	fmla.4s	v19, v9, v8
	fmla.4s	v20, v9, v8
	fmla.4s	v21, v9, v8
	fmla.4s	v22, v9, v8
	fmla.4s	v23, v9, v8
	fmla.4s	v24, v9, v8
	fmla.4s	v25, v9, v8
	fmla.4s	v26, v9, v8
	fmla.4s	v27, v9, v8
	fmla.4s	v28, v9, v8
	fmla.4s	v29, v9, v8
	fmla.4s	v30, v9, v8
	fmla.4s	v31, v9, v8
	subs	x0, x0, #1
	b.ne	LBB17_2
; %bb.3:
	ldp	d9, d8, [sp], #16               ; 16-byte Folded Reload
	b	LBB17_5
LBB17_4:
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	movi.4s	v16, #65, lsl #24
	fmov.4s	v17, #9.00000000
	fmov.4s	v18, #10.00000000
	fmov.4s	v19, #11.00000000
	fmov.4s	v20, #12.00000000
	fmov.4s	v21, #13.00000000
	fmov.4s	v22, #14.00000000
	fmov.4s	v23, #15.00000000
	fmov.4s	v24, #16.00000000
	fmov.4s	v25, #17.00000000
	fmov.4s	v26, #18.00000000
	fmov.4s	v27, #19.00000000
	fmov.4s	v28, #20.00000000
	fmov.4s	v29, #21.00000000
	fmov.4s	v30, #22.00000000
	fmov.4s	v31, #23.00000000
LBB17_5:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	fadd.4s	v0, v0, v16
	fadd.4s	v0, v0, v17
	fadd.4s	v0, v0, v18
	fadd.4s	v0, v0, v19
	fadd.4s	v0, v0, v20
	fadd.4s	v0, v0, v21
	fadd.4s	v0, v0, v22
	fadd.4s	v0, v0, v23
	fadd.4s	v0, v0, v24
	fadd.4s	v0, v0, v25
	fadd.4s	v0, v0, v26
	fadd.4s	v0, v0, v27
	fadd.4s	v0, v0, v28
	fadd.4s	v0, v0, v29
	fadd.4s	v0, v0, v30
	fadd.4s	v0, v0, v31
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi28EEfl          ; -- Begin function _Z9fma_chainILi28EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi28EEfl
	.p2align	2
__Z9fma_chainILi28EEfl:                 ; @_Z9fma_chainILi28EEfl
	.cfi_startproc
; %bb.0:
	stp	d13, d12, [sp, #-48]!           ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	.cfi_offset b8, -8
	.cfi_offset b9, -16
	.cfi_offset b10, -24
	.cfi_offset b11, -32
	.cfi_offset b12, -40
	.cfi_offset b13, -48
	movi.2d	v0, #0000000000000000
	fmov.4s	v1, #1.00000000
	movi.4s	v2, #64, lsl #24
	fmov.4s	v3, #3.00000000
	fmov.4s	v4, #4.00000000
	fmov.4s	v5, #5.00000000
	fmov.4s	v6, #6.00000000
	fmov.4s	v7, #7.00000000
	movi.4s	v16, #65, lsl #24
	fmov.4s	v17, #9.00000000
	fmov.4s	v18, #10.00000000
	fmov.4s	v19, #11.00000000
	fmov.4s	v20, #12.00000000
	fmov.4s	v21, #13.00000000
	fmov.4s	v22, #14.00000000
	fmov.4s	v23, #15.00000000
	fmov.4s	v24, #16.00000000
	fmov.4s	v25, #17.00000000
	fmov.4s	v26, #18.00000000
	fmov.4s	v27, #19.00000000
	fmov.4s	v28, #20.00000000
	fmov.4s	v29, #21.00000000
	fmov.4s	v30, #22.00000000
	fmov.4s	v31, #23.00000000
	fmov.4s	v8, #24.00000000
	fmov.4s	v9, #25.00000000
	fmov.4s	v10, #26.00000000
	cmp	x0, #1
	b.lt	LBB18_3
; %bb.1:
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v11, #27.00000000
LBB18_2:                                ; =>This Inner Loop Header: Depth=1
	dup.4s	v12, w8
	dup.4s	v13, w9
	fmla.4s	v0, v13, v12
	fmla.4s	v1, v13, v12
	fmla.4s	v2, v13, v12
	fmla.4s	v3, v13, v12
	fmla.4s	v4, v13, v12
	fmla.4s	v5, v13, v12
	fmla.4s	v6, v13, v12
	fmla.4s	v7, v13, v12
	fmla.4s	v16, v13, v12
	fmla.4s	v17, v13, v12
	fmla.4s	v18, v13, v12
	fmla.4s	v19, v13, v12
	fmla.4s	v20, v13, v12
	fmla.4s	v21, v13, v12
	fmla.4s	v22, v13, v12
	fmla.4s	v23, v13, v12
	fmla.4s	v24, v13, v12
	fmla.4s	v25, v13, v12
	fmla.4s	v26, v13, v12
	fmla.4s	v27, v13, v12
	fmla.4s	v28, v13, v12
	fmla.4s	v29, v13, v12
	fmla.4s	v30, v13, v12
	fmla.4s	v31, v13, v12
	fmla.4s	v8, v13, v12
	fmla.4s	v9, v13, v12
	fmla.4s	v10, v13, v12
	fmla.4s	v11, v13, v12
	subs	x0, x0, #1
	b.ne	LBB18_2
	b	LBB18_4
LBB18_3:
	fmov.4s	v11, #27.00000000
LBB18_4:
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	fadd.4s	v0, v0, v16
	fadd.4s	v0, v0, v17
	fadd.4s	v0, v0, v18
	fadd.4s	v0, v0, v19
	fadd.4s	v0, v0, v20
	fadd.4s	v0, v0, v21
	fadd.4s	v0, v0, v22
	fadd.4s	v0, v0, v23
	fadd.4s	v0, v0, v24
	fadd.4s	v0, v0, v25
	fadd.4s	v0, v0, v26
	fadd.4s	v0, v0, v27
	fadd.4s	v0, v0, v28
	fadd.4s	v0, v0, v29
	fadd.4s	v0, v0, v30
	fadd.4s	v0, v0, v31
	fadd.4s	v0, v0, v8
	fadd.4s	v0, v0, v9
	fadd.4s	v0, v0, v10
	fadd.4s	v0, v0, v11
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi32EEfl          ; -- Begin function _Z9fma_chainILi32EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi32EEfl
	.p2align	2
__Z9fma_chainILi32EEfl:                 ; @_Z9fma_chainILi32EEfl
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	stp	d15, d14, [sp, #80]             ; 16-byte Folded Spill
	stp	d13, d12, [sp, #96]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #112]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	.cfi_def_cfa_offset 144
	.cfi_offset b8, -8
	.cfi_offset b9, -16
	.cfi_offset b10, -24
	.cfi_offset b11, -32
	.cfi_offset b12, -40
	.cfi_offset b13, -48
	.cfi_offset b14, -56
	.cfi_offset b15, -64
	movi.2d	v0, #0000000000000000
	cmp	x0, #1
	b.lt	LBB19_3
; %bb.1:
	str	q0, [sp, #48]                   ; 16-byte Folded Spill
	fmov.4s	v0, #1.00000000
	str	q0, [sp, #32]                   ; 16-byte Folded Spill
	movi.4s	v4, #64, lsl #24
	fmov.4s	v5, #3.00000000
	fmov.4s	v6, #4.00000000
	fmov.4s	v7, #5.00000000
	fmov.4s	v16, #6.00000000
	fmov.4s	v17, #7.00000000
	movi.4s	v18, #65, lsl #24
	fmov.4s	v19, #9.00000000
	fmov.4s	v20, #10.00000000
	fmov.4s	v21, #11.00000000
	fmov.4s	v22, #12.00000000
	fmov.4s	v23, #13.00000000
	fmov.4s	v24, #14.00000000
	fmov.4s	v25, #15.00000000
	fmov.4s	v26, #16.00000000
	fmov.4s	v27, #17.00000000
	fmov.4s	v28, #18.00000000
	fmov.4s	v30, #19.00000000
	fmov.4s	v31, #20.00000000
	fmov.4s	v8, #21.00000000
	fmov.4s	v9, #22.00000000
	fmov.4s	v10, #23.00000000
	fmov.4s	v11, #24.00000000
	fmov.4s	v12, #25.00000000
	fmov.4s	v13, #26.00000000
	fmov.4s	v14, #27.00000000
	fmov.4s	v15, #28.00000000
	fmov.4s	v3, #29.00000000
	fmov.4s	v2, #30.00000000
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v1, #31.00000000
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
	str	q1, [sp, #64]                   ; 16-byte Folded Spill
	stp	q3, q2, [sp]                    ; 32-byte Folded Spill
	dup.4s	v0, w8
	dup.4s	v1, w9
	ldp	q3, q2, [sp, #32]               ; 32-byte Folded Reload
	fmla.4s	v2, v1, v0
	str	q2, [sp, #48]                   ; 16-byte Folded Spill
	ldp	q2, q29, [sp]                   ; 32-byte Folded Reload
	fmla.4s	v3, v1, v0
	str	q3, [sp, #32]                   ; 16-byte Folded Spill
	fmla.4s	v4, v1, v0
	fmla.4s	v5, v1, v0
	fmla.4s	v6, v1, v0
	fmla.4s	v7, v1, v0
	fmla.4s	v16, v1, v0
	fmla.4s	v17, v1, v0
	fmla.4s	v18, v1, v0
	fmla.4s	v19, v1, v0
	fmla.4s	v20, v1, v0
	fmla.4s	v21, v1, v0
	fmla.4s	v22, v1, v0
	fmla.4s	v23, v1, v0
	fmla.4s	v24, v1, v0
	fmla.4s	v25, v1, v0
	fmla.4s	v26, v1, v0
	fmla.4s	v27, v1, v0
	fmla.4s	v28, v1, v0
	fmla.4s	v30, v1, v0
	fmla.4s	v31, v1, v0
	fmla.4s	v8, v1, v0
	fmla.4s	v9, v1, v0
	fmla.4s	v10, v1, v0
	fmla.4s	v11, v1, v0
	fmla.4s	v12, v1, v0
	fmla.4s	v13, v1, v0
	fmla.4s	v14, v1, v0
	fmla.4s	v15, v1, v0
	fmla.4s	v2, v1, v0
	mov.16b	v3, v2
	fmla.4s	v29, v1, v0
	mov.16b	v2, v29
	ldr	q29, [sp, #64]                  ; 16-byte Folded Reload
	fmla.4s	v29, v1, v0
	str	q29, [sp, #64]                  ; 16-byte Folded Spill
	ldr	q1, [sp, #64]                   ; 16-byte Folded Reload
	subs	x0, x0, #1
	b.ne	LBB19_2
	b	LBB19_4
LBB19_3:
	str	q0, [sp, #48]                   ; 16-byte Folded Spill
	fmov.4s	v0, #1.00000000
	str	q0, [sp, #32]                   ; 16-byte Folded Spill
	movi.4s	v4, #64, lsl #24
	fmov.4s	v5, #3.00000000
	fmov.4s	v6, #4.00000000
	fmov.4s	v7, #5.00000000
	fmov.4s	v16, #6.00000000
	fmov.4s	v17, #7.00000000
	movi.4s	v18, #65, lsl #24
	fmov.4s	v19, #9.00000000
	fmov.4s	v20, #10.00000000
	fmov.4s	v21, #11.00000000
	fmov.4s	v22, #12.00000000
	fmov.4s	v23, #13.00000000
	fmov.4s	v24, #14.00000000
	fmov.4s	v25, #15.00000000
	fmov.4s	v26, #16.00000000
	fmov.4s	v27, #17.00000000
	fmov.4s	v28, #18.00000000
	fmov.4s	v30, #19.00000000
	fmov.4s	v31, #20.00000000
	fmov.4s	v8, #21.00000000
	fmov.4s	v9, #22.00000000
	fmov.4s	v10, #23.00000000
	fmov.4s	v11, #24.00000000
	fmov.4s	v12, #25.00000000
	fmov.4s	v13, #26.00000000
	fmov.4s	v14, #27.00000000
	fmov.4s	v15, #28.00000000
	fmov.4s	v3, #29.00000000
	fmov.4s	v2, #30.00000000
	fmov.4s	v1, #31.00000000
LBB19_4:
	ldp	q29, q0, [sp, #32]              ; 32-byte Folded Reload
	fadd.4s	v0, v0, v0
	fadd.4s	v0, v0, v29
	fadd.4s	v0, v0, v4
	fadd.4s	v0, v0, v5
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v7
	fadd.4s	v0, v0, v16
	fadd.4s	v0, v0, v17
	fadd.4s	v0, v0, v18
	fadd.4s	v0, v0, v19
	fadd.4s	v0, v0, v20
	fadd.4s	v0, v0, v21
	fadd.4s	v0, v0, v22
	fadd.4s	v0, v0, v23
	fadd.4s	v0, v0, v24
	fadd.4s	v0, v0, v25
	fadd.4s	v0, v0, v26
	fadd.4s	v0, v0, v27
	fadd.4s	v0, v0, v28
	fadd.4s	v0, v0, v30
	fadd.4s	v0, v0, v31
	fadd.4s	v0, v0, v8
	fadd.4s	v0, v0, v9
	fadd.4s	v0, v0, v10
	fadd.4s	v0, v0, v11
	fadd.4s	v0, v0, v12
	fadd.4s	v0, v0, v13
	fadd.4s	v0, v0, v14
	fadd.4s	v0, v0, v15
	fadd.4s	v0, v0, v3
	fadd.4s	v0, v0, v2
	fadd.4s	v0, v0, v1
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #96]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z9fma_chainILi36EEfl          ; -- Begin function _Z9fma_chainILi36EEfl
	.weak_def_can_be_hidden	__Z9fma_chainILi36EEfl
	.p2align	2
__Z9fma_chainILi36EEfl:                 ; @_Z9fma_chainILi36EEfl
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #112]            ; 16-byte Folded Spill
	stp	d13, d12, [sp, #128]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #144]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
	.cfi_def_cfa_offset 176
	.cfi_offset b8, -8
	.cfi_offset b9, -16
	.cfi_offset b10, -24
	.cfi_offset b11, -32
	.cfi_offset b12, -40
	.cfi_offset b13, -48
	.cfi_offset b14, -56
	.cfi_offset b15, -64
	mov	w10, #1107558400                ; =0x42040000
	mov	w9, #1107820544                 ; =0x42080000
	mov	w8, #1108082688                 ; =0x420c0000
	dup.4s	v0, w10
	cmp	x0, #1
	b.lt	LBB20_3
; %bb.1:
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	dup.4s	v6, w9
	movi.2d	v7, #0000000000000000
	dup.4s	v16, w8
	fmov.4s	v17, #1.00000000
	movi.4s	v18, #64, lsl #24
	fmov.4s	v19, #3.00000000
	fmov.4s	v20, #4.00000000
	fmov.4s	v21, #5.00000000
	fmov.4s	v22, #6.00000000
	fmov.4s	v23, #7.00000000
	movi.4s	v24, #65, lsl #24
	fmov.4s	v25, #9.00000000
	fmov.4s	v26, #10.00000000
	fmov.4s	v27, #11.00000000
	fmov.4s	v28, #12.00000000
	fmov.4s	v29, #13.00000000
	fmov.4s	v30, #14.00000000
	fmov.4s	v31, #15.00000000
	fmov.4s	v8, #16.00000000
	fmov.4s	v9, #17.00000000
	fmov.4s	v10, #18.00000000
	fmov.4s	v11, #19.00000000
	fmov.4s	v12, #20.00000000
	fmov.4s	v13, #21.00000000
	fmov.4s	v14, #22.00000000
	fmov.4s	v15, #23.00000000
	fmov.4s	v0, #24.00000000
	fmov.4s	v1, #25.00000000
	fmov.4s	v2, #26.00000000
	fmov.4s	v3, #27.00000000
	fmov.4s	v5, #28.00000000
	mov	w8, #839                        ; =0x347
	movk	w8, #16256, lsl #16
	mov	w9, #63858                      ; =0xf972
	movk	w9, #16255, lsl #16
	fmov.4s	v4, #29.00000000
	stp	q4, q5, [sp, #64]               ; 32-byte Folded Spill
	fmov.4s	v5, #30.00000000
	fmov.4s	v4, #31.00000000
	stp	q4, q5, [sp, #32]               ; 32-byte Folded Spill
	movi.4s	v4, #66, lsl #24
	str	q4, [sp, #16]                   ; 16-byte Folded Spill
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
	dup.4s	v4, w8
	dup.4s	v5, w9
	fmla.4s	v7, v5, v4
	fmla.4s	v17, v5, v4
	fmla.4s	v18, v5, v4
	fmla.4s	v19, v5, v4
	fmla.4s	v20, v5, v4
	fmla.4s	v21, v5, v4
	fmla.4s	v22, v5, v4
	fmla.4s	v23, v5, v4
	fmla.4s	v24, v5, v4
	fmla.4s	v25, v5, v4
	fmla.4s	v26, v5, v4
	fmla.4s	v27, v5, v4
	fmla.4s	v28, v5, v4
	fmla.4s	v29, v5, v4
	fmla.4s	v30, v5, v4
	fmla.4s	v31, v5, v4
	fmla.4s	v8, v5, v4
	fmla.4s	v9, v5, v4
	fmla.4s	v10, v5, v4
	fmla.4s	v11, v5, v4
	fmla.4s	v12, v5, v4
	fmla.4s	v13, v5, v4
	fmla.4s	v14, v5, v4
	fmla.4s	v15, v5, v4
	fmla.4s	v0, v5, v4
	fmla.4s	v1, v5, v4
	fmla.4s	v2, v5, v4
	fmla.4s	v3, v5, v4
	str	q3, [sp]                        ; 16-byte Folded Spill
	ldr	q3, [sp, #80]                   ; 16-byte Folded Reload
	fmla.4s	v3, v5, v4
	str	q3, [sp, #80]                   ; 16-byte Folded Spill
	ldr	q3, [sp, #64]                   ; 16-byte Folded Reload
	fmla.4s	v3, v5, v4
	str	q3, [sp, #64]                   ; 16-byte Folded Spill
	ldr	q3, [sp, #48]                   ; 16-byte Folded Reload
	fmla.4s	v3, v5, v4
	str	q3, [sp, #48]                   ; 16-byte Folded Spill
	ldr	q3, [sp, #32]                   ; 16-byte Folded Reload
	fmla.4s	v3, v5, v4
	str	q3, [sp, #32]                   ; 16-byte Folded Spill
	ldr	q3, [sp, #16]                   ; 16-byte Folded Reload
	fmla.4s	v3, v5, v4
	str	q3, [sp, #16]                   ; 16-byte Folded Spill
	mov.16b	v3, v2
	mov.16b	v2, v1
	mov.16b	v1, v0
	mov.16b	v0, v15
	mov.16b	v15, v14
	mov.16b	v14, v13
	mov.16b	v13, v12
	mov.16b	v12, v11
	mov.16b	v11, v10
	mov.16b	v10, v9
	mov.16b	v9, v8
	mov.16b	v8, v31
	mov.16b	v31, v30
	mov.16b	v30, v29
	mov.16b	v29, v28
	mov.16b	v28, v27
	mov.16b	v27, v26
	mov.16b	v26, v25
	mov.16b	v25, v24
	mov.16b	v24, v23
	mov.16b	v23, v22
	mov.16b	v22, v21
	mov.16b	v21, v20
	mov.16b	v20, v19
	mov.16b	v19, v18
	mov.16b	v18, v17
	mov.16b	v17, v7
	mov.16b	v7, v6
	ldr	q6, [sp, #96]                   ; 16-byte Folded Reload
	fmla.4s	v6, v5, v4
	str	q6, [sp, #96]                   ; 16-byte Folded Spill
	mov.16b	v6, v7
	mov.16b	v7, v17
	mov.16b	v17, v18
	mov.16b	v18, v19
	mov.16b	v19, v20
	mov.16b	v20, v21
	mov.16b	v21, v22
	mov.16b	v22, v23
	mov.16b	v23, v24
	mov.16b	v24, v25
	mov.16b	v25, v26
	mov.16b	v26, v27
	mov.16b	v27, v28
	mov.16b	v28, v29
	mov.16b	v29, v30
	mov.16b	v30, v31
	mov.16b	v31, v8
	mov.16b	v8, v9
	mov.16b	v9, v10
	mov.16b	v10, v11
	mov.16b	v11, v12
	mov.16b	v12, v13
	mov.16b	v13, v14
	mov.16b	v14, v15
	mov.16b	v15, v0
	mov.16b	v0, v1
	mov.16b	v1, v2
	mov.16b	v2, v3
	ldr	q3, [sp]                        ; 16-byte Folded Reload
	fmla.4s	v6, v5, v4
	fmla.4s	v16, v5, v4
	subs	x0, x0, #1
	b.ne	LBB20_2
	b	LBB20_4
LBB20_3:
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	dup.4s	v6, w9
	movi.2d	v7, #0000000000000000
	dup.4s	v16, w8
	fmov.4s	v17, #1.00000000
	movi.4s	v18, #64, lsl #24
	fmov.4s	v19, #3.00000000
	fmov.4s	v20, #4.00000000
	fmov.4s	v21, #5.00000000
	fmov.4s	v22, #6.00000000
	fmov.4s	v23, #7.00000000
	movi.4s	v24, #65, lsl #24
	fmov.4s	v25, #9.00000000
	fmov.4s	v26, #10.00000000
	fmov.4s	v27, #11.00000000
	fmov.4s	v28, #12.00000000
	fmov.4s	v29, #13.00000000
	fmov.4s	v30, #14.00000000
	fmov.4s	v31, #15.00000000
	fmov.4s	v8, #16.00000000
	fmov.4s	v9, #17.00000000
	fmov.4s	v10, #18.00000000
	fmov.4s	v11, #19.00000000
	fmov.4s	v12, #20.00000000
	fmov.4s	v13, #21.00000000
	fmov.4s	v14, #22.00000000
	fmov.4s	v15, #23.00000000
	fmov.4s	v0, #24.00000000
	fmov.4s	v1, #25.00000000
	fmov.4s	v2, #26.00000000
	fmov.4s	v3, #27.00000000
	fmov.4s	v5, #28.00000000
	fmov.4s	v4, #29.00000000
	stp	q4, q5, [sp, #64]               ; 32-byte Folded Spill
	fmov.4s	v5, #30.00000000
	fmov.4s	v4, #31.00000000
	stp	q4, q5, [sp, #32]               ; 32-byte Folded Spill
	movi.4s	v4, #66, lsl #24
	str	q4, [sp, #16]                   ; 16-byte Folded Spill
LBB20_4:
	fadd.4s	v4, v7, v7
	fadd.4s	v4, v4, v17
	fadd.4s	v4, v4, v18
	fadd.4s	v4, v4, v19
	fadd.4s	v4, v4, v20
	fadd.4s	v4, v4, v21
	fadd.4s	v4, v4, v22
	fadd.4s	v4, v4, v23
	fadd.4s	v4, v4, v24
	fadd.4s	v4, v4, v25
	fadd.4s	v4, v4, v26
	fadd.4s	v4, v4, v27
	fadd.4s	v4, v4, v28
	fadd.4s	v4, v4, v29
	fadd.4s	v4, v4, v30
	fadd.4s	v4, v4, v31
	fadd.4s	v4, v4, v8
	fadd.4s	v4, v4, v9
	fadd.4s	v4, v4, v10
	fadd.4s	v4, v4, v11
	fadd.4s	v4, v4, v12
	fadd.4s	v4, v4, v13
	fadd.4s	v4, v4, v14
	fadd.4s	v4, v4, v15
	fadd.4s	v4, v4, v0
	fadd.4s	v4, v4, v1
	fadd.4s	v4, v4, v2
	fadd.4s	v4, v4, v3
	ldr	q0, [sp, #80]                   ; 16-byte Folded Reload
	fadd.4s	v4, v4, v0
	ldp	q1, q0, [sp, #48]               ; 32-byte Folded Reload
	fadd.4s	v0, v4, v0
	fadd.4s	v0, v0, v1
	ldr	q1, [sp, #32]                   ; 16-byte Folded Reload
	fadd.4s	v0, v0, v1
	ldr	q1, [sp, #16]                   ; 16-byte Folded Reload
	fadd.4s	v0, v0, v1
	ldr	q1, [sp, #96]                   ; 16-byte Folded Reload
	fadd.4s	v0, v0, v1
	fadd.4s	v0, v0, v6
	fadd.4s	v0, v0, v16
	faddp.4s	v0, v0, v0
	faddp.2s	s0, v0
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #144]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #128]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #176
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"results/day4.csv"

l_.str.1:                               ; @.str.1
	.asciz	"w"

l_.str.2:                               ; @.str.2
	.asciz	"accumulators,glops_median,glflops_best\n"

l_.str.3:                               ; @.str.3
	.asciz	"%6s %14s %14s\n"

l_.str.4:                               ; @.str.4
	.asciz	"NACC"

l_.str.5:                               ; @.str.5
	.asciz	"GFLOPS(median)"

l_.str.6:                               ; @.str.6
	.asciz	"GFLOPS(best)"

l_.str.7:                               ; @.str.7
	.asciz	"\nEstimated clock from the 1-accumulator chain: %.2f GHz (assumes 4-cycle FMA latency)\n"

l_.str.8:                               ; @.str.8
	.asciz	"(checksum %g, ignore: it only keeps the compiler honest)\n"

l_.str.9:                               ; @.str.9
	.asciz	"%6d %14.2f %14.2f\n"

l_.str.10:                              ; @.str.10
	.asciz	"%d,%.2f,%.2f\n"

.subsections_via_symbols
