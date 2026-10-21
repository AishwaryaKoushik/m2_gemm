	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 5
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function main
lCPI0_0:
	.long	1                               ; 0x1
	.long	7                               ; 0x7
	.long	64                              ; 0x40
	.long	256                             ; 0x100
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI0_1:
	.long	64                              ; 0x40
	.long	256                             ; 0x100
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	2
_main:                                  ; @main
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #2832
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	mov	x10, #0                         ; =0x0
	mov	w23, #-272236544                ; =0xefc60000
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	mov	w26, #22144                     ; =0x5680
	movk	w26, #40236, lsl #16
	mov	w21, #45279                     ; =0xb0df
	movk	w21, #39176, lsl #16
	stur	x8, [x29, #-144]
	mov	w27, #1                         ; =0x1
Lloh3:
	adrp	x9, l___const.main.kernels@PAGE
Lloh4:
	add	x9, x9, l___const.main.kernels@PAGEOFF
Lloh5:
	adrp	x8, lCPI0_0@PAGE
Lloh6:
	ldr	q0, [x8, lCPI0_0@PAGEOFF]
	str	q0, [sp, #32]                   ; 16-byte Folded Spill
	mov	x8, #127                        ; =0x7f
	stp	x9, x8, [sp, #80]               ; 16-byte Folded Spill
	add	x24, sp, #256
	mov	x19, #3361                      ; =0xd21
	movk	x19, #8402, lsl #16
	movk	x19, #53773, lsl #32
	movk	x19, #3360, lsl #48
	fmov	s8, #-1.00000000
	fmov	s9, #2.00000000
	b	LBB0_2
LBB0_1:                                 ;   in Loop: Header=BB0_2 Depth=1
	ldr	x10, [sp, #48]                  ; 8-byte Folded Reload
	add	x10, x10, #1
Lloh7:
	adrp	x9, l___const.main.kernels@PAGE
Lloh8:
	add	x9, x9, l___const.main.kernels@PAGEOFF
	mov	w8, #24                         ; =0x18
	madd	x8, x10, x8, x9
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
	cmp	x10, #3
	b.eq	LBB0_64
LBB0_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_4 Depth 2
                                        ;       Child Loop BB0_9 Depth 3
                                        ;       Child Loop BB0_12 Depth 3
                                        ;       Child Loop BB0_14 Depth 3
                                        ;       Child Loop BB0_17 Depth 3
                                        ;       Child Loop BB0_19 Depth 3
                                        ;       Child Loop BB0_22 Depth 3
                                        ;       Child Loop BB0_53 Depth 3
                                        ;       Child Loop BB0_32 Depth 3
                                        ;         Child Loop BB0_36 Depth 4
                                        ;         Child Loop BB0_39 Depth 4
                                        ;       Child Loop BB0_44 Depth 3
                                        ;         Child Loop BB0_45 Depth 4
                                        ;           Child Loop BB0_46 Depth 5
                                        ;       Child Loop BB0_57 Depth 3
	mov	x28, #0                         ; =0x0
	str	x10, [sp, #48]                  ; 8-byte Folded Spill
	mov	w8, #24                         ; =0x18
	madd	x8, x10, x8, x9
	ldpsw	x10, x11, [x8, #16]
	cmp	x10, #0
	lsl	x12, x10, #2
	ldr	x9, [sp, #88]                   ; 8-byte Folded Reload
	str	x12, [sp, #208]                 ; 8-byte Folded Spill
	madd	x9, x12, x11, x9
	and	x22, x9, #0xffffffffffffff80
	smull	x9, w11, w10
	str	x9, [sp, #128]                  ; 8-byte Folded Spill
	ccmp	x11, #0, #4, gt
	cset	w9, gt
	str	w9, [sp, #76]                   ; 4-byte Folded Spill
	and	x9, x11, #0xffffffff
	str	x11, [sp, #224]                 ; 8-byte Folded Spill
	lsl	x20, x11, #2
	ldr	q0, [sp, #32]                   ; 16-byte Folded Reload
	stur	q0, [x29, #-176]
	str	x9, [sp, #160]                  ; 8-byte Folded Spill
	lsl	x9, x9, #2
	str	x9, [sp, #192]                  ; 8-byte Folded Spill
	and	x9, x10, #0xffffffff
	str	x9, [sp, #152]                  ; 8-byte Folded Spill
	add	x8, x8, #8
	stp	x22, x8, [sp, #56]              ; 16-byte Folded Spill
	str	x10, [sp, #176]                 ; 8-byte Folded Spill
	and	x8, x10, #0xfffffffc
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
	b	LBB0_4
LBB0_3:                                 ;   in Loop: Header=BB0_4 Depth=2
	mov	x8, #17197                      ; =0x432d
	movk	x8, #60188, lsl #16
	movk	x8, #14050, lsl #32
	movk	x8, #16154, lsl #48
	fmov	d0, x8
	fcmp	d10, d0
	cset	w19, mi
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_free
	mov	x0, x22
	bl	_free
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_free
	mov	x0, x25
	bl	_free
	and	w27, w27, w19
	add	x28, x28, #1
	cmp	x28, #4
	mov	x19, #3361                      ; =0xd21
	movk	x19, #8402, lsl #16
	movk	x19, #53773, lsl #32
	movk	x19, #3360, lsl #48
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
	b.eq	LBB0_1
LBB0_4:                                 ;   Parent Loop BB0_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_9 Depth 3
                                        ;       Child Loop BB0_12 Depth 3
                                        ;       Child Loop BB0_14 Depth 3
                                        ;       Child Loop BB0_17 Depth 3
                                        ;       Child Loop BB0_19 Depth 3
                                        ;       Child Loop BB0_22 Depth 3
                                        ;       Child Loop BB0_53 Depth 3
                                        ;       Child Loop BB0_32 Depth 3
                                        ;         Child Loop BB0_36 Depth 4
                                        ;         Child Loop BB0_39 Depth 4
                                        ;       Child Loop BB0_44 Depth 3
                                        ;         Child Loop BB0_45 Depth 4
                                        ;           Child Loop BB0_46 Depth 5
                                        ;       Child Loop BB0_57 Depth 3
	sub	x8, x29, #176
	ldrsw	x25, [x8, x28, lsl #2]
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x9, [sp, #208]                  ; 8-byte Folded Reload
	madd	x8, x9, x25, x8
	and	x1, x8, #0xffffffffffffff80
	mov	w0, #128                        ; =0x80
	bl	_aligned_alloc
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	cbz	x0, LBB0_167
; %bb.5:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x25, [sp, #184]                 ; 8-byte Folded Spill
	smull	x8, w25, w8
	lsl	x8, x8, #2
	add	x8, x8, #127
	and	x1, x8, #0xffffffffffffff80
	mov	w0, #128                        ; =0x80
	bl	_aligned_alloc
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cbz	x0, LBB0_168
; %bb.6:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	w0, #128                        ; =0x80
	mov	x1, x22
	bl	_aligned_alloc
	cbz	x0, LBB0_165
; %bb.7:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	x1, x22
	mov	x22, x0
	mov	w0, #128                        ; =0x80
	bl	_aligned_alloc
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	ldr	x25, [sp, #120]                 ; 8-byte Folded Reload
	cbz	x0, LBB0_166
; %bb.8:                                ;   in Loop: Header=BB0_4 Depth=2
	str	x28, [sp, #104]                 ; 8-byte Folded Spill
	ldr	x11, [sp, #184]                 ; 8-byte Folded Reload
	and	x28, x11, #0xffffffff
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #256]
	mov	w9, #1                          ; =0x1
	mov	w10, #35173                     ; =0x8965
	movk	w10, #27655, lsl #16
LBB0_9:                                 ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	eor	w8, w8, w8, lsr #30
	madd	w8, w8, w10, w9
	str	w8, [x24, x9, lsl #2]
	add	x9, x9, #1
	cmp	x9, #624
	b.ne	LBB0_9
; %bb.10:                               ;   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	smull	x8, w8, w11
	mov	w0, #624                        ; =0x270
	mov	w1, #796917760                  ; =0x2f800000
	cbz	x8, LBB0_13
; %bb.11:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x11, #0                         ; =0x0
	mov	x9, x25
	mov	x10, x8
LBB0_12:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x12, x11, #1
	lsl	x13, x11, #2
	cmp	x12, #624
	add	x12, x11, #397
	csinc	x11, xzr, x11, eq
	ldr	w14, [x24, x13]
	ldr	w15, [x24, x11, lsl #2]
	and	w14, w14, #0x80000000
	and	w16, w15, #0x7ffffffe
	lsr	x17, x12, #4
	umulh	x17, x17, x19
	lsr	x17, x17, #1
	orr	w14, w16, w14
	msub	x12, x17, x0, x12
	ldr	w12, [x24, x12, lsl #2]
	eor	w12, w12, w14, lsr #1
	sbfx	w14, w15, #0, #1
	and	w14, w14, w21
	eor	w12, w12, w14
	eor	w14, w12, w12, lsr #11
	and	w15, w26, w14, lsl #7
	eor	w14, w15, w14
	and	w15, w23, w14, lsl #15
	eor	w14, w15, w14
	eor	w14, w14, w14, lsr #18
	ucvtf	s0, w14
	fmov	s1, w1
	str	w12, [x24, x13]
	fmul	s0, s0, s1
	fmadd	s0, s0, s9, s8
	str	s0, [x9], #4
	subs	x10, x10, #1
	b.ne	LBB0_12
LBB0_13:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #256]
	mov	w10, #1                         ; =0x1
	mov	w11, #35173                     ; =0x8965
	movk	w11, #27655, lsl #16
LBB0_14:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	eor	w9, w9, w9, lsr #30
	madd	w9, w9, w11, w10
	str	w9, [x24, x10, lsl #2]
	add	x10, x10, #1
	cmp	x10, #624
	b.ne	LBB0_14
; %bb.15:                               ;   in Loop: Header=BB0_4 Depth=2
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	ldr	x10, [sp, #184]                 ; 8-byte Folded Reload
	smull	x2, w9, w10
	cbz	x2, LBB0_18
; %bb.16:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x11, #0                         ; =0x0
	ldr	x9, [sp, #216]                  ; 8-byte Folded Reload
	mov	x10, x2
LBB0_17:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x12, x11, #1
	lsl	x13, x11, #2
	cmp	x12, #624
	add	x12, x11, #397
	csinc	x11, xzr, x11, eq
	ldr	w14, [x24, x13]
	ldr	w15, [x24, x11, lsl #2]
	and	w14, w14, #0x80000000
	and	w16, w15, #0x7ffffffe
	lsr	x17, x12, #4
	umulh	x17, x17, x19
	lsr	x17, x17, #1
	orr	w14, w16, w14
	msub	x12, x17, x0, x12
	ldr	w12, [x24, x12, lsl #2]
	eor	w12, w12, w14, lsr #1
	sbfx	w14, w15, #0, #1
	and	w14, w14, w21
	eor	w12, w12, w14
	eor	w14, w12, w12, lsr #11
	and	w15, w26, w14, lsl #7
	eor	w14, w15, w14
	and	w15, w23, w14, lsl #15
	eor	w14, w15, w14
	eor	w14, w14, w14, lsr #18
	ucvtf	s0, w14
	fmov	s1, w1
	str	w12, [x24, x13]
	fmul	s0, s0, s1
	fmadd	s0, s0, s9, s8
	str	s0, [x9], #4
	subs	x10, x10, #1
	b.ne	LBB0_17
LBB0_18:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	w9, #3                          ; =0x3
	str	w9, [sp, #256]
	mov	w10, #1                         ; =0x1
	mov	w11, #35173                     ; =0x8965
	movk	w11, #27655, lsl #16
LBB0_19:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	eor	w9, w9, w9, lsr #30
	madd	w9, w9, w11, w10
	str	w9, [x24, x10, lsl #2]
	add	x10, x10, #1
	cmp	x10, #624
	b.ne	LBB0_19
; %bb.20:                               ;   in Loop: Header=BB0_4 Depth=2
	ldr	x9, [sp, #128]                  ; 8-byte Folded Reload
	cbz	x9, LBB0_23
; %bb.21:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x11, #0                         ; =0x0
	mov	x9, x22
	ldr	x10, [sp, #128]                 ; 8-byte Folded Reload
LBB0_22:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x12, x11, #1
	lsl	x13, x11, #2
	cmp	x12, #624
	add	x12, x11, #397
	csinc	x11, xzr, x11, eq
	ldr	w14, [x24, x13]
	ldr	w15, [x24, x11, lsl #2]
	and	w14, w14, #0x80000000
	and	w16, w15, #0x7ffffffe
	lsr	x17, x12, #4
	umulh	x17, x17, x19
	lsr	x17, x17, #1
	orr	w14, w16, w14
	msub	x12, x17, x0, x12
	ldr	w12, [x24, x12, lsl #2]
	eor	w12, w12, w14, lsr #1
	sbfx	w14, w15, #0, #1
	and	w14, w14, w21
	eor	w12, w12, w14
	eor	w14, w12, w12, lsr #11
	and	w15, w26, w14, lsl #7
	eor	w14, w15, w14
	and	w15, w23, w14, lsl #15
	eor	w14, w15, w14
	eor	w14, w14, w14, lsr #18
	ucvtf	s0, w14
	fmov	s1, w1
	str	w12, [x24, x13]
	fmul	s0, s0, s1
	fmadd	s0, s0, s9, s8
	str	s0, [x9], #4
	subs	x10, x10, #1
	b.ne	LBB0_22
LBB0_23:                                ;   in Loop: Header=BB0_4 Depth=2
	str	x27, [sp, #112]                 ; 8-byte Folded Spill
	stp	xzr, xzr, [sp, #256]
	str	xzr, [sp, #272]
	cbz	x8, LBB0_49
; %bb.24:                               ;   in Loop: Header=BB0_4 Depth=2
	lsr	x9, x8, #62
	ldr	x27, [sp, #200]                 ; 8-byte Folded Reload
	cbnz	x9, LBB0_169
; %bb.25:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x24, x2
	mov	x19, x22
	lsl	x22, x8, #2
Ltmp0:
	mov	x0, x22
	bl	__Znwm
Ltmp1:
; %bb.26:                               ;   in Loop: Header=BB0_4 Depth=2
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	mov	x1, x22
	bl	_bzero
	mov	x22, x19
	ldp	x11, x12, [sp, #176]            ; 16-byte Folded Reload
	ldp	x1, x0, [sp, #152]              ; 16-byte Folded Reload
	mov	x2, x24
	stp	xzr, xzr, [sp, #232]
	str	xzr, [sp, #248]
	str	x19, [sp, #96]                  ; 8-byte Folded Spill
	cbz	x24, LBB0_50
LBB0_27:                                ;   in Loop: Header=BB0_4 Depth=2
	lsr	x8, x2, #62
	cbnz	x8, LBB0_170
; %bb.28:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x21, x25
	lsl	x24, x2, #2
Ltmp6:
	mov	x0, x24
	mov	x25, x2
	bl	__Znwm
Ltmp7:
; %bb.29:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x19, x0
	add	x8, x0, x25, lsl #2
	str	x0, [sp, #232]
	str	x8, [sp, #248]
	mov	x1, x24
	bl	_bzero
	ldp	x11, x12, [sp, #176]            ; 16-byte Folded Reload
	ldp	x1, x0, [sp, #152]              ; 16-byte Folded Reload
	mov	x25, x21
	str	x19, [sp, #168]                 ; 8-byte Folded Spill
	cmp	w28, #1
	ldr	x27, [sp, #112]                 ; 8-byte Folded Reload
	b.lt	LBB0_51
LBB0_30:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	x22, #0                         ; =0x0
	mov	x23, #0                         ; =0x0
	add	x8, x12, x12, lsl #1
	lsl	x19, x8, #2
	lsl	x27, x12, #4
	lsl	x21, x12, #3
	mov	x26, x25
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	add	x25, x8, #8
	lsl	x24, x12, #2
	b	LBB0_32
LBB0_31:                                ;   in Loop: Header=BB0_32 Depth=3
	add	x23, x23, #1
	add	x26, x26, #4
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	add	x25, x25, x8
	add	x22, x22, x11
	cmp	x23, x28
	b.eq	LBB0_42
LBB0_32:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_36 Depth 4
                                        ;         Child Loop BB0_39 Depth 4
	cmp	w1, #1
	b.lt	LBB0_40
; %bb.33:                               ;   in Loop: Header=BB0_32 Depth=3
	cmp	w11, #4
	b.hs	LBB0_35
; %bb.34:                               ;   in Loop: Header=BB0_32 Depth=3
	mov	x10, #0                         ; =0x0
	b	LBB0_38
LBB0_35:                                ;   in Loop: Header=BB0_32 Depth=3
	mov	x8, x25
	ldr	x9, [sp, #136]                  ; 8-byte Folded Reload
	mov	x10, x26
LBB0_36:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ;       Parent Loop BB0_32 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	s0, [x10, x12, lsl #2]
	ldr	s1, [x10]
	ldr	s2, [x10, x21]
	ldr	s3, [x10, x19]
	stp	s1, s0, [x8, #-8]
	stp	s2, s3, [x8], #16
	add	x10, x10, x27
	subs	x9, x9, #4
	b.ne	LBB0_36
; %bb.37:                               ;   in Loop: Header=BB0_32 Depth=3
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	mov	x10, x8
	cmp	x8, x1
	b.eq	LBB0_40
LBB0_38:                                ;   in Loop: Header=BB0_32 Depth=3
	sub	x8, x1, x10
	add	x9, x10, x22
	ldr	x13, [sp, #144]                 ; 8-byte Folded Reload
	add	x9, x13, x9, lsl #2
	mul	x10, x24, x10
LBB0_39:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ;       Parent Loop BB0_32 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	s0, [x26, x10]
	str	s0, [x9], #4
	add	x10, x10, x24
	subs	x8, x8, #1
	b.ne	LBB0_39
LBB0_40:                                ;   in Loop: Header=BB0_32 Depth=3
	cmp	w0, #1
	b.lt	LBB0_31
; %bb.41:                               ;   in Loop: Header=BB0_32 Depth=3
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	mul	w8, w8, w23
	ldr	x9, [sp, #168]                  ; 8-byte Folded Reload
	add	x0, x9, w8, sxtw #2
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	madd	x1, x20, x23, x8
	ldr	x2, [sp, #192]                  ; 8-byte Folded Reload
	bl	_memcpy
	ldp	x11, x12, [sp, #176]            ; 16-byte Folded Reload
	ldp	x1, x0, [sp, #152]              ; 16-byte Folded Reload
	b	LBB0_31
LBB0_42:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	w23, #-272236544                ; =0xefc60000
	mov	w26, #22144                     ; =0x5680
	movk	w26, #40236, lsl #16
	ldp	x27, x25, [sp, #112]            ; 16-byte Folded Reload
	ldr	x22, [sp, #96]                  ; 8-byte Folded Reload
	ldr	w8, [sp, #76]                   ; 4-byte Folded Reload
	cbz	w8, LBB0_54
; %bb.43:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x25
LBB0_44:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_45 Depth 4
                                        ;           Child Loop BB0_46 Depth 5
	mov	x10, #0                         ; =0x0
	ldp	x12, x11, [sp, #216]            ; 16-byte Folded Reload
	mul	x11, x8, x11
	ldr	x17, [sp, #200]                 ; 8-byte Folded Reload
LBB0_45:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ;       Parent Loop BB0_44 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_46 Depth 5
	add	x13, x10, x11
	ldr	s0, [x22, x13, lsl #2]
	fcvt	d0, s0
	mov	x14, x9
	mov	x15, x12
	mov	x16, x28
LBB0_46:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ;       Parent Loop BB0_44 Depth=3
                                        ;         Parent Loop BB0_45 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	s1, [x14], #4
	fcvt	d1, s1
	ldr	s2, [x15]
	fcvt	d2, s2
	fmadd	d0, d1, d2, d0
	add	x15, x15, x20
	subs	x16, x16, #1
	b.ne	LBB0_46
; %bb.47:                               ;   in Loop: Header=BB0_45 Depth=4
	fcvt	s0, d0
	str	s0, [x17, x13, lsl #2]
	add	x10, x10, #1
	add	x12, x12, #4
	cmp	x10, x0
	b.ne	LBB0_45
; %bb.48:                               ;   in Loop: Header=BB0_44 Depth=3
	add	x8, x8, #1
	add	x9, x9, x24
	cmp	x8, x1
	b.ne	LBB0_44
	b	LBB0_54
LBB0_49:                                ;   in Loop: Header=BB0_4 Depth=2
	str	xzr, [sp, #144]                 ; 8-byte Folded Spill
	ldp	x11, x12, [sp, #176]            ; 16-byte Folded Reload
	ldr	x27, [sp, #200]                 ; 8-byte Folded Reload
	ldp	x1, x0, [sp, #152]              ; 16-byte Folded Reload
	stp	xzr, xzr, [sp, #232]
	str	xzr, [sp, #248]
	str	x22, [sp, #96]                  ; 8-byte Folded Spill
	cbnz	x2, LBB0_27
LBB0_50:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	x19, #0                         ; =0x0
	str	x19, [sp, #168]                 ; 8-byte Folded Spill
	cmp	w28, #1
	ldr	x27, [sp, #112]                 ; 8-byte Folded Reload
	b.ge	LBB0_30
LBB0_51:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x22, [sp, #96]                  ; 8-byte Folded Reload
	ldr	w8, [sp, #76]                   ; 4-byte Folded Reload
	cbz	w8, LBB0_54
; %bb.52:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x19, #0                         ; =0x0
	mov	x21, x1
LBB0_53:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldp	x2, x8, [sp, #192]              ; 16-byte Folded Reload
	add	x0, x8, x19
	add	x1, x22, x19
	bl	_memcpy
	add	x19, x19, x20
	subs	x21, x21, #1
	b.ne	LBB0_53
LBB0_54:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x8, [x8]
Ltmp12:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
                                        ; kill: def $w0 killed $w0 killed $x0
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, x22
	ldr	x4, [sp, #224]                  ; 8-byte Folded Reload
                                        ; kill: def $w4 killed $w4 killed $x4
	blr	x8
Ltmp13:
; %bb.55:                               ;   in Loop: Header=BB0_4 Depth=2
	ldr	x9, [sp, #200]                  ; 8-byte Folded Reload
	ldr	x10, [sp, #128]                 ; 8-byte Folded Reload
	cbz	x10, LBB0_59
; %bb.56:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x8, #49824                      ; =0xc2a0
	movk	x8, #65259, lsl #16
	movk	x8, #18507, lsl #32
	movk	x8, #14772, lsl #48
	movi	d0, #0000000000000000
	fmov	d1, x8
	mov	x8, x22
	mov	w21, #45279                     ; =0xb0df
	movk	w21, #39176, lsl #16
	add	x24, sp, #256
LBB0_57:                                ;   Parent Loop BB0_2 Depth=1
                                        ;     Parent Loop BB0_4 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	s2, [x8], #4
	ldr	s3, [x9], #4
	fabd	s2, s2, s3
	fcvt	d2, s2
	fcmp	d0, d2
	fcsel	d0, d2, d0, mi
	fabs	s2, s3
	fcvt	d2, s2
	fcmp	d1, d2
	fcsel	d1, d2, d1, mi
	subs	x10, x10, #1
	b.ne	LBB0_57
; %bb.58:                               ;   in Loop: Header=BB0_4 Depth=2
	fdiv	d10, d0, d1
	b	LBB0_60
LBB0_59:                                ;   in Loop: Header=BB0_4 Depth=2
	movi	d10, #0000000000000000
	mov	w21, #45279                     ; =0xb0df
	movk	w21, #39176, lsl #16
	add	x24, sp, #256
LBB0_60:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x8, [x8]
	mov	x9, #17197                      ; =0x432d
	movk	x9, #60188, lsl #16
	movk	x9, #14050, lsl #32
	movk	x9, #16154, lsl #48
	fmov	d0, x9
	fcmp	d10, d0
Lloh9:
	adrp	x9, l_.str.16@PAGE
Lloh10:
	add	x9, x9, l_.str.16@PAGEOFF
Lloh11:
	adrp	x10, l_.str.15@PAGE
Lloh12:
	add	x10, x10, l_.str.15@PAGEOFF
	csel	x9, x10, x9, mi
	str	d10, [sp, #16]
	stp	x8, x28, [sp]
	str	x9, [sp, #24]
Lloh13:
	adrp	x0, l_.str.14@PAGE
Lloh14:
	add	x0, x0, l_.str.14@PAGEOFF
	bl	_printf
	cbz	x19, LBB0_62
; %bb.61:                               ;   in Loop: Header=BB0_4 Depth=2
	mov	x0, x19
	bl	__ZdlPv
LBB0_62:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x28, [sp, #104]                 ; 8-byte Folded Reload
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	cbz	x0, LBB0_3
; %bb.63:                               ;   in Loop: Header=BB0_4 Depth=2
	bl	__ZdlPv
	b	LBB0_3
LBB0_64:
	tbz	w27, #0, LBB0_157
; %bb.65:
Lloh15:
	adrp	x0, l_.str.4@PAGE
Lloh16:
	add	x0, x0, l_.str.4@PAGEOFF
Lloh17:
	adrp	x1, l_.str.5@PAGE
Lloh18:
	add	x1, x1, l_.str.5@PAGEOFF
	bl	_fopen
	mov	x19, x0
	cbz	x0, LBB0_67
; %bb.66:
Lloh19:
	adrp	x0, l_.str.6@PAGE
Lloh20:
	add	x0, x0, l_.str.6@PAGEOFF
	mov	w1, #29                         ; =0x1d
	mov	w2, #1                          ; =0x1
	mov	x3, x19
	bl	_fwrite
LBB0_67:
Lloh21:
	adrp	x8, l_.str.11@PAGE
Lloh22:
	add	x8, x8, l_.str.11@PAGEOFF
Lloh23:
	adrp	x9, l_.str.10@PAGE
Lloh24:
	add	x9, x9, l_.str.10@PAGEOFF
Lloh25:
	adrp	x10, l_.str.9@PAGE
Lloh26:
	add	x10, x10, l_.str.9@PAGEOFF
Lloh27:
	adrp	x11, l_.str.8@PAGE
Lloh28:
	add	x11, x11, l_.str.8@PAGEOFF
	stp	x9, x8, [sp, #16]
	stp	x11, x10, [sp]
Lloh29:
	adrp	x0, l_.str.7@PAGE
Lloh30:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	x9, #0                          ; =0x0
Lloh31:
	adrp	x8, lCPI0_1@PAGE
Lloh32:
	ldr	d8, [x8, lCPI0_1@PAGEOFF]
	mov	w11, #24                        ; =0x18
	fmov	s9, #-1.00000000
	fmov	s10, #2.00000000
Lloh33:
	adrp	x8, l___const.main.kernels@PAGE
Lloh34:
	add	x8, x8, l___const.main.kernels@PAGEOFF
	stp	x19, x8, [sp, #136]             ; 16-byte Folded Spill
	b	LBB0_69
LBB0_68:                                ;   in Loop: Header=BB0_69 Depth=1
	ldr	x9, [sp, #128]                  ; 8-byte Folded Reload
	add	x9, x9, #1
Lloh35:
	adrp	x8, l___const.main.kernels@PAGE
Lloh36:
	add	x8, x8, l___const.main.kernels@PAGEOFF
	mov	w11, #24                        ; =0x18
	madd	x10, x9, x11, x8
	str	x10, [sp, #144]                 ; 8-byte Folded Spill
	cmp	x9, #3
	b.eq	LBB0_159
LBB0_69:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_71 Depth 2
                                        ;       Child Loop BB0_82 Depth 3
                                        ;       Child Loop BB0_85 Depth 3
                                        ;       Child Loop BB0_90 Depth 3
                                        ;       Child Loop BB0_97 Depth 3
                                        ;       Child Loop BB0_100 Depth 3
                                        ;       Child Loop BB0_105 Depth 3
                                        ;       Child Loop BB0_111 Depth 3
                                        ;       Child Loop BB0_118 Depth 3
                                        ;         Child Loop BB0_120 Depth 4
                                        ;         Child Loop BB0_126 Depth 4
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_137 Depth 4
	mov	x24, #0                         ; =0x0
	stur	d8, [x29, #-192]
	mov	w10, #512                       ; =0x200
	stur	w10, [x29, #-184]
	str	x9, [sp, #128]                  ; 8-byte Folded Spill
	madd	x8, x9, x11, x8
	ldpsw	x10, x22, [x8, #16]
	smull	x9, w22, w10
	stp	x10, x9, [sp, #184]             ; 16-byte Folded Spill
	lsl	x9, x9, #2
	str	x9, [sp, #224]                  ; 8-byte Folded Spill
	add	x9, x9, #127
	and	x9, x9, #0xffffffffffffff80
	add	x8, x8, #8
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
	scvtf	d0, w10
	fadd	d0, d0, d0
	scvtf	d1, w22
	fmul	d11, d0, d1
	b	LBB0_71
LBB0_70:                                ;   in Loop: Header=BB0_71 Depth=2
	add	x24, x24, #1
	cmp	x24, #3
	b.eq	LBB0_68
LBB0_71:                                ;   Parent Loop BB0_69 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_82 Depth 3
                                        ;       Child Loop BB0_85 Depth 3
                                        ;       Child Loop BB0_90 Depth 3
                                        ;       Child Loop BB0_97 Depth 3
                                        ;       Child Loop BB0_100 Depth 3
                                        ;       Child Loop BB0_105 Depth 3
                                        ;       Child Loop BB0_111 Depth 3
                                        ;       Child Loop BB0_118 Depth 3
                                        ;         Child Loop BB0_120 Depth 4
                                        ;         Child Loop BB0_126 Depth 4
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_137 Depth 4
	sub	x8, x29, #192
	ldrsw	x25, [x8, x24, lsl #2]
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	smull	x20, w8, w25
	stp	xzr, xzr, [sp, #232]
	str	xzr, [sp, #248]
	cbz	x20, LBB0_78
; %bb.72:                               ;   in Loop: Header=BB0_71 Depth=2
	lsr	x8, x20, #62
	cbnz	x8, LBB0_174
; %bb.73:                               ;   in Loop: Header=BB0_71 Depth=2
	lsl	x19, x20, #2
Ltmp15:
	mov	x0, x19
	bl	__Znwm
Ltmp16:
; %bb.74:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	x27, x0
	add	x8, x0, x20, lsl #2
	str	x0, [sp, #232]
	str	x8, [sp, #248]
	mov	x1, x19
	bl	_bzero
	add	x20, x27, x19
	str	x20, [sp, #240]
	smull	x21, w22, w25
	stp	xzr, xzr, [x29, #-176]
	stur	xzr, [x29, #-160]
	str	x24, [sp, #168]                 ; 8-byte Folded Spill
	cbz	x21, LBB0_79
LBB0_75:                                ;   in Loop: Header=BB0_71 Depth=2
	lsr	x8, x21, #62
	cbnz	x8, LBB0_173
; %bb.76:                               ;   in Loop: Header=BB0_71 Depth=2
	lsl	x19, x21, #2
Ltmp21:
	mov	x0, x19
	bl	__Znwm
Ltmp22:
; %bb.77:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	x28, x0
	add	x8, x0, x21, lsl #2
	stur	x0, [x29, #-176]
	stur	x8, [x29, #-160]
	mov	x1, x19
	bl	_bzero
	add	x19, x28, x19
	stur	x19, [x29, #-168]
	b	LBB0_80
LBB0_78:                                ;   in Loop: Header=BB0_71 Depth=2
	mov	x27, #0                         ; =0x0
	smull	x21, w22, w25
	stp	xzr, xzr, [x29, #-176]
	stur	xzr, [x29, #-160]
	str	x24, [sp, #168]                 ; 8-byte Folded Spill
	cbnz	x21, LBB0_75
LBB0_79:                                ;   in Loop: Header=BB0_71 Depth=2
	mov	x28, #0                         ; =0x0
	mov	x19, #0                         ; =0x0
LBB0_80:                                ;   in Loop: Header=BB0_71 Depth=2
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	mul	w8, w8, w25
	mul	w9, w22, w25
	cmp	w8, w9
	csel	w21, w8, w9, gt
	sbfiz	x8, x21, #2, #32
	add	x8, x8, #127
	and	x1, x8, #0xffffffffffffff80
	mov	w0, #128                        ; =0x80
	bl	_aligned_alloc
	ldr	x24, [sp, #192]                 ; 8-byte Folded Reload
	cbz	x0, LBB0_171
; %bb.81:                               ;   in Loop: Header=BB0_71 Depth=2
	sxtw	x8, w21
	mov	w9, #7                          ; =0x7
	str	w9, [sp, #256]
	mov	w10, #1                         ; =0x1
	mov	w11, #35173                     ; =0x8965
	movk	w11, #27655, lsl #16
	add	x1, sp, #256
LBB0_82:                                ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	eor	w9, w9, w9, lsr #30
	madd	w9, w9, w11, w10
	str	w9, [x1, x10, lsl #2]
	add	x10, x10, #1
	cmp	x10, #624
	b.ne	LBB0_82
; %bb.83:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	w5, #45279                      ; =0xb0df
	movk	w5, #39176, lsl #16
	mov	x2, #3361                       ; =0xd21
	movk	x2, #8402, lsl #16
	movk	x2, #53773, lsl #32
	movk	x2, #3360, lsl #48
	mov	w3, #624                        ; =0x270
	mov	w4, #796917760                  ; =0x2f800000
	cbz	w8, LBB0_86
; %bb.84:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	x11, #0                         ; =0x0
	mov	x9, x0
	mov	x10, x8
LBB0_85:                                ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x12, x11, #1
	lsl	x13, x11, #2
	cmp	x12, #624
	add	x12, x11, #397
	csinc	x11, xzr, x11, eq
	ldr	w14, [x1, x13]
	ldr	w15, [x1, x11, lsl #2]
	and	w14, w14, #0x80000000
	and	w16, w15, #0x7ffffffe
	lsr	x17, x12, #4
	umulh	x17, x17, x2
	lsr	x17, x17, #1
	orr	w14, w16, w14
	msub	x12, x17, x3, x12
	ldr	w12, [x1, x12, lsl #2]
	eor	w12, w12, w14, lsr #1
	sbfx	w14, w15, #0, #1
	and	w14, w14, w5
	eor	w12, w12, w14
	eor	w14, w12, w12, lsr #11
	and	w15, w26, w14, lsl #7
	eor	w14, w15, w14
	and	w15, w23, w14, lsl #15
	eor	w14, w15, w14
	eor	w14, w14, w14, lsr #18
	ucvtf	s0, w14
	fmov	s1, w4
	str	w12, [x1, x13]
	fmul	s0, s0, s1
	fmadd	s0, s0, s10, s9
	str	s0, [x9], #4
	subs	x10, x10, #1
	b.ne	LBB0_85
LBB0_86:                                ;   in Loop: Header=BB0_71 Depth=2
	subs	x9, x20, x27
	b.eq	LBB0_93
; %bb.87:                               ;   in Loop: Header=BB0_71 Depth=2
	asr	x9, x9, #2
	cmp	x9, #1
	csinc	x9, x9, xzr, hi
	cmp	x9, #4
	b.hs	LBB0_89
; %bb.88:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	x10, #0                         ; =0x0
	b	LBB0_91
LBB0_89:                                ;   in Loop: Header=BB0_71 Depth=2
	mov	x11, #0                         ; =0x0
	and	x10, x9, #0xfffffffffffffffc
	add	x12, x27, #8
LBB0_90:                                ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x13, x11, #1
	add	x14, x11, #2
	add	x15, x11, #3
	udiv	x16, x11, x8
	msub	x16, x16, x8, x11
	udiv	x17, x13, x8
	msub	x13, x17, x8, x13
	udiv	x17, x14, x8
	msub	x14, x17, x8, x14
	ldr	s0, [x0, x16, lsl #2]
	ldr	s1, [x0, x13, lsl #2]
	udiv	x13, x15, x8
	msub	x13, x13, x8, x15
	ldr	s2, [x0, x14, lsl #2]
	ldr	s3, [x0, x13, lsl #2]
	stp	s0, s1, [x12, #-8]
	stp	s2, s3, [x12], #16
	add	x11, x11, #4
	cmp	x10, x11
	b.ne	LBB0_90
	b	LBB0_92
LBB0_91:                                ;   in Loop: Header=BB0_71 Depth=2
	udiv	x11, x10, x8
	msub	x11, x11, x8, x10
	ldr	s0, [x0, x11, lsl #2]
	str	s0, [x27, x10, lsl #2]
	add	x10, x10, #1
LBB0_92:                                ;   in Loop: Header=BB0_71 Depth=2
	cmp	x9, x10
	b.ne	LBB0_91
LBB0_93:                                ;   in Loop: Header=BB0_71 Depth=2
	subs	x9, x19, x28
	b.eq	LBB0_101
; %bb.94:                               ;   in Loop: Header=BB0_71 Depth=2
	asr	x9, x9, #2
	cmp	x9, #1
	csinc	x9, x9, xzr, hi
	cmp	x9, #4
	b.hs	LBB0_96
; %bb.95:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	x10, #0                         ; =0x0
	b	LBB0_99
LBB0_96:                                ;   in Loop: Header=BB0_71 Depth=2
	and	x10, x9, #0xfffffffffffffffc
	add	x11, x28, #8
	mov	x12, x10
	mov	w13, #24                        ; =0x18
LBB0_97:                                ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	sub	x14, x13, #21
	sub	x15, x13, #14
	sub	x16, x13, #7
	udiv	x17, x14, x8
	msub	x14, x17, x8, x14
	udiv	x17, x15, x8
	msub	x15, x17, x8, x15
	udiv	x17, x16, x8
	msub	x16, x17, x8, x16
	ldr	s0, [x0, x14, lsl #2]
	ldr	s1, [x0, x15, lsl #2]
	udiv	x14, x13, x8
	msub	x14, x14, x8, x13
	ldr	s2, [x0, x16, lsl #2]
	ldr	s3, [x0, x14, lsl #2]
	stp	s0, s1, [x11, #-8]
	stp	s2, s3, [x11], #16
	add	x13, x13, #28
	subs	x12, x12, #4
	b.ne	LBB0_97
; %bb.98:                               ;   in Loop: Header=BB0_71 Depth=2
	cmp	x9, x10
	b.eq	LBB0_101
LBB0_99:                                ;   in Loop: Header=BB0_71 Depth=2
	sub	x9, x9, x10
	add	x11, x28, x10, lsl #2
	lsl	x12, x10, #3
	sub	x10, x12, x10
	add	x10, x10, #3
LBB0_100:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	udiv	x12, x10, x8
	msub	x12, x12, x8, x10
	ldr	s0, [x0, x12, lsl #2]
	str	s0, [x11], #4
	add	x10, x10, #7
	subs	x9, x9, #1
	b.ne	LBB0_100
LBB0_101:                               ;   in Loop: Header=BB0_71 Depth=2
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	mov	w0, #128                        ; =0x80
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_aligned_alloc
	cbz	x0, LBB0_172
; %bb.102:                              ;   in Loop: Header=BB0_71 Depth=2
	mov	x21, x0
	cbz	x24, LBB0_104
; %bb.103:                              ;   in Loop: Header=BB0_71 Depth=2
	mov	x0, x21
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_bzero
LBB0_104:                               ;   in Loop: Header=BB0_71 Depth=2
	mov	w19, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	ldr	x26, [x8]
	mov	w23, #34464                     ; =0x86a0
	movk	w23, #1, lsl #16
LBB0_105:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	cbz	x24, LBB0_108
; %bb.106:                              ;   in Loop: Header=BB0_105 Depth=3
	mov	w8, #34079                      ; =0x851f
	movk	w8, #20971, lsl #16
	umull	x8, w20, w8
	lsr	x8, x8, #37
	mov	w9, #100                        ; =0x64
	madd	w8, w8, w9, w19
	cbnz	w8, LBB0_108
; %bb.107:                              ;   in Loop: Header=BB0_105 Depth=3
	mov	x0, x21
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_bzero
LBB0_108:                               ;   in Loop: Header=BB0_105 Depth=3
Ltmp27:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x28
	mov	x3, x21
	mov	x4, x22
	blr	x26
Ltmp28:
; %bb.109:                              ;   in Loop: Header=BB0_105 Depth=3
	add	w20, w20, #1
	sub	w19, w19, #1
	sub	w23, w23, #1
	cbnz	w23, LBB0_105
; %bb.110:                              ;   in Loop: Header=BB0_71 Depth=2
	mov	w19, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	mov	w23, #34464                     ; =0x86a0
	movk	w23, #1, lsl #16
LBB0_111:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	cbz	x24, LBB0_114
; %bb.112:                              ;   in Loop: Header=BB0_111 Depth=3
	mov	w8, #34079                      ; =0x851f
	movk	w8, #20971, lsl #16
	umull	x8, w20, w8
	lsr	x8, x8, #37
	mov	w9, #100                        ; =0x64
	madd	w8, w8, w9, w19
	cbnz	w8, LBB0_114
; %bb.113:                              ;   in Loop: Header=BB0_111 Depth=3
	mov	x0, x21
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_bzero
LBB0_114:                               ;   in Loop: Header=BB0_111 Depth=3
Ltmp30:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x28
	mov	x3, x21
	mov	x4, x22
	blr	x26
Ltmp31:
; %bb.115:                              ;   in Loop: Header=BB0_111 Depth=3
	add	w20, w20, #1
	sub	w19, w19, #1
	sub	w23, w23, #1
	cbnz	w23, LBB0_111
; %bb.116:                              ;   in Loop: Header=BB0_71 Depth=2
	mov	x28, #0                         ; =0x0
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	x1, #0                          ; =0x0
	stp	xzr, xzr, [sp, #256]
	str	xzr, [sp, #272]
	b	LBB0_118
LBB0_117:                               ;   in Loop: Header=BB0_118 Depth=3
	str	d12, [x1], #8
	str	x1, [sp, #264]
	add	w23, w23, #1
	cmp	w23, #7
	b.eq	LBB0_150
LBB0_118:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_120 Depth 4
                                        ;         Child Loop BB0_126 Depth 4
                                        ;         Child Loop BB0_148 Depth 4
                                        ;         Child Loop BB0_137 Depth 4
	str	x1, [sp, #216]                  ; 8-byte Folded Spill
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cbz	x24, LBB0_125
; %bb.119:                              ;   in Loop: Header=BB0_118 Depth=3
	mov	w19, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	mov	w24, #34464                     ; =0x86a0
	movk	w24, #1, lsl #16
LBB0_120:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ;       Parent Loop BB0_118 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	mov	w8, #34079                      ; =0x851f
	movk	w8, #20971, lsl #16
	umull	x8, w20, w8
	lsr	x8, x8, #37
	mov	w9, #100                        ; =0x64
	madd	w8, w8, w9, w19
	cbnz	w8, LBB0_122
; %bb.121:                              ;   in Loop: Header=BB0_120 Depth=4
	mov	x0, x21
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_bzero
LBB0_122:                               ;   in Loop: Header=BB0_120 Depth=4
	ldur	x2, [x29, #-176]
Ltmp33:
	mov	x0, x25
	mov	x1, x27
	mov	x3, x21
	mov	x4, x22
	blr	x26
Ltmp34:
; %bb.123:                              ;   in Loop: Header=BB0_120 Depth=4
	add	w20, w20, #1
	sub	w19, w19, #1
	sub	w24, w24, #1
	cbnz	w24, LBB0_120
; %bb.124:                              ;   in Loop: Header=BB0_118 Depth=3
	ldr	x24, [sp, #192]                 ; 8-byte Folded Reload
	b	LBB0_128
LBB0_125:                               ;   in Loop: Header=BB0_118 Depth=3
	ldur	x19, [x29, #-176]
	mov	w20, #34464                     ; =0x86a0
	movk	w20, #1, lsl #16
LBB0_126:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ;       Parent Loop BB0_118 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
Ltmp36:
	mov	x0, x25
	mov	x1, x27
	mov	x2, x19
	mov	x3, x21
	mov	x4, x22
	blr	x26
Ltmp37:
; %bb.127:                              ;   in Loop: Header=BB0_126 Depth=4
	subs	w20, w20, #1
	b.ne	LBB0_126
LBB0_128:                               ;   in Loop: Header=BB0_118 Depth=3
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	sub	x8, x0, x8
	scvtf	d0, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d12, d0, d1
	ldp	x8, x1, [sp, #208]              ; 16-byte Folded Reload
	cmp	x1, x8
	b.lo	LBB0_117
; %bb.129:                              ;   in Loop: Header=BB0_118 Depth=3
	sub	x20, x1, x28
	asr	x19, x20, #3
	add	x8, x19, #1
	lsr	x9, x8, #61
	cbnz	x9, LBB0_163
; %bb.130:                              ;   in Loop: Header=BB0_118 Depth=3
	ldr	x9, [sp, #208]                  ; 8-byte Folded Reload
	sub	x9, x9, x28
	asr	x10, x9, #2
	cmp	x10, x8
	csel	x8, x10, x8, hi
	mov	x10, #9223372036854775800       ; =0x7ffffffffffffff8
	cmp	x9, x10
	mov	x9, #2305843009213693951        ; =0x1fffffffffffffff
	csel	x14, x8, x9, lo
	cbz	x14, LBB0_134
; %bb.131:                              ;   in Loop: Header=BB0_118 Depth=3
	lsr	x8, x14, #61
	cbnz	x8, LBB0_164
; %bb.132:                              ;   in Loop: Header=BB0_118 Depth=3
	mov	x24, x14
	lsl	x0, x14, #3
Ltmp39:
	bl	__Znwm
Ltmp40:
; %bb.133:                              ;   in Loop: Header=BB0_118 Depth=3
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov	x14, x24
	add	x24, x0, x19, lsl #3
	mov	x15, x24
	str	d12, [x15], #8
	cmp	x1, x28
	b.ne	LBB0_135
	b	LBB0_138
LBB0_134:                               ;   in Loop: Header=BB0_118 Depth=3
	mov	x0, #0                          ; =0x0
	add	x24, x0, x19, lsl #3
	mov	x15, x24
	str	d12, [x15], #8
	cmp	x1, x28
	b.eq	LBB0_138
LBB0_135:                               ;   in Loop: Header=BB0_118 Depth=3
	sub	x9, x1, #8
	sub	x8, x9, x28
	cmp	x8, #360
	b.hs	LBB0_141
; %bb.136:                              ;   in Loop: Header=BB0_118 Depth=3
	mov	x8, x1
LBB0_137:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ;       Parent Loop BB0_118 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	d0, [x8, #-8]!
	str	d0, [x24, #-8]!
	cmp	x8, x28
	b.ne	LBB0_137
LBB0_138:                               ;   in Loop: Header=BB0_118 Depth=3
	add	x8, x0, x14, lsl #3
	stp	x24, x15, [sp, #256]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
	str	x8, [sp, #272]
	cbz	x28, LBB0_140
; %bb.139:                              ;   in Loop: Header=BB0_118 Depth=3
	mov	x0, x28
	mov	x19, x15
	bl	__ZdlPv
	mov	x28, x24
	mov	x1, x19
	ldr	x24, [sp, #192]                 ; 8-byte Folded Reload
	add	w23, w23, #1
	cmp	w23, #7
	b.ne	LBB0_118
	b	LBB0_150
LBB0_140:                               ;   in Loop: Header=BB0_118 Depth=3
	mov	x28, x24
	mov	x1, x15
	ldr	x24, [sp, #192]                 ; 8-byte Folded Reload
	add	w23, w23, #1
	cmp	w23, #7
	b.ne	LBB0_118
	b	LBB0_150
LBB0_141:                               ;   in Loop: Header=BB0_118 Depth=3
	and	x10, x8, #0xfffffffffffffff8
	add	x11, x0, x20
	sub	x11, x11, #8
	sub	x12, x11, x10
	cmp	x12, x11
	b.hi	LBB0_146
; %bb.142:                              ;   in Loop: Header=BB0_118 Depth=3
	sub	x10, x9, x10
	cmp	x10, x9
	b.hi	LBB0_145
; %bb.143:                              ;   in Loop: Header=BB0_118 Depth=3
	add	x10, x0, x20
	sub	x9, x9, x10
	add	x9, x9, #8
	cmp	x9, #64
	b.hs	LBB0_147
; %bb.144:                              ;   in Loop: Header=BB0_118 Depth=3
	mov	x8, x1
	b	LBB0_137
LBB0_145:                               ;   in Loop: Header=BB0_118 Depth=3
	mov	x8, x1
	b	LBB0_137
LBB0_146:                               ;   in Loop: Header=BB0_118 Depth=3
	mov	x8, x1
	b	LBB0_137
LBB0_147:                               ;   in Loop: Header=BB0_118 Depth=3
	lsr	x8, x8, #3
	add	x9, x8, #1
	and	x10, x9, #0x3ffffffffffffff8
	lsl	x11, x10, #3
	sub	x8, x1, x11
	sub	x24, x24, x11
	sub	x11, x1, #32
	add	x12, x0, x19, lsl #3
	sub	x12, x12, #32
	mov	x13, x10
LBB0_148:                               ;   Parent Loop BB0_69 Depth=1
                                        ;     Parent Loop BB0_71 Depth=2
                                        ;       Parent Loop BB0_118 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldp	q1, q0, [x11]
	ldp	q3, q2, [x11, #-32]
	stp	q1, q0, [x12]
	stp	q3, q2, [x12, #-32]
	sub	x11, x11, #64
	sub	x12, x12, #64
	sub	x13, x13, #8
	cbnz	x13, LBB0_148
; %bb.149:                              ;   in Loop: Header=BB0_118 Depth=3
	cmp	x9, x10
	b.ne	LBB0_137
	b	LBB0_138
LBB0_150:                               ;   in Loop: Header=BB0_71 Depth=2
	ldr	x0, [sp, #256]
Ltmp47:
	sub	x2, x29, #193
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp48:
; %bb.151:                              ;   in Loop: Header=BB0_71 Depth=2
	ldp	x0, x8, [sp, #256]
	sub	x8, x8, x0
	asr	x8, x8, #1
	and	x8, x8, #0xfffffffffffffff8
	ldr	d12, [x0, x8]
	bl	__ZdlPv
	mov	x0, x21
	bl	_free
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_free
	ldur	x0, [x29, #-176]
	cbz	x0, LBB0_153
; %bb.152:                              ;   in Loop: Header=BB0_71 Depth=2
	bl	__ZdlPv
LBB0_153:                               ;   in Loop: Header=BB0_71 Depth=2
	ldr	x0, [sp, #232]
	mov	w23, #-272236544                ; =0xefc60000
	mov	w26, #22144                     ; =0x5680
	movk	w26, #40236, lsl #16
	ldr	x20, [sp, #136]                 ; 8-byte Folded Reload
	ldr	x24, [sp, #168]                 ; 8-byte Folded Reload
	cbz	x0, LBB0_155
; %bb.154:                              ;   in Loop: Header=BB0_71 Depth=2
	bl	__ZdlPv
LBB0_155:                               ;   in Loop: Header=BB0_71 Depth=2
	scvtf	d0, w25
	fmul	d0, d11, d0
	mov	x8, #116548232544256            ; =0x6a0000000000
	movk	x8, #16632, lsl #48
	fmov	d1, x8
	fmul	d0, d0, d1
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	fdiv	d12, d0, d12
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x19, [x8]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	fmul	d0, d12, d0
	mov	x8, #34079                      ; =0x851f
	movk	x8, #20971, lsl #16
	movk	x8, #65208, lsl #32
	movk	x8, #16472, lsl #48
	fmov	d1, x8
	fdiv	d13, d0, d1
	stp	x19, x25, [sp]
	stp	d12, d13, [sp, #16]
Lloh37:
	adrp	x0, l_.str.12@PAGE
Lloh38:
	add	x0, x0, l_.str.12@PAGEOFF
	bl	_printf
Lloh39:
	adrp	x8, ___stdoutp@GOTPAGE
Lloh40:
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
Lloh41:
	ldr	x0, [x8]
	bl	_fflush
	cbz	x20, LBB0_70
; %bb.156:                              ;   in Loop: Header=BB0_71 Depth=2
	stp	d12, d13, [sp, #16]
	stp	x19, x25, [sp]
	mov	x0, x20
Lloh42:
	adrp	x1, l_.str.13@PAGE
Lloh43:
	add	x1, x1, l_.str.13@PAGEOFF
	bl	_fprintf
	b	LBB0_70
LBB0_157:
Lloh44:
	adrp	x0, l_str@PAGE
Lloh45:
	add	x0, x0, l_str@PAGEOFF
	bl	_puts
	mov	w0, #1                          ; =0x1
	ldur	x8, [x29, #-144]
Lloh46:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh47:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh48:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_162
LBB0_158:
	add	sp, sp, #2832
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	ret
LBB0_159:
	cbz	x20, LBB0_161
; %bb.160:
	mov	x0, x20
	bl	_fclose
LBB0_161:
	mov	w0, #0                          ; =0x0
	ldur	x8, [x29, #-144]
Lloh49:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh50:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh51:
	ldr	x9, [x9]
	cmp	x9, x8
	b.eq	LBB0_158
LBB0_162:
	bl	___stack_chk_fail
LBB0_163:
Ltmp44:
	add	x0, sp, #256
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp45:
	b	LBB0_175
LBB0_164:
Ltmp42:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
Ltmp43:
	b	LBB0_175
LBB0_165:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Ltmp59:
Lloh52:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh53:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh54:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh55:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	ldr	x25, [sp, #120]                 ; 8-byte Folded Reload
	bl	___cxa_throw
Ltmp60:
	b	LBB0_175
LBB0_166:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Ltmp56:
Lloh56:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh57:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh58:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh59:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
Ltmp57:
	b	LBB0_175
LBB0_167:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Lloh60:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh61:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh62:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh63:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
LBB0_168:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Ltmp62:
Lloh64:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh65:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh66:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh67:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
Ltmp63:
	b	LBB0_175
LBB0_169:
Ltmp3:
	add	x0, sp, #256
	bl	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
Ltmp4:
	b	LBB0_175
LBB0_170:
Ltmp9:
	add	x0, sp, #232
	bl	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
Ltmp10:
	b	LBB0_175
LBB0_171:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Ltmp53:
Lloh68:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh69:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh70:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh71:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
Ltmp54:
	b	LBB0_175
LBB0_172:
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt9bad_allocC1Ev
Ltmp50:
Lloh72:
	adrp	x1, __ZTISt9bad_alloc@GOTPAGE
Lloh73:
	ldr	x1, [x1, __ZTISt9bad_alloc@GOTPAGEOFF]
Lloh74:
	adrp	x2, __ZNSt9bad_allocD1Ev@GOTPAGE
Lloh75:
	ldr	x2, [x2, __ZNSt9bad_allocD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
Ltmp51:
	b	LBB0_175
LBB0_173:
Ltmp24:
	sub	x0, x29, #176
	bl	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
Ltmp25:
	b	LBB0_175
LBB0_174:
Ltmp18:
	add	x0, sp, #232
	bl	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
Ltmp19:
LBB0_175:
	brk	#0x1
LBB0_176:
Ltmp20:
	mov	x23, x0
	ldr	x0, [sp, #232]
	cbz	x0, LBB0_215
; %bb.177:
	str	x0, [sp, #240]
	bl	__ZdlPv
	mov	x0, x23
	bl	__Unwind_Resume
LBB0_178:
Ltmp23:
	mov	x23, x0
	b	LBB0_214
LBB0_179:
Ltmp26:
	mov	x23, x0
	ldur	x28, [x29, #-176]
	cbnz	x28, LBB0_213
	b	LBB0_214
LBB0_180:
Ltmp17:
	bl	__Unwind_Resume
LBB0_181:
Ltmp49:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbnz	x0, LBB0_208
	b	LBB0_209
LBB0_182:
Ltmp52:
	mov	x23, x0
	b	LBB0_211
LBB0_183:
Ltmp55:
	mov	x23, x0
	b	LBB0_212
LBB0_184:
Ltmp8:
	mov	x23, x0
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x25, x21
	b	LBB0_194
LBB0_185:
Ltmp11:
	mov	x23, x0
	ldr	x0, [sp, #232]
	cbz	x0, LBB0_193
; %bb.186:
	str	x0, [sp, #240]
	b	LBB0_192
LBB0_187:
Ltmp2:
	mov	x23, x0
	mov	x22, x19
	b	LBB0_196
LBB0_188:
Ltmp5:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbz	x0, LBB0_196
; %bb.189:
	str	x0, [sp, #264]
	b	LBB0_195
LBB0_190:
Ltmp14:
	mov	x23, x0
	ldr	x27, [sp, #200]                 ; 8-byte Folded Reload
	cbz	x19, LBB0_193
; %bb.191:
	mov	x0, x19
LBB0_192:
	bl	__ZdlPv
LBB0_193:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
LBB0_194:
	cbz	x0, LBB0_196
LBB0_195:
	bl	__ZdlPv
LBB0_196:
	mov	x0, x27
	bl	_free
	b	LBB0_199
LBB0_197:
Ltmp64:
	mov	x23, x0
	ldr	x25, [sp, #120]                 ; 8-byte Folded Reload
	mov	x0, x25
	bl	_free
	mov	x0, x23
	bl	__Unwind_Resume
LBB0_198:
Ltmp58:
	mov	x23, x0
LBB0_199:
	mov	x0, x22
	bl	_free
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_free
	mov	x0, x25
	bl	_free
	mov	x0, x23
	bl	__Unwind_Resume
LBB0_200:
Ltmp61:
	mov	x23, x0
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_free
	mov	x0, x25
	bl	_free
	mov	x0, x23
	bl	__Unwind_Resume
LBB0_201:
Ltmp41:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbnz	x0, LBB0_208
	b	LBB0_209
LBB0_202:
Ltmp46:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbnz	x0, LBB0_208
	b	LBB0_209
LBB0_203:
Ltmp32:
	b	LBB0_205
LBB0_204:
Ltmp29:
LBB0_205:
	mov	x23, x0
	b	LBB0_210
LBB0_206:
Ltmp38:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbnz	x0, LBB0_208
	b	LBB0_209
LBB0_207:
Ltmp35:
	mov	x23, x0
	ldr	x0, [sp, #256]
	cbz	x0, LBB0_209
LBB0_208:
	str	x0, [sp, #264]
	bl	__ZdlPv
LBB0_209:
	ldur	x28, [x29, #-176]
LBB0_210:
	mov	x0, x21
	bl	_free
LBB0_211:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_free
LBB0_212:
	cbz	x28, LBB0_214
LBB0_213:
	stur	x28, [x29, #-168]
	mov	x0, x28
	bl	__ZdlPv
LBB0_214:
	ldr	x0, [sp, #232]
	cbnz	x0, LBB0_216
LBB0_215:
	mov	x0, x23
	bl	__Unwind_Resume
LBB0_216:
	bl	__ZdlPv
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpAdd	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdrp	Lloh31, Lloh33
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdd	Lloh35, Lloh36
	.loh AdrpLdrGotLdr	Lloh39, Lloh40, Lloh41
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdrGotLdr	Lloh46, Lloh47, Lloh48
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpLdrGotLdr	Lloh49, Lloh50, Lloh51
	.loh AdrpLdrGot	Lloh54, Lloh55
	.loh AdrpLdrGot	Lloh52, Lloh53
	.loh AdrpLdrGot	Lloh58, Lloh59
	.loh AdrpLdrGot	Lloh56, Lloh57
	.loh AdrpLdrGot	Lloh62, Lloh63
	.loh AdrpLdrGot	Lloh60, Lloh61
	.loh AdrpLdrGot	Lloh66, Lloh67
	.loh AdrpLdrGot	Lloh64, Lloh65
	.loh AdrpLdrGot	Lloh70, Lloh71
	.loh AdrpLdrGot	Lloh68, Lloh69
	.loh AdrpLdrGot	Lloh74, Lloh75
	.loh AdrpLdrGot	Lloh72, Lloh73
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp6-Ltmp1                    ;   Call between Ltmp1 and Ltmp6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp12-Ltmp7                   ;   Call between Ltmp7 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp15-Ltmp13                  ;   Call between Ltmp13 and Ltmp15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp16-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp21-Ltmp16                  ;   Call between Ltmp16 and Ltmp21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp22-Ltmp21                  ;   Call between Ltmp21 and Ltmp22
	.uleb128 Ltmp23-Lfunc_begin0            ;     jumps to Ltmp23
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp27-Ltmp22                  ;   Call between Ltmp22 and Ltmp27
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp27-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp28-Ltmp27                  ;   Call between Ltmp27 and Ltmp28
	.uleb128 Ltmp29-Lfunc_begin0            ;     jumps to Ltmp29
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp30-Ltmp28                  ;   Call between Ltmp28 and Ltmp30
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp33-Ltmp31                  ;   Call between Ltmp31 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp34-Ltmp33                  ;   Call between Ltmp33 and Ltmp34
	.uleb128 Ltmp35-Lfunc_begin0            ;     jumps to Ltmp35
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin0            ;     jumps to Ltmp38
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.uleb128 Ltmp41-Lfunc_begin0            ;     jumps to Ltmp41
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp47-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp48-Ltmp47                  ;   Call between Ltmp47 and Ltmp48
	.uleb128 Ltmp49-Lfunc_begin0            ;     jumps to Ltmp49
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp44-Ltmp48                  ;   Call between Ltmp48 and Ltmp44
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp43-Ltmp44                  ;   Call between Ltmp44 and Ltmp43
	.uleb128 Ltmp46-Lfunc_begin0            ;     jumps to Ltmp46
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp59-Ltmp43                  ;   Call between Ltmp43 and Ltmp59
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp56-Ltmp60                  ;   Call between Ltmp60 and Ltmp56
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin0            ;     jumps to Ltmp58
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin0            ; >> Call Site 25 <<
	.uleb128 Ltmp62-Ltmp57                  ;   Call between Ltmp57 and Ltmp62
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 26 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 27 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 28 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 29 <<
	.uleb128 Ltmp53-Ltmp10                  ;   Call between Ltmp10 and Ltmp53
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin0            ; >> Call Site 30 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin0            ;     jumps to Ltmp55
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin0            ; >> Call Site 31 <<
	.uleb128 Ltmp50-Ltmp54                  ;   Call between Ltmp54 and Ltmp50
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin0            ; >> Call Site 32 <<
	.uleb128 Ltmp51-Ltmp50                  ;   Call between Ltmp50 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin0            ;     jumps to Ltmp52
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp24-Lfunc_begin0            ; >> Call Site 33 <<
	.uleb128 Ltmp25-Ltmp24                  ;   Call between Ltmp24 and Ltmp25
	.uleb128 Ltmp26-Lfunc_begin0            ;     jumps to Ltmp26
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 34 <<
	.uleb128 Ltmp19-Ltmp18                  ;   Call between Ltmp18 and Ltmp19
	.uleb128 Ltmp20-Lfunc_begin0            ;     jumps to Ltmp20
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 35 <<
	.uleb128 Lfunc_end0-Ltmp19              ;   Call between Ltmp19 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__Z15microkernel_8x8iPKfS0_Pfi  ; -- Begin function _Z15microkernel_8x8iPKfS0_Pfi
	.weak_definition	__Z15microkernel_8x8iPKfS0_Pfi
	.p2align	2
__Z15microkernel_8x8iPKfS0_Pfi:         ; @_Z15microkernel_8x8iPKfS0_Pfi
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	movi.2d	v5, #0000000000000000
	movi.2d	v6, #0000000000000000
	movi.2d	v7, #0000000000000000
	movi.2d	v16, #0000000000000000
	movi.2d	v17, #0000000000000000
	movi.2d	v18, #0000000000000000
	movi.2d	v19, #0000000000000000
	movi.2d	v20, #0000000000000000
	movi.2d	v21, #0000000000000000
	movi.2d	v22, #0000000000000000
	movi.2d	v23, #0000000000000000
	cmp	w0, #1
	b.lt	LBB1_2
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
	ldp	q24, q25, [x1], #32
	ldp	q26, q27, [x2], #32
	fmla.4s	v23, v26, v24[0]
	fmla.4s	v22, v27, v24[0]
	fmla.4s	v21, v26, v24[1]
	fmla.4s	v20, v27, v24[1]
	fmla.4s	v19, v26, v24[2]
	fmla.4s	v18, v27, v24[2]
	fmla.4s	v17, v26, v24[3]
	fmla.4s	v16, v27, v24[3]
	fmla.4s	v7, v26, v25[0]
	fmla.4s	v6, v27, v25[0]
	fmla.4s	v5, v26, v25[1]
	fmla.4s	v4, v27, v25[1]
	fmla.4s	v3, v26, v25[2]
	fmla.4s	v2, v27, v25[2]
	fmla.4s	v1, v26, v25[3]
	fmla.4s	v0, v27, v25[3]
	subs	w0, w0, #1
	b.ne	LBB1_1
LBB1_2:
	ldp	q24, q25, [x3]
	fadd.4s	v23, v24, v23
	fadd.4s	v22, v25, v22
	stp	q23, q22, [x3]
	add	x8, x3, w4, sxtw #2
	ldp	q22, q23, [x8]
	fadd.4s	v21, v22, v21
	fadd.4s	v20, v23, v20
	stp	q21, q20, [x8]
	add	x8, x3, w4, sxtw #3
	ldp	q20, q21, [x8]
	fadd.4s	v19, v20, v19
	fadd.4s	v18, v21, v18
	stp	q19, q18, [x8]
	mov	w8, #12                         ; =0xc
	smaddl	x8, w4, w8, x3
	ldp	q18, q19, [x8]
	fadd.4s	v17, v18, v17
	fadd.4s	v16, v19, v16
	stp	q17, q16, [x8]
	add	x8, x3, w4, sxtw #4
	ldp	q16, q17, [x8]
	fadd.4s	v7, v16, v7
	fadd.4s	v6, v17, v6
	stp	q7, q6, [x8]
	mov	w8, #20                         ; =0x14
	smaddl	x8, w4, w8, x3
	ldp	q6, q7, [x8]
	fadd.4s	v5, v6, v5
	fadd.4s	v4, v7, v4
	stp	q5, q4, [x8]
	mov	w8, #24                         ; =0x18
	smaddl	x8, w4, w8, x3
	ldp	q4, q5, [x8]
	fadd.4s	v3, v4, v3
	fadd.4s	v2, v5, v2
	stp	q3, q2, [x8]
	mov	w8, #28                         ; =0x1c
	smaddl	x8, w4, w8, x3
	ldp	q2, q3, [x8]
	fadd.4s	v1, v2, v1
	fadd.4s	v0, v3, v0
	stp	q1, q0, [x8]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z16microkernel_8x12iPKfS0_Pfi ; -- Begin function _Z16microkernel_8x12iPKfS0_Pfi
	.weak_definition	__Z16microkernel_8x12iPKfS0_Pfi
	.p2align	2
__Z16microkernel_8x12iPKfS0_Pfi:        ; @_Z16microkernel_8x12iPKfS0_Pfi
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
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	movi.2d	v5, #0000000000000000
	movi.2d	v6, #0000000000000000
	movi.2d	v7, #0000000000000000
	movi.2d	v16, #0000000000000000
	movi.2d	v17, #0000000000000000
	movi.2d	v18, #0000000000000000
	movi.2d	v19, #0000000000000000
	movi.2d	v20, #0000000000000000
	movi.2d	v21, #0000000000000000
	movi.2d	v22, #0000000000000000
	movi.2d	v23, #0000000000000000
	movi.2d	v24, #0000000000000000
	movi.2d	v25, #0000000000000000
	movi.2d	v26, #0000000000000000
	movi.2d	v27, #0000000000000000
	movi.2d	v28, #0000000000000000
	movi.2d	v29, #0000000000000000
	movi.2d	v30, #0000000000000000
	movi.2d	v31, #0000000000000000
	cmp	w0, #1
	b.lt	LBB2_2
LBB2_1:                                 ; =>This Inner Loop Header: Depth=1
	ldp	q8, q9, [x1], #32
	ldp	q10, q11, [x2]
	fmla.4s	v31, v10, v8[0]
	fmla.4s	v30, v11, v8[0]
	ldr	q12, [x2, #32]
	fmla.4s	v29, v12, v8[0]
	fmla.4s	v28, v10, v8[1]
	fmla.4s	v27, v11, v8[1]
	fmla.4s	v26, v12, v8[1]
	fmla.4s	v25, v10, v8[2]
	fmla.4s	v24, v11, v8[2]
	fmla.4s	v23, v12, v8[2]
	fmla.4s	v22, v10, v8[3]
	fmla.4s	v21, v11, v8[3]
	fmla.4s	v20, v12, v8[3]
	fmla.4s	v19, v10, v9[0]
	fmla.4s	v18, v11, v9[0]
	fmla.4s	v17, v12, v9[0]
	fmla.4s	v16, v10, v9[1]
	fmla.4s	v7, v11, v9[1]
	fmla.4s	v6, v12, v9[1]
	fmla.4s	v5, v10, v9[2]
	fmla.4s	v4, v11, v9[2]
	fmla.4s	v3, v12, v9[2]
	fmla.4s	v2, v10, v9[3]
	fmla.4s	v1, v11, v9[3]
	add	x2, x2, #48
	fmla.4s	v0, v12, v9[3]
	subs	w0, w0, #1
	b.ne	LBB2_1
LBB2_2:
	ldp	q8, q9, [x3]
	fadd.4s	v31, v8, v31
	fadd.4s	v30, v9, v30
	stp	q31, q30, [x3]
	ldr	q30, [x3, #32]
	fadd.4s	v29, v30, v29
	str	q29, [x3, #32]
	add	x8, x3, w4, sxtw #2
	ldp	q29, q30, [x8]
	fadd.4s	v28, v29, v28
	fadd.4s	v27, v30, v27
	stp	q28, q27, [x8]
	ldr	q27, [x8, #32]
	fadd.4s	v26, v27, v26
	str	q26, [x8, #32]
	add	x8, x3, w4, sxtw #3
	ldp	q26, q27, [x8]
	fadd.4s	v25, v26, v25
	fadd.4s	v24, v27, v24
	stp	q25, q24, [x8]
	ldr	q24, [x8, #32]
	fadd.4s	v23, v24, v23
	str	q23, [x8, #32]
	mov	w8, #12                         ; =0xc
	smaddl	x8, w4, w8, x3
	ldp	q23, q24, [x8]
	fadd.4s	v22, v23, v22
	fadd.4s	v21, v24, v21
	stp	q22, q21, [x8]
	ldr	q21, [x8, #32]
	fadd.4s	v20, v21, v20
	str	q20, [x8, #32]
	add	x8, x3, w4, sxtw #4
	ldp	q20, q21, [x8]
	fadd.4s	v19, v20, v19
	fadd.4s	v18, v21, v18
	stp	q19, q18, [x8]
	ldr	q18, [x8, #32]
	fadd.4s	v17, v18, v17
	str	q17, [x8, #32]
	mov	w8, #20                         ; =0x14
	smaddl	x8, w4, w8, x3
	ldp	q17, q18, [x8]
	fadd.4s	v16, v17, v16
	fadd.4s	v7, v18, v7
	stp	q16, q7, [x8]
	ldr	q7, [x8, #32]
	fadd.4s	v6, v7, v6
	str	q6, [x8, #32]
	mov	w8, #24                         ; =0x18
	smaddl	x8, w4, w8, x3
	ldp	q6, q7, [x8]
	fadd.4s	v5, v6, v5
	fadd.4s	v4, v7, v4
	stp	q5, q4, [x8]
	ldr	q4, [x8, #32]
	fadd.4s	v3, v4, v3
	str	q3, [x8, #32]
	mov	w8, #28                         ; =0x1c
	smaddl	x8, w4, w8, x3
	ldp	q3, q4, [x8]
	fadd.4s	v2, v3, v2
	fadd.4s	v1, v4, v1
	stp	q2, q1, [x8]
	ldr	q1, [x8, #32]
	fadd.4s	v0, v1, v0
	str	q0, [x8, #32]
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__Z16microkernel_4x16iPKfS0_Pfi ; -- Begin function _Z16microkernel_4x16iPKfS0_Pfi
	.weak_definition	__Z16microkernel_4x16iPKfS0_Pfi
	.p2align	2
__Z16microkernel_4x16iPKfS0_Pfi:        ; @_Z16microkernel_4x16iPKfS0_Pfi
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	movi.2d	v5, #0000000000000000
	movi.2d	v6, #0000000000000000
	movi.2d	v7, #0000000000000000
	movi.2d	v16, #0000000000000000
	movi.2d	v17, #0000000000000000
	movi.2d	v18, #0000000000000000
	movi.2d	v19, #0000000000000000
	movi.2d	v20, #0000000000000000
	movi.2d	v21, #0000000000000000
	movi.2d	v22, #0000000000000000
	movi.2d	v23, #0000000000000000
	cmp	w0, #1
	b.lt	LBB3_2
LBB3_1:                                 ; =>This Inner Loop Header: Depth=1
	ldr	q24, [x1], #16
	ldp	q25, q26, [x2]
	fmla.4s	v23, v25, v24[0]
	fmla.4s	v22, v26, v24[0]
	ldp	q27, q28, [x2, #32]
	fmla.4s	v21, v27, v24[0]
	fmla.4s	v20, v28, v24[0]
	fmla.4s	v19, v25, v24[1]
	fmla.4s	v18, v26, v24[1]
	fmla.4s	v17, v27, v24[1]
	fmla.4s	v16, v28, v24[1]
	fmla.4s	v7, v25, v24[2]
	fmla.4s	v6, v26, v24[2]
	fmla.4s	v5, v27, v24[2]
	fmla.4s	v4, v28, v24[2]
	fmla.4s	v3, v25, v24[3]
	fmla.4s	v2, v26, v24[3]
	fmla.4s	v1, v27, v24[3]
	add	x2, x2, #64
	fmla.4s	v0, v28, v24[3]
	subs	w0, w0, #1
	b.ne	LBB3_1
LBB3_2:
	ldp	q24, q25, [x3]
	fadd.4s	v23, v24, v23
	fadd.4s	v22, v25, v22
	stp	q23, q22, [x3]
	ldp	q22, q23, [x3, #32]
	fadd.4s	v21, v22, v21
	fadd.4s	v20, v23, v20
	stp	q21, q20, [x3, #32]
	add	x8, x3, w4, sxtw #2
	ldp	q20, q21, [x8]
	fadd.4s	v19, v20, v19
	fadd.4s	v18, v21, v18
	stp	q19, q18, [x8]
	ldp	q18, q19, [x8, #32]
	fadd.4s	v17, v18, v17
	fadd.4s	v16, v19, v16
	stp	q17, q16, [x8, #32]
	add	x8, x3, w4, sxtw #3
	ldp	q16, q17, [x8]
	fadd.4s	v7, v16, v7
	fadd.4s	v6, v17, v6
	stp	q7, q6, [x8]
	ldp	q6, q7, [x8, #32]
	fadd.4s	v5, v6, v5
	fadd.4s	v4, v7, v4
	stp	q5, q4, [x8, #32]
	mov	w8, #12                         ; =0xc
	smaddl	x8, w4, w8, x3
	ldp	q4, q5, [x8]
	fadd.4s	v3, v4, v3
	fadd.4s	v2, v5, v2
	stp	q3, q2, [x8]
	ldp	q2, q3, [x8, #32]
	fadd.4s	v1, v2, v1
	fadd.4s	v0, v3, v0
	stp	q1, q0, [x8, #32]
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorIfNS_9allocatorIfEEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh76:
	adrp	x0, l_.str.17@PAGE
Lloh77:
	add	x0, x0, l_.str.17@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh76, Lloh77
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__120__throw_length_errorB8ue170006EPKc ; -- Begin function _ZNSt3__120__throw_length_errorB8ue170006EPKc
	.globl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.weak_def_can_be_hidden	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.p2align	2
__ZNSt3__120__throw_length_errorB8ue170006EPKc: ; @_ZNSt3__120__throw_length_errorB8ue170006EPKc
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x20, x0
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp65:
	mov	x1, x20
	bl	__ZNSt12length_errorC1B8ue170006EPKc
Ltmp66:
; %bb.1:
Lloh78:
	adrp	x1, __ZTISt12length_error@GOTPAGE
Lloh79:
	ldr	x1, [x1, __ZTISt12length_error@GOTPAGEOFF]
Lloh80:
	adrp	x2, __ZNSt12length_errorD1Ev@GOTPAGE
Lloh81:
	ldr	x2, [x2, __ZNSt12length_errorD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
LBB5_2:
Ltmp67:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh80, Lloh81
	.loh AdrpLdrGot	Lloh78, Lloh79
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp65-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp65
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.uleb128 Ltmp67-Lfunc_begin1            ;     jumps to Ltmp67
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp66              ;   Call between Ltmp66 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt12length_errorC1B8ue170006EPKc ; -- Begin function _ZNSt12length_errorC1B8ue170006EPKc
	.globl	__ZNSt12length_errorC1B8ue170006EPKc
	.weak_def_can_be_hidden	__ZNSt12length_errorC1B8ue170006EPKc
	.p2align	2
__ZNSt12length_errorC1B8ue170006EPKc:   ; @_ZNSt12length_errorC1B8ue170006EPKc
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__ZNSt11logic_errorC2EPKc
Lloh82:
	adrp	x8, __ZTVSt12length_error@GOTPAGE
Lloh83:
	ldr	x8, [x8, __ZTVSt12length_error@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh82, Lloh83
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZSt28__throw_bad_array_new_lengthB8ue170006v ; -- Begin function _ZSt28__throw_bad_array_new_lengthB8ue170006v
	.globl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.weak_def_can_be_hidden	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.p2align	2
__ZSt28__throw_bad_array_new_lengthB8ue170006v: ; @_ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt20bad_array_new_lengthC1Ev
Lloh84:
	adrp	x1, __ZTISt20bad_array_new_length@GOTPAGE
Lloh85:
	ldr	x1, [x1, __ZTISt20bad_array_new_length@GOTPAGEOFF]
Lloh86:
	adrp	x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGE
Lloh87:
	ldr	x2, [x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
	.loh AdrpLdrGot	Lloh86, Lloh87
	.loh AdrpLdrGot	Lloh84, Lloh85
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh88:
	adrp	x0, l_.str.17@PAGE
Lloh89:
	add	x0, x0, l_.str.17@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh88, Lloh89
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"8x8"

l_.str.1:                               ; @.str.1
	.asciz	"8x12"

l_.str.2:                               ; @.str.2
	.asciz	"4x16"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.main.kernels
l___const.main.kernels:
	.quad	l_.str
	.quad	__Z15microkernel_8x8iPKfS0_Pfi
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.quad	l_.str.1
	.quad	__Z16microkernel_8x12iPKfS0_Pfi
	.long	8                               ; 0x8
	.long	12                              ; 0xc
	.quad	l_.str.2
	.quad	__Z16microkernel_4x16iPKfS0_Pfi
	.long	4                               ; 0x4
	.long	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"results/day5.csv"

l_.str.5:                               ; @.str.5
	.asciz	"w"

l_.str.6:                               ; @.str.6
	.asciz	"kernel,kc,gflops,pct_of_peak\n"

l_.str.7:                               ; @.str.7
	.asciz	"\n%-8s %6s %10s %12s\n"

l_.str.8:                               ; @.str.8
	.asciz	"kernel"

l_.str.9:                               ; @.str.9
	.asciz	"kc"

l_.str.10:                              ; @.str.10
	.asciz	"GFLOPS"

l_.str.11:                              ; @.str.11
	.asciz	"% of peak"

l_.str.12:                              ; @.str.12
	.asciz	"%-8s %6d %10.2f %11.1f%%\n"

l_.str.13:                              ; @.str.13
	.asciz	"%s,%d,%.2f,%.1f\n"

l_.str.14:                              ; @.str.14
	.asciz	"check %-12s kc=%-4d rel_error=%.2e %s\n"

l_.str.15:                              ; @.str.15
	.asciz	"OK"

l_.str.16:                              ; @.str.16
	.asciz	"FAIL"

l_.str.17:                              ; @.str.17
	.asciz	"vector"

l_str:                                  ; @str
	.asciz	"\nCorrectness FAILED, not benchmarking."

.subsections_via_symbols
