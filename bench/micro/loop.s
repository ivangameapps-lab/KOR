	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"loop.cpp"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.section	.rdata,"dr"
	.p2align	6, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0                               # 0x0
	.quad	1                               # 0x1
	.quad	2                               # 0x2
	.quad	3                               # 0x3
	.quad	4                               # 0x4
	.quad	5                               # 0x5
	.quad	6                               # 0x6
	.quad	7                               # 0x7
	.globl	__real@0000000000000008
	.section	.rdata,"dr",discard,__real@0000000000000008
	.p2align	3, 0x0
__real@0000000000000008:
	.quad	8                               # 0x8
	.globl	__real@0000000000000010
	.section	.rdata,"dr",discard,__real@0000000000000010
	.p2align	3, 0x0
__real@0000000000000010:
	.quad	16                              # 0x10
	.globl	__real@0000000000000018
	.section	.rdata,"dr",discard,__real@0000000000000018
	.p2align	3, 0x0
__real@0000000000000018:
	.quad	24                              # 0x18
	.globl	__real@0000000000000020
	.section	.rdata,"dr",discard,__real@0000000000000020
	.p2align	3, 0x0
__real@0000000000000020:
	.quad	32                              # 0x20
	.globl	__real@0000000000000028
	.section	.rdata,"dr",discard,__real@0000000000000028
	.p2align	3, 0x0
__real@0000000000000028:
	.quad	40                              # 0x28
	.globl	__real@0000000000000030
	.section	.rdata,"dr",discard,__real@0000000000000030
	.p2align	3, 0x0
__real@0000000000000030:
	.quad	48                              # 0x30
	.globl	__real@0000000000000038
	.section	.rdata,"dr",discard,__real@0000000000000038
	.p2align	3, 0x0
__real@0000000000000038:
	.quad	56                              # 0x38
	.globl	__real@0000000000000040
	.section	.rdata,"dr",discard,__real@0000000000000040
	.p2align	3, 0x0
__real@0000000000000040:
	.quad	64                              # 0x40
	.globl	__real@0000000000000048
	.section	.rdata,"dr",discard,__real@0000000000000048
	.p2align	3, 0x0
__real@0000000000000048:
	.quad	72                              # 0x48
	.globl	__real@0000000000000050
	.section	.rdata,"dr",discard,__real@0000000000000050
	.p2align	3, 0x0
__real@0000000000000050:
	.quad	80                              # 0x50
	.globl	__real@0000000000000058
	.section	.rdata,"dr",discard,__real@0000000000000058
	.p2align	3, 0x0
__real@0000000000000058:
	.quad	88                              # 0x58
	.globl	__real@0000000000000060
	.section	.rdata,"dr",discard,__real@0000000000000060
	.p2align	3, 0x0
__real@0000000000000060:
	.quad	96                              # 0x60
	.globl	__real@0000000000000068
	.section	.rdata,"dr",discard,__real@0000000000000068
	.p2align	3, 0x0
__real@0000000000000068:
	.quad	104                             # 0x68
	.globl	__real@0000000000000070
	.section	.rdata,"dr",discard,__real@0000000000000070
	.p2align	3, 0x0
__real@0000000000000070:
	.quad	112                             # 0x70
	.globl	__real@0000000000000078
	.section	.rdata,"dr",discard,__real@0000000000000078
	.p2align	3, 0x0
__real@0000000000000078:
	.quad	120                             # 0x78
	.globl	__real@0000000000000080
	.section	.rdata,"dr",discard,__real@0000000000000080
	.p2align	3, 0x0
__real@0000000000000080:
	.quad	128                             # 0x80
	.globl	__real@0000000000000088
	.section	.rdata,"dr",discard,__real@0000000000000088
	.p2align	3, 0x0
__real@0000000000000088:
	.quad	136                             # 0x88
	.globl	__real@0000000000000090
	.section	.rdata,"dr",discard,__real@0000000000000090
	.p2align	3, 0x0
__real@0000000000000090:
	.quad	144                             # 0x90
	.globl	__real@0000000000000098
	.section	.rdata,"dr",discard,__real@0000000000000098
	.p2align	3, 0x0
__real@0000000000000098:
	.quad	152                             # 0x98
	.globl	__real@00000000000000a0
	.section	.rdata,"dr",discard,__real@00000000000000a0
	.p2align	3, 0x0
__real@00000000000000a0:
	.quad	160                             # 0xa0
	.text
	.globl	main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$456, %rsp                      # imm = 0x1C8
	.seh_stackalloc 456
	vmovdqa	%xmm15, 432(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm15, 432
	vmovdqa	%xmm14, 416(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm14, 416
	vmovdqa	%xmm13, 400(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm13, 400
	vmovdqa	%xmm12, 384(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm12, 384
	vmovdqa	%xmm11, 368(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm11, 368
	vmovdqa	%xmm10, 352(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm10, 352
	vmovdqa	%xmm9, 336(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm9, 336
	vmovdqa	%xmm8, 320(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm8, 320
	vmovdqa	%xmm7, 304(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm7, 304
	vmovdqa	%xmm6, 288(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm6, 288
	.seh_endprologue
	callq	_Query_perf_frequency
	movq	%rax, %rsi
	callq	_Query_perf_counter
	cmpq	$24000000, %rsi                 # imm = 0x16E3600
	je	.LBB0_3
# %bb.1:
	cmpq	$10000000, %rsi                 # imm = 0x989680
	jne	.LBB0_4
# %bb.2:
	imulq	$100, %rax, %rsi
	jmp	.LBB0_11
.LBB0_3:
	movabsq	$-5551535331153507085, %r8      # imm = 0xB2F4FC0794908CF3
	movq	%rax, %rcx
	imulq	%r8
	addq	%rcx, %rdx
	movq	%rdx, %rax
	shrq	$63, %rax
	sarq	$24, %rdx
	addq	%rax, %rdx
	imulq	$24000000, %rdx, %rax           # imm = 0x16E3600
	imulq	$1000000000, %rdx, %r9          # imm = 0x3B9ACA00
	subq	%rax, %rcx
	imulq	$1000000000, %rcx, %rcx         # imm = 0x3B9ACA00
	movq	%rcx, %rax
	imulq	%r8
	movq	%rdx, %rsi
	addq	%rcx, %rsi
	movq	%rsi, %rax
	shrq	$63, %rax
	sarq	$24, %rsi
	addq	%rax, %rsi
	addq	%r9, %rsi
	jmp	.LBB0_11
.LBB0_4:
	movq	%rax, %rcx
	orq	%rsi, %rcx
	shrq	$32, %rcx
	je	.LBB0_5
# %bb.6:
	cqto
	idivq	%rsi
	jmp	.LBB0_7
.LBB0_5:
                                        # kill: def $eax killed $eax killed $rax
	xorl	%edx, %edx
	divl	%esi
                                        # kill: def $edx killed $edx def $rdx
                                        # kill: def $eax killed $eax def $rax
.LBB0_7:
	imulq	$1000000000, %rax, %rcx         # imm = 0x3B9ACA00
	imulq	$1000000000, %rdx, %rax         # imm = 0x3B9ACA00
	movq	%rax, %rdx
	orq	%rsi, %rdx
	shrq	$32, %rdx
	je	.LBB0_8
# %bb.9:
	cqto
	idivq	%rsi
	movq	%rax, %rsi
	jmp	.LBB0_10
.LBB0_8:
                                        # kill: def $eax killed $eax killed $rax
	xorl	%edx, %edx
	divl	%esi
	movl	%eax, %esi
.LBB0_10:
	addq	%rcx, %rsi
.LBB0_11:
	vmovdqa64	.LCPI0_0(%rip), %zmm0   # zmm0 = [0,1,2,3,4,5,6,7]
	vpbroadcastq	__real@0000000000000008(%rip), %zmm1 # zmm1 = [8,8,8,8,8,8,8,8]
	vpbroadcastq	__real@0000000000000010(%rip), %zmm2 # zmm2 = [16,16,16,16,16,16,16,16]
	vpbroadcastq	__real@0000000000000018(%rip), %zmm3 # zmm3 = [24,24,24,24,24,24,24,24]
	vpbroadcastq	__real@0000000000000020(%rip), %zmm4 # zmm4 = [32,32,32,32,32,32,32,32]
	vpbroadcastq	__real@0000000000000028(%rip), %zmm5 # zmm5 = [40,40,40,40,40,40,40,40]
	vpbroadcastq	__real@0000000000000030(%rip), %zmm16 # zmm16 = [48,48,48,48,48,48,48,48]
	vpbroadcastq	__real@0000000000000038(%rip), %zmm17 # zmm17 = [56,56,56,56,56,56,56,56]
	vpbroadcastq	__real@0000000000000040(%rip), %zmm18 # zmm18 = [64,64,64,64,64,64,64,64]
	vpbroadcastq	__real@0000000000000048(%rip), %zmm19 # zmm19 = [72,72,72,72,72,72,72,72]
	vpbroadcastq	__real@0000000000000050(%rip), %zmm20 # zmm20 = [80,80,80,80,80,80,80,80]
	vpbroadcastq	__real@0000000000000058(%rip), %zmm21 # zmm21 = [88,88,88,88,88,88,88,88]
	vpbroadcastq	__real@0000000000000060(%rip), %zmm22 # zmm22 = [96,96,96,96,96,96,96,96]
	vpbroadcastq	__real@0000000000000068(%rip), %zmm23 # zmm23 = [104,104,104,104,104,104,104,104]
	vpbroadcastq	__real@0000000000000070(%rip), %zmm24 # zmm24 = [112,112,112,112,112,112,112,112]
	vpbroadcastq	__real@0000000000000078(%rip), %zmm25 # zmm25 = [120,120,120,120,120,120,120,120]
	vpbroadcastq	__real@0000000000000080(%rip), %zmm26 # zmm26 = [128,128,128,128,128,128,128,128]
	vpbroadcastq	__real@0000000000000088(%rip), %zmm27 # zmm27 = [136,136,136,136,136,136,136,136]
	vpbroadcastq	__real@0000000000000090(%rip), %zmm28 # zmm28 = [144,144,144,144,144,144,144,144]
	vpbroadcastq	__real@0000000000000098(%rip), %zmm29 # zmm29 = [152,152,152,152,152,152,152,152]
	vpbroadcastq	__real@00000000000000a0(%rip), %zmm30 # zmm30 = [160,160,160,160,160,160,160,160]
	movl	$20000000, %eax                 # imm = 0x1312D00
	vpxor	%xmm14, %xmm14, %xmm14
	vpxor	%xmm12, %xmm12, %xmm12
	vpxor	%xmm13, %xmm13, %xmm13
	vpxor	%xmm15, %xmm15, %xmm15
	.p2align	4
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	vpaddq	%zmm1, %zmm0, %zmm31
	vpaddq	%zmm0, %zmm0, %zmm8
	vpaddq	%zmm2, %zmm0, %zmm6
	vpaddq	%zmm3, %zmm0, %zmm7
	vpsrlq	$2, %zmm0, %zmm10
	addq	$-160, %rax
	vpaddq	%zmm31, %zmm31, %zmm9
	vpaddq	%zmm0, %zmm8, %zmm8
	vpaddq	%zmm6, %zmm6, %zmm11
	vpaddq	%zmm31, %zmm9, %zmm9
	vpsrlq	$2, %zmm31, %zmm31
	vpxorq	%zmm10, %zmm8, %zmm8
	vpaddq	%zmm6, %zmm11, %zmm10
	vpaddq	%zmm7, %zmm7, %zmm11
	vpsrlq	$2, %zmm6, %zmm6
	vpxorq	%zmm31, %zmm9, %zmm31
	vpaddq	%zmm4, %zmm0, %zmm9
	vpxorq	%zmm6, %zmm10, %zmm6
	vpaddq	%zmm14, %zmm8, %zmm8
	vpaddq	%zmm7, %zmm11, %zmm11
	vpsrlq	$2, %zmm7, %zmm7
	vpaddq	%zmm5, %zmm0, %zmm10
	vpaddq	%zmm9, %zmm9, %zmm14
	vpxorq	%zmm7, %zmm11, %zmm7
	vpaddq	%zmm12, %zmm31, %zmm31
	vpaddq	%zmm13, %zmm6, %zmm6
	vpaddq	%zmm16, %zmm0, %zmm11
	vpaddq	%zmm17, %zmm0, %zmm12
	vpaddq	%zmm9, %zmm14, %zmm13
	vpsrlq	$2, %zmm9, %zmm9
	vpaddq	%zmm10, %zmm10, %zmm14
	vpaddq	%zmm15, %zmm7, %zmm7
	vpaddq	%zmm12, %zmm12, %zmm15
	vpxorq	%zmm9, %zmm13, %zmm9
	vpaddq	%zmm11, %zmm11, %zmm13
	vpaddq	%zmm10, %zmm14, %zmm14
	vpsrlq	$2, %zmm10, %zmm10
	vpaddq	%zmm11, %zmm13, %zmm13
	vpsrlq	$2, %zmm11, %zmm11
	vpaddq	%zmm8, %zmm9, %zmm8
	vpaddq	%zmm12, %zmm15, %zmm9
	vpaddq	%zmm18, %zmm0, %zmm15
	vpxorq	%zmm10, %zmm14, %zmm10
	vpsrlq	$2, %zmm12, %zmm12
	vpaddq	%zmm15, %zmm15, %zmm14
	vpxorq	%zmm11, %zmm13, %zmm11
	vpaddq	%zmm19, %zmm0, %zmm13
	vpxorq	%zmm12, %zmm9, %zmm9
	vpsrlq	$2, %zmm15, %zmm12
	vpaddq	%zmm15, %zmm14, %zmm14
	vpaddq	%zmm13, %zmm13, %zmm15
	vpxorq	%zmm12, %zmm14, %zmm12
	vpaddq	%zmm13, %zmm15, %zmm14
	vpsrlq	$2, %zmm13, %zmm13
	vpxorq	%zmm13, %zmm14, %zmm13
	vpaddq	%zmm10, %zmm13, %zmm10
	vpaddq	%zmm20, %zmm0, %zmm13
	vpaddq	%zmm13, %zmm13, %zmm14
	vpaddq	%zmm31, %zmm10, %zmm31
	vpaddq	%zmm13, %zmm14, %zmm10
	vpsrlq	$2, %zmm13, %zmm13
	vpaddq	%zmm22, %zmm0, %zmm14
	vpxorq	%zmm13, %zmm10, %zmm10
	vpaddq	%zmm21, %zmm0, %zmm13
	vpaddq	%zmm11, %zmm10, %zmm10
	vpaddq	%zmm13, %zmm13, %zmm11
	vpaddq	%zmm13, %zmm11, %zmm11
	vpsrlq	$2, %zmm13, %zmm13
	vpaddq	%zmm6, %zmm10, %zmm10
	vpxorq	%zmm13, %zmm11, %zmm6
	vpaddq	%zmm14, %zmm14, %zmm13
	vpaddq	%zmm24, %zmm0, %zmm11
	vpaddq	%zmm9, %zmm6, %zmm6
	vpaddq	%zmm14, %zmm13, %zmm13
	vpaddq	%zmm23, %zmm0, %zmm9
	vpaddq	%zmm7, %zmm6, %zmm6
	vpsrlq	$2, %zmm14, %zmm7
	vpaddq	%zmm11, %zmm11, %zmm14
	vpxorq	%zmm7, %zmm13, %zmm7
	vpaddq	%zmm25, %zmm0, %zmm13
	vpaddq	%zmm12, %zmm7, %zmm7
	vpaddq	%zmm9, %zmm9, %zmm12
	vpaddq	%zmm9, %zmm12, %zmm12
	vpsrlq	$2, %zmm9, %zmm9
	vpaddq	%zmm8, %zmm7, %zmm7
	vpaddq	%zmm11, %zmm14, %zmm8
	vpsrlq	$2, %zmm11, %zmm11
	vpaddq	%zmm26, %zmm0, %zmm14
	vpxorq	%zmm9, %zmm12, %zmm9
	vpaddq	%zmm13, %zmm13, %zmm12
	vpxorq	%zmm11, %zmm8, %zmm8
	vpaddq	%zmm13, %zmm12, %zmm12
	vpsrlq	$2, %zmm13, %zmm13
	vpxorq	%zmm13, %zmm12, %zmm11
	vpaddq	%zmm14, %zmm14, %zmm13
	vpsrlq	$2, %zmm14, %zmm12
	vpaddq	%zmm14, %zmm13, %zmm13
	vpxorq	%zmm12, %zmm13, %zmm12
	vpaddq	%zmm27, %zmm0, %zmm13
	vpaddq	%zmm7, %zmm12, %zmm14
	vpaddq	%zmm13, %zmm13, %zmm12
	vpaddq	%zmm13, %zmm12, %zmm7
	vpsrlq	$2, %zmm13, %zmm12
	vpxorq	%zmm12, %zmm7, %zmm7
	vpaddq	%zmm9, %zmm7, %zmm7
	vpaddq	%zmm28, %zmm0, %zmm9
	vpaddq	%zmm31, %zmm7, %zmm12
	vpaddq	%zmm9, %zmm9, %zmm7
	vpaddq	%zmm9, %zmm7, %zmm31
	vpsrlq	$2, %zmm9, %zmm7
	vpxorq	%zmm7, %zmm31, %zmm31
	vpaddq	%zmm29, %zmm0, %zmm7
	vpaddq	%zmm30, %zmm0, %zmm0
	vpaddq	%zmm8, %zmm31, %zmm31
	vpaddq	%zmm7, %zmm7, %zmm8
	vpaddq	%zmm10, %zmm31, %zmm13
	vpaddq	%zmm7, %zmm8, %zmm31
	vpsrlq	$2, %zmm7, %zmm7
	vpxorq	%zmm7, %zmm31, %zmm31
	vpaddq	%zmm11, %zmm31, %zmm31
	vpaddq	%zmm6, %zmm31, %zmm15
	jne	.LBB0_12
# %bb.13:
	vmovdqu64	%zmm15, 32(%rsp)        # 64-byte Spill
	vmovdqu64	%zmm13, 96(%rsp)        # 64-byte Spill
	vmovdqu64	%zmm12, 160(%rsp)       # 64-byte Spill
	vmovdqu64	%zmm14, 224(%rsp)       # 64-byte Spill
	vzeroupper
	callq	_Query_perf_frequency
	movq	%rax, %rdi
	callq	_Query_perf_counter
	cmpq	$24000000, %rdi                 # imm = 0x16E3600
	je	.LBB0_17
# %bb.14:
	cmpq	$10000000, %rdi                 # imm = 0x989680
	jne	.LBB0_18
# %bb.15:
	imulq	$100, %rax, %rax
	jmp	.LBB0_16
.LBB0_17:
	movabsq	$-5551535331153507085, %r8      # imm = 0xB2F4FC0794908CF3
	movq	%rax, %rcx
	imulq	%r8
	addq	%rcx, %rdx
	movq	%rdx, %rax
	shrq	$63, %rax
	sarq	$24, %rdx
	addq	%rax, %rdx
	imulq	$24000000, %rdx, %rax           # imm = 0x16E3600
	imulq	$1000000000, %rdx, %r9          # imm = 0x3B9ACA00
	subq	%rax, %rcx
	imulq	$1000000000, %rcx, %rcx         # imm = 0x3B9ACA00
	movq	%rcx, %rax
	imulq	%r8
	movq	%rdx, %rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	shrq	$63, %rcx
	sarq	$24, %rax
	addq	%rcx, %rax
	addq	%r9, %rax
.LBB0_16:
	vmovdqu64	224(%rsp), %zmm0        # 64-byte Reload
	vmovdqu64	160(%rsp), %zmm1        # 64-byte Reload
	vmovdqu64	96(%rsp), %zmm2         # 64-byte Reload
	vmovdqu64	32(%rsp), %zmm3         # 64-byte Reload
	jmp	.LBB0_25
.LBB0_18:
	vmovdqu64	224(%rsp), %zmm0        # 64-byte Reload
	vmovdqu64	160(%rsp), %zmm1        # 64-byte Reload
	vmovdqu64	96(%rsp), %zmm2         # 64-byte Reload
	vmovdqu64	32(%rsp), %zmm3         # 64-byte Reload
	movq	%rax, %rcx
	orq	%rdi, %rcx
	shrq	$32, %rcx
	je	.LBB0_19
# %bb.20:
	cqto
	idivq	%rdi
	jmp	.LBB0_21
.LBB0_19:
                                        # kill: def $eax killed $eax killed $rax
	xorl	%edx, %edx
	divl	%edi
                                        # kill: def $edx killed $edx def $rdx
                                        # kill: def $eax killed $eax def $rax
.LBB0_21:
	imulq	$1000000000, %rax, %rcx         # imm = 0x3B9ACA00
	imulq	$1000000000, %rdx, %rax         # imm = 0x3B9ACA00
	movq	%rax, %rdx
	orq	%rdi, %rdx
	shrq	$32, %rdx
	je	.LBB0_22
# %bb.23:
	cqto
	idivq	%rdi
	jmp	.LBB0_24
.LBB0_22:
                                        # kill: def $eax killed $eax killed $rax
	xorl	%edx, %edx
	divl	%edi
                                        # kill: def $eax killed $eax def $rax
.LBB0_24:
	addq	%rcx, %rax
.LBB0_25:
	vpaddq	%zmm0, %zmm1, %zmm0
	subq	%rsi, %rax
	movabsq	$4835703278458516699, %rcx      # imm = 0x431BDE82D7B634DB
	vpaddq	%zmm0, %zmm2, %zmm0
	imulq	%rcx
	leaq	"?cout@std@@3V?$basic_ostream@DU?$char_traits@D@std@@@1@A"(%rip), %rcx
	vpaddq	%zmm0, %zmm3, %zmm0
	movq	%rdx, %rsi
	movq	%rdx, %rax
	leaq	"??_C@_08FPNBJDNJ@Result?3?5?$AA@"(%rip), %rdx
	shrq	$63, %rax
	sarq	$18, %rsi
	vextracti64x4	$1, %zmm0, %ymm1
	addq	%rax, %rsi
	vpaddq	%zmm1, %zmm0, %zmm0
	vextracti128	$1, %ymm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rdi
	vzeroupper
	callq	"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	movq	%rax, %rcx
	movq	%rdi, %rdx
	callq	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	leaq	"??_C@_09JFIKKFNB@?5?$HM?5Time?3?5?$AA@"(%rip), %rdx
	movq	%rax, %rcx
	callq	"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	movq	%rax, %rcx
	movq	%rsi, %rdx
	callq	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	leaq	"??_C@_04JNAIDGLL@?5ms?6?$AA@"(%rip), %rdx
	movq	%rax, %rcx
	callq	"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	vmovaps	288(%rsp), %xmm6                # 16-byte Reload
	vmovaps	304(%rsp), %xmm7                # 16-byte Reload
	vmovaps	320(%rsp), %xmm8                # 16-byte Reload
	vmovaps	336(%rsp), %xmm9                # 16-byte Reload
	vmovaps	352(%rsp), %xmm10               # 16-byte Reload
	vmovaps	368(%rsp), %xmm11               # 16-byte Reload
	vmovaps	384(%rsp), %xmm12               # 16-byte Reload
	vmovaps	400(%rsp), %xmm13               # 16-byte Reload
	vmovaps	416(%rsp), %xmm14               # 16-byte Reload
	vmovaps	432(%rsp), %xmm15               # 16-byte Reload
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$456, %rsp                      # imm = 0x1C8
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.globl	"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z" # -- Begin function ??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z
	.p2align	4
"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z": # @"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
.Lfunc_begin0:
.seh_proc "??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$160, %rsp
	.seh_stackalloc 160
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	%rcx, %r12
	movq	%rdx, %rcx
	movq	$-2, 24(%rbp)
	movq	%rdx, %rdi
	callq	strlen
	movq	%rax, %rsi
	movq	(%r12), %rax
	xorl	%r8d, %r8d
	movl	$0, %ebx
	movslq	4(%rax), %rdx
	movq	40(%r12,%rdx), %rcx
	movq	%r12, -8(%rbp)
	movq	%rcx, %r14
	subq	%rsi, %r14
	cmovgq	%r14, %rbx
	testq	%rcx, %rcx
	movq	72(%r12,%rdx), %rcx
	cmovleq	%r8, %rbx
	testq	%rcx, %rcx
	je	.LBB1_2
# %bb.1:
	movq	(%rcx), %rax
	callq	*8(%rax)
	movq	(%r12), %rax
	movslq	4(%rax), %rdx
.LBB1_2:
	cmpl	$0, 16(%r12,%rdx)
	je	.LBB1_4
# %bb.3:
	movb	$0, (%rbp)
	movl	$4, %r15d
	jmp	.LBB1_34
.LBB1_4:
	movq	80(%r12,%rdx), %rcx
	testq	%rcx, %rcx
	je	.LBB1_6
# %bb.5:
	cmpq	%r12, %rcx
	je	.LBB1_6
# %bb.8:
.Ltmp0:                                 # EH_LABEL
	callq	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	nop
.Ltmp1:                                 # EH_LABEL
# %bb.9:
	movq	(%r12), %rax
	movl	$4, %r15d
	movslq	4(%rax), %rcx
	cmpl	$0, 16(%r12,%rcx)
	sete	(%rbp)
	jne	.LBB1_34
	jmp	.LBB1_10
.LBB1_6:
	movb	$1, (%rbp)
.LBB1_10:
	movslq	4(%rax), %rax
	movl	$448, %ecx                      # imm = 0x1C0
	movq	%r12, 8(%rbp)                   # 8-byte Spill
	andl	24(%r12,%rax), %ecx
	cmpl	$64, %ecx
	je	.LBB1_17
# %bb.11:
	testq	%rbx, %rbx
	jg	.LBB1_12
	jmp	.LBB1_17
	.p2align	4
.LBB1_14:                               #   in Loop: Header=BB1_12 Depth=1
	decl	%r8d
	movl	%r8d, (%rdx)
	movq	64(%rcx), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
.LBB1_15:                               #   in Loop: Header=BB1_12 Depth=1
	decq	%r14
	jle	.LBB1_16
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	movq	(%r12), %rax
	movslq	4(%rax), %rax
	movq	72(%r12,%rax), %rcx
	movzbl	88(%r12,%rax), %eax
	movq	64(%rcx), %rdx
	cmpq	$0, (%rdx)
	je	.LBB1_20
# %bb.13:                               #   in Loop: Header=BB1_12 Depth=1
	movq	88(%rcx), %rdx
	movl	(%rdx), %r8d
	testl	%r8d, %r8d
	jg	.LBB1_14
.LBB1_20:                               #   in Loop: Header=BB1_12 Depth=1
	movq	(%rcx), %r8
	movzbl	%al, %edx
	movq	24(%r8), %rax
	movl	$0, 20(%rbp)
.Ltmp2:                                 # EH_LABEL
	callq	*%rax
	nop
.Ltmp3:                                 # EH_LABEL
# %bb.21:                               #   in Loop: Header=BB1_12 Depth=1
	movq	8(%rbp), %r12                   # 8-byte Reload
	cmpl	$-1, %eax
	jne	.LBB1_15
	jmp	.LBB1_32
.LBB1_16:
	movq	(%r12), %rax
	xorl	%ebx, %ebx
	movslq	4(%rax), %rax
.LBB1_17:
	movq	72(%r12,%rax), %rcx
	movq	(%rcx), %rax
	movq	72(%rax), %rax
	movl	$0, 20(%rbp)
.Ltmp4:                                 # EH_LABEL
	movq	%rdi, %rdx
	movq	%rsi, %r8
	callq	*%rax
	nop
.Ltmp5:                                 # EH_LABEL
# %bb.18:
	xorl	%r15d, %r15d
	cmpq	%rsi, %rax
	setne	%r15b
	shll	$2, %r15d
	cmpq	%rsi, %rax
	jne	.LBB1_19
# %bb.22:
	movq	8(%rbp), %r12                   # 8-byte Reload
	testq	%rbx, %rbx
	jg	.LBB1_23
	jmp	.LBB1_33
	.p2align	4
.LBB1_25:                               #   in Loop: Header=BB1_23 Depth=1
	decl	%r8d
	movl	%r8d, (%rdx)
	movq	64(%rcx), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
.LBB1_26:                               #   in Loop: Header=BB1_23 Depth=1
	decq	%rbx
	jle	.LBB1_33
.LBB1_23:                               # =>This Inner Loop Header: Depth=1
	movq	(%r12), %rax
	movslq	4(%rax), %rax
	movq	72(%r12,%rax), %rcx
	movzbl	88(%r12,%rax), %eax
	movq	64(%rcx), %rdx
	cmpq	$0, (%rdx)
	je	.LBB1_30
# %bb.24:                               #   in Loop: Header=BB1_23 Depth=1
	movq	88(%rcx), %rdx
	movl	(%rdx), %r8d
	testl	%r8d, %r8d
	jg	.LBB1_25
.LBB1_30:                               #   in Loop: Header=BB1_23 Depth=1
	movq	(%rcx), %r8
	movzbl	%al, %edx
	movq	24(%r8), %rax
	movl	%r15d, 20(%rbp)
.Ltmp6:                                 # EH_LABEL
	callq	*%rax
	nop
.Ltmp7:                                 # EH_LABEL
# %bb.31:                               #   in Loop: Header=BB1_23 Depth=1
	movq	8(%rbp), %r12                   # 8-byte Reload
	cmpl	$-1, %eax
	jne	.LBB1_26
.LBB1_32:
	movl	$4, %r15d
	jmp	.LBB1_33
.LBB1_19:
	movq	8(%rbp), %r12                   # 8-byte Reload
.LBB1_33:
	movq	(%r12), %rax
	movslq	4(%rax), %rax
	movq	$0, 40(%r12,%rax)
.LBB1_34:
	movq	(%r12), %rax
	xorl	%ecx, %ecx
	movslq	4(%rax), %rax
	orl	16(%r12,%rax), %r15d
	cmpq	$0, 72(%r12,%rax)
	sete	%cl
	andl	$23, %r15d
	shll	$2, %ecx
	orl	%ecx, %r15d
	movl	%r15d, 16(%r12,%rax)
	andl	20(%r12,%rax), %r15d
	jne	.LBB1_35
# %bb.38:
	callq	"?uncaught_exception@std@@YA_NXZ"
	movq	-8(%rbp), %rsi
	testb	%al, %al
	jne	.LBB1_40
# %bb.39:
	movq	%rsi, %rcx
	callq	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.LBB1_40:
	movq	(%rsi), %rax
	movslq	4(%rax), %rax
	movq	72(%rsi,%rax), %rcx
	testq	%rcx, %rcx
	je	.LBB1_42
# %bb.41:
	movq	(%rcx), %rax
.Ltmp14:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp15:                                # EH_LABEL
.LBB1_42:
	movq	%r12, %rax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB1_35:
	testb	$2, %r15b
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rax
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rcx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	movl	$1, %edx
	cmoveq	%rax, %rcx
	testb	$4, %r15b
	cmoveq	%rcx, %rsi
	leaq	-48(%rbp), %rcx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	vmovups	-48(%rbp), %xmm0
	vmovaps	%xmm0, -32(%rbp)
.Ltmp10:                                # EH_LABEL
	leaq	-88(%rbp), %rcx
	leaq	-32(%rbp), %rdx
	movq	%rsi, %r8
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	nop
.Ltmp11:                                # EH_LABEL
# %bb.36:
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, -88(%rbp)
.Ltmp12:                                # EH_LABEL
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	leaq	-88(%rbp), %rcx
	callq	_CxxThrowException
	nop
.Ltmp13:                                # EH_LABEL
# %bb.37:
.LBB1_29:                               # Block address taken
$ehgcr_1_29:
	movl	20(%rbp), %r15d
	movq	8(%rbp), %r12                   # 8-byte Reload
	jmp	.LBB1_34
	.seh_handlerdata
	.long	"$cppxdata$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_endproc
	.def	"?dtor$7@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$7@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA":
.seh_proc "?dtor$7@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"
.LBB1_7:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	-8(%rbp), %rcx
	callq	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_endproc
	.def	"?catch$27@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?catch$27@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA":
.seh_proc "?catch$27@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"
	.seh_handler __CxxFrameHandler3, @unwind, @except
.LBB1_27:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rdx                   # 8-byte Reload
	movq	(%rdx), %rax
	movslq	4(%rax), %rcx
	addq	%rdx, %rcx
.Ltmp8:                                 # EH_LABEL
	movl	$4, %edx
	movb	$1, %r8b
	callq	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
	nop
.Ltmp9:                                 # EH_LABEL
# %bb.28:
	leaq	.LBB1_29(%rip), %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CATCHRET
	.seh_handlerdata
	.long	"$cppxdata$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_endproc
	.def	"?dtor$43@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$43@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA":
.seh_proc "?dtor$43@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"
.LBB1_43:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	-8(%rbp), %rcx
	callq	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_endproc
	.def	"?dtor$44@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$44@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA":
.seh_proc "?dtor$44@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"
.LBB1_44:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end0:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z",unique,0
	.p2align	2, 0x0
"$cppxdata$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z":
	.long	429065506                       # MagicNumber
	.long	5                               # MaxState
	.long	"$stateUnwindMap$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL # UnwindMap
	.long	1                               # NumTryBlocks
	.long	"$tryMap$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL # TryBlockMap
	.long	7                               # IPMapEntries
	.long	"$ip2state$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL # IPToStateXData
	.long	152                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z":
	.long	-1                              # ToState
	.long	"?dtor$7@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$44@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$43@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"@IMGREL # Action
	.long	2                               # ToState
	.long	0                               # Action
	.long	2                               # ToState
	.long	0                               # Action
"$tryMap$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z":
	.long	3                               # TryLow
	.long	3                               # TryHigh
	.long	4                               # CatchHigh
	.long	1                               # NumCatches
	.long	"$handlerMap$0$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"@IMGREL # HandlerArray
"$handlerMap$0$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z":
	.long	64                              # Adjectives
	.long	0                               # Type
	.long	0                               # CatchObjOffset
	.long	"?catch$27@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"@IMGREL # Handler
	.long	104                             # ParentFrameOffset
"$ip2state$??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z":
	.long	.Lfunc_begin0@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp0@IMGREL                   # IP
	.long	0                               # ToState
	.long	.Ltmp2@IMGREL                   # IP
	.long	3                               # ToState
	.long	.Ltmp14@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp10@IMGREL                  # IP
	.long	2                               # ToState
	.long	.Ltmp13@IMGREL                  # IP
	.long	-1                              # ToState
	.long	"?catch$27@?0???$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z@4HA"@IMGREL # IP
	.long	4                               # ToState
	.section	.text,"xr",discard,"??$?6U?$char_traits@D@std@@@std@@YAAEAV?$basic_ostream@DU?$char_traits@D@std@@@0@AEAV10@PEBD@Z"
                                        # -- End function
	.def	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.globl	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z" # -- Begin function ??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z
	.p2align	4
"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z": # @"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
.Lfunc_begin1:
.seh_proc "??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$200, %rsp
	.seh_stackalloc 200
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	$-2, 64(%rbp)
	movq	%rcx, 32(%rbp)
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	movq	(%rcx), %rax
	movslq	4(%rax), %rdx
	movq	72(%rcx,%rdx), %rcx
	testq	%rcx, %rcx
	je	.LBB2_2
# %bb.1:
	movq	(%rcx), %rax
	callq	*8(%rax)
	movq	(%rdi), %rax
	movslq	4(%rax), %rdx
.LBB2_2:
	cmpl	$0, 16(%rdi,%rdx)
	movq	%rdi, 48(%rbp)                  # 8-byte Spill
	je	.LBB2_7
# %bb.3:
	movb	$0, 40(%rbp)
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	jmp	.LBB2_4
.LBB2_7:
	movq	80(%rdi,%rdx), %rcx
	testq	%rcx, %rcx
	je	.LBB2_9
# %bb.8:
	cmpq	%rdi, %rcx
	je	.LBB2_9
# %bb.11:
.Ltmp16:                                # EH_LABEL
	callq	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	nop
.Ltmp17:                                # EH_LABEL
# %bb.12:
	movq	(%rdi), %rax
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	movslq	4(%rax), %rcx
	cmpl	$0, 16(%rdi,%rcx)
	sete	40(%rbp)
	jne	.LBB2_4
	jmp	.LBB2_13
.LBB2_9:
	movb	$1, 40(%rbp)
.LBB2_13:
	movslq	4(%rax), %rax
	movq	48(%rbp), %rbx                  # 8-byte Reload
	movq	64(%rbx,%rax), %rax
	movq	8(%rax), %rcx
	movq	%rcx, -16(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp18:                                # EH_LABEL
	leaq	-24(%rbp), %rcx
	callq	"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	nop
.Ltmp19:                                # EH_LABEL
# %bb.14:
	movq	-16(%rbp), %rcx
	movq	%rax, %rdi
	testq	%rcx, %rcx
	je	.LBB2_17
# %bb.15:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB2_17
# %bb.16:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB2_17:
	movq	(%rbx), %rax
	movslq	4(%rax), %rax
	leaq	(%rbx,%rax), %r9
	movzbl	88(%rbx,%rax), %ecx
	movq	72(%rbx,%rax), %rax
	movb	$0, 16(%rbp)
	movq	%rax, 24(%rbp)
	movq	(%rdi), %rax
	movq	48(%rax), %rax
.Ltmp20:                                # EH_LABEL
	leaq	-64(%rbp), %rdx
	leaq	16(%rbp), %r8
	movb	%cl, 32(%rsp)
	movq	%rdi, %rcx
	movq	%rsi, 40(%rsp)
	callq	*%rax
	nop
.Ltmp21:                                # EH_LABEL
# %bb.18:
	movzbl	-64(%rbp), %eax
	shll	$2, %eax
	movl	%eax, 60(%rbp)                  # 4-byte Spill
.LBB2_4:                                # Block address taken
$ehgcr_2_4:
	movq	48(%rbp), %rsi                  # 8-byte Reload
	movl	60(%rbp), %edx                  # 4-byte Reload
	xorl	%ecx, %ecx
	movq	(%rsi), %rax
	movslq	4(%rax), %rax
	orl	16(%rsi,%rax), %edx
	cmpq	$0, 72(%rsi,%rax)
	sete	%cl
	andl	$23, %edx
	shll	$2, %ecx
	orl	%ecx, %edx
	movl	%edx, 16(%rsi,%rax)
	andl	20(%rsi,%rax), %edx
	jne	.LBB2_5
# %bb.26:
	callq	"?uncaught_exception@std@@YA_NXZ"
	testb	%al, %al
	jne	.LBB2_28
# %bb.27:
	movq	32(%rbp), %rcx
	callq	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.LBB2_28:
	movq	32(%rbp), %rax
	movq	(%rax), %rcx
	movslq	4(%rcx), %rcx
	movq	72(%rax,%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB2_30
# %bb.29:
	movq	(%rcx), %rax
.Ltmp28:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp29:                                # EH_LABEL
.LBB2_30:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$200, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB2_5:
	testb	$2, %dl
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rax
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rcx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	cmoveq	%rax, %rcx
	testb	$4, %dl
	movl	$1, %edx
	cmoveq	%rcx, %rsi
	leaq	-80(%rbp), %rcx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	vmovups	-80(%rbp), %xmm0
	vmovaps	%xmm0, -48(%rbp)
.Ltmp24:                                # EH_LABEL
	leaq	-24(%rbp), %rcx
	leaq	-48(%rbp), %rdx
	movq	%rsi, %r8
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	nop
.Ltmp25:                                # EH_LABEL
# %bb.6:
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, -24(%rbp)
.Ltmp26:                                # EH_LABEL
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	leaq	-24(%rbp), %rcx
	callq	_CxxThrowException
	nop
.Ltmp27:                                # EH_LABEL
# %bb.25:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.def	"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA":
.seh_proc "?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"
.LBB2_10:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	32(%rbp), %rcx
	callq	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.def	"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA":
.seh_proc "?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"
.LBB2_19:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	-16(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB2_22
# %bb.20:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB2_22
# %bb.21:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB2_22:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.def	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA":
.seh_proc "?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"
	.seh_handler __CxxFrameHandler3, @unwind, @except
.LBB2_23:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	48(%rbp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rax
	movslq	4(%rax), %rcx
	addq	%rdx, %rcx
.Ltmp22:                                # EH_LABEL
	movl	$4, %edx
	movb	$1, %r8b
	callq	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
	nop
.Ltmp23:                                # EH_LABEL
# %bb.24:
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	leaq	.LBB2_4(%rip), %rax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CATCHRET
	.seh_handlerdata
	.long	"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.def	"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA":
.seh_proc "?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"
.LBB2_31:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	32(%rbp), %rcx
	callq	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.def	"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA":
.seh_proc "?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"
.LBB2_32:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end1:
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z",unique,1
	.p2align	2, 0x0
"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z":
	.long	429065506                       # MagicNumber
	.long	6                               # MaxState
	.long	"$stateUnwindMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL # UnwindMap
	.long	1                               # NumTryBlocks
	.long	"$tryMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL # TryBlockMap
	.long	10                              # IPMapEntries
	.long	"$ip2state$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL # IPToStateXData
	.long	192                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z":
	.long	-1                              # ToState
	.long	"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # Action
	.long	2                               # ToState
	.long	"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # Action
	.long	2                               # ToState
	.long	0                               # Action
	.long	2                               # ToState
	.long	0                               # Action
"$tryMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z":
	.long	4                               # TryLow
	.long	4                               # TryHigh
	.long	5                               # CatchHigh
	.long	1                               # NumCatches
	.long	"$handlerMap$0$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"@IMGREL # HandlerArray
"$handlerMap$0$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z":
	.long	64                              # Adjectives
	.long	0                               # Type
	.long	0                               # CatchObjOffset
	.long	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # Handler
	.long	104                             # ParentFrameOffset
"$ip2state$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z":
	.long	.Lfunc_begin1@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp16@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp17@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp18@IMGREL                  # IP
	.long	3                               # ToState
	.long	.Ltmp19@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp20@IMGREL                  # IP
	.long	4                               # ToState
	.long	.Ltmp28@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp24@IMGREL                  # IP
	.long	2                               # ToState
	.long	.Ltmp27@IMGREL                  # IP
	.long	-1                              # ToState
	.long	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z@4HA"@IMGREL # IP
	.long	5                               # ToState
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_K@Z"
                                        # -- End function
	.def	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.globl	"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z" # -- Begin function ??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z
	.p2align	4
"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z": # @"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
.Lfunc_begin2:
.seh_proc "??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$200, %rsp
	.seh_stackalloc 200
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	$-2, 64(%rbp)
	movq	%rcx, 32(%rbp)
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	movq	(%rcx), %rax
	movslq	4(%rax), %rdx
	movq	72(%rcx,%rdx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_2
# %bb.1:
	movq	(%rcx), %rax
	callq	*8(%rax)
	movq	(%rdi), %rax
	movslq	4(%rax), %rdx
.LBB3_2:
	cmpl	$0, 16(%rdi,%rdx)
	movq	%rdi, 48(%rbp)                  # 8-byte Spill
	je	.LBB3_7
# %bb.3:
	movb	$0, 40(%rbp)
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	jmp	.LBB3_4
.LBB3_7:
	movq	80(%rdi,%rdx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_9
# %bb.8:
	cmpq	%rdi, %rcx
	je	.LBB3_9
# %bb.11:
.Ltmp30:                                # EH_LABEL
	callq	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	nop
.Ltmp31:                                # EH_LABEL
# %bb.12:
	movq	(%rdi), %rax
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	movslq	4(%rax), %rcx
	cmpl	$0, 16(%rdi,%rcx)
	sete	40(%rbp)
	jne	.LBB3_4
	jmp	.LBB3_13
.LBB3_9:
	movb	$1, 40(%rbp)
.LBB3_13:
	movslq	4(%rax), %rax
	movq	48(%rbp), %rbx                  # 8-byte Reload
	movq	64(%rbx,%rax), %rax
	movq	8(%rax), %rcx
	movq	%rcx, -16(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp32:                                # EH_LABEL
	leaq	-24(%rbp), %rcx
	callq	"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	nop
.Ltmp33:                                # EH_LABEL
# %bb.14:
	movq	-16(%rbp), %rcx
	movq	%rax, %rdi
	testq	%rcx, %rcx
	je	.LBB3_17
# %bb.15:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB3_17
# %bb.16:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB3_17:
	movq	(%rbx), %rax
	movslq	4(%rax), %rax
	leaq	(%rbx,%rax), %r9
	movzbl	88(%rbx,%rax), %ecx
	movq	72(%rbx,%rax), %rax
	movb	$0, 16(%rbp)
	movq	%rax, 24(%rbp)
	movq	(%rdi), %rax
	movq	56(%rax), %rax
.Ltmp34:                                # EH_LABEL
	leaq	-64(%rbp), %rdx
	leaq	16(%rbp), %r8
	movb	%cl, 32(%rsp)
	movq	%rdi, %rcx
	movq	%rsi, 40(%rsp)
	callq	*%rax
	nop
.Ltmp35:                                # EH_LABEL
# %bb.18:
	movzbl	-64(%rbp), %eax
	shll	$2, %eax
	movl	%eax, 60(%rbp)                  # 4-byte Spill
.LBB3_4:                                # Block address taken
$ehgcr_3_4:
	movq	48(%rbp), %rsi                  # 8-byte Reload
	movl	60(%rbp), %edx                  # 4-byte Reload
	xorl	%ecx, %ecx
	movq	(%rsi), %rax
	movslq	4(%rax), %rax
	orl	16(%rsi,%rax), %edx
	cmpq	$0, 72(%rsi,%rax)
	sete	%cl
	andl	$23, %edx
	shll	$2, %ecx
	orl	%ecx, %edx
	movl	%edx, 16(%rsi,%rax)
	andl	20(%rsi,%rax), %edx
	jne	.LBB3_5
# %bb.26:
	callq	"?uncaught_exception@std@@YA_NXZ"
	testb	%al, %al
	jne	.LBB3_28
# %bb.27:
	movq	32(%rbp), %rcx
	callq	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.LBB3_28:
	movq	32(%rbp), %rax
	movq	(%rax), %rcx
	movslq	4(%rcx), %rcx
	movq	72(%rax,%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB3_30
# %bb.29:
	movq	(%rcx), %rax
.Ltmp42:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp43:                                # EH_LABEL
.LBB3_30:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$200, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB3_5:
	testb	$2, %dl
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rax
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rcx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	cmoveq	%rax, %rcx
	testb	$4, %dl
	movl	$1, %edx
	cmoveq	%rcx, %rsi
	leaq	-80(%rbp), %rcx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	vmovups	-80(%rbp), %xmm0
	vmovaps	%xmm0, -48(%rbp)
.Ltmp38:                                # EH_LABEL
	leaq	-24(%rbp), %rcx
	leaq	-48(%rbp), %rdx
	movq	%rsi, %r8
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	nop
.Ltmp39:                                # EH_LABEL
# %bb.6:
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, -24(%rbp)
.Ltmp40:                                # EH_LABEL
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	leaq	-24(%rbp), %rcx
	callq	_CxxThrowException
	nop
.Ltmp41:                                # EH_LABEL
# %bb.25:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.def	"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA":
.seh_proc "?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"
.LBB3_10:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	32(%rbp), %rcx
	callq	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.def	"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA":
.seh_proc "?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"
.LBB3_19:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	-16(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB3_22
# %bb.20:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB3_22
# %bb.21:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB3_22:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.def	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA":
.seh_proc "?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"
	.seh_handler __CxxFrameHandler3, @unwind, @except
.LBB3_23:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	48(%rbp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rax
	movslq	4(%rax), %rcx
	addq	%rdx, %rcx
.Ltmp36:                                # EH_LABEL
	movl	$4, %edx
	movb	$1, %r8b
	callq	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
	nop
.Ltmp37:                                # EH_LABEL
# %bb.24:
	movl	$0, 60(%rbp)                    # 4-byte Folded Spill
	leaq	.LBB3_4(%rip), %rax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CATCHRET
	.seh_handlerdata
	.long	"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.def	"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA":
.seh_proc "?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"
.LBB3_31:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	32(%rbp), %rcx
	callq	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.def	"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA":
.seh_proc "?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"
.LBB3_32:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end2:
	.seh_handlerdata
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z",unique,2
	.p2align	2, 0x0
"$cppxdata$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z":
	.long	429065506                       # MagicNumber
	.long	6                               # MaxState
	.long	"$stateUnwindMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL # UnwindMap
	.long	1                               # NumTryBlocks
	.long	"$tryMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL # TryBlockMap
	.long	10                              # IPMapEntries
	.long	"$ip2state$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL # IPToStateXData
	.long	192                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z":
	.long	-1                              # ToState
	.long	"?dtor$10@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$32@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$31@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # Action
	.long	2                               # ToState
	.long	"?dtor$19@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # Action
	.long	2                               # ToState
	.long	0                               # Action
	.long	2                               # ToState
	.long	0                               # Action
"$tryMap$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z":
	.long	4                               # TryLow
	.long	4                               # TryHigh
	.long	5                               # CatchHigh
	.long	1                               # NumCatches
	.long	"$handlerMap$0$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"@IMGREL # HandlerArray
"$handlerMap$0$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z":
	.long	64                              # Adjectives
	.long	0                               # Type
	.long	0                               # CatchObjOffset
	.long	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # Handler
	.long	104                             # ParentFrameOffset
"$ip2state$??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z":
	.long	.Lfunc_begin2@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp30@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp31@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp32@IMGREL                  # IP
	.long	3                               # ToState
	.long	.Ltmp33@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp34@IMGREL                  # IP
	.long	4                               # ToState
	.long	.Ltmp42@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp38@IMGREL                  # IP
	.long	2                               # ToState
	.long	.Ltmp41@IMGREL                  # IP
	.long	-1                              # ToState
	.long	"?catch$23@?0???6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z@4HA"@IMGREL # IP
	.long	5                               # ToState
	.section	.text,"xr",discard,"??6?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV01@_J@Z"
                                        # -- End function
	.def	"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ"
	.globl	"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ" # -- Begin function ??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ
	.p2align	4
"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ": # @"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ"
# %bb.0:
	movq	$0, "?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"(%rip)
	retq
                                        # -- End function
	.def	"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ"
	.globl	"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ" # -- Begin function ??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ
	.p2align	4
"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ": # @"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ"
# %bb.0:
	movq	$0, "?id@?$numpunct@D@std@@2V0locale@2@A"(%rip)
	retq
                                        # -- End function
	.def	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
	.globl	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z" # -- Begin function ?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z
	.p2align	4
"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z": # @"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
.seh_proc "?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$96, %rsp
	.seh_stackalloc 96
	.seh_endprologue
	orl	16(%rcx), %edx
	xorl	%eax, %eax
	cmpq	$0, 72(%rcx)
	sete	%al
	andl	$23, %edx
	shll	$2, %eax
	orl	%eax, %edx
	movl	%edx, 16(%rcx)
	andl	20(%rcx), %edx
	jne	.LBB6_1
# %bb.3:
	.seh_startepilogue
	addq	$96, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB6_1:
	testb	%r8b, %r8b
	je	.LBB6_2
# %bb.4:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	callq	_CxxThrowException
.LBB6_2:
	testb	$2, %dl
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rax
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rcx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	leaq	40(%rsp), %rdi
	cmoveq	%rax, %rcx
	testb	$4, %dl
	movl	$1, %edx
	cmoveq	%rcx, %rsi
	movq	%rdi, %rcx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	leaq	56(%rsp), %rbx
	movq	%rsi, %rdx
	movq	%rdi, %r8
	movq	%rbx, %rcx
	callq	"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z"
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	movq	%rbx, %rcx
	callq	_CxxThrowException
	int3
	.seh_endproc
                                        # -- End function
	.def	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.globl	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ" # -- Begin function ??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ
	.p2align	4
"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ": # @"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
.Lfunc_begin3:
.seh_proc "??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	callq	"?uncaught_exception@std@@YA_NXZ"
	testb	%al, %al
	jne	.LBB7_2
# %bb.1:
	movq	(%rsi), %rcx
	callq	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.LBB7_2:
	movq	(%rsi), %rax
	movq	(%rax), %rcx
	movslq	4(%rcx), %rcx
	movq	72(%rax,%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB7_4
# %bb.3:
	movq	(%rcx), %rax
.Ltmp44:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp45:                                # EH_LABEL
.LBB7_4:
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL
	.section	.text,"xr",discard,"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_endproc
	.def	"?dtor$5@?0???1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$5@?0???1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA":
.seh_proc "?dtor$5@?0???1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA"
.LBB7_5:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end3:
	.seh_handlerdata
	.section	.text,"xr",discard,"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ",unique,3
	.p2align	2, 0x0
"$cppxdata$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	-1                              # ToState
	.long	"?dtor$5@?0???1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA"@IMGREL # Action
"$ip2state$??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	.Lfunc_begin3@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp44@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp45@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
                                        # -- End function
	.def	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.globl	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ" # -- Begin function ?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ
	.p2align	4
"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ": # @"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
.Lfunc_begin4:
.seh_proc "?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$160, %rsp
	.seh_stackalloc 160
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	$-2, 24(%rbp)
	movq	%rcx, %rdi
	movq	(%rcx), %rax
	movslq	4(%rax), %rax
	movq	72(%rcx,%rax), %rsi
	testq	%rsi, %rsi
	je	.LBB8_7
# %bb.1:
	movq	%rdi, (%rbp)
	movq	%rsi, %rcx
	movq	(%rsi), %rax
	callq	*8(%rax)
	movq	(%rdi), %rax
	movslq	4(%rax), %rax
	cmpl	$0, 16(%rdi,%rax)
	je	.LBB8_8
# %bb.2:
	movb	$0, 8(%rbp)
	jmp	.LBB8_3
.LBB8_8:
	movq	80(%rdi,%rax), %rcx
	testq	%rcx, %rcx
	je	.LBB8_10
# %bb.9:
	cmpq	%rdi, %rcx
	je	.LBB8_10
# %bb.12:
.Ltmp46:                                # EH_LABEL
	callq	"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	nop
.Ltmp47:                                # EH_LABEL
# %bb.13:
	movq	(%rdi), %rax
	movslq	4(%rax), %rax
	cmpl	$0, 16(%rdi,%rax)
	sete	8(%rbp)
	jne	.LBB8_3
	jmp	.LBB8_14
.LBB8_10:
	movb	$1, 8(%rbp)
.LBB8_14:
	movq	(%rsi), %rax
	movq	%rdi, -8(%rbp)                  # 8-byte Spill
.Ltmp48:                                # EH_LABEL
	movq	%rsi, %rcx
	callq	*104(%rax)
	nop
.Ltmp49:                                # EH_LABEL
# %bb.15:
	xorl	%ecx, %ecx
	cmpl	$-1, %eax
	sete	%cl
	shll	$2, %ecx
	movl	%ecx, 20(%rbp)                  # 4-byte Spill
.LBB8_16:                               # Block address taken
$ehgcr_8_16:
	movq	-8(%rbp), %rdi                  # 8-byte Reload
	xorl	%edx, %edx
	movq	(%rdi), %rax
	movslq	4(%rax), %rcx
	cmpq	$0, 72(%rdi,%rcx)
	movl	16(%rdi,%rcx), %eax
	sete	%dl
	andl	$23, %eax
	shll	$2, %edx
	orl	%edx, %eax
	orl	20(%rbp), %eax                  # 4-byte Folded Reload
	movl	%eax, 16(%rdi,%rcx)
	andl	20(%rdi,%rcx), %eax
	jne	.LBB8_17
.LBB8_3:
	callq	"?uncaught_exception@std@@YA_NXZ"
	movq	(%rbp), %rsi
	testb	%al, %al
	jne	.LBB8_5
# %bb.4:
	movq	%rsi, %rcx
	callq	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.LBB8_5:
	movq	(%rsi), %rax
	movslq	4(%rax), %rax
	movq	72(%rsi,%rax), %rcx
	testq	%rcx, %rcx
	je	.LBB8_7
# %bb.6:
	movq	(%rcx), %rax
.Ltmp56:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp57:                                # EH_LABEL
.LBB8_7:
	movq	%rdi, %rax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB8_17:
	testb	$2, %al
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rcx
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rdx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	cmoveq	%rcx, %rdx
	testb	$4, %al
	leaq	-48(%rbp), %rcx
	cmoveq	%rdx, %rsi
	movl	$1, %edx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	vmovups	-48(%rbp), %xmm0
	vmovaps	%xmm0, -32(%rbp)
.Ltmp52:                                # EH_LABEL
	leaq	-88(%rbp), %rcx
	leaq	-32(%rbp), %rdx
	movq	%rsi, %r8
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	nop
.Ltmp53:                                # EH_LABEL
# %bb.18:
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, -88(%rbp)
.Ltmp54:                                # EH_LABEL
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	leaq	-88(%rbp), %rcx
	callq	_CxxThrowException
	nop
.Ltmp55:                                # EH_LABEL
# %bb.19:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_endproc
	.def	"?dtor$11@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$11@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA":
.seh_proc "?dtor$11@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"
.LBB8_11:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	%rbp, %rcx
	callq	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_endproc
	.def	"?catch$20@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?catch$20@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA":
.seh_proc "?catch$20@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"
	.seh_handler __CxxFrameHandler3, @unwind, @except
.LBB8_20:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	-8(%rbp), %rdx                  # 8-byte Reload
	movq	(%rdx), %rax
	movslq	4(%rax), %rcx
	addq	%rdx, %rcx
.Ltmp50:                                # EH_LABEL
	movl	$4, %edx
	movb	$1, %r8b
	callq	"?setstate@?$basic_ios@DU?$char_traits@D@std@@@std@@QEAAXH_N@Z"
	nop
.Ltmp51:                                # EH_LABEL
# %bb.21:
	movl	$0, 20(%rbp)                    # 4-byte Folded Spill
	leaq	.LBB8_16(%rip), %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CATCHRET
	.seh_handlerdata
	.long	"$cppxdata$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_endproc
	.def	"?dtor$22@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$22@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA":
.seh_proc "?dtor$22@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"
.LBB8_22:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	%rbp, %rcx
	callq	"??1sentry@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_endproc
	.def	"?dtor$23@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$23@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA":
.seh_proc "?dtor$23@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"
.LBB8_23:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end4:
	.seh_handlerdata
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ",unique,4
	.p2align	2, 0x0
"$cppxdata$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ":
	.long	429065506                       # MagicNumber
	.long	5                               # MaxState
	.long	"$stateUnwindMap$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL # UnwindMap
	.long	1                               # NumTryBlocks
	.long	"$tryMap$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL # TryBlockMap
	.long	7                               # IPMapEntries
	.long	"$ip2state$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL # IPToStateXData
	.long	152                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ":
	.long	-1                              # ToState
	.long	"?dtor$11@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$22@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"@IMGREL # Action
	.long	1                               # ToState
	.long	0                               # Action
	.long	1                               # ToState
	.long	0                               # Action
	.long	-1                              # ToState
	.long	"?dtor$23@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"@IMGREL # Action
"$tryMap$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ":
	.long	2                               # TryLow
	.long	2                               # TryHigh
	.long	3                               # CatchHigh
	.long	1                               # NumCatches
	.long	"$handlerMap$0$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"@IMGREL # HandlerArray
"$handlerMap$0$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ":
	.long	64                              # Adjectives
	.long	0                               # Type
	.long	0                               # CatchObjOffset
	.long	"?catch$20@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"@IMGREL # Handler
	.long	72                              # ParentFrameOffset
"$ip2state$?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ":
	.long	.Lfunc_begin4@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp46@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp48@IMGREL                  # IP
	.long	2                               # ToState
	.long	.Ltmp56@IMGREL                  # IP
	.long	4                               # ToState
	.long	.Ltmp52@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp55@IMGREL                  # IP
	.long	-1                              # ToState
	.long	"?catch$20@?0??flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ@4HA"@IMGREL # IP
	.long	3                               # ToState
	.section	.text,"xr",discard,"?flush@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAAEAV12@XZ"
                                        # -- End function
	.def	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.globl	"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ" # -- Begin function ??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ
	.p2align	4
"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ": # @"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
.Lfunc_begin5:
.seh_proc "??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	$-2, -8(%rbp)
	movq	(%rcx), %rax
	movq	(%rax), %rcx
	movslq	4(%rcx), %rcx
	movq	72(%rax,%rcx), %rcx
	testq	%rcx, %rcx
	je	.LBB9_2
# %bb.1:
	movq	(%rcx), %rax
.Ltmp58:                                # EH_LABEL
	callq	*16(%rax)
	nop
.Ltmp59:                                # EH_LABEL
.LBB9_2:
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL
	.section	.text,"xr",discard,"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_endproc
	.def	"?dtor$3@?0???1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$3@?0???1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA":
.seh_proc "?dtor$3@?0???1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA"
.LBB9_3:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end5:
	.seh_handlerdata
	.section	.text,"xr",discard,"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ",unique,5
	.p2align	2, 0x0
"$cppxdata$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	-1                              # ToState
	.long	"?dtor$3@?0???1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ@4HA"@IMGREL # Action
"$ip2state$??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ":
	.long	.Lfunc_begin5@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp58@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp59@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??1_Sentry_base@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAA@XZ"
                                        # -- End function
	.def	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	.globl	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z" # -- Begin function ?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z
	.p2align	4
"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z": # @"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
.seh_proc "?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	movl	_tls_index(%rip), %r8d
	movq	%gs:88, %r9
	movq	%rcx, %rax
	movl	"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"(%rip), %ecx
	movq	(%r9,%r8,8), %r8
	cmpl	_Init_thread_epoch@SECREL32(%r8), %ecx
	jg	.LBB10_1
.LBB10_3:
	leaq	"?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A"(%rip), %rcx
	movl	%edx, (%rax)
	movq	%rcx, 8(%rax)
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
.LBB10_1:
	leaq	"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"(%rip), %rcx
	movq	%rax, %rsi
	movl	%edx, %edi
	callq	_Init_thread_header
	cmpl	$-1, "?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"(%rip)
	movl	%edi, %edx
	movq	%rsi, %rax
	jne	.LBB10_3
# %bb.2:
	leaq	"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"(%rip), %rcx
	callq	_Init_thread_footer
	movl	%edi, %edx
	movq	%rsi, %rax
	jmp	.LBB10_3
	.seh_endproc
                                        # -- End function
	.def	"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z"
	.globl	"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z" # -- Begin function ??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z
	.p2align	4
"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z": # @"??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z"
.seh_proc "??0failure@ios_base@std@@QEAA@PEBDAEBVerror_code@2@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	vmovups	(%r8), %xmm0
	movq	%rdx, %rax
	leaq	32(%rsp), %rdx
	movq	%rax, %r8
	movq	%rcx, %rsi
	vmovaps	%xmm0, 32(%rsp)
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??0failure@ios_base@std@@QEAA@AEBV012@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0failure@ios_base@std@@QEAA@AEBV012@@Z"
	.globl	"??0failure@ios_base@std@@QEAA@AEBV012@@Z" # -- Begin function ??0failure@ios_base@std@@QEAA@AEBV012@@Z
	.p2align	4
"??0failure@ios_base@std@@QEAA@AEBV012@@Z": # @"??0failure@ios_base@std@@QEAA@AEBV012@@Z"
.Lfunc_begin6:
.seh_proc "??0failure@ios_base@std@@QEAA@AEBV012@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	%rdx, %rdi
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	leaq	8(%rcx), %rdx
	movq	$-2, -8(%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdi), %rcx
.Ltmp60:                                # EH_LABEL
	callq	__std_exception_copy
	nop
.Ltmp61:                                # EH_LABEL
# %bb.1:
	leaq	"??_7_System_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	vmovups	24(%rdi), %xmm0
	vmovups	%xmm0, 24(%rsi)
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0failure@ios_base@std@@QEAA@AEBV012@@Z"@IMGREL
	.section	.text,"xr",discard,"??0failure@ios_base@std@@QEAA@AEBV012@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0failure@ios_base@std@@QEAA@AEBV012@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0failure@ios_base@std@@QEAA@AEBV012@@Z@4HA":
.seh_proc "?dtor$2@?0???0failure@ios_base@std@@QEAA@AEBV012@@Z@4HA"
.LBB12_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end6:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0failure@ios_base@std@@QEAA@AEBV012@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0failure@ios_base@std@@QEAA@AEBV012@@Z",unique,6
	.p2align	2, 0x0
"$cppxdata$??0failure@ios_base@std@@QEAA@AEBV012@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0failure@ios_base@std@@QEAA@AEBV012@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0failure@ios_base@std@@QEAA@AEBV012@@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0failure@ios_base@std@@QEAA@AEBV012@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0failure@ios_base@std@@QEAA@AEBV012@@Z@4HA"@IMGREL # Action
"$ip2state$??0failure@ios_base@std@@QEAA@AEBV012@@Z":
	.long	.Lfunc_begin6@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp60@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp61@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0failure@ios_base@std@@QEAA@AEBV012@@Z"
                                        # -- End function
	.def	"??0system_error@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@AEBV01@@Z"
	.globl	"??0system_error@std@@QEAA@AEBV01@@Z" # -- Begin function ??0system_error@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0system_error@std@@QEAA@AEBV01@@Z":  # @"??0system_error@std@@QEAA@AEBV01@@Z"
.Lfunc_begin7:
.seh_proc "??0system_error@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	%rdx, %rdi
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	leaq	8(%rcx), %rdx
	movq	$-2, -8(%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdi), %rcx
.Ltmp62:                                # EH_LABEL
	callq	__std_exception_copy
	nop
.Ltmp63:                                # EH_LABEL
# %bb.1:
	leaq	"??_7_System_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	leaq	"??_7system_error@std@@6B@"(%rip), %rax
	vmovups	24(%rdi), %xmm0
	vmovups	%xmm0, 24(%rsi)
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0system_error@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0system_error@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0system_error@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0system_error@std@@QEAA@AEBV01@@Z@4HA"
.LBB13_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end7:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0system_error@std@@QEAA@AEBV01@@Z",unique,7
	.p2align	2, 0x0
"$cppxdata$??0system_error@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0system_error@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0system_error@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0system_error@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0system_error@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0system_error@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin7@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp62@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp63@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"??0_System_error@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0_System_error@std@@QEAA@AEBV01@@Z"
	.globl	"??0_System_error@std@@QEAA@AEBV01@@Z" # -- Begin function ??0_System_error@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0_System_error@std@@QEAA@AEBV01@@Z": # @"??0_System_error@std@@QEAA@AEBV01@@Z"
.Lfunc_begin8:
.seh_proc "??0_System_error@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	%rdx, %rdi
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	leaq	8(%rcx), %rdx
	movq	$-2, -8(%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdi), %rcx
.Ltmp64:                                # EH_LABEL
	callq	__std_exception_copy
	nop
.Ltmp65:                                # EH_LABEL
# %bb.1:
	leaq	"??_7_System_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	vmovups	24(%rdi), %xmm0
	vmovups	%xmm0, 24(%rsi)
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0_System_error@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0_System_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0_System_error@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0_System_error@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0_System_error@std@@QEAA@AEBV01@@Z@4HA"
.LBB14_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end8:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0_System_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0_System_error@std@@QEAA@AEBV01@@Z",unique,8
	.p2align	2, 0x0
"$cppxdata$??0_System_error@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0_System_error@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0_System_error@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0_System_error@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0_System_error@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0_System_error@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin8@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp64@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp65@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0_System_error@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"??0runtime_error@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0runtime_error@std@@QEAA@AEBV01@@Z"
	.globl	"??0runtime_error@std@@QEAA@AEBV01@@Z" # -- Begin function ??0runtime_error@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0runtime_error@std@@QEAA@AEBV01@@Z": # @"??0runtime_error@std@@QEAA@AEBV01@@Z"
.Lfunc_begin9:
.seh_proc "??0runtime_error@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	leaq	8(%rcx), %rax
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdx), %rcx
.Ltmp66:                                # EH_LABEL
	movq	%rax, %rdx
	callq	__std_exception_copy
	nop
.Ltmp67:                                # EH_LABEL
# %bb.1:
	leaq	"??_7runtime_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0runtime_error@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0runtime_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0runtime_error@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0runtime_error@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0runtime_error@std@@QEAA@AEBV01@@Z@4HA"
.LBB15_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end9:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0runtime_error@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0runtime_error@std@@QEAA@AEBV01@@Z",unique,9
	.p2align	2, 0x0
"$cppxdata$??0runtime_error@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0runtime_error@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0runtime_error@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0runtime_error@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0runtime_error@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0runtime_error@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin9@IMGREL            # IP
	.long	-1                              # ToState
	.long	.Ltmp66@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp67@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0runtime_error@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"??0exception@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0exception@std@@QEAA@AEBV01@@Z"
	.globl	"??0exception@std@@QEAA@AEBV01@@Z" # -- Begin function ??0exception@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0exception@std@@QEAA@AEBV01@@Z":     # @"??0exception@std@@QEAA@AEBV01@@Z"
.Lfunc_begin10:
.seh_proc "??0exception@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	leaq	8(%rcx), %rax
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdx), %rcx
.Ltmp68:                                # EH_LABEL
	movq	%rax, %rdx
	callq	__std_exception_copy
	nop
.Ltmp69:                                # EH_LABEL
# %bb.1:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0exception@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0exception@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0exception@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0exception@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0exception@std@@QEAA@AEBV01@@Z@4HA"
.LBB16_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end10:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0exception@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0exception@std@@QEAA@AEBV01@@Z",unique,10
	.p2align	2, 0x0
"$cppxdata$??0exception@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0exception@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0exception@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0exception@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0exception@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0exception@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin10@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp68@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp69@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0exception@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"?name@_Iostream_error_category2@std@@UEBAPEBDXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?name@_Iostream_error_category2@std@@UEBAPEBDXZ"
	.globl	"?name@_Iostream_error_category2@std@@UEBAPEBDXZ" # -- Begin function ?name@_Iostream_error_category2@std@@UEBAPEBDXZ
	.p2align	4
"?name@_Iostream_error_category2@std@@UEBAPEBDXZ": # @"?name@_Iostream_error_category2@std@@UEBAPEBDXZ"
# %bb.0:
	leaq	"??_C@_08LLGCOLLL@iostream?$AA@"(%rip), %rax
	retq
                                        # -- End function
	.def	"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z"
	.globl	"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z" # -- Begin function ?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z
	.p2align	4
"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z": # @"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z"
.seh_proc "?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rsi
	cmpl	$1, %r8d
	jne	.LBB18_2
# %bb.1:
	movl	$32, %ecx
	movq	$0, 8(%rsi)
	callq	"??2@YAPEAX_K@Z"
	vmovaps	"?_Iostream_error@?4??message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@3@H@Z@4QBDB"(%rip), %xmm0
	movabsq	$8245935278387129697, %rcx      # imm = 0x726F727265206D61
	movq	%rax, (%rsi)
	movq	$21, 16(%rsi)
	movq	$31, 24(%rsi)
	vmovups	%xmm0, (%rax)
	movq	%rcx, 13(%rax)
	movb	$0, 21(%rax)
	jmp	.LBB18_9
.LBB18_2:
	movl	%r8d, %ecx
	callq	"?_Syserror_map@std@@YAPEBDH@Z"
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, %rcx
	movq	%rax, %rdi
	vmovups	%xmm0, (%rsi)
	callq	strlen
	testq	%rax, %rax
	js	.LBB18_10
# %bb.3:
	movl	$15, %r15d
	movq	%rax, %rbx
	movq	%rsi, %r14
	cmpq	$16, %rax
	jb	.LBB18_8
# %bb.4:
	movq	%rbx, %rax
	orq	$15, %rax
	movl	$22, %r15d
	cmpq	$23, %rax
	cmovaeq	%rax, %r15
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB18_6
# %bb.5:
	leaq	40(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
	jmp	.LBB18_7
.LBB18_6:
	leaq	1(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
.LBB18_7:
	movq	%r14, (%rsi)
.LBB18_8:
	movq	%rbx, 16(%rsi)
	movq	%r15, 24(%rsi)
	movq	%r14, %rcx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	callq	memcpy
	movb	$0, (%r14,%rbx)
.LBB18_9:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB18_10:
	callq	"?_Xlen_string@std@@YAXXZ"
	int3
	.seh_endproc
                                        # -- End function
	.def	"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z"
	.globl	"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z" # -- Begin function ?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z
	.p2align	4
"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z": # @"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z"
# %bb.0:
	movq	%rdx, %rax
	movl	%r8d, (%rdx)
	movq	%rcx, 8(%rdx)
	retq
                                        # -- End function
	.def	"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z"
	.globl	"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z" # -- Begin function ?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z
	.p2align	4
"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z": # @"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z"
# %bb.0:
	movq	8(%rdx), %rax
	movq	8(%rcx), %rcx
	cmpq	8(%rax), %rcx
	sete	%cl
	cmpl	%r8d, (%rdx)
	sete	%al
	andb	%cl, %al
	retq
                                        # -- End function
	.def	"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z"
	.globl	"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z" # -- Begin function ?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z
	.p2align	4
"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z": # @"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z"
.seh_proc "?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$48, %rsp
	.seh_stackalloc 48
	.seh_endprologue
	movq	(%rcx), %rax
	movq	%r8, %rsi
	movl	%edx, %r8d
	leaq	32(%rsp), %rdx
	callq	*24(%rax)
	movq	40(%rsp), %rax
	movq	8(%rsi), %rcx
	movq	8(%rax), %rax
	cmpq	8(%rcx), %rax
	movl	(%rsi), %eax
	sete	%cl
	cmpl	%eax, 32(%rsp)
	.seh_startepilogue
	sete	%al
	andb	%cl, %al
	addq	$48, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??_G_Iostream_error_category2@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G_Iostream_error_category2@std@@UEAAPEAXI@Z"
	.globl	"??_G_Iostream_error_category2@std@@UEAAPEAXI@Z" # -- Begin function ??_G_Iostream_error_category2@std@@UEAAPEAXI@Z
	.p2align	4
"??_G_Iostream_error_category2@std@@UEAAPEAXI@Z": # @"??_G_Iostream_error_category2@std@@UEAAPEAXI@Z"
.seh_proc "??_G_Iostream_error_category2@std@@UEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	testb	$1, %dl
	je	.LBB22_2
# %bb.1:
	movl	$16, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB22_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?_Xlen_string@std@@YAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Xlen_string@std@@YAXXZ"
	.globl	"?_Xlen_string@std@@YAXXZ"      # -- Begin function ?_Xlen_string@std@@YAXXZ
	.p2align	4
"?_Xlen_string@std@@YAXXZ":             # @"?_Xlen_string@std@@YAXXZ"
.seh_proc "?_Xlen_string@std@@YAXXZ"
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BA@JFNIOLAK@string?5too?5long?$AA@"(%rip), %rcx
	callq	"?_Xlength_error@std@@YAXPEBD@Z"
	int3
	.seh_endproc
                                        # -- End function
	.def	"?_Throw_bad_array_new_length@std@@YAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Throw_bad_array_new_length@std@@YAXXZ"
	.globl	"?_Throw_bad_array_new_length@std@@YAXXZ" # -- Begin function ?_Throw_bad_array_new_length@std@@YAXXZ
	.p2align	4
"?_Throw_bad_array_new_length@std@@YAXXZ": # @"?_Throw_bad_array_new_length@std@@YAXXZ"
.seh_proc "?_Throw_bad_array_new_length@std@@YAXXZ"
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	"??_C@_0BF@KINCDENJ@bad?5array?5new?5length?$AA@"(%rip), %rax
	leaq	"??_7bad_array_new_length@std@@6B@"(%rip), %rcx
	movq	$0, 48(%rsp)
	leaq	"_TI3?AVbad_array_new_length@std@@"(%rip), %rdx
	movq	%rax, 40(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	32(%rsp), %rcx
	callq	_CxxThrowException
	int3
	.seh_endproc
                                        # -- End function
	.def	"??0bad_array_new_length@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
	.globl	"??0bad_array_new_length@std@@QEAA@AEBV01@@Z" # -- Begin function ??0bad_array_new_length@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0bad_array_new_length@std@@QEAA@AEBV01@@Z": # @"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
.Lfunc_begin11:
.seh_proc "??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	leaq	8(%rcx), %rax
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdx), %rcx
.Ltmp70:                                # EH_LABEL
	movq	%rax, %rdx
	callq	__std_exception_copy
	nop
.Ltmp71:                                # EH_LABEL
# %bb.1:
	leaq	"??_7bad_array_new_length@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0bad_array_new_length@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0bad_array_new_length@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0bad_array_new_length@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0bad_array_new_length@std@@QEAA@AEBV01@@Z@4HA"
.LBB25_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end11:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0bad_array_new_length@std@@QEAA@AEBV01@@Z",unique,11
	.p2align	2, 0x0
"$cppxdata$??0bad_array_new_length@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0bad_array_new_length@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0bad_array_new_length@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0bad_array_new_length@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0bad_array_new_length@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0bad_array_new_length@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin11@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp70@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp71@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"??0bad_alloc@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0bad_alloc@std@@QEAA@AEBV01@@Z"
	.globl	"??0bad_alloc@std@@QEAA@AEBV01@@Z" # -- Begin function ??0bad_alloc@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0bad_alloc@std@@QEAA@AEBV01@@Z":     # @"??0bad_alloc@std@@QEAA@AEBV01@@Z"
.Lfunc_begin12:
.seh_proc "??0bad_alloc@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	leaq	8(%rcx), %rax
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdx), %rcx
.Ltmp72:                                # EH_LABEL
	movq	%rax, %rdx
	callq	__std_exception_copy
	nop
.Ltmp73:                                # EH_LABEL
# %bb.1:
	leaq	"??_7bad_alloc@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0bad_alloc@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0bad_alloc@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0bad_alloc@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0bad_alloc@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0bad_alloc@std@@QEAA@AEBV01@@Z@4HA"
.LBB26_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end12:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0bad_alloc@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0bad_alloc@std@@QEAA@AEBV01@@Z",unique,12
	.p2align	2, 0x0
"$cppxdata$??0bad_alloc@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0bad_alloc@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0bad_alloc@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0bad_alloc@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0bad_alloc@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0bad_alloc@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin12@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp72@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp73@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0bad_alloc@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"?what@exception@std@@UEBAPEBDXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?what@exception@std@@UEBAPEBDXZ"
	.globl	"?what@exception@std@@UEBAPEBDXZ" # -- Begin function ?what@exception@std@@UEBAPEBDXZ
	.p2align	4
"?what@exception@std@@UEBAPEBDXZ":      # @"?what@exception@std@@UEBAPEBDXZ"
# %bb.0:
	movq	8(%rcx), %rcx
	leaq	"??_C@_0BC@EOODALEL@Unknown?5exception?$AA@"(%rip), %rax
	testq	%rcx, %rcx
	cmovneq	%rcx, %rax
	retq
                                        # -- End function
	.def	"??_Gexception@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gexception@std@@UEAAPEAXI@Z"
	.globl	"??_Gexception@std@@UEAAPEAXI@Z" # -- Begin function ??_Gexception@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gexception@std@@UEAAPEAXI@Z":       # @"??_Gexception@std@@UEAAPEAXI@Z"
.Lfunc_begin13:
.seh_proc "??_Gexception@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp74:                                # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp75:                                # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB28_3
# %bb.2:
	movl	$24, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB28_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gexception@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gexception@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gexception@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gexception@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gexception@std@@UEAAPEAXI@Z@4HA"
.LBB28_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end13:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gexception@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gexception@std@@UEAAPEAXI@Z",unique,13
	.p2align	2, 0x0
"$cppxdata$??_Gexception@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gexception@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gexception@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gexception@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gexception@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gexception@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin13@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp74@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp75@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gexception@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??_Gbad_alloc@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gbad_alloc@std@@UEAAPEAXI@Z"
	.globl	"??_Gbad_alloc@std@@UEAAPEAXI@Z" # -- Begin function ??_Gbad_alloc@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gbad_alloc@std@@UEAAPEAXI@Z":       # @"??_Gbad_alloc@std@@UEAAPEAXI@Z"
.Lfunc_begin14:
.seh_proc "??_Gbad_alloc@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp76:                                # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp77:                                # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB29_3
# %bb.2:
	movl	$24, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB29_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gbad_alloc@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gbad_alloc@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gbad_alloc@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gbad_alloc@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gbad_alloc@std@@UEAAPEAXI@Z@4HA"
.LBB29_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end14:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gbad_alloc@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gbad_alloc@std@@UEAAPEAXI@Z",unique,14
	.p2align	2, 0x0
"$cppxdata$??_Gbad_alloc@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gbad_alloc@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gbad_alloc@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gbad_alloc@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gbad_alloc@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gbad_alloc@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin14@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp76@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp77@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gbad_alloc@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??_Gbad_array_new_length@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
	.globl	"??_Gbad_array_new_length@std@@UEAAPEAXI@Z" # -- Begin function ??_Gbad_array_new_length@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gbad_array_new_length@std@@UEAAPEAXI@Z": # @"??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
.Lfunc_begin15:
.seh_proc "??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp78:                                # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp79:                                # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB30_3
# %bb.2:
	movl	$24, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB30_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gbad_array_new_length@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gbad_array_new_length@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gbad_array_new_length@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gbad_array_new_length@std@@UEAAPEAXI@Z@4HA"
.LBB30_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end15:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gbad_array_new_length@std@@UEAAPEAXI@Z",unique,15
	.p2align	2, 0x0
"$cppxdata$??_Gbad_array_new_length@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gbad_array_new_length@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gbad_array_new_length@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gbad_array_new_length@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gbad_array_new_length@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gbad_array_new_length@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin15@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp78@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp79@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	.globl	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z" # -- Begin function ??0system_error@std@@QEAA@Verror_code@1@PEBD@Z
	.p2align	4
"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z": # @"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
.Lfunc_begin16:
.seh_proc "??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$112, %rsp
	.seh_stackalloc 112
	leaq	112(%rsp), %rbp
	.seh_setframe %rbp, 112
	.seh_endprologue
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%r8, %rcx
	movq	$-2, -8(%rbp)
	movq	%r8, %rbx
	movq	%rdx, %rdi
	vmovaps	%xmm0, -48(%rbp)
	callq	strlen
	testq	%rax, %rax
	js	.LBB31_18
# %bb.1:
	movq	%rax, %r14
	cmpq	$16, %rax
	jae	.LBB31_3
# %bb.2:
	leaq	-48(%rbp), %r15
	movl	$15, %r12d
	jmp	.LBB31_7
.LBB31_3:
	movq	%r14, %rax
	orq	$15, %rax
	movl	$22, %r12d
	cmpq	$23, %rax
	cmovaeq	%rax, %r12
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB31_5
# %bb.4:
	leaq	40(%r12), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r15
	andq	$-32, %r15
	movq	%rax, -8(%r15)
	jmp	.LBB31_6
.LBB31_5:
	leaq	1(%r12), %rcx
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r15
.LBB31_6:
	movq	%r15, -48(%rbp)
.LBB31_7:
	movq	%r14, -32(%rbp)
	movq	%r12, -24(%rbp)
	movq	%r15, %rcx
	movq	%rbx, %rdx
	movq	%r14, %r8
	callq	memcpy
	movb	$0, (%r15,%r14)
	vmovups	(%rdi), %xmm0
	vmovaps	%xmm0, -64(%rbp)
.Ltmp80:                                # EH_LABEL
	leaq	-64(%rbp), %rdx
	leaq	-48(%rbp), %r8
	movq	%rsi, %rcx
	callq	"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	nop
.Ltmp81:                                # EH_LABEL
# %bb.8:
	movq	-24(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB31_16
# %bb.9:
	movq	-48(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB31_15
# %bb.10:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB31_11
# %bb.14:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB31_15:
	callq	"??3@YAXPEAX_K@Z"
.LBB31_16:
	leaq	"??_7system_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$112, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB31_18:
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB31_11:
.Ltmp82:                                # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp83:                                # EH_LABEL
# %bb.12:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"@IMGREL
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	.seh_endproc
	.def	"?dtor$13@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$13@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA":
.seh_proc "?dtor$13@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA"
.LBB31_13:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	112(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	.seh_endproc
	.def	"?dtor$17@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$17@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA":
.seh_proc "?dtor$17@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA"
.LBB31_17:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	112(%rdx), %rbp
	.seh_endprologue
	leaq	-48(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end16:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z",unique,16
	.p2align	2, 0x0
"$cppxdata$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	5                               # IPMapEntries
	.long	"$ip2state$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"@IMGREL # IPToStateXData
	.long	104                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z":
	.long	-1                              # ToState
	.long	"?dtor$13@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$17@?0???0system_error@std@@QEAA@Verror_code@1@PEBD@Z@4HA"@IMGREL # Action
"$ip2state$??0system_error@std@@QEAA@Verror_code@1@PEBD@Z":
	.long	.Lfunc_begin16@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp80@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp81@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp82@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp83@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
                                        # -- End function
	.def	"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	.globl	"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z" # -- Begin function ??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z
	.p2align	4
"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z": # @"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
.Lfunc_begin17:
.seh_proc "??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	vxorps	%xmm0, %xmm0, %xmm0
	movq	$-2, 16(%rbp)
	vmovups	%ymm0, -16(%rbp)
	movq	%r8, %rbx
	movq	%rdx, %rdi
	movq	%rcx, %rsi
	movq	16(%r8), %r14
	cmpq	$16, 24(%r8)
	jb	.LBB32_2
# %bb.1:
	movq	(%rbx), %rbx
.LBB32_2:
	testq	%r14, %r14
	js	.LBB32_21
# %bb.3:
	cmpq	$15, %r14
	ja	.LBB32_5
# %bb.4:
	movq	%r14, (%rbp)
	movq	$15, 8(%rbp)
	vmovups	(%rbx), %xmm0
	vmovaps	%xmm0, -16(%rbp)
	jmp	.LBB32_9
.LBB32_5:
	movq	%r14, %rax
	orq	$15, %rax
	movl	$22, %r15d
	cmpq	$23, %rax
	cmovaeq	%rax, %r15
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB32_7
# %bb.6:
	leaq	40(%r15), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %rcx
	andq	$-32, %rcx
	movq	%rax, -8(%rcx)
	jmp	.LBB32_8
.LBB32_7:
	leaq	1(%r15), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %rcx
.LBB32_8:
	movq	%rcx, -16(%rbp)
	movq	%r14, (%rbp)
	incq	%r14
	movq	%r15, 8(%rbp)
	movq	%rbx, %rdx
	movq	%r14, %r8
	callq	memcpy
.LBB32_9:
	vmovups	(%rdi), %xmm0
	leaq	-64(%rbp), %rbx
	leaq	-80(%rbp), %rdx
	leaq	-16(%rbp), %r8
	movq	%rbx, %rcx
	vmovaps	%xmm0, -80(%rbp)
	vzeroupper
	callq	"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	cmpq	$16, -40(%rbp)
	jb	.LBB32_11
# %bb.10:
	movq	-64(%rbp), %rbx
.LBB32_11:
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	leaq	8(%rsi), %rdx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rsi)
	vmovups	%xmm0, 8(%rsi)
	movq	%rbx, -32(%rbp)
	movb	$1, -24(%rbp)
.Ltmp84:                                # EH_LABEL
	leaq	-32(%rbp), %rcx
	callq	__std_exception_copy
	nop
.Ltmp85:                                # EH_LABEL
# %bb.12:
	leaq	"??_7runtime_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	-40(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB32_20
# %bb.13:
	movq	-64(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB32_19
# %bb.14:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB32_15
# %bb.18:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB32_19:
	callq	"??3@YAXPEAX_K@Z"
.LBB32_20:
	leaq	"??_7_System_error@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	vmovups	(%rdi), %xmm0
	vmovups	%xmm0, 24(%rsi)
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB32_21:
	vzeroupper
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB32_15:
.Ltmp86:                                # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp87:                                # EH_LABEL
# %bb.16:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"@IMGREL
	.section	.text,"xr",discard,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	.seh_endproc
	.def	"?dtor$17@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$17@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA":
.seh_proc "?dtor$17@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA"
.LBB32_17:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	.seh_endproc
	.def	"?dtor$22@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$22@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA":
.seh_proc "?dtor$22@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA"
.LBB32_22:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end17:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z",unique,17
	.p2align	2, 0x0
"$cppxdata$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	5                               # IPMapEntries
	.long	"$ip2state$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"@IMGREL # IPToStateXData
	.long	144                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z":
	.long	-1                              # ToState
	.long	"?dtor$22@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$17@?0???0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z@4HA"@IMGREL # Action
"$ip2state$??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z":
	.long	.Lfunc_begin17@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp84@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp85@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp86@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp87@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0_System_error@std@@IEAA@Verror_code@1@AEBV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@1@@Z"
                                        # -- End function
	.def	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	.globl	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ" # -- Begin function ??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ
	.p2align	4
"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ": # @"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
.Lfunc_begin18:
.seh_proc "??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	movq	24(%rcx), %rax
	cmpq	$16, %rax
	jb	.LBB33_8
# %bb.1:
	movq	(%rsi), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB33_7
# %bb.2:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB33_3
# %bb.6:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB33_7:
	callq	"??3@YAXPEAX_K@Z"
.LBB33_8:
	movq	$0, 16(%rsi)
	movq	$15, 24(%rsi)
	movb	$0, (%rsi)
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB33_3:
.Ltmp88:                                # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp89:                                # EH_LABEL
# %bb.4:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"@IMGREL
	.section	.text,"xr",discard,"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	.seh_endproc
	.def	"?dtor$5@?0???1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$5@?0???1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ@4HA":
.seh_proc "?dtor$5@?0???1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ@4HA"
.LBB33_5:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end18:
	.seh_handlerdata
	.section	.text,"xr",discard,"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ",unique,18
	.p2align	2, 0x0
"$cppxdata$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"@IMGREL # IPToStateXData
	.long	48                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ":
	.long	-1                              # ToState
	.long	"?dtor$5@?0???1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ@4HA"@IMGREL # Action
"$ip2state$??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ":
	.long	.Lfunc_begin18@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp88@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp89@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
                                        # -- End function
	.def	"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.globl	"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z" # -- Begin function ?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z
	.p2align	4
"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z": # @"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
.Lfunc_begin19:
.seh_proc "?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$96, %rsp
	.seh_stackalloc 96
	leaq	96(%rsp), %rbp
	.seh_setframe %rbp, 96
	.seh_endprologue
	movq	$-2, -8(%rbp)
	movq	%rdx, %rdi
	movq	%rcx, %rsi
	movq	%r8, -16(%rbp)                  # 8-byte Spill
	movq	16(%r8), %rax
	testq	%rax, %rax
	je	.LBB34_6
# %bb.1:
	movq	-16(%rbp), %rcx                 # 8-byte Reload
	movq	24(%rcx), %r8
	movq	%r8, %rdx
	subq	%rax, %rdx
	cmpq	$2, %rdx
	jae	.LBB34_2
# %bb.5:
.Ltmp90:                                # EH_LABEL
	leaq	"??_C@_02LMMGGCAJ@?3?5?$AA@"(%rip), %r9
	movl	$2, %edx
	movq	$2, 32(%rsp)
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	nop
.Ltmp91:                                # EH_LABEL
	jmp	.LBB34_6
.LBB34_2:
	leaq	2(%rax), %rdx
	movq	%rdx, 16(%rcx)
	movq	%rcx, %rdx
	cmpq	$16, %r8
	jb	.LBB34_4
# %bb.3:
	movq	(%rcx), %rdx
.LBB34_4:
	movw	$8250, (%rdx,%rax)              # imm = 0x203A
	movb	$0, 2(%rdx,%rax)
.LBB34_6:
	movq	8(%rdi), %rcx
	movl	(%rdi), %r8d
	movq	(%rcx), %rax
.Ltmp92:                                # EH_LABEL
	leaq	-48(%rbp), %rdi
	movq	%rdi, %rdx
	callq	*16(%rax)
	nop
.Ltmp93:                                # EH_LABEL
# %bb.7:
	movq	-32(%rbp), %r8
	cmpq	$16, -24(%rbp)
	jb	.LBB34_9
# %bb.8:
	movq	-48(%rbp), %rdi
.LBB34_9:
	movq	-16(%rbp), %r9                  # 8-byte Reload
	movq	24(%r9), %rax
	movq	16(%r9), %rcx
	movq	%rax, %rdx
	subq	%rcx, %rdx
	cmpq	%rdx, %r8
	jbe	.LBB34_10
# %bb.13:
.Ltmp94:                                # EH_LABEL
	movq	%r9, %rcx
	movq	%r8, 32(%rsp)
	movq	%r8, %rdx
	movq	%rdi, %r9
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	nop
.Ltmp95:                                # EH_LABEL
# %bb.14:
	movq	-24(%rbp), %rax
	cmpq	$16, %rax
	jae	.LBB34_15
	jmp	.LBB34_22
.LBB34_10:
	leaq	(%rcx,%r8), %rbx
	movq	%r9, %r14
	movq	%rbx, 16(%r9)
	cmpq	$16, %rax
	jb	.LBB34_12
# %bb.11:
	movq	(%r9), %r14
.LBB34_12:
	addq	%r14, %rcx
	movq	%rdi, %rdx
	callq	memmove
	movb	$0, (%r14,%rbx)
	movq	-24(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB34_22
.LBB34_15:
	movq	-48(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB34_21
# %bb.16:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB34_17
# %bb.20:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB34_21:
	callq	"??3@YAXPEAX_K@Z"
.LBB34_22:
	movq	-16(%rbp), %rax                 # 8-byte Reload
	vmovups	(%rax), %ymm0
	movq	%rsi, %rax
	vmovups	%ymm0, (%rsi)
	.seh_startepilogue
	addq	$96, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	vzeroupper
	retq
.LBB34_17:
.Ltmp96:                                # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp97:                                # EH_LABEL
# %bb.18:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"@IMGREL
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.seh_endproc
	.def	"?dtor$19@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$19@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA":
.seh_proc "?dtor$19@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"
.LBB34_19:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	96(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.seh_endproc
	.def	"?dtor$23@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$23@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA":
.seh_proc "?dtor$23@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"
.LBB34_23:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	96(%rdx), %rbp
	.seh_endprologue
	leaq	-48(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.seh_endproc
	.def	"?dtor$24@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$24@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA":
.seh_proc "?dtor$24@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"
.LBB34_24:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	96(%rdx), %rbp
	.seh_endprologue
	movq	-16(%rbp), %rcx                 # 8-byte Reload
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end19:
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z",unique,19
	.p2align	2, 0x0
"$cppxdata$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z":
	.long	429065506                       # MagicNumber
	.long	3                               # MaxState
	.long	"$stateUnwindMap$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	6                               # IPMapEntries
	.long	"$ip2state$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"@IMGREL # IPToStateXData
	.long	88                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z":
	.long	-1                              # ToState
	.long	"?dtor$19@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$24@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"@IMGREL # Action
	.long	1                               # ToState
	.long	"?dtor$23@?0??_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z@4HA"@IMGREL # Action
"$ip2state$?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z":
	.long	.Lfunc_begin19@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp90@IMGREL                  # IP
	.long	1                               # ToState
	.long	.Ltmp94@IMGREL                  # IP
	.long	2                               # ToState
	.long	.Ltmp95@IMGREL                  # IP
	.long	-1                              # ToState
	.long	.Ltmp96@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp97@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?_Makestr@_System_error@std@@CA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@Verror_code@2@V32@@Z"
                                        # -- End function
	.def	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	.globl	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z" # -- Begin function ??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z
	.p2align	4
"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z": # @"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
.Lfunc_begin20:
.seh_proc "??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	$-2, (%rbp)
	movabsq	$9223372036854775807, %rbx      # imm = 0x7FFFFFFFFFFFFFFF
	movq	16(%rcx), %rdi
	movq	%rdi, %rax
	xorq	%rbx, %rax
	cmpq	%rdx, %rax
	jb	.LBB35_19
# %bb.1:
	movq	24(%rcx), %r13
	movq	%rdx, %r15
	addq	%rdi, %r15
	movq	%rcx, %rsi
	movq	%r9, -8(%rbp)                   # 8-byte Spill
	js	.LBB35_7
# %bb.2:
	movq	%r13, %rax
	shrq	%rax
	movq	%rax, %rcx
	xorq	%rbx, %rcx
	cmpq	%rcx, %r13
	jbe	.LBB35_3
.LBB35_7:
	leaq	40(%rbx), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
.LBB35_9:
	movq	112(%rbp), %r12
	movq	%r15, 16(%rsi)
	movq	%rbx, 24(%rsi)
	cmpq	$16, %r13
	jb	.LBB35_17
# %bb.10:
	movq	(%rsi), %r15
	movq	%r14, %rcx
	movq	%rdi, %r8
	movq	%r15, %rdx
	callq	memcpy
	movq	-8(%rbp), %rdx                  # 8-byte Reload
	addq	%r14, %rdi
	movq	%r12, %r8
	movq	%rdi, %rcx
	callq	memcpy
	leaq	1(%r13), %rdx
	movb	$0, (%r12,%rdi)
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB35_16
# %bb.11:
	movq	-8(%r15), %rax
	addq	$-8, %r15
	subq	%rax, %r15
	cmpq	$32, %r15
	jae	.LBB35_12
# %bb.15:
	addq	$40, %r13
	movq	%rax, %r15
	movq	%r13, %rdx
.LBB35_16:
	movq	%r15, %rcx
	callq	"??3@YAXPEAX_K@Z"
	jmp	.LBB35_18
.LBB35_17:
	movq	%r14, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r8
	callq	memcpy
	movq	-8(%rbp), %rdx                  # 8-byte Reload
	addq	%r14, %rdi
	movq	%r12, %r8
	movq	%rdi, %rcx
	callq	memcpy
	movb	$0, (%r12,%rdi)
.LBB35_18:
	movq	%r14, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB35_3:
	movq	%r15, %rcx
	addq	%r13, %rax
	orq	$15, %rcx
	cmpq	%rax, %rcx
	movq	%rax, %rbx
	cmovaq	%rcx, %rbx
	movq	%rbx, %rcx
	incq	%rcx
	jne	.LBB35_5
# %bb.4:
	xorl	%r14d, %r14d
	movq	$-1, %rbx
	jmp	.LBB35_9
.LBB35_5:
	cmpq	$4096, %rcx                     # imm = 0x1000
	jb	.LBB35_8
# %bb.6:
	cmpq	$-39, %rcx
	jb	.LBB35_7
# %bb.20:
	callq	"?_Throw_bad_array_new_length@std@@YAXXZ"
.LBB35_8:
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
	jmp	.LBB35_9
.LBB35_19:
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB35_12:
.Ltmp98:                                # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp99:                                # EH_LABEL
# %bb.13:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"@IMGREL
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	.seh_endproc
	.def	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z@4HA":
.seh_proc "?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z@4HA"
.LBB35_14:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end20:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z",unique,20
	.p2align	2, 0x0
"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"@IMGREL # IPToStateXData
	.long	48                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z":
	.long	-1                              # ToState
	.long	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z@4HA"@IMGREL # Action
"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z":
	.long	.Lfunc_begin20@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp98@IMGREL                  # IP
	.long	0                               # ToState
	.long	.Ltmp99@IMGREL                  # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@QEBD_K@Z@PEBD_K@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@QEBD0@Z@PEBD_K@Z"
                                        # -- End function
	.def	"??_Gruntime_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gruntime_error@std@@UEAAPEAXI@Z"
	.globl	"??_Gruntime_error@std@@UEAAPEAXI@Z" # -- Begin function ??_Gruntime_error@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gruntime_error@std@@UEAAPEAXI@Z":   # @"??_Gruntime_error@std@@UEAAPEAXI@Z"
.Lfunc_begin21:
.seh_proc "??_Gruntime_error@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp100:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp101:                               # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB36_3
# %bb.2:
	movl	$24, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB36_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gruntime_error@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gruntime_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gruntime_error@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gruntime_error@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gruntime_error@std@@UEAAPEAXI@Z@4HA"
.LBB36_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end21:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gruntime_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gruntime_error@std@@UEAAPEAXI@Z",unique,21
	.p2align	2, 0x0
"$cppxdata$??_Gruntime_error@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gruntime_error@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gruntime_error@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gruntime_error@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gruntime_error@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gruntime_error@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin21@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp100@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp101@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gruntime_error@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??_G_System_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G_System_error@std@@UEAAPEAXI@Z"
	.globl	"??_G_System_error@std@@UEAAPEAXI@Z" # -- Begin function ??_G_System_error@std@@UEAAPEAXI@Z
	.p2align	4
"??_G_System_error@std@@UEAAPEAXI@Z":   # @"??_G_System_error@std@@UEAAPEAXI@Z"
.Lfunc_begin22:
.seh_proc "??_G_System_error@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp102:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp103:                               # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB37_3
# %bb.2:
	movl	$40, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB37_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_G_System_error@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_G_System_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_G_System_error@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_G_System_error@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_G_System_error@std@@UEAAPEAXI@Z@4HA"
.LBB37_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end22:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_G_System_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_G_System_error@std@@UEAAPEAXI@Z",unique,22
	.p2align	2, 0x0
"$cppxdata$??_G_System_error@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_G_System_error@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_G_System_error@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_G_System_error@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_G_System_error@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_G_System_error@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin22@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp102@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp103@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_G_System_error@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??_Gsystem_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gsystem_error@std@@UEAAPEAXI@Z"
	.globl	"??_Gsystem_error@std@@UEAAPEAXI@Z" # -- Begin function ??_Gsystem_error@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gsystem_error@std@@UEAAPEAXI@Z":    # @"??_Gsystem_error@std@@UEAAPEAXI@Z"
.Lfunc_begin23:
.seh_proc "??_Gsystem_error@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp104:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp105:                               # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB38_3
# %bb.2:
	movl	$40, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB38_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gsystem_error@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gsystem_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gsystem_error@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gsystem_error@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gsystem_error@std@@UEAAPEAXI@Z@4HA"
.LBB38_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end23:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gsystem_error@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gsystem_error@std@@UEAAPEAXI@Z",unique,23
	.p2align	2, 0x0
"$cppxdata$??_Gsystem_error@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gsystem_error@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gsystem_error@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gsystem_error@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gsystem_error@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gsystem_error@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin23@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp104@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp105@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gsystem_error@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"??_Gfailure@ios_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
	.globl	"??_Gfailure@ios_base@std@@UEAAPEAXI@Z" # -- Begin function ??_Gfailure@ios_base@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gfailure@ios_base@std@@UEAAPEAXI@Z": # @"??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
.Lfunc_begin24:
.seh_proc "??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp106:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp107:                               # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB39_3
# %bb.2:
	movl	$40, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB39_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gfailure@ios_base@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gfailure@ios_base@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gfailure@ios_base@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gfailure@ios_base@std@@UEAAPEAXI@Z@4HA"
.LBB39_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end24:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gfailure@ios_base@std@@UEAAPEAXI@Z",unique,24
	.p2align	2, 0x0
"$cppxdata$??_Gfailure@ios_base@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gfailure@ios_base@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gfailure@ios_base@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gfailure@ios_base@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gfailure@ios_base@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gfailure@ios_base@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin24@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp106@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp107@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
                                        # -- End function
	.def	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
	.globl	"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ" # -- Begin function ?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ
	.p2align	4
"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ": # @"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
.Lfunc_begin25:
.seh_proc "?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$120, %rsp
	.seh_stackalloc 120
	leaq	112(%rsp), %rbp
	.seh_setframe %rbp, 112
	.seh_endprologue
	movq	$-2, (%rbp)
	movq	(%rcx), %rax
	movslq	4(%rax), %rax
	cmpl	$0, 16(%rcx,%rax)
	jne	.LBB40_9
# %bb.1:
	testb	$2, 24(%rcx,%rax)
	je	.LBB40_9
# %bb.2:
	movq	%rcx, %rsi
	movq	72(%rcx,%rax), %rcx
	movq	(%rcx), %rax
.Ltmp108:                               # EH_LABEL
	callq	*104(%rax)
	nop
.Ltmp109:                               # EH_LABEL
# %bb.3:
	cmpl	$-1, %eax
	jne	.LBB40_9
# %bb.4:
	movq	(%rsi), %rax
	movslq	4(%rax), %rcx
	movl	16(%rsi,%rcx), %eax
	andl	$19, %eax
	orl	$4, %eax
	movl	%eax, 16(%rsi,%rcx)
	movl	20(%rsi,%rcx), %ecx
	andl	%ecx, %eax
	jne	.LBB40_5
.LBB40_9:                               # Block address taken
$ehgcr_40_9:
	.seh_startepilogue
	addq	$120, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB40_5:
	testb	$2, %al
	leaq	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"(%rip), %rax
	leaq	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"(%rip), %rdx
	leaq	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"(%rip), %rsi
	cmoveq	%rax, %rdx
	testb	$4, %cl
	leaq	-32(%rbp), %rcx
	cmoveq	%rdx, %rsi
	movl	$1, %edx
	callq	"?make_error_code@std@@YA?AVerror_code@1@W4io_errc@1@@Z"
	vmovups	-32(%rbp), %xmm0
	vmovaps	%xmm0, -16(%rbp)
.Ltmp110:                               # EH_LABEL
	leaq	-72(%rbp), %rcx
	leaq	-16(%rbp), %rdx
	movq	%rsi, %r8
	callq	"??0system_error@std@@QEAA@Verror_code@1@PEBD@Z"
	nop
.Ltmp111:                               # EH_LABEL
# %bb.6:
	leaq	"??_7failure@ios_base@std@@6B@"(%rip), %rax
	movq	%rax, -72(%rbp)
.Ltmp112:                               # EH_LABEL
	leaq	"_TI5?AVfailure@ios_base@std@@"(%rip), %rdx
	leaq	-72(%rbp), %rcx
	callq	_CxxThrowException
	nop
.Ltmp113:                               # EH_LABEL
# %bb.7:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL
	.section	.text,"xr",discard,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
	.seh_endproc
	.def	"?catch$8@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?catch$8@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA":
.seh_proc "?catch$8@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA"
	.seh_handler __CxxFrameHandler3, @unwind, @except
.LBB40_8:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	112(%rdx), %rbp
	.seh_endprologue
	leaq	.LBB40_9(%rip), %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CATCHRET
	.seh_handlerdata
	.long	"$cppxdata$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL
	.section	.text,"xr",discard,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
	.seh_endproc
	.def	"?dtor$10@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$10@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA":
.seh_proc "?dtor$10@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA"
.LBB40_10:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	112(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end25:
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ",unique,25
	.p2align	2, 0x0
"$cppxdata$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ":
	.long	429065506                       # MagicNumber
	.long	3                               # MaxState
	.long	"$stateUnwindMap$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL # UnwindMap
	.long	1                               # NumTryBlocks
	.long	"$tryMap$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL # TryBlockMap
	.long	4                               # IPMapEntries
	.long	"$ip2state$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL # IPToStateXData
	.long	112                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ":
	.long	-1                              # ToState
	.long	"?dtor$10@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	0                               # Action
	.long	0                               # ToState
	.long	0                               # Action
"$tryMap$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ":
	.long	1                               # TryLow
	.long	1                               # TryHigh
	.long	2                               # CatchHigh
	.long	1                               # NumCatches
	.long	"$handlerMap$0$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"@IMGREL # HandlerArray
"$handlerMap$0$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ":
	.long	64                              # Adjectives
	.long	0                               # Type
	.long	0                               # CatchObjOffset
	.long	"?catch$8@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA"@IMGREL # Handler
	.long	72                              # ParentFrameOffset
"$ip2state$?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ":
	.long	.Lfunc_begin25@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp108@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp113@IMGREL                 # IP
	.long	-1                              # ToState
	.long	"?catch$8@?0??_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ@4HA"@IMGREL # IP
	.long	2                               # ToState
	.section	.text,"xr",discard,"?_Osfx@?$basic_ostream@DU?$char_traits@D@std@@@std@@QEAAXXZ"
                                        # -- End function
	.def	"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.globl	"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z" # -- Begin function ??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z
	.p2align	4
"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z": # @"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
.Lfunc_begin26:
.seh_proc "??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$160, %rsp
	.seh_stackalloc 160
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	20(%rbp), %rcx
	xorl	%edx, %edx
	movq	$-2, 24(%rbp)
	callq	"??0_Lockit@std@@QEAA@H@Z"
	movq	"?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB"(%rip), %rdi
	movq	"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"(%rip), %rbx
	testq	%rbx, %rbx
	je	.LBB41_1
# %bb.4:
	movq	8(%rsi), %rax
	cmpq	24(%rax), %rbx
	jb	.LBB41_5
	jmp	.LBB41_6
.LBB41_1:
	leaq	-96(%rbp), %rcx
	xorl	%edx, %edx
	callq	"??0_Lockit@std@@QEAA@H@Z"
	cmpq	$0, "?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"(%rip)
	jne	.LBB41_3
# %bb.2:
	movslq	"?_Id_cnt@id@locale@std@@0HA"(%rip), %rax
	incq	%rax
	movl	%eax, "?_Id_cnt@id@locale@std@@0HA"(%rip)
	movq	%rax, "?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"(%rip)
.LBB41_3:
	leaq	-96(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"(%rip), %rbx
	movq	8(%rsi), %rax
	cmpq	24(%rax), %rbx
	jae	.LBB41_6
.LBB41_5:
	movq	16(%rax), %rcx
	movq	(%rcx,%rbx,8), %r14
	testq	%r14, %r14
	jne	.LBB41_18
.LBB41_6:
	cmpb	$1, 36(%rax)
	jne	.LBB41_10
# %bb.7:
.Ltmp114:                               # EH_LABEL
	callq	"?_Getgloballocale@locale@std@@CAPEAV_Locimp@12@XZ"
	nop
.Ltmp115:                               # EH_LABEL
# %bb.8:
	cmpq	24(%rax), %rbx
	jae	.LBB41_10
# %bb.9:
	movq	16(%rax), %rax
	movq	(%rax,%rbx,8), %r14
	testq	%r14, %r14
	jne	.LBB41_18
.LBB41_10:
	movq	%rdi, %r14
	testq	%rdi, %rdi
	jne	.LBB41_18
# %bb.11:
.Ltmp116:                               # EH_LABEL
	movl	$16, %ecx
	callq	"??2@YAPEAX_K@Z"
	nop
.Ltmp117:                               # EH_LABEL
# %bb.12:
	movq	8(%rsi), %rdx
	movq	%rax, 8(%rbp)                   # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB41_13
# %bb.14:
	movq	40(%rdx), %rax
	addq	$48, %rdx
	testq	%rax, %rax
	cmovneq	%rax, %rdx
	jmp	.LBB41_15
.LBB41_13:
	leaq	"??_C@_00CNPNBAHC@?$AA@"(%rip), %rdx
.LBB41_15:
.Ltmp118:                               # EH_LABEL
	leaq	-96(%rbp), %rcx
	callq	"??0_Locinfo@std@@QEAA@PEBD@Z"
	nop
.Ltmp119:                               # EH_LABEL
# %bb.16:
	movq	8(%rbp), %rsi                   # 8-byte Reload
	leaq	-96(%rbp), %rcx
	leaq	"??_7?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"(%rip), %rax
	movl	$0, 8(%rsi)
	movq	%rax, (%rsi)
	callq	"??1_Locinfo@std@@QEAA@XZ"
	nop
.Ltmp120:                               # EH_LABEL
	movq	%rsi, %rcx
	callq	"?_Facet_Register@std@@YAXPEAV_Facet_base@1@@Z"
	nop
.Ltmp121:                               # EH_LABEL
# %bb.17:
	movq	8(%rbp), %r14                   # 8-byte Reload
	movq	(%r14), %rax
	movq	%r14, %rcx
	callq	*8(%rax)
	movq	%r14, "?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB"(%rip)
.LBB41_18:
	leaq	20(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	%r14, %rax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"@IMGREL
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$19@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$19@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$19@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"
.LBB41_19:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	20(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$20@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$20@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$20@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"
.LBB41_20:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rcx                   # 8-byte Reload
	movl	$16, %edx
	callq	"??3@YAXPEAX_K@Z"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$21@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$21@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$21@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"
.LBB41_21:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rcx                   # 8-byte Reload
	movl	$1, %edx
	movq	(%rcx), %rax
	callq	*(%rax)
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end26:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z",unique,26
	.p2align	2, 0x0
"$cppxdata$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z":
	.long	429065506                       # MagicNumber
	.long	3                               # MaxState
	.long	"$stateUnwindMap$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	5                               # IPMapEntries
	.long	"$ip2state$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"@IMGREL # IPToStateXData
	.long	152                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z":
	.long	-1                              # ToState
	.long	"?dtor$19@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$20@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$21@?0???$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
"$ip2state$??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z":
	.long	.Lfunc_begin26@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp114@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp118@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp120@IMGREL                 # IP
	.long	2                               # ToState
	.long	.Ltmp121@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$use_facet@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@YAAEBV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@0@AEBVlocale@0@@Z"
                                        # -- End function
	.def	"?_Throw_bad_cast@std@@YAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Throw_bad_cast@std@@YAXXZ"
	.globl	"?_Throw_bad_cast@std@@YAXXZ"   # -- Begin function ?_Throw_bad_cast@std@@YAXXZ
	.p2align	4
"?_Throw_bad_cast@std@@YAXXZ":          # @"?_Throw_bad_cast@std@@YAXXZ"
.seh_proc "?_Throw_bad_cast@std@@YAXXZ"
# %bb.0:
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	"??_C@_08EPJLHIJG@bad?5cast?$AA@"(%rip), %rax
	leaq	"??_7bad_cast@std@@6B@"(%rip), %rcx
	movq	$0, 48(%rsp)
	leaq	"_TI2?AVbad_cast@std@@"(%rip), %rdx
	movq	%rax, 40(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	32(%rsp), %rcx
	callq	_CxxThrowException
	int3
	.seh_endproc
                                        # -- End function
	.def	"??0_Locinfo@std@@QEAA@PEBD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0_Locinfo@std@@QEAA@PEBD@Z"
	.globl	"??0_Locinfo@std@@QEAA@PEBD@Z"  # -- Begin function ??0_Locinfo@std@@QEAA@PEBD@Z
	.p2align	4
"??0_Locinfo@std@@QEAA@PEBD@Z":         # @"??0_Locinfo@std@@QEAA@PEBD@Z"
.Lfunc_begin27:
.seh_proc "??0_Locinfo@std@@QEAA@PEBD@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	%rdx, %rsi
	xorl	%edx, %edx
	movq	$-2, -8(%rbp)
	movq	%rcx, %rdi
	callq	"??0_Lockit@std@@QEAA@H@Z"
	movq	$0, 8(%rdi)
	movb	$0, 16(%rdi)
	movq	$0, 24(%rdi)
	movb	$0, 32(%rdi)
	movq	$0, 40(%rdi)
	movw	$0, 48(%rdi)
	movq	$0, 56(%rdi)
	movw	$0, 64(%rdi)
	movq	$0, 72(%rdi)
	movb	$0, 80(%rdi)
	movq	$0, 88(%rdi)
	movb	$0, 96(%rdi)
	movq	%rdi, -16(%rbp)                 # 8-byte Spill
	testq	%rsi, %rsi
	je	.LBB43_3
# %bb.1:
.Ltmp122:                               # EH_LABEL
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	callq	"?_Locinfo_ctor@_Locinfo@std@@SAXPEAV12@PEBD@Z"
	nop
.Ltmp123:                               # EH_LABEL
# %bb.2:
	movq	-16(%rbp), %rax                 # 8-byte Reload
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
.LBB43_3:
.Ltmp124:                               # EH_LABEL
	leaq	"??_C@_0BA@ELKIONDK@bad?5locale?5name?$AA@"(%rip), %rcx
	callq	"?_Xruntime_error@std@@YAXPEBD@Z"
	nop
.Ltmp125:                               # EH_LABEL
# %bb.4:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??0_Locinfo@std@@QEAA@PEBD@Z"@IMGREL
	.section	.text,"xr",discard,"??0_Locinfo@std@@QEAA@PEBD@Z"
	.seh_endproc
	.def	"?dtor$5@?0???0_Locinfo@std@@QEAA@PEBD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$5@?0???0_Locinfo@std@@QEAA@PEBD@Z@4HA":
.seh_proc "?dtor$5@?0???0_Locinfo@std@@QEAA@PEBD@Z@4HA"
.LBB43_5:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	movq	-16(%rbp), %rax                 # 8-byte Reload
	movq	88(%rax), %rcx
	movq	%rax, %rsi
	testq	%rcx, %rcx
	je	.LBB43_7
# %bb.6:
	callq	free
.LBB43_7:
	movq	$0, 88(%rsi)
	movq	72(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB43_9
# %bb.8:
	callq	free
.LBB43_9:
	movq	$0, 72(%rsi)
	movq	56(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB43_11
# %bb.10:
	callq	free
.LBB43_11:
	movq	$0, 56(%rsi)
	movq	40(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB43_13
# %bb.12:
	callq	free
.LBB43_13:
	movq	$0, 40(%rsi)
	movq	24(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB43_15
# %bb.14:
	callq	free
.LBB43_15:
	movq	$0, 24(%rsi)
	movq	8(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB43_17
# %bb.16:
	callq	free
.LBB43_17:
	movq	%rsi, %rcx
	movq	$0, 8(%rsi)
	callq	"??1_Lockit@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end27:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0_Locinfo@std@@QEAA@PEBD@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0_Locinfo@std@@QEAA@PEBD@Z",unique,27
	.p2align	2, 0x0
"$cppxdata$??0_Locinfo@std@@QEAA@PEBD@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0_Locinfo@std@@QEAA@PEBD@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0_Locinfo@std@@QEAA@PEBD@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0_Locinfo@std@@QEAA@PEBD@Z":
	.long	-1                              # ToState
	.long	"?dtor$5@?0???0_Locinfo@std@@QEAA@PEBD@Z@4HA"@IMGREL # Action
"$ip2state$??0_Locinfo@std@@QEAA@PEBD@Z":
	.long	.Lfunc_begin27@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp122@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp125@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0_Locinfo@std@@QEAA@PEBD@Z"
                                        # -- End function
	.def	"??1_Locinfo@std@@QEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1_Locinfo@std@@QEAA@XZ"
	.globl	"??1_Locinfo@std@@QEAA@XZ"      # -- Begin function ??1_Locinfo@std@@QEAA@XZ
	.p2align	4
"??1_Locinfo@std@@QEAA@XZ":             # @"??1_Locinfo@std@@QEAA@XZ"
.Lfunc_begin28:
.seh_proc "??1_Locinfo@std@@QEAA@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	movq	%rcx, %rsi
	movq	$-2, (%rbp)
.Ltmp126:                               # EH_LABEL
	callq	"?_Locinfo_dtor@_Locinfo@std@@SAXPEAV12@@Z"
	nop
.Ltmp127:                               # EH_LABEL
# %bb.1:
	movq	88(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_3
# %bb.2:
	callq	free
.LBB44_3:
	movq	$0, 88(%rsi)
	movq	72(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_5
# %bb.4:
	callq	free
.LBB44_5:
	movq	$0, 72(%rsi)
	movq	56(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_7
# %bb.6:
	callq	free
.LBB44_7:
	movq	$0, 56(%rsi)
	movq	40(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_9
# %bb.8:
	callq	free
.LBB44_9:
	movq	$0, 40(%rsi)
	movq	24(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_11
# %bb.10:
	callq	free
.LBB44_11:
	movq	$0, 24(%rsi)
	movq	8(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB44_13
# %bb.12:
	callq	free
.LBB44_13:
	movq	$0, 8(%rsi)
	movq	%rsi, %rcx
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	jmp	"??1_Lockit@std@@QEAA@XZ"       # TAILCALL
	.seh_handlerdata
	.long	"$cppxdata$??1_Locinfo@std@@QEAA@XZ"@IMGREL
	.section	.text,"xr",discard,"??1_Locinfo@std@@QEAA@XZ"
	.seh_endproc
	.def	"?dtor$14@?0???1_Locinfo@std@@QEAA@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$14@?0???1_Locinfo@std@@QEAA@XZ@4HA":
.seh_proc "?dtor$14@?0???1_Locinfo@std@@QEAA@XZ@4HA"
.LBB44_14:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end28:
	.seh_handlerdata
	.section	.text,"xr",discard,"??1_Locinfo@std@@QEAA@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"??1_Locinfo@std@@QEAA@XZ",unique,28
	.p2align	2, 0x0
"$cppxdata$??1_Locinfo@std@@QEAA@XZ":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??1_Locinfo@std@@QEAA@XZ"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??1_Locinfo@std@@QEAA@XZ"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??1_Locinfo@std@@QEAA@XZ":
	.long	-1                              # ToState
	.long	"?dtor$14@?0???1_Locinfo@std@@QEAA@XZ@4HA"@IMGREL # Action
"$ip2state$??1_Locinfo@std@@QEAA@XZ":
	.long	.Lfunc_begin28@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp126@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp127@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??1_Locinfo@std@@QEAA@XZ"
                                        # -- End function
	.def	"?_Incref@facet@locale@std@@UEAAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Incref@facet@locale@std@@UEAAXXZ"
	.globl	"?_Incref@facet@locale@std@@UEAAXXZ" # -- Begin function ?_Incref@facet@locale@std@@UEAAXXZ
	.p2align	4
"?_Incref@facet@locale@std@@UEAAXXZ":   # @"?_Incref@facet@locale@std@@UEAAXXZ"
# %bb.0:
	lock		incl	8(%rcx)
	retq
                                        # -- End function
	.def	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"
	.globl	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ" # -- Begin function ?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ
	.p2align	4
"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ": # @"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"
# %bb.0:
	xorl	%eax, %eax
	lock		decl	8(%rcx)
	cmoveq	%rcx, %rax
	retq
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z"
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%r9, %rdi
	movq	248(%rsp), %r9
	movzbl	240(%rsp), %ebp
	movq	%r8, %rbx
	movq	%rdx, %rsi
	leaq	"??_C@_02BBAHNLBA@?$CFp?$AA@"(%rip), %r8
	leaq	80(%rsp), %r15
	movl	$64, %edx
	movq	%rcx, %r14
	movq	%r15, %rcx
	callq	sprintf_s
	vmovups	(%rbx), %xmm0
	cltq
	leaq	64(%rsp), %r8
	movq	%r15, 40(%rsp)
	movb	%bpl, 32(%rsp)
	movq	%r14, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	vmovaps	%xmm0, 64(%rsp)
	callq	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z";
	.scl	2;
	.type	32;
	.endef
	.globl	__real@7fffffffffffffff         # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z
	.section	.rdata,"dr",discard,__real@7fffffffffffffff
	.p2align	3, 0x0
__real@7fffffffffffffff:
	.quad	0x7fffffffffffffff              # double NaN
	.globl	__real@4202a05f20000000
	.section	.rdata,"dr",discard,__real@4202a05f20000000
	.p2align	3, 0x0
__real@4202a05f20000000:
	.quad	0x4202a05f20000000              # double 1.0E+10
	.globl	__real@7ff0000000000000
	.section	.rdata,"dr",discard,__real@7ff0000000000000
	.p2align	3, 0x0
__real@7ff0000000000000:
	.quad	0x7ff0000000000000              # double +Inf
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
.Lfunc_begin29:
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$184, %rsp
	.seh_stackalloc 184
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	vmovaps	%xmm7, 32(%rbp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 160
	vmovaps	%xmm6, 16(%rbp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 144
	.seh_endprologue
	vmovsd	168(%rbp), %xmm6                # xmm6 = mem[0],zero
	vxorpd	%xmm0, %xmm0, %xmm0
	movq	$-2, 8(%rbp)
	vmovapd	%xmm0, -32(%rbp)
	movq	$0, -16(%rbp)
	movq	$15, -8(%rbp)
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movq	%rcx, %rbx
	movl	24(%r9), %r13d
	movl	%r13d, %eax
	andl	$12288, %eax                    # imm = 0x3000
	cmpl	$12288, %eax                    # imm = 0x3000
	jne	.LBB48_4
# %bb.1:
	vandpd	__real@7fffffffffffffff(%rip){1to2}, %xmm6, %xmm7
	movl	$63, %r12d
	movl	$-1, %r15d
	jmp	.LBB48_2
.LBB48_4:
	movq	32(%rdi), %r15
	movq	%r15, %rcx
	testq	%r15, %r15
	jg	.LBB48_7
# %bb.5:
	movl	$6, %ecx
	jne	.LBB48_7
# %bb.6:
	xorl	%ecx, %ecx
	testl	%eax, %eax
	sete	%cl
.LBB48_7:
	cmpl	$8192, %eax                     # imm = 0x2000
	vandpd	__real@7fffffffffffffff(%rip){1to2}, %xmm6, %xmm7
	movslq	%ecx, %r12
	setne	%al
	vucomisd	__real@4202a05f20000000(%rip), %xmm7
	setbe	%cl
	orb	%al, %cl
	jne	.LBB48_9
# %bb.8:
	leaq	-36(%rbp), %rdx
	vmovapd	%xmm6, %xmm0
	callq	frexp
	movl	-36(%rbp), %eax
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	imull	$30103, %ecx, %eax              # imm = 0x7597
	shrl	$5, %eax
	imulq	$175921861, %rax, %rax          # imm = 0xA7C5AC5
	shrq	$39, %rax
	addq	%rax, %r12
.LBB48_9:
	addq	$50, %r12
	je	.LBB48_10
# %bb.11:
	cmpq	$15, %r12
	jbe	.LBB48_12
.LBB48_2:
.Ltmp128:                               # EH_LABEL
	leaq	-32(%rbp), %rcx
	movb	$0, 32(%rsp)
	movq	%r12, %rdx
	movq	%r12, %r9
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	nop
.Ltmp129:                               # EH_LABEL
# %bb.3:
	movl	24(%rdi), %r13d
	jmp	.LBB48_13
.LBB48_10:
	movq	$0, -16(%rbp)
	movb	$0, -32(%rbp)
	jmp	.LBB48_13
.LBB48_12:
	leaq	-32(%rbp), %rcx
	movq	%r12, -16(%rbp)
	xorl	%edx, %edx
	movq	%r12, %r8
	callq	memset
	movb	$0, -32(%rbp,%r12)
.LBB48_13:
	movl	%r13d, %eax
	andl	$-17, %eax
	vucomisd	__real@7ff0000000000000(%rip), %xmm7
	movb	$37, (%rbp)
	cmovnel	%r13d, %eax
	testb	$32, %al
	jne	.LBB48_15
# %bb.14:
	leaq	1(%rbp), %rcx
	testb	$16, %al
	jne	.LBB48_17
	jmp	.LBB48_18
.LBB48_15:
	leaq	2(%rbp), %rcx
	movb	$43, 1(%rbp)
	testb	$16, %al
	je	.LBB48_18
.LBB48_17:
	movb	$35, (%rcx)
	incq	%rcx
.LBB48_18:
	testb	$4, %al
	movl	$1634100583, %edx               # imm = 0x61666567
	movl	$1095124295, %r8d               # imm = 0x41464547
	movw	$10798, (%rcx)                  # imm = 0x2A2E
	movb	$76, 2(%rcx)
	cmovel	%edx, %r8d
	shrl	$9, %eax
	movq	-16(%rbp), %rdx
	andb	$24, %al
	cmpq	$16, -8(%rbp)
	shrxl	%eax, %r8d, %eax
	movb	%al, 3(%rcx)
	movb	$0, 4(%rcx)
	jb	.LBB48_19
# %bb.20:
	movq	-32(%rbp), %rcx
	jmp	.LBB48_21
.LBB48_19:
	leaq	-32(%rbp), %rcx
.LBB48_21:
.Ltmp130:                               # EH_LABEL
	vmovsd	%xmm6, 32(%rsp)
	movq	%rbp, %r8
	movl	%r15d, %r9d
	callq	sprintf_s
	nop
.Ltmp131:                               # EH_LABEL
# %bb.22:
	movzbl	160(%rbp), %ecx
	cmpq	$16, -8(%rbp)
	jb	.LBB48_23
# %bb.24:
	movq	-32(%rbp), %rdx
	jmp	.LBB48_25
.LBB48_23:
	leaq	-32(%rbp), %rdx
.LBB48_25:
	vmovupd	(%r14), %xmm0
	vmovapd	%xmm0, -64(%rbp)
.Ltmp132:                               # EH_LABEL
	vucomisd	__real@7ff0000000000000(%rip), %xmm7
	cltq
	leaq	-64(%rbp), %r8
	movq	%rdx, 40(%rsp)
	movb	%cl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	setne	56(%rsp)
	callq	"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	nop
.Ltmp133:                               # EH_LABEL
# %bb.26:
	movq	-8(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB48_34
# %bb.27:
	movq	-32(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB48_33
# %bb.28:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB48_29
# %bb.32:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB48_33:
	callq	"??3@YAXPEAX_K@Z"
.LBB48_34:
	vmovaps	16(%rbp), %xmm6                 # 16-byte Reload
	vmovaps	32(%rbp), %xmm7                 # 16-byte Reload
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$184, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB48_29:
.Ltmp134:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp135:                               # EH_LABEL
# %bb.30:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"@IMGREL
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.seh_endproc
	.def	"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA":
.seh_proc "?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA"
.LBB48_31:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$104, %rsp
	.seh_stackalloc 104
	leaq	128(%rdx), %rbp
	vmovapd	%xmm7, 64(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 64
	vmovapd	%xmm6, 80(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 80
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.seh_endproc
	.def	"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA":
.seh_proc "?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA"
.LBB48_35:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$104, %rsp
	.seh_stackalloc 104
	leaq	128(%rdx), %rbp
	vmovapd	%xmm7, 64(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 64
	vmovapd	%xmm6, 80(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 80
	.seh_endprologue
	leaq	-32(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	vmovaps	80(%rsp), %xmm6                 # 16-byte Reload
	vmovaps	64(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$104, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end29:
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z",unique,29
	.p2align	2, 0x0
"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	6                               # IPMapEntries
	.long	"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"@IMGREL # IPToStateXData
	.long	136                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z":
	.long	-1                              # ToState
	.long	"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z@4HA"@IMGREL # Action
"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z":
	.long	.Lfunc_begin29@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp128@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp129@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp130@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp134@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp135@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
.Lfunc_begin30:
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$184, %rsp
	.seh_stackalloc 184
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	vmovaps	%xmm7, 32(%rbp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 160
	vmovaps	%xmm6, 16(%rbp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 144
	.seh_endprologue
	vmovsd	168(%rbp), %xmm6                # xmm6 = mem[0],zero
	vxorpd	%xmm0, %xmm0, %xmm0
	movq	$-2, 8(%rbp)
	vmovapd	%xmm0, -32(%rbp)
	movq	$0, -16(%rbp)
	movq	$15, -8(%rbp)
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movq	%rcx, %rbx
	movl	24(%r9), %r13d
	movl	%r13d, %eax
	andl	$12288, %eax                    # imm = 0x3000
	cmpl	$12288, %eax                    # imm = 0x3000
	jne	.LBB49_4
# %bb.1:
	vandpd	__real@7fffffffffffffff(%rip){1to2}, %xmm6, %xmm7
	movl	$63, %r12d
	movl	$-1, %r15d
	jmp	.LBB49_2
.LBB49_4:
	movq	32(%rdi), %r15
	movq	%r15, %rcx
	testq	%r15, %r15
	jg	.LBB49_7
# %bb.5:
	movl	$6, %ecx
	jne	.LBB49_7
# %bb.6:
	xorl	%ecx, %ecx
	testl	%eax, %eax
	sete	%cl
.LBB49_7:
	cmpl	$8192, %eax                     # imm = 0x2000
	vandpd	__real@7fffffffffffffff(%rip){1to2}, %xmm6, %xmm7
	movslq	%ecx, %r12
	setne	%al
	vucomisd	__real@4202a05f20000000(%rip), %xmm7
	setbe	%cl
	orb	%al, %cl
	jne	.LBB49_9
# %bb.8:
	leaq	-36(%rbp), %rdx
	vmovapd	%xmm6, %xmm0
	callq	frexp
	movl	-36(%rbp), %eax
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	imull	$30103, %ecx, %eax              # imm = 0x7597
	shrl	$5, %eax
	imulq	$175921861, %rax, %rax          # imm = 0xA7C5AC5
	shrq	$39, %rax
	addq	%rax, %r12
.LBB49_9:
	addq	$50, %r12
	je	.LBB49_10
# %bb.11:
	cmpq	$15, %r12
	jbe	.LBB49_12
.LBB49_2:
.Ltmp136:                               # EH_LABEL
	leaq	-32(%rbp), %rcx
	movb	$0, 32(%rsp)
	movq	%r12, %rdx
	movq	%r12, %r9
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	nop
.Ltmp137:                               # EH_LABEL
# %bb.3:
	movl	24(%rdi), %r13d
	jmp	.LBB49_13
.LBB49_10:
	movq	$0, -16(%rbp)
	movb	$0, -32(%rbp)
	jmp	.LBB49_13
.LBB49_12:
	leaq	-32(%rbp), %rcx
	movq	%r12, -16(%rbp)
	xorl	%edx, %edx
	movq	%r12, %r8
	callq	memset
	movb	$0, -32(%rbp,%r12)
.LBB49_13:
	movl	%r13d, %eax
	andl	$-17, %eax
	vucomisd	__real@7ff0000000000000(%rip), %xmm7
	movb	$37, (%rbp)
	cmovnel	%r13d, %eax
	testb	$32, %al
	jne	.LBB49_15
# %bb.14:
	leaq	1(%rbp), %rcx
	testb	$16, %al
	jne	.LBB49_17
	jmp	.LBB49_18
.LBB49_15:
	leaq	2(%rbp), %rcx
	movb	$43, 1(%rbp)
	testb	$16, %al
	je	.LBB49_18
.LBB49_17:
	movb	$35, (%rcx)
	incq	%rcx
.LBB49_18:
	testb	$4, %al
	movl	$1634100583, %edx               # imm = 0x61666567
	movl	$1095124295, %r8d               # imm = 0x41464547
	movw	$10798, (%rcx)                  # imm = 0x2A2E
	cmovel	%edx, %r8d
	shrl	$9, %eax
	movq	-16(%rbp), %rdx
	andb	$24, %al
	cmpq	$16, -8(%rbp)
	shrxl	%eax, %r8d, %eax
	movb	%al, 2(%rcx)
	movb	$0, 3(%rcx)
	jb	.LBB49_19
# %bb.20:
	movq	-32(%rbp), %rcx
	jmp	.LBB49_21
.LBB49_19:
	leaq	-32(%rbp), %rcx
.LBB49_21:
.Ltmp138:                               # EH_LABEL
	vmovsd	%xmm6, 32(%rsp)
	movq	%rbp, %r8
	movl	%r15d, %r9d
	callq	sprintf_s
	nop
.Ltmp139:                               # EH_LABEL
# %bb.22:
	movzbl	160(%rbp), %ecx
	cmpq	$16, -8(%rbp)
	jb	.LBB49_23
# %bb.24:
	movq	-32(%rbp), %rdx
	jmp	.LBB49_25
.LBB49_23:
	leaq	-32(%rbp), %rdx
.LBB49_25:
	vmovupd	(%r14), %xmm0
	vmovapd	%xmm0, -64(%rbp)
.Ltmp140:                               # EH_LABEL
	vucomisd	__real@7ff0000000000000(%rip), %xmm7
	cltq
	leaq	-64(%rbp), %r8
	movq	%rdx, 40(%rsp)
	movb	%cl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	setne	56(%rsp)
	callq	"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	nop
.Ltmp141:                               # EH_LABEL
# %bb.26:
	movq	-8(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB49_34
# %bb.27:
	movq	-32(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB49_33
# %bb.28:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB49_29
# %bb.32:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB49_33:
	callq	"??3@YAXPEAX_K@Z"
.LBB49_34:
	vmovaps	16(%rbp), %xmm6                 # 16-byte Reload
	vmovaps	32(%rbp), %xmm7                 # 16-byte Reload
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$184, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB49_29:
.Ltmp142:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp143:                               # EH_LABEL
# %bb.30:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"@IMGREL
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.seh_endproc
	.def	"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA":
.seh_proc "?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA"
.LBB49_31:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$104, %rsp
	.seh_stackalloc 104
	leaq	128(%rdx), %rbp
	vmovapd	%xmm7, 64(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 64
	vmovapd	%xmm6, 80(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 80
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.seh_endproc
	.def	"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA":
.seh_proc "?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA"
.LBB49_35:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$104, %rsp
	.seh_stackalloc 104
	leaq	128(%rdx), %rbp
	vmovapd	%xmm7, 64(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 64
	vmovapd	%xmm6, 80(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 80
	.seh_endprologue
	leaq	-32(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	vmovaps	80(%rsp), %xmm6                 # 16-byte Reload
	vmovaps	64(%rsp), %xmm7                 # 16-byte Reload
	.seh_startepilogue
	addq	$104, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end30:
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z",unique,30
	.p2align	2, 0x0
"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	6                               # IPMapEntries
	.long	"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"@IMGREL # IPToStateXData
	.long	136                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z":
	.long	-1                              # ToState
	.long	"?dtor$31@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$35@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z@4HA"@IMGREL # Action
"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z":
	.long	.Lfunc_begin30@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp136@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp137@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp138@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp142@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp143@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z"
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%rcx, %rbx
	movl	24(%r9), %ecx
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movb	$37, 56(%rsp)
	testb	$32, %cl
	jne	.LBB50_2
# %bb.1:
	leaq	57(%rsp), %rax
	testb	$8, %cl
	jne	.LBB50_4
	jmp	.LBB50_5
.LBB50_2:
	leaq	58(%rsp), %rax
	movb	$43, 57(%rsp)
	testb	$8, %cl
	je	.LBB50_5
.LBB50_4:
	movb	$35, (%rax)
	incq	%rax
.LBB50_5:
	movq	248(%rsp), %r9
	movzbl	240(%rsp), %ebp
	movl	%ecx, %edx
	andl	$3584, %edx                     # imm = 0xE00
	movb	$52, 2(%rax)
	movw	$13897, (%rax)                  # imm = 0x3649
	cmpl	$1024, %edx                     # imm = 0x400
	je	.LBB50_6
# %bb.7:
	cmpl	$2048, %edx                     # imm = 0x800
	jne	.LBB50_8
# %bb.9:
	testb	$4, %cl
	sete	%cl
	shlb	$5, %cl
	orb	$88, %cl
	jmp	.LBB50_10
.LBB50_6:
	movb	$111, %cl
	jmp	.LBB50_10
.LBB50_8:
	movb	$117, %cl
.LBB50_10:
	leaq	80(%rsp), %r15
	leaq	56(%rsp), %r8
	movl	$64, %edx
	movb	%cl, 3(%rax)
	movb	$0, 4(%rax)
	movq	%r15, %rcx
	callq	sprintf_s
	vmovups	(%r14), %xmm0
	cltq
	leaq	64(%rsp), %r8
	movq	%r15, 40(%rsp)
	movb	%bpl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	vmovaps	%xmm0, 64(%rsp)
	callq	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z"
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%rcx, %rbx
	movl	24(%r9), %ecx
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movb	$37, 56(%rsp)
	testb	$32, %cl
	jne	.LBB51_2
# %bb.1:
	leaq	57(%rsp), %rax
	testb	$8, %cl
	jne	.LBB51_4
	jmp	.LBB51_5
.LBB51_2:
	leaq	58(%rsp), %rax
	movb	$43, 57(%rsp)
	testb	$8, %cl
	je	.LBB51_5
.LBB51_4:
	movb	$35, (%rax)
	incq	%rax
.LBB51_5:
	movq	248(%rsp), %r9
	movzbl	240(%rsp), %ebp
	movl	%ecx, %edx
	andl	$3584, %edx                     # imm = 0xE00
	movb	$52, 2(%rax)
	movw	$13897, (%rax)                  # imm = 0x3649
	cmpl	$1024, %edx                     # imm = 0x400
	je	.LBB51_6
# %bb.7:
	cmpl	$2048, %edx                     # imm = 0x800
	jne	.LBB51_8
# %bb.9:
	testb	$4, %cl
	sete	%cl
	shlb	$5, %cl
	orb	$88, %cl
	jmp	.LBB51_10
.LBB51_6:
	movb	$111, %cl
	jmp	.LBB51_10
.LBB51_8:
	movb	$100, %cl
.LBB51_10:
	leaq	80(%rsp), %r15
	leaq	56(%rsp), %r8
	movl	$64, %edx
	movb	%cl, 3(%rax)
	movb	$0, 4(%rax)
	movq	%r15, %rcx
	callq	sprintf_s
	vmovups	(%r14), %xmm0
	cltq
	leaq	64(%rsp), %r8
	movq	%r15, 40(%rsp)
	movb	%bpl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	vmovaps	%xmm0, 64(%rsp)
	callq	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z"
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%rcx, %rbx
	movl	24(%r9), %ecx
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movb	$37, 58(%rsp)
	testb	$32, %cl
	jne	.LBB52_2
# %bb.1:
	leaq	59(%rsp), %rax
	testb	$8, %cl
	jne	.LBB52_4
	jmp	.LBB52_5
.LBB52_2:
	leaq	60(%rsp), %rax
	movb	$43, 59(%rsp)
	testb	$8, %cl
	je	.LBB52_5
.LBB52_4:
	movb	$35, (%rax)
	incq	%rax
.LBB52_5:
	movl	248(%rsp), %r9d
	movzbl	240(%rsp), %ebp
	movl	%ecx, %edx
	andl	$3584, %edx                     # imm = 0xE00
	movb	$108, (%rax)
	cmpl	$1024, %edx                     # imm = 0x400
	je	.LBB52_6
# %bb.7:
	cmpl	$2048, %edx                     # imm = 0x800
	jne	.LBB52_8
# %bb.9:
	testb	$4, %cl
	sete	%cl
	shlb	$5, %cl
	orb	$88, %cl
	jmp	.LBB52_10
.LBB52_6:
	movb	$111, %cl
	jmp	.LBB52_10
.LBB52_8:
	movb	$117, %cl
.LBB52_10:
	leaq	80(%rsp), %r15
	leaq	58(%rsp), %r8
	movl	$64, %edx
	movb	%cl, 1(%rax)
	movb	$0, 2(%rax)
	movq	%r15, %rcx
	callq	sprintf_s
	vmovups	(%r14), %xmm0
	cltq
	leaq	64(%rsp), %r8
	movq	%r15, 40(%rsp)
	movb	%bpl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	vmovaps	%xmm0, 64(%rsp)
	callq	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z"
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$152, %rsp
	.seh_stackalloc 152
	.seh_endprologue
	movq	%rcx, %rbx
	movl	24(%r9), %ecx
	movq	%r9, %rdi
	movq	%r8, %r14
	movq	%rdx, %rsi
	movb	$37, 58(%rsp)
	testb	$32, %cl
	jne	.LBB53_2
# %bb.1:
	leaq	59(%rsp), %rax
	testb	$8, %cl
	jne	.LBB53_4
	jmp	.LBB53_5
.LBB53_2:
	leaq	60(%rsp), %rax
	movb	$43, 59(%rsp)
	testb	$8, %cl
	je	.LBB53_5
.LBB53_4:
	movb	$35, (%rax)
	incq	%rax
.LBB53_5:
	movl	248(%rsp), %r9d
	movzbl	240(%rsp), %ebp
	movl	%ecx, %edx
	andl	$3584, %edx                     # imm = 0xE00
	movb	$108, (%rax)
	cmpl	$1024, %edx                     # imm = 0x400
	je	.LBB53_6
# %bb.7:
	cmpl	$2048, %edx                     # imm = 0x800
	jne	.LBB53_8
# %bb.9:
	testb	$4, %cl
	sete	%cl
	shlb	$5, %cl
	orb	$88, %cl
	jmp	.LBB53_10
.LBB53_6:
	movb	$111, %cl
	jmp	.LBB53_10
.LBB53_8:
	movb	$100, %cl
.LBB53_10:
	leaq	80(%rsp), %r15
	leaq	58(%rsp), %r8
	movl	$64, %edx
	movb	%cl, 1(%rax)
	movb	$0, 2(%rax)
	movq	%r15, %rcx
	callq	sprintf_s
	vmovups	(%r14), %xmm0
	cltq
	leaq	64(%rsp), %r8
	movq	%r15, 40(%rsp)
	movb	%bpl, 32(%rsp)
	movq	%rbx, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r9
	movq	%rax, 48(%rsp)
	vmovaps	%xmm0, 64(%rsp)
	callq	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$152, %rsp
	popq	%rbx
	popq	%rbp
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.globl	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z" # -- Begin function ?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z
	.p2align	4
"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z": # @"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
.Lfunc_begin31:
.seh_proc "?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$200, %rsp
	.seh_stackalloc 200
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	$-2, 64(%rbp)
	movq	%rdx, %rsi
	movzbl	184(%rbp), %ebx
	movzbl	176(%rbp), %edx
	movq	%r8, %r12
	testb	$64, 25(%r9)
	jne	.LBB54_2
# %bb.1:
	vmovups	(%r12), %xmm0
	movzbl	%bl, %eax
	leaq	-48(%rbp), %r8
	vmovaps	%xmm0, -48(%rbp)
	movq	(%rcx), %r10
	movb	%dl, 32(%rsp)
	movq	%rsi, %rdx
	movl	%eax, 40(%rsp)
	callq	*72(%r10)
	jmp	.LBB54_55
.LBB54_2:
	movq	64(%r9), %rax
	movq	%r9, %rdi
	movq	8(%rax), %rcx
	movq	%rcx, 8(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp144:                               # EH_LABEL
	movq	%rbp, %r14
	movq	%r14, %rcx
	callq	"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	nop
.Ltmp145:                               # EH_LABEL
# %bb.3:
	movq	8(%rbp), %rcx
	movq	%rax, %r15
	testq	%rcx, %rcx
	je	.LBB54_6
# %bb.4:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB54_6
# %bb.5:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB54_6:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%r12, 32(%rbp)                  # 8-byte Spill
	movq	%rdi, -16(%rbp)                 # 8-byte Spill
	movq	%rsi, -24(%rbp)                 # 8-byte Spill
	vmovaps	%xmm0, (%rbp)
	movq	$0, 16(%rbp)
	movq	$15, 24(%rbp)
	testb	%bl, %bl
	je	.LBB54_12
# %bb.7:
	movq	(%r15), %rax
.Ltmp148:                               # EH_LABEL
	leaq	-80(%rbp), %rdx
	movq	%r15, %rcx
	callq	*56(%rax)
	nop
.Ltmp149:                               # EH_LABEL
	jmp	.LBB54_13
.LBB54_12:
	movq	(%r15), %rax
.Ltmp146:                               # EH_LABEL
	leaq	-80(%rbp), %rdx
	movq	%r15, %rcx
	callq	*48(%rax)
	nop
.Ltmp147:                               # EH_LABEL
.LBB54_13:
	vmovups	-80(%rbp), %ymm0
	movq	-16(%rbp), %rcx                 # 8-byte Reload
	movq	32(%rbp), %r8                   # 8-byte Reload
	xorl	%r13d, %r13d
	vmovups	%ymm0, (%rbp)
	movq	40(%rcx), %rax
	movq	16(%rbp), %rsi
	movzbl	(%r8), %edi
	movq	%rax, %rbx
	subq	%rsi, %rbx
	cmovbq	%r13, %rbx
	testq	%rax, %rax
	movl	$448, %eax                      # imm = 0x1C0
	cmovgq	%rbx, %r13
	andl	24(%rcx), %eax
	cmpl	$64, %eax
	jne	.LBB54_15
# %bb.14:
	movq	8(%r8), %r12
	jmp	.LBB54_26
.LBB54_15:
	movl	1(%r8), %eax
	movl	4(%r8), %ecx
	movl	%ecx, 43(%rbp)
	movl	%eax, 40(%rbp)
	movq	8(%r8), %r12
	testq	%r13, %r13
	je	.LBB54_25
# %bb.16:
	testq	%r12, %r12
	je	.LBB54_17
# %bb.18:
	movzbl	176(%rbp), %r15d
	movl	$1, %r13d
	jmp	.LBB54_19
	.p2align	4
.LBB54_21:                              #   in Loop: Header=BB54_19 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%r12), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	176(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%rbx
	je	.LBB54_25
.LBB54_19:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r12), %rax
	cmpq	$0, (%rax)
	je	.LBB54_22
# %bb.20:                               #   in Loop: Header=BB54_19 Depth=1
	movq	88(%r12), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB54_21
.LBB54_22:                              #   in Loop: Header=BB54_19 Depth=1
	movq	(%r12), %rax
.Ltmp150:                               # EH_LABEL
	movq	%r12, %rcx
	movl	%r15d, %edx
	vzeroupper
	callq	*24(%rax)
	nop
.Ltmp151:                               # EH_LABEL
# %bb.23:                               #   in Loop: Header=BB54_19 Depth=1
	cmpl	$-1, %eax
	movzbl	%dil, %edi
	cmovel	%r13d, %edi
	decq	%rbx
	jne	.LBB54_19
	jmp	.LBB54_25
.LBB54_17:
	movb	$1, %dil
.LBB54_25:
	movq	32(%rbp), %r8                   # 8-byte Reload
	xorl	%r13d, %r13d
	movb	%dil, (%r8)
	leaq	1(%r8), %rax
	movl	40(%rbp), %ecx
	movl	43(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	%r12, 8(%r8)
.LBB54_26:
	movq	(%rbp), %rdx
	movq	24(%rbp), %r15
	movl	1(%r8), %eax
	movl	4(%r8), %ecx
	movl	%eax, 48(%rbp)
	movl	%ecx, 51(%rbp)
	movq	%rdx, -8(%rbp)                  # 8-byte Spill
	testq	%rsi, %rsi
	je	.LBB54_36
# %bb.27:
	testq	%r12, %r12
	je	.LBB54_28
# %bb.29:
	cmpq	$16, %r15
	movl	$1, %ebx
	cmovaeq	%rdx, %r14
	jmp	.LBB54_30
	.p2align	4
.LBB54_32:                              #   in Loop: Header=BB54_30 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r12), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%r14
	decq	%rsi
	je	.LBB54_36
.LBB54_30:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r12), %rcx
	movzbl	(%r14), %eax
	cmpq	$0, (%rcx)
	je	.LBB54_33
# %bb.31:                               #   in Loop: Header=BB54_30 Depth=1
	movq	88(%r12), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB54_32
.LBB54_33:                              #   in Loop: Header=BB54_30 Depth=1
	movzbl	%al, %edx
	movq	(%r12), %rax
.Ltmp152:                               # EH_LABEL
	movq	%r12, %rcx
	vzeroupper
	callq	*24(%rax)
	nop
.Ltmp153:                               # EH_LABEL
# %bb.34:                               #   in Loop: Header=BB54_30 Depth=1
	cmpl	$-1, %eax
	movzbl	%dil, %edi
	cmovel	%ebx, %edi
	incq	%r14
	decq	%rsi
	jne	.LBB54_30
	jmp	.LBB54_36
.LBB54_28:
	movb	$1, %dil
.LBB54_36:
	movq	32(%rbp), %r8                   # 8-byte Reload
	movb	%dil, (%r8)
	leaq	1(%r8), %rax
	movl	48(%rbp), %ecx
	movl	51(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	-16(%rbp), %rcx                 # 8-byte Reload
	movq	%r12, 8(%r8)
	movq	$0, 40(%rcx)
	movl	(%rax), %ecx
	movl	3(%rax), %eax
	movzbl	(%r8), %esi
	movl	%eax, 59(%rbp)
	movl	%ecx, 56(%rbp)
	movq	8(%r8), %rdi
	testq	%r13, %r13
	je	.LBB54_46
# %bb.37:
	testq	%rdi, %rdi
	je	.LBB54_38
# %bb.39:
	movzbl	176(%rbp), %ebx
	movl	$1, %r14d
	jmp	.LBB54_40
	.p2align	4
.LBB54_42:                              #   in Loop: Header=BB54_40 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%rdi), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	176(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%r13
	je	.LBB54_46
.LBB54_40:                              # =>This Inner Loop Header: Depth=1
	movq	64(%rdi), %rax
	cmpq	$0, (%rax)
	je	.LBB54_43
# %bb.41:                               #   in Loop: Header=BB54_40 Depth=1
	movq	88(%rdi), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB54_42
.LBB54_43:                              #   in Loop: Header=BB54_40 Depth=1
	movq	(%rdi), %rax
.Ltmp154:                               # EH_LABEL
	movq	%rdi, %rcx
	movl	%ebx, %edx
	vzeroupper
	callq	*24(%rax)
	nop
.Ltmp155:                               # EH_LABEL
# %bb.44:                               #   in Loop: Header=BB54_40 Depth=1
	cmpl	$-1, %eax
	movzbl	%sil, %esi
	cmovel	%r14d, %esi
	decq	%r13
	jne	.LBB54_40
	jmp	.LBB54_46
.LBB54_38:
	movb	$1, %sil
.LBB54_46:
	movq	-24(%rbp), %rax                 # 8-byte Reload
	movl	56(%rbp), %edx
	movl	59(%rbp), %ecx
	movb	%sil, (%rax)
	movq	%rax, %rsi
	movl	%edx, 1(%rsi)
	movl	%ecx, 4(%rsi)
	movq	%rdi, 8(%rsi)
	cmpq	$16, %r15
	jb	.LBB54_55
# %bb.47:
	leaq	1(%r15), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB54_48
# %bb.49:
	movq	-8(%rbp), %rcx                  # 8-byte Reload
	movq	-8(%rcx), %rax
	addq	$-8, %rcx
	subq	%rax, %rcx
	cmpq	$32, %rcx
	jae	.LBB54_50
# %bb.53:
	addq	$40, %r15
	movq	%rax, %rcx
	movq	%r15, %rdx
	jmp	.LBB54_54
.LBB54_48:
	movq	-8(%rbp), %rcx                  # 8-byte Reload
.LBB54_54:
	vzeroupper
	callq	"??3@YAXPEAX_K@Z"
.LBB54_55:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$200, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	vzeroupper
	retq
.LBB54_50:
.Ltmp156:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	vzeroupper
	callq	_invoke_watson
	nop
.Ltmp157:                               # EH_LABEL
# %bb.51:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"@IMGREL
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.seh_endproc
	.def	"?dtor$8@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$8@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA":
.seh_proc "?dtor$8@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"
.LBB54_8:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB54_11
# %bb.9:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB54_11
# %bb.10:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB54_11:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.seh_endproc
	.def	"?dtor$52@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$52@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA":
.seh_proc "?dtor$52@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"
.LBB54_52:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.seh_endproc
	.def	"?dtor$56@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$56@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA":
.seh_proc "?dtor$56@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"
.LBB54_56:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	%rbp, %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end31:
	.seh_handlerdata
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z",unique,31
	.p2align	2, 0x0
"$cppxdata$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z":
	.long	429065506                       # MagicNumber
	.long	3                               # MaxState
	.long	"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	6                               # IPMapEntries
	.long	"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"@IMGREL # IPToStateXData
	.long	192                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z":
	.long	-1                              # ToState
	.long	"?dtor$8@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$52@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$56@?0??do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z@4HA"@IMGREL # Action
"$ip2state$?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z":
	.long	.Lfunc_begin31@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp144@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp145@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp148@IMGREL                 # IP
	.long	2                               # ToState
	.long	.Ltmp156@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp157@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"
                                        # -- End function
	.def	"??_G_Facet_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G_Facet_base@std@@UEAAPEAXI@Z"
	.globl	"??_G_Facet_base@std@@UEAAPEAXI@Z" # -- Begin function ??_G_Facet_base@std@@UEAAPEAXI@Z
	.p2align	4
"??_G_Facet_base@std@@UEAAPEAXI@Z":     # @"??_G_Facet_base@std@@UEAAPEAXI@Z"
# %bb.0:
	ud2
                                        # -- End function
	.def	"??_Gfacet@locale@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gfacet@locale@std@@MEAAPEAXI@Z"
	.globl	"??_Gfacet@locale@std@@MEAAPEAXI@Z" # -- Begin function ??_Gfacet@locale@std@@MEAAPEAXI@Z
	.p2align	4
"??_Gfacet@locale@std@@MEAAPEAXI@Z":    # @"??_Gfacet@locale@std@@MEAAPEAXI@Z"
.seh_proc "??_Gfacet@locale@std@@MEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	testb	$1, %dl
	je	.LBB56_2
# %bb.1:
	movl	$16, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB56_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
	.globl	"??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z" # -- Begin function ??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z
	.p2align	4
"??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z": # @"??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
.seh_proc "??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	testb	$1, %dl
	je	.LBB57_2
# %bb.1:
	movl	$16, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB57_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.globl	"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z" # -- Begin function ?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z
	.p2align	4
"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z": # @"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
.Lfunc_begin32:
.seh_proc "?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$200, %rsp
	.seh_stackalloc 200
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	192(%rbp), %r14
	movq	184(%rbp), %r15
	movq	$-2, 64(%rbp)
	movq	%r9, %rdi
	testq	%r14, %r14
	je	.LBB58_1
# %bb.2:
	movzbl	(%r15), %eax
	movl	$1, %ecx
	cmpb	$43, %al
	je	.LBB58_4
# %bb.3:
	xorl	%ecx, %ecx
	cmpb	$45, %al
	sete	%cl
	jmp	.LBB58_4
.LBB58_1:
	xorl	%ecx, %ecx
.LBB58_4:
	movl	$3584, %eax                     # imm = 0xE00
	andl	24(%rdi), %eax
	movq	%r8, 56(%rbp)                   # 8-byte Spill
	movq	%rdx, -72(%rbp)                 # 8-byte Spill
	movq	%rcx, 48(%rbp)                  # 8-byte Spill
	cmpl	$2048, %eax                     # imm = 0x800
	jne	.LBB58_9
# %bb.5:
	leaq	2(%rcx), %rax
	cmpq	%r14, %rax
	ja	.LBB58_9
# %bb.6:
	cmpb	$48, (%r15,%rcx)
	jne	.LBB58_9
# %bb.7:
	movzbl	1(%r15,%rcx), %ecx
	orl	$32, %ecx
	cmpl	$120, %ecx
	jne	.LBB58_9
# %bb.8:
	movq	%rax, 48(%rbp)                  # 8-byte Spill
.LBB58_9:
	movq	64(%rdi), %rax
	movq	8(%rax), %rcx
	movq	%rcx, 24(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp158:                               # EH_LABEL
	leaq	16(%rbp), %rsi
	movq	%rsi, %rcx
	callq	"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	nop
.Ltmp159:                               # EH_LABEL
# %bb.10:
	movq	24(%rbp), %rcx
	movq	%rax, %r13
	testq	%rcx, %rcx
	je	.LBB58_13
# %bb.11:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB58_13
# %bb.12:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB58_13:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdi, -32(%rbp)                 # 8-byte Spill
	vmovups	%ymm0, 16(%rbp)
	testq	%r14, %r14
	js	.LBB58_147
# %bb.14:
	movl	$15, %edi
	movq	%rsi, %r12
	cmpq	$16, %r14
	jb	.LBB58_19
# %bb.15:
	movq	%r14, %rax
	orq	$15, %rax
	movl	$22, %edi
	cmpq	$23, %rax
	cmovaeq	%rax, %rdi
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB58_17
# %bb.16:
	leaq	40(%rdi), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r12
	andq	$-32, %r12
	movq	%rax, -8(%r12)
	jmp	.LBB58_18
.LBB58_17:
	leaq	1(%rdi), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r12
.LBB58_18:
	movq	%r12, 16(%rbp)
.LBB58_19:
	movq	%r14, 32(%rbp)
	movq	%rdi, 40(%rbp)
	movq	%r12, %rcx
	xorl	%edx, %edx
	movq	%r14, %r8
	vzeroupper
	callq	memset
	movb	$0, (%r12,%r14)
	cmpq	$16, 40(%rbp)
	jb	.LBB58_21
# %bb.20:
	movq	16(%rbp), %rsi
.LBB58_21:
	movq	(%r13), %rax
	leaq	(%r15,%r14), %r8
.Ltmp160:                               # EH_LABEL
	movq	%r13, %rcx
	movq	%r15, %rdx
	movq	%rsi, %r9
	callq	*56(%rax)
	nop
.Ltmp161:                               # EH_LABEL
# %bb.22:
	movq	-32(%rbp), %rax                 # 8-byte Reload
	movq	64(%rax), %rax
	movq	8(%rax), %rcx
	movq	%rcx, -56(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp162:                               # EH_LABEL
	leaq	-64(%rbp), %rcx
	callq	"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	nop
.Ltmp163:                               # EH_LABEL
# %bb.23:
	movq	-56(%rbp), %rcx
	movq	%rax, %r12
	testq	%rcx, %rcx
	je	.LBB58_26
# %bb.24:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB58_26
# %bb.25:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB58_26:
	movq	(%r12), %rax
.Ltmp164:                               # EH_LABEL
	leaq	-64(%rbp), %r15
	movq	%r12, %rcx
	movq	%r15, %rdx
	callq	*40(%rax)
	nop
.Ltmp165:                               # EH_LABEL
# %bb.27:
	cmpq	$16, -40(%rbp)
	jb	.LBB58_29
# %bb.28:
	movq	-64(%rbp), %r15
.LBB58_29:
	movzbl	(%r15), %eax
	decb	%al
	cmpb	$125, %al
	ja	.LBB58_52
# %bb.30:
	movq	(%r12), %rax
.Ltmp166:                               # EH_LABEL
	movq	%r12, %rcx
	callq	*32(%rax)
	nop
.Ltmp167:                               # EH_LABEL
# %bb.31:
	movl	%eax, %r12d
	leaq	16(%rbp), %r13
	.p2align	4
.LBB58_32:                              # =>This Inner Loop Header: Depth=1
	movzbl	(%r15), %eax
	leal	-1(%rax), %ecx
	cmpb	$125, %cl
	ja	.LBB58_52
# %bb.33:                               #   in Loop: Header=BB58_32 Depth=1
	movq	%r14, %rcx
	subq	48(%rbp), %rcx                  # 8-byte Folded Reload
	cmpq	%rax, %rcx
	jbe	.LBB58_52
# %bb.34:                               #   in Loop: Header=BB58_32 Depth=1
	subq	%rax, %r14
	movq	32(%rbp), %rax
	movq	%rax, %r8
	subq	%r14, %r8
	jb	.LBB58_35
# %bb.37:                               #   in Loop: Header=BB58_32 Depth=1
	movq	40(%rbp), %rcx
	cmpq	%rax, %rcx
	jne	.LBB58_38
# %bb.41:                               #   in Loop: Header=BB58_32 Depth=1
.Ltmp186:                               # EH_LABEL
	movl	$1, %edx
	movb	%r12b, 40(%rsp)
	movq	$1, 32(%rsp)
	movq	%r13, %rcx
	movq	%r14, %r9
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	nop
.Ltmp187:                               # EH_LABEL
# %bb.42:                               #   in Loop: Header=BB58_32 Depth=1
	cmpb	$0, 1(%r15)
	jle	.LBB58_32
	jmp	.LBB58_43
	.p2align	4
.LBB58_38:                              #   in Loop: Header=BB58_32 Depth=1
	incq	%rax
	movq	%r13, %rsi
	movq	%rax, 32(%rbp)
	cmpq	$16, %rcx
	jb	.LBB58_40
# %bb.39:                               #   in Loop: Header=BB58_32 Depth=1
	movq	16(%rbp), %rsi
.LBB58_40:                              #   in Loop: Header=BB58_32 Depth=1
	leaq	1(%rsi,%r14), %rcx
	leaq	(%rsi,%r14), %rdx
	incq	%r8
	callq	memmove
	movb	%r12b, (%rsi,%r14)
	cmpb	$0, 1(%r15)
	jle	.LBB58_32
.LBB58_43:                              #   in Loop: Header=BB58_32 Depth=1
	incq	%r15
	jmp	.LBB58_32
.LBB58_52:
	movq	-32(%rbp), %rdx                 # 8-byte Reload
	movq	32(%rbp), %r12
	xorl	%ecx, %ecx
	movl	$0, %r15d
	movq	40(%rdx), %rax
	movq	%rax, %rsi
	subq	%r12, %rsi
	cmovaq	%rsi, %r15
	testq	%rax, %rax
	movl	$448, %eax                      # imm = 0x1C0
	cmovleq	%rcx, %r15
	andl	24(%rdx), %eax
	cmpl	$64, %eax
	je	.LBB58_97
# %bb.53:
	cmpl	$256, %eax                      # imm = 0x100
	jne	.LBB58_54
# %bb.76:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	cmpq	$0, 48(%rbp)                    # 8-byte Folded Reload
	movl	4(%r8), %edx
	movzbl	(%r8), %r13d
	movl	%edx, 11(%rbp)
	movl	1(%r8), %edx
	movl	%edx, 8(%rbp)
	movq	8(%r8), %r14
	je	.LBB58_86
# %bb.77:
	testq	%r14, %r14
	je	.LBB58_78
# %bb.79:
	movq	48(%rbp), %rdi                  # 8-byte Reload
	cmpq	$16, %rcx
	leaq	16(%rbp), %rbx
	cmovaeq	%rax, %rbx
	jmp	.LBB58_80
	.p2align	4
.LBB58_82:                              #   in Loop: Header=BB58_80 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rbx
	decq	%rdi
	je	.LBB58_86
.LBB58_80:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rbx), %eax
	cmpq	$0, (%rcx)
	je	.LBB58_83
# %bb.81:                               #   in Loop: Header=BB58_80 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB58_82
.LBB58_83:                              #   in Loop: Header=BB58_80 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp170:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp171:                               # EH_LABEL
# %bb.84:                               #   in Loop: Header=BB58_80 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	movl	$1, %ecx
	cmovel	%ecx, %r13d
	incq	%rbx
	decq	%rdi
	jne	.LBB58_80
	jmp	.LBB58_86
.LBB58_97:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	cmpq	$0, 48(%rbp)                    # 8-byte Folded Reload
	movl	4(%r8), %edx
	movzbl	(%r8), %r13d
	movl	%edx, -21(%rbp)
	movl	1(%r8), %edx
	movl	%edx, -24(%rbp)
	movq	8(%r8), %r14
	je	.LBB58_107
# %bb.98:
	testq	%r14, %r14
	je	.LBB58_99
# %bb.100:
	movq	48(%rbp), %rdi                  # 8-byte Reload
	cmpq	$16, %rcx
	leaq	16(%rbp), %rsi
	movl	$1, %ebx
	cmovaeq	%rax, %rsi
	jmp	.LBB58_101
	.p2align	4
.LBB58_103:                             #   in Loop: Header=BB58_101 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rsi
	decq	%rdi
	je	.LBB58_107
.LBB58_101:                             # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rsi), %eax
	cmpq	$0, (%rcx)
	je	.LBB58_104
# %bb.102:                              #   in Loop: Header=BB58_101 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB58_103
.LBB58_104:                             #   in Loop: Header=BB58_101 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp168:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp169:                               # EH_LABEL
# %bb.105:                              #   in Loop: Header=BB58_101 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%ebx, %r13d
	incq	%rsi
	decq	%rdi
	jne	.LBB58_101
	jmp	.LBB58_107
.LBB58_54:
	movq	56(%rbp), %rcx                  # 8-byte Reload
	movl	4(%rcx), %eax
	movzbl	(%rcx), %r13d
	movl	%eax, 3(%rbp)
	movl	1(%rcx), %eax
	movl	%eax, (%rbp)
	movq	8(%rcx), %r14
	testq	%r15, %r15
	je	.LBB58_64
# %bb.55:
	testq	%r14, %r14
	je	.LBB58_56
# %bb.57:
	movzbl	176(%rbp), %r15d
	movl	$1, %edi
	jmp	.LBB58_58
	.p2align	4
.LBB58_60:                              #   in Loop: Header=BB58_58 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%r14), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	176(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%rsi
	je	.LBB58_64
.LBB58_58:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rax
	cmpq	$0, (%rax)
	je	.LBB58_61
# %bb.59:                               #   in Loop: Header=BB58_58 Depth=1
	movq	88(%r14), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB58_60
.LBB58_61:                              #   in Loop: Header=BB58_58 Depth=1
	movq	(%r14), %rax
.Ltmp174:                               # EH_LABEL
	movq	%r14, %rcx
	movl	%r15d, %edx
	callq	*24(%rax)
	nop
.Ltmp175:                               # EH_LABEL
# %bb.62:                               #   in Loop: Header=BB58_58 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%edi, %r13d
	decq	%rsi
	jne	.LBB58_58
	jmp	.LBB58_64
.LBB58_78:
	movb	$1, %r13b
.LBB58_86:
	movq	56(%rbp), %rdx                  # 8-byte Reload
	movb	%r13b, (%rdx)
	leaq	1(%rdx), %rbx
	movl	8(%rbp), %eax
	movl	11(%rbp), %ecx
	movl	%ecx, 3(%rbx)
	movl	%eax, (%rbx)
	movq	%r14, 8(%rdx)
	testq	%r15, %r15
	je	.LBB58_96
# %bb.87:
	testq	%r14, %r14
	je	.LBB58_88
# %bb.89:
	movzbl	176(%rbp), %r15d
	movl	$1, %edi
	jmp	.LBB58_90
	.p2align	4
.LBB58_92:                              #   in Loop: Header=BB58_90 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%r14), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	176(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%rsi
	je	.LBB58_96
.LBB58_90:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rax
	cmpq	$0, (%rax)
	je	.LBB58_93
# %bb.91:                               #   in Loop: Header=BB58_90 Depth=1
	movq	88(%r14), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB58_92
.LBB58_93:                              #   in Loop: Header=BB58_90 Depth=1
	movq	(%r14), %rax
.Ltmp172:                               # EH_LABEL
	movq	%r14, %rcx
	movl	%r15d, %edx
	callq	*24(%rax)
	nop
.Ltmp173:                               # EH_LABEL
# %bb.94:                               #   in Loop: Header=BB58_90 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%edi, %r13d
	decq	%rsi
	jne	.LBB58_90
	jmp	.LBB58_96
.LBB58_99:
	movb	$1, %r13b
.LBB58_107:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	leaq	1(%r8), %rax
	movl	-24(%rbp), %ecx
	movl	-21(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	%r14, 8(%r8)
	jmp	.LBB58_108
.LBB58_56:
	movb	$1, %r13b
.LBB58_64:
	movq	56(%rbp), %rdx                  # 8-byte Reload
	movq	48(%rbp), %rsi                  # 8-byte Reload
	movb	%r13b, (%rdx)
	leaq	1(%rdx), %rdi
	movl	(%rbp), %eax
	movl	3(%rbp), %ecx
	movl	%ecx, 3(%rdi)
	movl	%eax, (%rdi)
	movq	%r14, 8(%rdx)
	testq	%rsi, %rsi
	je	.LBB58_74
# %bb.65:
	testq	%r14, %r14
	je	.LBB58_66
# %bb.67:
	cmpq	$16, 40(%rbp)
	leaq	16(%rbp), %r15
	movl	$1, %ebx
	cmovaeq	16(%rbp), %r15
	jmp	.LBB58_68
	.p2align	4
.LBB58_70:                              #   in Loop: Header=BB58_68 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%r15
	decq	%rsi
	je	.LBB58_74
.LBB58_68:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%r15), %eax
	cmpq	$0, (%rcx)
	je	.LBB58_71
# %bb.69:                               #   in Loop: Header=BB58_68 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB58_70
.LBB58_71:                              #   in Loop: Header=BB58_68 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp176:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp177:                               # EH_LABEL
# %bb.72:                               #   in Loop: Header=BB58_68 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%ebx, %r13d
	incq	%r15
	decq	%rsi
	jne	.LBB58_68
	jmp	.LBB58_74
.LBB58_88:
	movb	$1, %r13b
.LBB58_96:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	movl	8(%rbp), %eax
	movl	11(%rbp), %ecx
	movl	%ecx, 3(%rbx)
	movl	%eax, (%rbx)
	jmp	.LBB58_75
.LBB58_66:
	movb	$1, %r13b
.LBB58_74:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	movl	(%rbp), %eax
	movl	3(%rbp), %ecx
	movl	%ecx, 3(%rdi)
	movl	%eax, (%rdi)
.LBB58_75:
	movq	%r14, 8(%r8)
	xorl	%r15d, %r15d
.LBB58_108:
	movl	1(%r8), %edx
	movl	4(%r8), %r8d
	subq	48(%rbp), %r12                  # 8-byte Folded Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	movl	%edx, -16(%rbp)
	movl	%r8d, -13(%rbp)
	je	.LBB58_118
# %bb.109:
	testq	%r14, %r14
	je	.LBB58_110
# %bb.111:
	cmpq	$16, %rcx
	leaq	16(%rbp), %rsi
	movl	$1, %ebx
	cmovaeq	%rax, %rsi
	addq	48(%rbp), %rsi                  # 8-byte Folded Reload
	jmp	.LBB58_112
	.p2align	4
.LBB58_114:                             #   in Loop: Header=BB58_112 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rsi
	decq	%r12
	je	.LBB58_118
.LBB58_112:                             # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rsi), %eax
	cmpq	$0, (%rcx)
	je	.LBB58_115
# %bb.113:                              #   in Loop: Header=BB58_112 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB58_114
.LBB58_115:                             #   in Loop: Header=BB58_112 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp178:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp179:                               # EH_LABEL
# %bb.116:                              #   in Loop: Header=BB58_112 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%ebx, %r13d
	incq	%rsi
	decq	%r12
	jne	.LBB58_112
	jmp	.LBB58_118
.LBB58_110:
	movb	$1, %r13b
.LBB58_118:
	movq	56(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	leaq	1(%r8), %rax
	movl	-16(%rbp), %ecx
	movl	-13(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movq	%r14, 8(%r8)
	movq	$0, 40(%rcx)
	movl	(%rax), %ecx
	movl	3(%rax), %eax
	movzbl	(%r8), %esi
	movl	%eax, -5(%rbp)
	movl	%ecx, -8(%rbp)
	movq	8(%r8), %rdi
	testq	%r15, %r15
	je	.LBB58_128
# %bb.119:
	testq	%rdi, %rdi
	je	.LBB58_120
# %bb.121:
	movzbl	176(%rbp), %ebx
	movl	$1, %r14d
	jmp	.LBB58_122
	.p2align	4
.LBB58_124:                             #   in Loop: Header=BB58_122 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%rdi), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	176(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%r15
	je	.LBB58_128
.LBB58_122:                             # =>This Inner Loop Header: Depth=1
	movq	64(%rdi), %rax
	cmpq	$0, (%rax)
	je	.LBB58_125
# %bb.123:                              #   in Loop: Header=BB58_122 Depth=1
	movq	88(%rdi), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB58_124
.LBB58_125:                             #   in Loop: Header=BB58_122 Depth=1
	movq	(%rdi), %rax
.Ltmp180:                               # EH_LABEL
	movq	%rdi, %rcx
	movl	%ebx, %edx
	callq	*24(%rax)
	nop
.Ltmp181:                               # EH_LABEL
# %bb.126:                              #   in Loop: Header=BB58_122 Depth=1
	cmpl	$-1, %eax
	movzbl	%sil, %esi
	cmovel	%r14d, %esi
	decq	%r15
	jne	.LBB58_122
	jmp	.LBB58_128
.LBB58_120:
	movb	$1, %sil
.LBB58_128:
	movq	-72(%rbp), %rax                 # 8-byte Reload
	movl	-8(%rbp), %edx
	movl	-5(%rbp), %ecx
	movb	%sil, (%rax)
	movq	%rax, %rsi
	movq	-40(%rbp), %rax
	movl	%edx, 1(%rsi)
	movl	%ecx, 4(%rsi)
	movq	%rdi, 8(%rsi)
	cmpq	$16, %rax
	jb	.LBB58_136
# %bb.129:
	movq	-64(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB58_135
# %bb.130:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB58_131
# %bb.134:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB58_135:
	callq	"??3@YAXPEAX_K@Z"
.LBB58_136:
	movq	40(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB58_144
# %bb.137:
	movq	16(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB58_143
# %bb.138:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB58_139
# %bb.142:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB58_143:
	callq	"??3@YAXPEAX_K@Z"
.LBB58_144:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$200, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB58_35:
.Ltmp188:                               # EH_LABEL
	callq	"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ"
	nop
.Ltmp189:                               # EH_LABEL
# %bb.36:
.LBB58_147:
	vzeroupper
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB58_131:
.Ltmp182:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp183:                               # EH_LABEL
# %bb.132:
.LBB58_139:
.Ltmp184:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp185:                               # EH_LABEL
# %bb.140:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"@IMGREL
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$44@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$44@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$44@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_44:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	24(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB58_47
# %bb.45:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB58_47
# %bb.46:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB58_47:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$48@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$48@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$48@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_48:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	-56(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB58_51
# %bb.49:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB58_51
# %bb.50:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB58_51:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$133@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$133@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$133@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_133:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$141@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$141@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$141@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_141:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$145@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$145@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$145@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_145:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	-64(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.def	"?dtor$146@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$146@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA":
.seh_proc "?dtor$146@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"
.LBB58_146:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	16(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end32:
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z",unique,32
	.p2align	2, 0x0
"$cppxdata$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z":
	.long	429065506                       # MagicNumber
	.long	6                               # MaxState
	.long	"$stateUnwindMap$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	15                              # IPMapEntries
	.long	"$ip2state$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"@IMGREL # IPToStateXData
	.long	192                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z":
	.long	-1                              # ToState
	.long	"?dtor$44@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$133@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$141@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$146@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
	.long	3                               # ToState
	.long	"?dtor$48@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
	.long	3                               # ToState
	.long	"?dtor$145@?0??_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z@4HA"@IMGREL # Action
"$ip2state$?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z":
	.long	.Lfunc_begin32@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp158@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp159@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp160@IMGREL                 # IP
	.long	3                               # ToState
	.long	.Ltmp161@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp162@IMGREL                 # IP
	.long	4                               # ToState
	.long	.Ltmp163@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp164@IMGREL                 # IP
	.long	3                               # ToState
	.long	.Ltmp166@IMGREL                 # IP
	.long	5                               # ToState
	.long	.Ltmp187@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp170@IMGREL                 # IP
	.long	5                               # ToState
	.long	.Ltmp189@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp182@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp184@IMGREL                 # IP
	.long	2                               # ToState
	.long	.Ltmp185@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?_Iput@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEAD_K@Z"
                                        # -- End function
	.def	sprintf_s;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,sprintf_s
	.globl	sprintf_s                       # -- Begin function sprintf_s
	.p2align	4
sprintf_s:                              # @sprintf_s
.seh_proc sprintf_s
# %bb.0:
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	.seh_endprologue
	leaq	120(%rsp), %r14
	movq	%r8, %rsi
	movq	%rdx, %rdi
	movq	%rcx, %rbx
	movq	%r9, 120(%rsp)
	movq	%r14, 48(%rsp)
	callq	__local_stdio_printf_options
	movq	(%rax), %rcx
	movq	%r14, 40(%rsp)
	movq	$0, 32(%rsp)
	movq	%rbx, %rdx
	movq	%rdi, %r8
	movq	%rsi, %r9
	callq	__stdio_common_vsprintf_s
	testl	%eax, %eax
	movl	$-1, %ecx
	.seh_startepilogue
	cmovsl	%ecx, %eax
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.globl	"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z" # -- Begin function ??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z
	.p2align	4
"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z": # @"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
.Lfunc_begin33:
.seh_proc "??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$160, %rsp
	.seh_stackalloc 160
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	20(%rbp), %rcx
	xorl	%edx, %edx
	movq	$-2, 24(%rbp)
	callq	"??0_Lockit@std@@QEAA@H@Z"
	movq	"?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB"(%rip), %rdi
	movq	"?id@?$ctype@D@std@@2V0locale@2@A"(%rip), %rbx
	testq	%rbx, %rbx
	je	.LBB60_1
# %bb.4:
	movq	8(%rsi), %rax
	cmpq	24(%rax), %rbx
	jb	.LBB60_5
	jmp	.LBB60_6
.LBB60_1:
	leaq	-96(%rbp), %rcx
	xorl	%edx, %edx
	callq	"??0_Lockit@std@@QEAA@H@Z"
	cmpq	$0, "?id@?$ctype@D@std@@2V0locale@2@A"(%rip)
	jne	.LBB60_3
# %bb.2:
	movslq	"?_Id_cnt@id@locale@std@@0HA"(%rip), %rax
	incq	%rax
	movl	%eax, "?_Id_cnt@id@locale@std@@0HA"(%rip)
	movq	%rax, "?id@?$ctype@D@std@@2V0locale@2@A"(%rip)
.LBB60_3:
	leaq	-96(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	"?id@?$ctype@D@std@@2V0locale@2@A"(%rip), %rbx
	movq	8(%rsi), %rax
	cmpq	24(%rax), %rbx
	jae	.LBB60_6
.LBB60_5:
	movq	16(%rax), %rcx
	movq	(%rcx,%rbx,8), %r14
	testq	%r14, %r14
	jne	.LBB60_18
.LBB60_6:
	cmpb	$1, 36(%rax)
	jne	.LBB60_10
# %bb.7:
.Ltmp190:                               # EH_LABEL
	callq	"?_Getgloballocale@locale@std@@CAPEAV_Locimp@12@XZ"
	nop
.Ltmp191:                               # EH_LABEL
# %bb.8:
	cmpq	24(%rax), %rbx
	jae	.LBB60_10
# %bb.9:
	movq	16(%rax), %rax
	movq	(%rax,%rbx,8), %r14
	testq	%r14, %r14
	jne	.LBB60_18
.LBB60_10:
	movq	%rdi, %r14
	testq	%rdi, %rdi
	jne	.LBB60_18
# %bb.11:
.Ltmp192:                               # EH_LABEL
	movl	$48, %ecx
	callq	"??2@YAPEAX_K@Z"
	nop
.Ltmp193:                               # EH_LABEL
# %bb.12:
	movq	8(%rsi), %rdx
	movq	%rax, 8(%rbp)                   # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB60_13
# %bb.14:
	movq	40(%rdx), %rax
	addq	$48, %rdx
	testq	%rax, %rax
	cmovneq	%rax, %rdx
	jmp	.LBB60_15
.LBB60_13:
	leaq	"??_C@_00CNPNBAHC@?$AA@"(%rip), %rdx
.LBB60_15:
.Ltmp194:                               # EH_LABEL
	leaq	-96(%rbp), %rcx
	callq	"??0_Locinfo@std@@QEAA@PEBD@Z"
	nop
.Ltmp195:                               # EH_LABEL
# %bb.16:
	movq	8(%rbp), %rsi                   # 8-byte Reload
	leaq	"??_7?$ctype@D@std@@6B@"(%rip), %rax
	movq	%rsi, %rcx
	addq	$16, %rcx
	movl	$0, 8(%rsi)
	movq	%rax, (%rsi)
	callq	_Getctype
	leaq	-96(%rbp), %rcx
	callq	"??1_Locinfo@std@@QEAA@XZ"
	nop
.Ltmp196:                               # EH_LABEL
	movq	%rsi, %rcx
	callq	"?_Facet_Register@std@@YAXPEAV_Facet_base@1@@Z"
	nop
.Ltmp197:                               # EH_LABEL
# %bb.17:
	movq	8(%rbp), %r14                   # 8-byte Reload
	movq	(%r14), %rax
	movq	%r14, %rcx
	callq	*8(%rax)
	movq	%r14, "?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB"(%rip)
.LBB60_18:
	leaq	20(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	%r14, %rax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"@IMGREL
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$19@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$19@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$19@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"
.LBB60_19:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	20(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$20@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$20@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$20@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"
.LBB60_20:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rcx                   # 8-byte Reload
	movl	$48, %edx
	callq	"??3@YAXPEAX_K@Z"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$21@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$21@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$21@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"
.LBB60_21:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	8(%rbp), %rcx                   # 8-byte Reload
	movl	$1, %edx
	movq	(%rcx), %rax
	callq	*(%rax)
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end33:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z",unique,33
	.p2align	2, 0x0
"$cppxdata$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z":
	.long	429065506                       # MagicNumber
	.long	3                               # MaxState
	.long	"$stateUnwindMap$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	5                               # IPMapEntries
	.long	"$ip2state$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"@IMGREL # IPToStateXData
	.long	152                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z":
	.long	-1                              # ToState
	.long	"?dtor$19@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$20@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$21@?0???$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
"$ip2state$??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z":
	.long	.Lfunc_begin33@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp190@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp194@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp196@IMGREL                 # IP
	.long	2                               # ToState
	.long	.Ltmp197@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
                                        # -- End function
	.def	"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	.globl	"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z" # -- Begin function ??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z
	.p2align	4
"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z": # @"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
.Lfunc_begin34:
.seh_proc "??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$80, %rsp
	.seh_stackalloc 80
	leaq	80(%rsp), %rbp
	.seh_setframe %rbp, 80
	.seh_endprologue
	movq	%rcx, %rsi
	leaq	-12(%rbp), %rcx
	xorl	%edx, %edx
	movq	$-2, -8(%rbp)
	callq	"??0_Lockit@std@@QEAA@H@Z"
	movq	"?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB"(%rip), %rbx
	movq	"?id@?$numpunct@D@std@@2V0locale@2@A"(%rip), %r14
	movq	%rbx, -32(%rbp)
	testq	%r14, %r14
	je	.LBB61_1
# %bb.4:
	movq	8(%rsi), %rax
	cmpq	24(%rax), %r14
	jb	.LBB61_5
	jmp	.LBB61_6
.LBB61_1:
	leaq	-36(%rbp), %rcx
	xorl	%edx, %edx
	callq	"??0_Lockit@std@@QEAA@H@Z"
	cmpq	$0, "?id@?$numpunct@D@std@@2V0locale@2@A"(%rip)
	jne	.LBB61_3
# %bb.2:
	movslq	"?_Id_cnt@id@locale@std@@0HA"(%rip), %rax
	incq	%rax
	movl	%eax, "?_Id_cnt@id@locale@std@@0HA"(%rip)
	movq	%rax, "?id@?$numpunct@D@std@@2V0locale@2@A"(%rip)
.LBB61_3:
	leaq	-36(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	"?id@?$numpunct@D@std@@2V0locale@2@A"(%rip), %r14
	movq	8(%rsi), %rax
	cmpq	24(%rax), %r14
	jae	.LBB61_6
.LBB61_5:
	movq	16(%rax), %rcx
	movq	(%rcx,%r14,8), %rdi
	testq	%rdi, %rdi
	jne	.LBB61_17
.LBB61_6:
	cmpb	$1, 36(%rax)
	jne	.LBB61_10
# %bb.7:
.Ltmp198:                               # EH_LABEL
	callq	"?_Getgloballocale@locale@std@@CAPEAV_Locimp@12@XZ"
	nop
.Ltmp199:                               # EH_LABEL
# %bb.8:
	cmpq	24(%rax), %r14
	jae	.LBB61_10
# %bb.9:
	movq	16(%rax), %rax
	movq	(%rax,%r14,8), %rdi
	testq	%rdi, %rdi
	jne	.LBB61_17
.LBB61_10:
	movq	%rbx, %rdi
	testq	%rbx, %rbx
	jne	.LBB61_17
# %bb.11:
.Ltmp200:                               # EH_LABEL
	leaq	-32(%rbp), %rcx
	movq	%rsi, %rdx
	callq	"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	nop
.Ltmp201:                               # EH_LABEL
# %bb.12:
	cmpq	$-1, %rax
	je	.LBB61_13
# %bb.15:
	movq	-32(%rbp), %rcx
.Ltmp202:                               # EH_LABEL
	movq	%rcx, -24(%rbp)                 # 8-byte Spill
	callq	"?_Facet_Register@std@@YAXPEAV_Facet_base@1@@Z"
	nop
.Ltmp203:                               # EH_LABEL
# %bb.16:
	movq	-24(%rbp), %rcx                 # 8-byte Reload
	movq	(%rcx), %rax
	callq	*8(%rax)
	movq	-32(%rbp), %rdi
	movq	%rdi, "?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB"(%rip)
.LBB61_17:
	leaq	-12(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	movq	%rdi, %rax
	.seh_startepilogue
	addq	$80, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq
.LBB61_13:
.Ltmp204:                               # EH_LABEL
	callq	"?_Throw_bad_cast@std@@YAXXZ"
	nop
.Ltmp205:                               # EH_LABEL
# %bb.14:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"@IMGREL
	.section	.text,"xr",discard,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$18@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$18@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$18@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA"
.LBB61_18:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	80(%rdx), %rbp
	.seh_endprologue
	cmpq	$0, -24(%rbp)                   # 8-byte Folded Reload
	je	.LBB61_20
# %bb.19:
	movq	-24(%rbp), %rcx                 # 8-byte Reload
	movl	$1, %edx
	movq	(%rcx), %rax
	callq	*(%rax)
	nop
.LBB61_20:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.def	"?dtor$21@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$21@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA":
.seh_proc "?dtor$21@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA"
.LBB61_21:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	80(%rdx), %rbp
	.seh_endprologue
	leaq	-12(%rbp), %rcx
	callq	"??1_Lockit@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end34:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z",unique,34
	.p2align	2, 0x0
"$cppxdata$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	6                               # IPMapEntries
	.long	"$ip2state$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"@IMGREL # IPToStateXData
	.long	72                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z":
	.long	-1                              # ToState
	.long	"?dtor$21@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$18@?0???$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z@4HA"@IMGREL # Action
"$ip2state$??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z":
	.long	.Lfunc_begin34@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp198@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp202@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp203@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp204@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp205@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
                                        # -- End function
	.def	"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
	.globl	"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z" # -- Begin function ?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z
	.p2align	4
"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z": # @"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
.seh_proc "?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rsi
	cmpq	%r8, %rdx
	je	.LBB62_3
# %bb.1:
	movq	%rcx, %rbx
	addq	$16, %rbx
	movq	%r8, %rdi
	.p2align	4
.LBB62_2:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi), %ecx
	movq	%rbx, %rdx
	callq	_Tolower
	movb	%al, (%rsi)
	incq	%rsi
	cmpq	%rdi, %rsi
	jne	.LBB62_2
.LBB62_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_tolower@?$ctype@D@std@@MEBADD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_tolower@?$ctype@D@std@@MEBADD@Z"
	.globl	"?do_tolower@?$ctype@D@std@@MEBADD@Z" # -- Begin function ?do_tolower@?$ctype@D@std@@MEBADD@Z
	.p2align	4
"?do_tolower@?$ctype@D@std@@MEBADD@Z":  # @"?do_tolower@?$ctype@D@std@@MEBADD@Z"
# %bb.0:
	leaq	16(%rcx), %rax
	movzbl	%dl, %ecx
	movq	%rax, %rdx
	jmp	_Tolower                        # TAILCALL
                                        # -- End function
	.def	"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
	.globl	"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z" # -- Begin function ?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z
	.p2align	4
"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z": # @"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
.seh_proc "?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rdx, %rsi
	cmpq	%r8, %rdx
	je	.LBB64_3
# %bb.1:
	movq	%rcx, %rbx
	addq	$16, %rbx
	movq	%r8, %rdi
	.p2align	4
.LBB64_2:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi), %ecx
	movq	%rbx, %rdx
	callq	_Toupper
	movb	%al, (%rsi)
	incq	%rsi
	cmpq	%rdi, %rsi
	jne	.LBB64_2
.LBB64_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_toupper@?$ctype@D@std@@MEBADD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_toupper@?$ctype@D@std@@MEBADD@Z"
	.globl	"?do_toupper@?$ctype@D@std@@MEBADD@Z" # -- Begin function ?do_toupper@?$ctype@D@std@@MEBADD@Z
	.p2align	4
"?do_toupper@?$ctype@D@std@@MEBADD@Z":  # @"?do_toupper@?$ctype@D@std@@MEBADD@Z"
# %bb.0:
	leaq	16(%rcx), %rax
	movzbl	%dl, %ecx
	movq	%rax, %rdx
	jmp	_Toupper                        # TAILCALL
                                        # -- End function
	.def	"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z"
	.globl	"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z" # -- Begin function ?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z
	.p2align	4
"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z": # @"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z"
.seh_proc "?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%r8, %rsi
	subq	%rdx, %r8
	movq	%r9, %rcx
	callq	memcpy
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_widen@?$ctype@D@std@@MEBADD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_widen@?$ctype@D@std@@MEBADD@Z"
	.globl	"?do_widen@?$ctype@D@std@@MEBADD@Z" # -- Begin function ?do_widen@?$ctype@D@std@@MEBADD@Z
	.p2align	4
"?do_widen@?$ctype@D@std@@MEBADD@Z":    # @"?do_widen@?$ctype@D@std@@MEBADD@Z"
# %bb.0:
	movl	%edx, %eax
	retq
                                        # -- End function
	.def	"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z"
	.globl	"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z" # -- Begin function ?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z
	.p2align	4
"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z": # @"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z"
.seh_proc "?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	80(%rsp), %rcx
	movq	%r8, %rsi
	subq	%rdx, %r8
	callq	memcpy
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?do_narrow@?$ctype@D@std@@MEBADDD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_narrow@?$ctype@D@std@@MEBADDD@Z"
	.globl	"?do_narrow@?$ctype@D@std@@MEBADDD@Z" # -- Begin function ?do_narrow@?$ctype@D@std@@MEBADDD@Z
	.p2align	4
"?do_narrow@?$ctype@D@std@@MEBADDD@Z":  # @"?do_narrow@?$ctype@D@std@@MEBADDD@Z"
# %bb.0:
	movl	%edx, %eax
	retq
                                        # -- End function
	.def	"??_Gctype_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gctype_base@std@@UEAAPEAXI@Z"
	.globl	"??_Gctype_base@std@@UEAAPEAXI@Z" # -- Begin function ??_Gctype_base@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gctype_base@std@@UEAAPEAXI@Z":      # @"??_Gctype_base@std@@UEAAPEAXI@Z"
.seh_proc "??_Gctype_base@std@@UEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	%rcx, %rsi
	testb	$1, %dl
	je	.LBB70_2
# %bb.1:
	movl	$16, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB70_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??_G?$ctype@D@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G?$ctype@D@std@@MEAAPEAXI@Z"
	.globl	"??_G?$ctype@D@std@@MEAAPEAXI@Z" # -- Begin function ??_G?$ctype@D@std@@MEAAPEAXI@Z
	.p2align	4
"??_G?$ctype@D@std@@MEAAPEAXI@Z":       # @"??_G?$ctype@D@std@@MEAAPEAXI@Z"
.seh_proc "??_G?$ctype@D@std@@MEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_7?$ctype@D@std@@6B@"(%rip), %rax
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	cmpl	$0, 32(%rcx)
	jle	.LBB71_2
# %bb.1:
	movq	24(%rsi), %rcx
	callq	free
	jmp	.LBB71_5
.LBB71_2:
	jns	.LBB71_5
# %bb.3:
	movq	24(%rsi), %rcx
	testq	%rcx, %rcx
	je	.LBB71_5
# %bb.4:
	callq	"??_V@YAXPEAX@Z"
.LBB71_5:
	movq	40(%rsi), %rcx
	callq	free
	testb	$1, %dil
	je	.LBB71_7
# %bb.6:
	movl	$48, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB71_7:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	.globl	"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z" # -- Begin function ?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z
	.p2align	4
"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z": # @"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
.Lfunc_begin35:
.seh_proc "?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$160, %rsp
	.seh_stackalloc 160
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	$-2, 24(%rbp)
	testq	%rcx, %rcx
	je	.LBB72_8
# %bb.1:
	cmpq	$0, (%rcx)
	jne	.LBB72_8
# %bb.2:
	movq	%rcx, %rsi
	movl	$48, %ecx
	movq	%rdx, %rdi
	callq	"??2@YAPEAX_K@Z"
	movq	8(%rdi), %rdx
	movq	%rax, 16(%rbp)                  # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB72_3
# %bb.4:
	movq	40(%rdx), %rax
	addq	$48, %rdx
	testq	%rax, %rax
	cmovneq	%rax, %rdx
	jmp	.LBB72_5
.LBB72_3:
	leaq	"??_C@_00CNPNBAHC@?$AA@"(%rip), %rdx
.LBB72_5:
.Ltmp206:                               # EH_LABEL
	leaq	-88(%rbp), %rcx
	callq	"??0_Locinfo@std@@QEAA@PEBD@Z"
	nop
.Ltmp207:                               # EH_LABEL
# %bb.6:
	movq	16(%rbp), %rdi                  # 8-byte Reload
	leaq	"??_7?$numpunct@D@std@@6B@"(%rip), %rax
	movl	$0, 8(%rdi)
	movq	%rax, (%rdi)
.Ltmp208:                               # EH_LABEL
	leaq	-88(%rbp), %rdx
	movb	$1, %r8b
	movq	%rdi, %rcx
	callq	"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
	nop
.Ltmp209:                               # EH_LABEL
# %bb.7:
	leaq	-88(%rbp), %rcx
	movq	%rdi, (%rsi)
	callq	"??1_Locinfo@std@@QEAA@XZ"
.LBB72_8:
	movl	$4, %eax
	.seh_startepilogue
	addq	$160, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"@IMGREL
	.section	.text,"xr",discard,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	.seh_endproc
	.def	"?dtor$9@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$9@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA":
.seh_proc "?dtor$9@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA"
.LBB72_9:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	-88(%rbp), %rcx
	callq	"??1_Locinfo@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	.seh_endproc
	.def	"?dtor$10@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$10@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA":
.seh_proc "?dtor$10@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA"
.LBB72_10:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	16(%rbp), %rcx                  # 8-byte Reload
	movl	$48, %edx
	callq	"??3@YAXPEAX_K@Z"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end35:
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z",unique,35
	.p2align	2, 0x0
"$cppxdata$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z":
	.long	429065506                       # MagicNumber
	.long	2                               # MaxState
	.long	"$stateUnwindMap$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	4                               # IPMapEntries
	.long	"$ip2state$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"@IMGREL # IPToStateXData
	.long	152                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z":
	.long	-1                              # ToState
	.long	"?dtor$10@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA"@IMGREL # Action
	.long	0                               # ToState
	.long	"?dtor$9@?0??_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z@4HA"@IMGREL # Action
"$ip2state$?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z":
	.long	.Lfunc_begin35@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp206@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp208@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp209@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?_Getcat@?$numpunct@D@std@@SA_KPEAPEBVfacet@locale@2@PEBV42@@Z"
                                        # -- End function
	.def	"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
	.globl	"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z" # -- Begin function ?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z
	.p2align	4
"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z": # @"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
.Lfunc_begin36:
.seh_proc "?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$96, %rsp
	.seh_stackalloc 96
	leaq	96(%rsp), %rbp
	.seh_setframe %rbp, 96
	.seh_endprologue
	movq	$-2, -8(%rbp)
	movl	%r8d, %ebx
	movq	%rcx, %rsi
	callq	localeconv
	leaq	-60(%rbp), %rcx
	movq	%rax, %rdi
	callq	_Getcvt
	movq	$0, 16(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	%xmm0, 32(%rsi)
	movq	%rsi, -16(%rbp)
	testb	%bl, %bl
	je	.LBB73_2
# %bb.1:
	leaq	"??_C@_00CNPNBAHC@?$AA@"(%rip), %r14
	jmp	.LBB73_3
.LBB73_2:
	movq	16(%rdi), %r14
.LBB73_3:
	movq	%r14, %rcx
	callq	strlen
	movq	%rax, %r15
	incq	%r15
	movl	$1, %edx
	movq	%r15, %rcx
	callq	calloc
	testq	%rax, %rax
	je	.LBB73_10
# %bb.4:
	movq	%rax, %r12
	testq	%r15, %r15
	je	.LBB73_6
# %bb.5:
	movq	%r12, %rcx
	movq	%r14, %rdx
	movq	%r15, %r8
	callq	memcpy
.LBB73_6:
	movl	$6, %ecx
	movl	$1, %edx
	movq	%r12, 16(%rsi)
	callq	calloc
	testq	%rax, %rax
	je	.LBB73_12
# %bb.7:
	leaq	32(%rsi), %rcx
	movw	$101, 4(%rax)
	movl	$1936482662, (%rax)             # imm = 0x736C6166
	movl	$1, %edx
	movq	%rax, (%rcx)
	movl	$5, %ecx
	callq	calloc
	testq	%rax, %rax
	je	.LBB73_14
# %bb.8:
	movb	$0, 4(%rax)
	movl	$1702195828, (%rax)             # imm = 0x65757274
	movq	%rax, 40(%rsi)
	testb	%bl, %bl
	je	.LBB73_16
# %bb.9:
	movb	$46, 24(%rsi)
	movb	$44, %al
	jmp	.LBB73_17
.LBB73_16:
	movq	(%rdi), %rax
	movzbl	(%rax), %eax
	movb	%al, 24(%rsi)
	movq	8(%rdi), %rax
	movzbl	(%rax), %eax
.LBB73_17:
	movb	%al, 25(%rsi)
	.seh_startepilogue
	addq	$96, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB73_10:
.Ltmp214:                               # EH_LABEL
	callq	"?_Xbad_alloc@std@@YAXXZ"
	nop
.Ltmp215:                               # EH_LABEL
# %bb.11:
.LBB73_12:
.Ltmp212:                               # EH_LABEL
	callq	"?_Xbad_alloc@std@@YAXXZ"
	nop
.Ltmp213:                               # EH_LABEL
# %bb.13:
.LBB73_14:
.Ltmp210:                               # EH_LABEL
	callq	"?_Xbad_alloc@std@@YAXXZ"
	nop
.Ltmp211:                               # EH_LABEL
# %bb.15:
	int3
	.seh_handlerdata
	.long	"$cppxdata$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"@IMGREL
	.section	.text,"xr",discard,"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
	.seh_endproc
	.def	"?dtor$18@?0??_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$18@?0??_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z@4HA":
.seh_proc "?dtor$18@?0??_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z@4HA"
.LBB73_18:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	96(%rdx), %rbp
	.seh_endprologue
	leaq	-16(%rbp), %rcx
	callq	"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end36:
	.seh_handlerdata
	.section	.text,"xr",discard,"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z",unique,36
	.p2align	2, 0x0
"$cppxdata$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"@IMGREL # IPToStateXData
	.long	88                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z":
	.long	-1                              # ToState
	.long	"?dtor$18@?0??_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z@4HA"@IMGREL # Action
"$ip2state$?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z":
	.long	.Lfunc_begin36@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp214@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp211@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"?_Init@?$numpunct@D@std@@IEAAXAEBV_Locinfo@2@_N@Z"
                                        # -- End function
	.def	"?do_decimal_point@?$numpunct@D@std@@MEBADXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_decimal_point@?$numpunct@D@std@@MEBADXZ"
	.globl	"?do_decimal_point@?$numpunct@D@std@@MEBADXZ" # -- Begin function ?do_decimal_point@?$numpunct@D@std@@MEBADXZ
	.p2align	4
"?do_decimal_point@?$numpunct@D@std@@MEBADXZ": # @"?do_decimal_point@?$numpunct@D@std@@MEBADXZ"
# %bb.0:
	movzbl	24(%rcx), %eax
	retq
                                        # -- End function
	.def	"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ"
	.globl	"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ" # -- Begin function ?do_thousands_sep@?$numpunct@D@std@@MEBADXZ
	.p2align	4
"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ": # @"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ"
# %bb.0:
	movzbl	25(%rcx), %eax
	retq
                                        # -- End function
	.def	"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
	.globl	"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ" # -- Begin function ?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ
	.p2align	4
"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ": # @"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
.seh_proc "?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	16(%rcx), %rdi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rsi
	vmovups	%xmm0, (%rdx)
	movq	%rdi, %rcx
	callq	strlen
	testq	%rax, %rax
	js	.LBB76_7
# %bb.1:
	movl	$15, %r15d
	movq	%rax, %rbx
	movq	%rsi, %r14
	cmpq	$16, %rax
	jb	.LBB76_6
# %bb.2:
	movq	%rbx, %rax
	orq	$15, %rax
	movl	$22, %r15d
	cmpq	$23, %rax
	cmovaeq	%rax, %r15
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB76_4
# %bb.3:
	leaq	40(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
	jmp	.LBB76_5
.LBB76_4:
	leaq	1(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
.LBB76_5:
	movq	%r14, (%rsi)
.LBB76_6:
	movq	%rbx, 16(%rsi)
	movq	%r15, 24(%rsi)
	movq	%r14, %rcx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	callq	memcpy
	movb	$0, (%r14,%rbx)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB76_7:
	callq	"?_Xlen_string@std@@YAXXZ"
	int3
	.seh_endproc
                                        # -- End function
	.def	"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
	.globl	"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ" # -- Begin function ?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ
	.p2align	4
"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ": # @"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
.seh_proc "?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	32(%rcx), %rdi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rsi
	vmovups	%xmm0, (%rdx)
	movq	%rdi, %rcx
	callq	strlen
	testq	%rax, %rax
	js	.LBB77_7
# %bb.1:
	movl	$15, %r15d
	movq	%rax, %rbx
	movq	%rsi, %r14
	cmpq	$16, %rax
	jb	.LBB77_6
# %bb.2:
	movq	%rbx, %rax
	orq	$15, %rax
	movl	$22, %r15d
	cmpq	$23, %rax
	cmovaeq	%rax, %r15
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB77_4
# %bb.3:
	leaq	40(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
	jmp	.LBB77_5
.LBB77_4:
	leaq	1(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
.LBB77_5:
	movq	%r14, (%rsi)
.LBB77_6:
	movq	%rbx, 16(%rsi)
	movq	%r15, 24(%rsi)
	movq	%r14, %rcx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	callq	memcpy
	movb	$0, (%r14,%rbx)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB77_7:
	callq	"?_Xlen_string@std@@YAXXZ"
	int3
	.seh_endproc
                                        # -- End function
	.def	"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
	.globl	"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ" # -- Begin function ?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ
	.p2align	4
"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ": # @"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
.seh_proc "?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
# %bb.0:
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	40(%rcx), %rdi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rsi
	vmovups	%xmm0, (%rdx)
	movq	%rdi, %rcx
	callq	strlen
	testq	%rax, %rax
	js	.LBB78_7
# %bb.1:
	movl	$15, %r15d
	movq	%rax, %rbx
	movq	%rsi, %r14
	cmpq	$16, %rax
	jb	.LBB78_6
# %bb.2:
	movq	%rbx, %rax
	orq	$15, %rax
	movl	$22, %r15d
	cmpq	$23, %rax
	cmovaeq	%rax, %r15
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB78_4
# %bb.3:
	leaq	40(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
	jmp	.LBB78_5
.LBB78_4:
	leaq	1(%r15), %rcx
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
.LBB78_5:
	movq	%r14, (%rsi)
.LBB78_6:
	movq	%rbx, 16(%rsi)
	movq	%r15, 24(%rsi)
	movq	%r14, %rcx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	callq	memcpy
	movb	$0, (%r14,%rbx)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r14
	popq	%r15
	.seh_endepilogue
	retq
.LBB78_7:
	callq	"?_Xlen_string@std@@YAXXZ"
	int3
	.seh_endproc
                                        # -- End function
	.def	"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ"
	.globl	"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ" # -- Begin function ??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ
	.p2align	4
"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ": # @"??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ"
.seh_proc "??1?$_Tidy_guard@V?$numpunct@D@std@@@std@@QEAA@XZ"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$32, %rsp
	.seh_stackalloc 32
	.seh_endprologue
	movq	(%rcx), %rsi
	testq	%rsi, %rsi
	je	.LBB79_1
# %bb.2:
	movq	16(%rsi), %rcx
	callq	free
	movq	32(%rsi), %rcx
	callq	free
	movq	40(%rsi), %rcx
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	jmp	free                            # TAILCALL
.LBB79_1:
	.seh_startepilogue
	addq	$32, %rsp
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??_G?$numpunct@D@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_G?$numpunct@D@std@@MEAAPEAXI@Z"
	.globl	"??_G?$numpunct@D@std@@MEAAPEAXI@Z" # -- Begin function ??_G?$numpunct@D@std@@MEAAPEAXI@Z
	.p2align	4
"??_G?$numpunct@D@std@@MEAAPEAXI@Z":    # @"??_G?$numpunct@D@std@@MEAAPEAXI@Z"
.seh_proc "??_G?$numpunct@D@std@@MEAAPEAXI@Z"
# %bb.0:
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_7?$numpunct@D@std@@6B@"(%rip), %rax
	movq	%rcx, %rsi
	movl	%edx, %edi
	movq	%rax, (%rcx)
	movq	16(%rcx), %rcx
	callq	free
	movq	32(%rsi), %rcx
	callq	free
	movq	40(%rsi), %rcx
	callq	free
	testb	$1, %dil
	je	.LBB80_2
# %bb.1:
	movl	$48, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB80_2:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rdi
	popq	%rsi
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	.globl	"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z" # -- Begin function ??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z
	.p2align	4
"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z": # @"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
.Lfunc_begin37:
.seh_proc "??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	$-2, (%rbp)
	movabsq	$9223372036854775807, %r13      # imm = 0x7FFFFFFFFFFFFFFF
	movq	16(%rcx), %rbx
	movq	%rbx, %rax
	xorq	%r13, %rax
	cmpq	%rdx, %rax
	jb	.LBB81_19
# %bb.1:
	movq	24(%rcx), %r12
	movq	%rdx, %r15
	addq	%rbx, %r15
	movq	%r9, %rdi
	movq	%rcx, %rsi
	js	.LBB81_7
# %bb.2:
	movq	%r12, %rax
	shrq	%rax
	movq	%rax, %rcx
	xorq	%r13, %rcx
	cmpq	%rcx, %r12
	jbe	.LBB81_3
.LBB81_7:
	leaq	40(%r13), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
.LBB81_9:
	movq	%r15, 16(%rsi)
	movq	%r13, 24(%rsi)
	cmpq	$16, %r12
	jb	.LBB81_17
# %bb.10:
	movq	(%rsi), %r15
	movq	%r14, %rcx
	movq	%rdi, %r8
	movq	%r15, %rdx
	callq	memcpy
	movzbl	120(%rbp), %edx
	movq	112(%rbp), %r8
	leaq	(%r14,%rdi), %r13
	movq	%r13, %rcx
	callq	memset
	addq	112(%rbp), %r13
	subq	%rdi, %rbx
	addq	%r15, %rdi
	incq	%rbx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	movq	%r13, %rcx
	callq	memcpy
	leaq	1(%r12), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB81_16
# %bb.11:
	movq	-8(%r15), %rax
	addq	$-8, %r15
	subq	%rax, %r15
	cmpq	$32, %r15
	jae	.LBB81_12
# %bb.15:
	addq	$40, %r12
	movq	%rax, %r15
	movq	%r12, %rdx
.LBB81_16:
	movq	%r15, %rcx
	callq	"??3@YAXPEAX_K@Z"
	jmp	.LBB81_18
.LBB81_17:
	movq	%r14, %rcx
	movq	%rsi, %rdx
	movq	%rdi, %r8
	callq	memcpy
	movq	112(%rbp), %r12
	movzbl	120(%rbp), %edx
	leaq	(%r14,%rdi), %r15
	movq	%r15, %rcx
	movq	%r12, %r8
	callq	memset
	subq	%rdi, %rbx
	addq	%rsi, %rdi
	addq	%r12, %r15
	incq	%rbx
	movq	%r15, %rcx
	movq	%rdi, %rdx
	movq	%rbx, %r8
	callq	memcpy
.LBB81_18:
	movq	%r14, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB81_3:
	movq	%r15, %rcx
	addq	%r12, %rax
	orq	$15, %rcx
	cmpq	%rax, %rcx
	movq	%rax, %r13
	cmovaq	%rcx, %r13
	movq	%r13, %rcx
	incq	%rcx
	jne	.LBB81_5
# %bb.4:
	xorl	%r14d, %r14d
	movq	$-1, %r13
	jmp	.LBB81_9
.LBB81_5:
	cmpq	$4096, %rcx                     # imm = 0x1000
	jb	.LBB81_8
# %bb.6:
	cmpq	$-39, %rcx
	jb	.LBB81_7
# %bb.20:
	callq	"?_Throw_bad_array_new_length@std@@YAXXZ"
.LBB81_8:
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
	jmp	.LBB81_9
.LBB81_19:
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB81_12:
.Ltmp216:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp217:                               # EH_LABEL
# %bb.13:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"@IMGREL
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	.seh_endproc
	.def	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z@4HA":
.seh_proc "?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z@4HA"
.LBB81_14:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end37:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z",unique,37
	.p2align	2, 0x0
"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"@IMGREL # IPToStateXData
	.long	48                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z":
	.long	-1                              # ToState
	.long	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z@4HA"@IMGREL # Action
"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z":
	.long	.Lfunc_begin37@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp216@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp217@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
                                        # -- End function
	.def	"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ"
	.globl	"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ" # -- Begin function ?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ
	.p2align	4
"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ": # @"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ"
.seh_proc "?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ"
# %bb.0:
	subq	$40, %rsp
	.seh_stackalloc 40
	.seh_endprologue
	leaq	"??_C@_0BI@CFPLBAOH@invalid?5string?5position?$AA@"(%rip), %rcx
	callq	"?_Xout_of_range@std@@YAXPEBD@Z"
	int3
	.seh_endproc
                                        # -- End function
	.def	__local_stdio_printf_options;
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,__local_stdio_printf_options
	.globl	__local_stdio_printf_options    # -- Begin function __local_stdio_printf_options
	.p2align	4
__local_stdio_printf_options:           # @__local_stdio_printf_options
# %bb.0:
	leaq	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"(%rip), %rax
	retq
                                        # -- End function
	.def	"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.globl	"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z" # -- Begin function ??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z
	.p2align	4
"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z": # @"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
.Lfunc_begin38:
.seh_proc "??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$216, %rsp
	.seh_stackalloc 216
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	208(%rbp), %r15
	movq	200(%rbp), %rbx
	movq	$-2, 80(%rbp)
	movq	%r9, %rdi
	movq	%rdx, %rsi
	testq	%r15, %r15
	je	.LBB84_1
# %bb.2:
	movzbl	(%rbx), %eax
	movl	$1, %ecx
	cmpb	$43, %al
	je	.LBB84_4
# %bb.3:
	xorl	%ecx, %ecx
	cmpb	$45, %al
	sete	%cl
	jmp	.LBB84_4
.LBB84_1:
	xorl	%ecx, %ecx
.LBB84_4:
	movl	24(%rdi), %eax
	movq	%r8, 64(%rbp)                   # 8-byte Spill
	movq	%rcx, 56(%rbp)                  # 8-byte Spill
	notl	%eax
	testl	$12288, %eax                    # imm = 0x3000
	jne	.LBB84_5
# %bb.6:
	leaq	2(%rcx), %rax
	leaq	"??_C@_02OOPEBDOJ@pP?$AA@"(%rip), %rdx
	cmpq	%r15, %rax
	ja	.LBB84_10
# %bb.7:
	cmpb	$48, (%rbx,%rcx)
	jne	.LBB84_10
# %bb.8:
	movzbl	1(%rbx,%rcx), %ecx
	orl	$32, %ecx
	cmpl	$120, %ecx
	jne	.LBB84_10
# %bb.9:
	movq	%rax, 56(%rbp)                  # 8-byte Spill
	jmp	.LBB84_10
.LBB84_5:
	leaq	"??_C@_02MDKMJEGG@eE?$AA@"(%rip), %rdx
.LBB84_10:
	movq	%rbx, %rcx
	callq	strcspn
	movq	%rax, %r14
	movw	$46, 78(%rbp)
	callq	localeconv
	movq	(%rax), %rax
	leaq	78(%rbp), %rdx
	movq	%rbx, %rcx
	movzbl	(%rax), %eax
	movb	%al, 78(%rbp)
	callq	strcspn
	movq	64(%rdi), %rcx
	movq	%rax, %r12
	movq	%rdi, -32(%rbp)                 # 8-byte Spill
	movq	8(%rcx), %rcx
	movq	%rcx, 24(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp218:                               # EH_LABEL
	leaq	16(%rbp), %r13
	movq	%r13, %rcx
	callq	"??$use_facet@V?$ctype@D@std@@@std@@YAAEBV?$ctype@D@0@AEBVlocale@0@@Z"
	nop
.Ltmp219:                               # EH_LABEL
# %bb.11:
	movq	24(%rbp), %rcx
	movq	%rax, %rbx
	testq	%rcx, %rcx
	je	.LBB84_14
# %bb.12:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB84_14
# %bb.13:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB84_14:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rsi, -72(%rbp)                 # 8-byte Spill
	vmovups	%ymm0, 16(%rbp)
	testq	%r15, %r15
	js	.LBB84_155
# %bb.15:
	movl	$15, %edi
	movq	%r13, %rsi
	cmpq	$16, %r15
	jb	.LBB84_20
# %bb.16:
	movq	%r15, %rax
	orq	$15, %rax
	movl	$22, %edi
	cmpq	$23, %rax
	cmovaeq	%rax, %rdi
	cmpq	$4095, %rax                     # imm = 0xFFF
	jb	.LBB84_18
# %bb.17:
	leaq	40(%rdi), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %rsi
	andq	$-32, %rsi
	movq	%rax, -8(%rsi)
	jmp	.LBB84_19
.LBB84_18:
	leaq	1(%rdi), %rcx
	vzeroupper
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %rsi
.LBB84_19:
	movq	%rsi, 16(%rbp)
.LBB84_20:
	movq	%r15, 32(%rbp)
	movq	%rdi, 40(%rbp)
	movq	%rsi, %rcx
	xorl	%edx, %edx
	movq	%r15, %r8
	vzeroupper
	callq	memset
	movb	$0, (%rsi,%r15)
	cmpq	$16, 40(%rbp)
	jb	.LBB84_22
# %bb.21:
	movq	16(%rbp), %r13
.LBB84_22:
	movq	200(%rbp), %rdx
	movq	(%rbx), %rax
	leaq	(%rdx,%r15), %r8
.Ltmp220:                               # EH_LABEL
	movq	%rbx, %rcx
	movq	%r13, %r9
	callq	*56(%rax)
	nop
.Ltmp221:                               # EH_LABEL
# %bb.23:
	movq	-32(%rbp), %rax                 # 8-byte Reload
	movq	64(%rax), %rax
	movq	8(%rax), %rcx
	movq	%rcx, -56(%rbp)
	movq	(%rcx), %rax
	callq	*8(%rax)
	nop
.Ltmp222:                               # EH_LABEL
	leaq	-64(%rbp), %rcx
	callq	"??$use_facet@V?$numpunct@D@std@@@std@@YAAEBV?$numpunct@D@0@AEBVlocale@0@@Z"
	nop
.Ltmp223:                               # EH_LABEL
# %bb.24:
	movq	-56(%rbp), %rcx
	movq	%rax, %rbx
	testq	%rcx, %rcx
	je	.LBB84_27
# %bb.25:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB84_27
# %bb.26:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
.LBB84_27:
	movq	(%rbx), %rax
.Ltmp224:                               # EH_LABEL
	leaq	-64(%rbp), %r13
	movq	%rbx, %rcx
	movq	%r13, %rdx
	callq	*40(%rax)
	nop
.Ltmp225:                               # EH_LABEL
# %bb.28:
	movq	(%rbx), %rax
.Ltmp226:                               # EH_LABEL
	movq	%rbx, %rcx
	callq	*32(%rax)
	nop
.Ltmp227:                               # EH_LABEL
# %bb.29:
	movl	%eax, %esi
	cmpq	%r15, %r12
	je	.LBB84_35
# %bb.30:
	movq	(%rbx), %rax
.Ltmp228:                               # EH_LABEL
	movq	%rbx, %rcx
	callq	*24(%rax)
	nop
.Ltmp229:                               # EH_LABEL
# %bb.31:
	cmpq	$16, 40(%rbp)
	jb	.LBB84_32
# %bb.33:
	movq	16(%rbp), %rcx
	jmp	.LBB84_34
.LBB84_32:
	leaq	16(%rbp), %rcx
.LBB84_34:
	movb	%al, (%rcx,%r12)
.LBB84_35:
	cmpb	$0, 216(%rbp)
	je	.LBB84_59
# %bb.36:
	cmpq	%r15, %r12
	cmovneq	%r12, %r14
	cmpq	$16, -40(%rbp)
	jb	.LBB84_38
# %bb.37:
	movq	-64(%rbp), %r13
.LBB84_38:
	leaq	16(%rbp), %rbx
	.p2align	4
.LBB84_39:                              # =>This Inner Loop Header: Depth=1
	movzbl	(%r13), %eax
	leal	-1(%rax), %ecx
	cmpb	$125, %cl
	ja	.LBB84_59
# %bb.40:                               #   in Loop: Header=BB84_39 Depth=1
	movq	%r14, %rcx
	subq	56(%rbp), %rcx                  # 8-byte Folded Reload
	cmpq	%rax, %rcx
	jbe	.LBB84_59
# %bb.41:                               #   in Loop: Header=BB84_39 Depth=1
	subq	%rax, %r14
	movq	32(%rbp), %rax
	movq	%rax, %r8
	subq	%r14, %r8
	jb	.LBB84_42
# %bb.52:                               #   in Loop: Header=BB84_39 Depth=1
	movq	40(%rbp), %rcx
	cmpq	%rax, %rcx
	jne	.LBB84_53
# %bb.56:                               #   in Loop: Header=BB84_39 Depth=1
.Ltmp248:                               # EH_LABEL
	movl	$1, %edx
	movb	%sil, 40(%rsp)
	movq	$1, 32(%rsp)
	movq	%rbx, %rcx
	movq	%r14, %r9
	callq	"??$_Reallocate_grow_by@V<lambda_1>@?0??insert@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_K0D@Z@_K_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??insert@01@QEAAAEAV01@00D@Z@_K2D@Z"
	nop
.Ltmp249:                               # EH_LABEL
# %bb.57:                               #   in Loop: Header=BB84_39 Depth=1
	cmpb	$0, 1(%r13)
	jle	.LBB84_39
	jmp	.LBB84_58
	.p2align	4
.LBB84_53:                              #   in Loop: Header=BB84_39 Depth=1
	incq	%rax
	movq	%rbx, %rdi
	movq	%rax, 32(%rbp)
	cmpq	$16, %rcx
	jb	.LBB84_55
# %bb.54:                               #   in Loop: Header=BB84_39 Depth=1
	movq	16(%rbp), %rdi
.LBB84_55:                              #   in Loop: Header=BB84_39 Depth=1
	leaq	1(%rdi,%r14), %rcx
	leaq	(%rdi,%r14), %rdx
	incq	%r8
	callq	memmove
	movb	%sil, (%rdi,%r14)
	cmpb	$0, 1(%r13)
	jle	.LBB84_39
.LBB84_58:                              #   in Loop: Header=BB84_39 Depth=1
	incq	%r13
	jmp	.LBB84_39
.LBB84_59:
	movq	-32(%rbp), %rdx                 # 8-byte Reload
	movq	32(%rbp), %r15
	xorl	%ecx, %ecx
	movl	$0, %ebx
	movq	40(%rdx), %rax
	movq	%rax, %r12
	subq	%r15, %r12
	cmovaq	%r12, %rbx
	testq	%rax, %rax
	movl	$448, %eax                      # imm = 0x1C0
	cmovleq	%rcx, %rbx
	andl	24(%rdx), %eax
	cmpl	$64, %eax
	je	.LBB84_105
# %bb.60:
	cmpl	$256, %eax                      # imm = 0x100
	jne	.LBB84_61
# %bb.83:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	cmpq	$0, 56(%rbp)                    # 8-byte Folded Reload
	movl	4(%r8), %edx
	movzbl	(%r8), %r13d
	movl	%edx, 11(%rbp)
	movl	1(%r8), %edx
	movl	%edx, 8(%rbp)
	movq	8(%r8), %r14
	je	.LBB84_93
# %bb.84:
	testq	%r14, %r14
	je	.LBB84_85
# %bb.86:
	movq	56(%rbp), %rdi                  # 8-byte Reload
	cmpq	$16, %rcx
	leaq	16(%rbp), %rsi
	cmovaeq	%rax, %rsi
	jmp	.LBB84_87
	.p2align	4
.LBB84_89:                              #   in Loop: Header=BB84_87 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rsi
	decq	%rdi
	je	.LBB84_93
.LBB84_87:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rsi), %eax
	cmpq	$0, (%rcx)
	je	.LBB84_90
# %bb.88:                               #   in Loop: Header=BB84_87 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB84_89
.LBB84_90:                              #   in Loop: Header=BB84_87 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp232:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp233:                               # EH_LABEL
# %bb.91:                               #   in Loop: Header=BB84_87 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	movl	$1, %ecx
	cmovel	%ecx, %r13d
	incq	%rsi
	decq	%rdi
	jne	.LBB84_87
	jmp	.LBB84_93
.LBB84_105:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	cmpq	$0, 56(%rbp)                    # 8-byte Folded Reload
	movl	4(%r8), %edx
	movzbl	(%r8), %r13d
	movl	%edx, -21(%rbp)
	movl	1(%r8), %edx
	movl	%edx, -24(%rbp)
	movq	8(%r8), %r14
	je	.LBB84_115
# %bb.106:
	testq	%r14, %r14
	je	.LBB84_107
# %bb.108:
	movq	56(%rbp), %rdi                  # 8-byte Reload
	cmpq	$16, %rcx
	leaq	16(%rbp), %rsi
	movl	$1, %r12d
	cmovaeq	%rax, %rsi
	jmp	.LBB84_109
	.p2align	4
.LBB84_111:                             #   in Loop: Header=BB84_109 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rsi
	decq	%rdi
	je	.LBB84_115
.LBB84_109:                             # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rsi), %eax
	cmpq	$0, (%rcx)
	je	.LBB84_112
# %bb.110:                              #   in Loop: Header=BB84_109 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB84_111
.LBB84_112:                             #   in Loop: Header=BB84_109 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp230:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp231:                               # EH_LABEL
# %bb.113:                              #   in Loop: Header=BB84_109 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%r12d, %r13d
	incq	%rsi
	decq	%rdi
	jne	.LBB84_109
	jmp	.LBB84_115
.LBB84_61:
	movq	64(%rbp), %rcx                  # 8-byte Reload
	movl	4(%rcx), %eax
	movzbl	(%rcx), %r13d
	movl	%eax, 3(%rbp)
	movl	1(%rcx), %eax
	movl	%eax, (%rbp)
	movq	8(%rcx), %r14
	testq	%rbx, %rbx
	je	.LBB84_71
# %bb.62:
	testq	%r14, %r14
	je	.LBB84_63
# %bb.64:
	movzbl	192(%rbp), %esi
	movl	$1, %edi
	jmp	.LBB84_65
	.p2align	4
.LBB84_67:                              #   in Loop: Header=BB84_65 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%r14), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	192(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%r12
	je	.LBB84_71
.LBB84_65:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rax
	cmpq	$0, (%rax)
	je	.LBB84_68
# %bb.66:                               #   in Loop: Header=BB84_65 Depth=1
	movq	88(%r14), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB84_67
.LBB84_68:                              #   in Loop: Header=BB84_65 Depth=1
	movq	(%r14), %rax
.Ltmp236:                               # EH_LABEL
	movq	%r14, %rcx
	movl	%esi, %edx
	callq	*24(%rax)
	nop
.Ltmp237:                               # EH_LABEL
# %bb.69:                               #   in Loop: Header=BB84_65 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%edi, %r13d
	decq	%r12
	jne	.LBB84_65
	jmp	.LBB84_71
.LBB84_85:
	movb	$1, %r13b
.LBB84_93:
	movq	64(%rbp), %rdx                  # 8-byte Reload
	movb	%r13b, (%rdx)
	leaq	1(%rdx), %r8
	movl	8(%rbp), %eax
	movl	11(%rbp), %ecx
	movl	%ecx, 3(%r8)
	movl	%eax, (%r8)
	movq	%r14, 8(%rdx)
	testq	%rbx, %rbx
	je	.LBB84_94
# %bb.95:
	movq	%r8, %rbx
	testq	%r14, %r14
	je	.LBB84_96
# %bb.97:
	movzbl	192(%rbp), %esi
	movl	$1, %edi
	jmp	.LBB84_98
	.p2align	4
.LBB84_100:                             #   in Loop: Header=BB84_98 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%r14), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	192(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%r12
	je	.LBB84_104
.LBB84_98:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rax
	cmpq	$0, (%rax)
	je	.LBB84_101
# %bb.99:                               #   in Loop: Header=BB84_98 Depth=1
	movq	88(%r14), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB84_100
.LBB84_101:                             #   in Loop: Header=BB84_98 Depth=1
	movq	(%r14), %rax
.Ltmp234:                               # EH_LABEL
	movq	%r14, %rcx
	movl	%esi, %edx
	callq	*24(%rax)
	nop
.Ltmp235:                               # EH_LABEL
# %bb.102:                              #   in Loop: Header=BB84_98 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%edi, %r13d
	decq	%r12
	jne	.LBB84_98
	jmp	.LBB84_104
.LBB84_94:
	movq	%r8, %rbx
	jmp	.LBB84_104
.LBB84_107:
	movb	$1, %r13b
.LBB84_115:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	leaq	1(%r8), %rax
	movl	-24(%rbp), %ecx
	movl	-21(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	%r14, 8(%r8)
	jmp	.LBB84_116
.LBB84_63:
	movb	$1, %r13b
.LBB84_71:
	movq	64(%rbp), %rdx                  # 8-byte Reload
	movq	56(%rbp), %rsi                  # 8-byte Reload
	movb	%r13b, (%rdx)
	leaq	1(%rdx), %rdi
	movl	(%rbp), %eax
	movl	3(%rbp), %ecx
	movl	%ecx, 3(%rdi)
	movl	%eax, (%rdi)
	movq	%r14, 8(%rdx)
	testq	%rsi, %rsi
	je	.LBB84_81
# %bb.72:
	testq	%r14, %r14
	je	.LBB84_73
# %bb.74:
	cmpq	$16, 40(%rbp)
	leaq	16(%rbp), %rbx
	movl	$1, %r12d
	cmovaeq	16(%rbp), %rbx
	jmp	.LBB84_75
	.p2align	4
.LBB84_77:                              #   in Loop: Header=BB84_75 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rbx
	decq	%rsi
	je	.LBB84_81
.LBB84_75:                              # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rbx), %eax
	cmpq	$0, (%rcx)
	je	.LBB84_78
# %bb.76:                               #   in Loop: Header=BB84_75 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB84_77
.LBB84_78:                              #   in Loop: Header=BB84_75 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp238:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp239:                               # EH_LABEL
# %bb.79:                               #   in Loop: Header=BB84_75 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%r12d, %r13d
	incq	%rbx
	decq	%rsi
	jne	.LBB84_75
	jmp	.LBB84_81
.LBB84_96:
	movb	$1, %r13b
.LBB84_104:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	movl	8(%rbp), %eax
	movl	11(%rbp), %ecx
	movl	%ecx, 3(%rbx)
	movl	%eax, (%rbx)
	jmp	.LBB84_82
.LBB84_73:
	movb	$1, %r13b
.LBB84_81:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	movl	(%rbp), %eax
	movl	3(%rbp), %ecx
	movl	%ecx, 3(%rdi)
	movl	%eax, (%rdi)
.LBB84_82:
	movq	%r14, 8(%r8)
	xorl	%ebx, %ebx
.LBB84_116:
	movl	1(%r8), %edx
	movl	4(%r8), %r8d
	subq	56(%rbp), %r15                  # 8-byte Folded Reload
	movq	16(%rbp), %rax
	movq	40(%rbp), %rcx
	movl	%edx, -16(%rbp)
	movl	%r8d, -13(%rbp)
	je	.LBB84_126
# %bb.117:
	testq	%r14, %r14
	je	.LBB84_118
# %bb.119:
	cmpq	$16, %rcx
	leaq	16(%rbp), %rsi
	movl	$1, %r12d
	cmovaeq	%rax, %rsi
	addq	56(%rbp), %rsi                  # 8-byte Folded Reload
	jmp	.LBB84_120
	.p2align	4
.LBB84_122:                             #   in Loop: Header=BB84_120 Depth=1
	decl	%edx
	movl	%edx, (%rcx)
	movq	64(%r14), %rcx
	movq	(%rcx), %rdx
	leaq	1(%rdx), %r8
	movq	%r8, (%rcx)
	movb	%al, (%rdx)
	incq	%rsi
	decq	%r15
	je	.LBB84_126
.LBB84_120:                             # =>This Inner Loop Header: Depth=1
	movq	64(%r14), %rcx
	movzbl	(%rsi), %eax
	cmpq	$0, (%rcx)
	je	.LBB84_123
# %bb.121:                              #   in Loop: Header=BB84_120 Depth=1
	movq	88(%r14), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jg	.LBB84_122
.LBB84_123:                             #   in Loop: Header=BB84_120 Depth=1
	movzbl	%al, %edx
	movq	(%r14), %rax
.Ltmp240:                               # EH_LABEL
	movq	%r14, %rcx
	callq	*24(%rax)
	nop
.Ltmp241:                               # EH_LABEL
# %bb.124:                              #   in Loop: Header=BB84_120 Depth=1
	cmpl	$-1, %eax
	movzbl	%r13b, %r13d
	cmovel	%r12d, %r13d
	incq	%rsi
	decq	%r15
	jne	.LBB84_120
	jmp	.LBB84_126
.LBB84_118:
	movb	$1, %r13b
.LBB84_126:
	movq	64(%rbp), %r8                   # 8-byte Reload
	movb	%r13b, (%r8)
	leaq	1(%r8), %rax
	movl	-16(%rbp), %ecx
	movl	-13(%rbp), %edx
	movl	%edx, 3(%rax)
	movl	%ecx, (%rax)
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movq	%r14, 8(%r8)
	movq	$0, 40(%rcx)
	movl	(%rax), %ecx
	movl	3(%rax), %eax
	movzbl	(%r8), %r14d
	movl	%eax, -5(%rbp)
	movl	%ecx, -8(%rbp)
	movq	8(%r8), %rsi
	testq	%rbx, %rbx
	je	.LBB84_136
# %bb.127:
	testq	%rsi, %rsi
	je	.LBB84_128
# %bb.129:
	movzbl	192(%rbp), %edi
	movl	$1, %r15d
	jmp	.LBB84_130
	.p2align	4
.LBB84_132:                             #   in Loop: Header=BB84_130 Depth=1
	decl	%ecx
	movl	%ecx, (%rax)
	movq	64(%rsi), %rax
	movq	(%rax), %rcx
	leaq	1(%rcx), %rdx
	movq	%rdx, (%rax)
	movzbl	192(%rbp), %edx
	movb	%dl, (%rcx)
	decq	%rbx
	je	.LBB84_136
.LBB84_130:                             # =>This Inner Loop Header: Depth=1
	movq	64(%rsi), %rax
	cmpq	$0, (%rax)
	je	.LBB84_133
# %bb.131:                              #   in Loop: Header=BB84_130 Depth=1
	movq	88(%rsi), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jg	.LBB84_132
.LBB84_133:                             #   in Loop: Header=BB84_130 Depth=1
	movq	(%rsi), %rax
.Ltmp242:                               # EH_LABEL
	movq	%rsi, %rcx
	movl	%edi, %edx
	callq	*24(%rax)
	nop
.Ltmp243:                               # EH_LABEL
# %bb.134:                              #   in Loop: Header=BB84_130 Depth=1
	cmpl	$-1, %eax
	movzbl	%r14b, %r14d
	cmovel	%r15d, %r14d
	decq	%rbx
	jne	.LBB84_130
	jmp	.LBB84_136
.LBB84_128:
	movb	$1, %r14b
.LBB84_136:
	movq	-72(%rbp), %rdi                 # 8-byte Reload
	movl	-8(%rbp), %eax
	movl	-5(%rbp), %ecx
	movb	%r14b, (%rdi)
	movl	%eax, 1(%rdi)
	movq	-40(%rbp), %rax
	movl	%ecx, 4(%rdi)
	movq	%rsi, 8(%rdi)
	cmpq	$16, %rax
	jb	.LBB84_144
# %bb.137:
	movq	-64(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB84_143
# %bb.138:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB84_139
# %bb.142:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB84_143:
	callq	"??3@YAXPEAX_K@Z"
.LBB84_144:
	movq	40(%rbp), %rax
	cmpq	$16, %rax
	jb	.LBB84_152
# %bb.145:
	movq	16(%rbp), %rcx
	leaq	1(%rax), %rdx
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB84_151
# %bb.146:
	movq	-8(%rcx), %r8
	addq	$-8, %rcx
	subq	%r8, %rcx
	cmpq	$32, %rcx
	jae	.LBB84_147
# %bb.150:
	addq	$40, %rax
	movq	%r8, %rcx
	movq	%rax, %rdx
.LBB84_151:
	callq	"??3@YAXPEAX_K@Z"
.LBB84_152:
	movq	%rdi, %rax
	.seh_startepilogue
	addq	$216, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB84_42:
.Ltmp250:                               # EH_LABEL
	callq	"?_Xran@?$_String_val@U?$_Simple_types@D@std@@@std@@SAXXZ"
	nop
.Ltmp251:                               # EH_LABEL
# %bb.51:
.LBB84_155:
	vzeroupper
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB84_139:
.Ltmp244:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp245:                               # EH_LABEL
# %bb.140:
.LBB84_147:
.Ltmp246:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp247:                               # EH_LABEL
# %bb.148:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"@IMGREL
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$43@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$43@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$43@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_43:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	24(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB84_46
# %bb.44:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB84_46
# %bb.45:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB84_46:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$47@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$47@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$47@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_47:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	movq	-56(%rbp), %rcx
	testq	%rcx, %rcx
	je	.LBB84_50
# %bb.48:
	movq	(%rcx), %rax
	callq	*16(%rax)
	testq	%rax, %rax
	je	.LBB84_50
# %bb.49:
	movq	(%rax), %r8
	movl	$1, %edx
	movq	%rax, %rcx
	callq	*(%r8)
	nop
.LBB84_50:
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$141@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$141@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$141@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_141:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$149@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$149@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$149@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_149:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$153@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$153@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$153@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_153:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	-64(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.def	"?dtor$154@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$154@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA":
.seh_proc "?dtor$154@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"
.LBB84_154:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	128(%rdx), %rbp
	.seh_endprologue
	leaq	16(%rbp), %rcx
	callq	"??1?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAA@XZ"
	nop
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq                                    # CLEANUPRET
.Lfunc_end38:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z",unique,38
	.p2align	2, 0x0
"$cppxdata$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z":
	.long	429065506                       # MagicNumber
	.long	6                               # MaxState
	.long	"$stateUnwindMap$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	15                              # IPMapEntries
	.long	"$ip2state$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"@IMGREL # IPToStateXData
	.long	208                             # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z":
	.long	-1                              # ToState
	.long	"?dtor$43@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$141@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$149@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
	.long	-1                              # ToState
	.long	"?dtor$154@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
	.long	3                               # ToState
	.long	"?dtor$47@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
	.long	3                               # ToState
	.long	"?dtor$153@?0???$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z@4HA"@IMGREL # Action
"$ip2state$??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z":
	.long	.Lfunc_begin38@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp218@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp219@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp220@IMGREL                 # IP
	.long	3                               # ToState
	.long	.Ltmp221@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp222@IMGREL                 # IP
	.long	4                               # ToState
	.long	.Ltmp223@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp224@IMGREL                 # IP
	.long	3                               # ToState
	.long	.Ltmp226@IMGREL                 # IP
	.long	5                               # ToState
	.long	.Ltmp249@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp232@IMGREL                 # IP
	.long	5                               # ToState
	.long	.Ltmp251@IMGREL                 # IP
	.long	-1                              # ToState
	.long	.Ltmp244@IMGREL                 # IP
	.long	1                               # ToState
	.long	.Ltmp246@IMGREL                 # IP
	.long	2                               # ToState
	.long	.Ltmp247@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$_Fput_v3@$0A@@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@AEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@1@V21@AEAVios_base@1@DPEBD_K_N@Z"
                                        # -- End function
	.def	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	.globl	"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z" # -- Begin function ??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z
	.p2align	4
"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z": # @"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
.Lfunc_begin39:
.seh_proc "??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$56, %rsp
	.seh_stackalloc 56
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	movq	$-2, (%rbp)
	movabsq	$9223372036854775807, %r12      # imm = 0x7FFFFFFFFFFFFFFF
	movq	16(%rcx), %rbx
	movq	%rbx, %rax
	xorq	%r12, %rax
	cmpq	%rdx, %rax
	jb	.LBB85_19
# %bb.1:
	movq	24(%rcx), %r13
	movq	%rdx, %r15
	addq	%rbx, %r15
	movq	%r9, %rdi
	movq	%rcx, %rsi
	js	.LBB85_7
# %bb.2:
	movq	%r13, %rax
	shrq	%rax
	movq	%rax, %rcx
	xorq	%r12, %rcx
	cmpq	%rcx, %r13
	jbe	.LBB85_3
.LBB85_7:
	leaq	40(%r12), %rcx
	callq	"??2@YAPEAX_K@Z"
	leaq	39(%rax), %r14
	andq	$-32, %r14
	movq	%rax, -8(%r14)
.LBB85_9:
	movq	%r15, 16(%rsi)
	movq	%r12, 24(%rsi)
	cmpq	$16, %r13
	jb	.LBB85_17
# %bb.10:
	movq	(%rsi), %r15
	movq	%r14, %rcx
	movq	%rbx, %r8
	movq	%r15, %rdx
	callq	memcpy
	movzbl	112(%rbp), %edx
	addq	%r14, %rbx
	movq	%rdi, %r8
	movq	%rbx, %rcx
	callq	memset
	leaq	1(%r13), %rdx
	movb	$0, (%rdi,%rbx)
	cmpq	$4096, %rdx                     # imm = 0x1000
	jb	.LBB85_16
# %bb.11:
	movq	-8(%r15), %rax
	addq	$-8, %r15
	subq	%rax, %r15
	cmpq	$32, %r15
	jae	.LBB85_12
# %bb.15:
	addq	$40, %r13
	movq	%rax, %r15
	movq	%r13, %rdx
.LBB85_16:
	movq	%r15, %rcx
	callq	"??3@YAXPEAX_K@Z"
	jmp	.LBB85_18
.LBB85_17:
	movq	%r14, %rcx
	movq	%rsi, %rdx
	movq	%rbx, %r8
	callq	memcpy
	movzbl	112(%rbp), %edx
	addq	%r14, %rbx
	movq	%rdi, %r8
	movq	%rbx, %rcx
	callq	memset
	movb	$0, (%rdi,%rbx)
.LBB85_18:
	movq	%r14, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$56, %rsp
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.seh_endepilogue
	retq
.LBB85_3:
	movq	%r15, %rcx
	addq	%r13, %rax
	orq	$15, %rcx
	cmpq	%rax, %rcx
	movq	%rax, %r12
	cmovaq	%rcx, %r12
	movq	%r12, %rcx
	incq	%rcx
	jne	.LBB85_5
# %bb.4:
	xorl	%r14d, %r14d
	movq	$-1, %r12
	jmp	.LBB85_9
.LBB85_5:
	cmpq	$4096, %rcx                     # imm = 0x1000
	jb	.LBB85_8
# %bb.6:
	cmpq	$-39, %rcx
	jb	.LBB85_7
# %bb.20:
	callq	"?_Throw_bad_array_new_length@std@@YAXXZ"
.LBB85_8:
	callq	"??2@YAPEAX_K@Z"
	movq	%rax, %r14
	jmp	.LBB85_9
.LBB85_19:
	callq	"?_Xlen_string@std@@YAXXZ"
	nop
.LBB85_12:
.Ltmp252:                               # EH_LABEL
	movq	$0, 32(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	_invoke_watson
	nop
.Ltmp253:                               # EH_LABEL
# %bb.13:
	int3
	.seh_handlerdata
	.long	"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"@IMGREL
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	.seh_endproc
	.def	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z@4HA":
.seh_proc "?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z@4HA"
.LBB85_14:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%r15
	.seh_pushreg %r15
	pushq	%r14
	.seh_pushreg %r14
	pushq	%r13
	.seh_pushreg %r13
	pushq	%r12
	.seh_pushreg %r12
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end39:
	.seh_handlerdata
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z",unique,39
	.p2align	2, 0x0
"$cppxdata$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"@IMGREL # IPToStateXData
	.long	48                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z":
	.long	-1                              # ToState
	.long	"?dtor$14@?0???$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z@4HA"@IMGREL # Action
"$ip2state$??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z":
	.long	.Lfunc_begin39@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp252@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp253@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??$_Reallocate_grow_by@V<lambda_1>@?0??append@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@QEAAAEAV34@_KD@Z@_KD@?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@AEAAAEAV01@_KV<lambda_1>@?0??append@01@QEAAAEAV01@0D@Z@_KD@Z"
                                        # -- End function
	.def	"??0bad_cast@std@@QEAA@AEBV01@@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??0bad_cast@std@@QEAA@AEBV01@@Z"
	.globl	"??0bad_cast@std@@QEAA@AEBV01@@Z" # -- Begin function ??0bad_cast@std@@QEAA@AEBV01@@Z
	.p2align	4
"??0bad_cast@std@@QEAA@AEBV01@@Z":      # @"??0bad_cast@std@@QEAA@AEBV01@@Z"
.Lfunc_begin40:
.seh_proc "??0bad_cast@std@@QEAA@AEBV01@@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rsp), %rbp
	.seh_setframe %rbp, 32
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, (%rbp)
	movq	%rcx, %rsi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rax, (%rcx)
	leaq	8(%rcx), %rax
	vmovups	%xmm0, 8(%rcx)
	leaq	8(%rdx), %rcx
.Ltmp254:                               # EH_LABEL
	movq	%rax, %rdx
	callq	__std_exception_copy
	nop
.Ltmp255:                               # EH_LABEL
# %bb.1:
	leaq	"??_7bad_cast@std@@6B@"(%rip), %rax
	movq	%rax, (%rsi)
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$40, %rsp
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??0bad_cast@std@@QEAA@AEBV01@@Z"@IMGREL
	.section	.text,"xr",discard,"??0bad_cast@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.def	"?dtor$2@?0???0bad_cast@std@@QEAA@AEBV01@@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???0bad_cast@std@@QEAA@AEBV01@@Z@4HA":
.seh_proc "?dtor$2@?0???0bad_cast@std@@QEAA@AEBV01@@Z@4HA"
.LBB86_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	subq	$40, %rsp
	.seh_stackalloc 40
	leaq	32(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end40:
	.seh_handlerdata
	.section	.text,"xr",discard,"??0bad_cast@std@@QEAA@AEBV01@@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??0bad_cast@std@@QEAA@AEBV01@@Z",unique,40
	.p2align	2, 0x0
"$cppxdata$??0bad_cast@std@@QEAA@AEBV01@@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??0bad_cast@std@@QEAA@AEBV01@@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??0bad_cast@std@@QEAA@AEBV01@@Z"@IMGREL # IPToStateXData
	.long	32                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??0bad_cast@std@@QEAA@AEBV01@@Z":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???0bad_cast@std@@QEAA@AEBV01@@Z@4HA"@IMGREL # Action
"$ip2state$??0bad_cast@std@@QEAA@AEBV01@@Z":
	.long	.Lfunc_begin40@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp254@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp255@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??0bad_cast@std@@QEAA@AEBV01@@Z"
                                        # -- End function
	.def	"??1exception@std@@UEAA@XZ";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??1exception@std@@UEAA@XZ"
	.globl	"??1exception@std@@UEAA@XZ"     # -- Begin function ??1exception@std@@UEAA@XZ
	.p2align	4
"??1exception@std@@UEAA@XZ":            # @"??1exception@std@@UEAA@XZ"
.Lfunc_begin41:
.seh_proc "??1exception@std@@UEAA@XZ"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp256:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp257:                               # EH_LABEL
# %bb.1:
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??1exception@std@@UEAA@XZ"@IMGREL
	.section	.text,"xr",discard,"??1exception@std@@UEAA@XZ"
	.seh_endproc
	.def	"?dtor$2@?0???1exception@std@@UEAA@XZ@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$2@?0???1exception@std@@UEAA@XZ@4HA":
.seh_proc "?dtor$2@?0???1exception@std@@UEAA@XZ@4HA"
.LBB87_2:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end41:
	.seh_handlerdata
	.section	.text,"xr",discard,"??1exception@std@@UEAA@XZ"
	.seh_endproc
	.section	.xdata,"dr",associative,"??1exception@std@@UEAA@XZ",unique,41
	.p2align	2, 0x0
"$cppxdata$??1exception@std@@UEAA@XZ":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??1exception@std@@UEAA@XZ"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??1exception@std@@UEAA@XZ"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??1exception@std@@UEAA@XZ":
	.long	-1                              # ToState
	.long	"?dtor$2@?0???1exception@std@@UEAA@XZ@4HA"@IMGREL # Action
"$ip2state$??1exception@std@@UEAA@XZ":
	.long	.Lfunc_begin41@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp256@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp257@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??1exception@std@@UEAA@XZ"
                                        # -- End function
	.def	"??_Gbad_cast@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
	.section	.text,"xr",discard,"??_Gbad_cast@std@@UEAAPEAXI@Z"
	.globl	"??_Gbad_cast@std@@UEAAPEAXI@Z" # -- Begin function ??_Gbad_cast@std@@UEAAPEAXI@Z
	.p2align	4
"??_Gbad_cast@std@@UEAAPEAXI@Z":        # @"??_Gbad_cast@std@@UEAAPEAXI@Z"
.Lfunc_begin42:
.seh_proc "??_Gbad_cast@std@@UEAAPEAXI@Z"
	.seh_handler __CxxFrameHandler3, @unwind, @except
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$48, %rsp
	.seh_stackalloc 48
	leaq	48(%rsp), %rbp
	.seh_setframe %rbp, 48
	.seh_endprologue
	leaq	"??_7exception@std@@6B@"(%rip), %rax
	movq	$-2, -8(%rbp)
	movl	%edx, %edi
	movq	%rcx, %rsi
	movq	%rax, (%rcx)
	addq	$8, %rcx
.Ltmp258:                               # EH_LABEL
	callq	__std_exception_destroy
	nop
.Ltmp259:                               # EH_LABEL
# %bb.1:
	testb	$1, %dil
	je	.LBB88_3
# %bb.2:
	movl	$24, %edx
	movq	%rsi, %rcx
	callq	"??3@YAXPEAX_K@Z"
.LBB88_3:
	movq	%rsi, %rax
	.seh_startepilogue
	addq	$48, %rsp
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_handlerdata
	.long	"$cppxdata$??_Gbad_cast@std@@UEAAPEAXI@Z"@IMGREL
	.section	.text,"xr",discard,"??_Gbad_cast@std@@UEAAPEAXI@Z"
	.seh_endproc
	.def	"?dtor$4@?0???_Gbad_cast@std@@UEAAPEAXI@Z@4HA";
	.scl	3;
	.type	32;
	.endef
	.p2align	4
"?dtor$4@?0???_Gbad_cast@std@@UEAAPEAXI@Z@4HA":
.seh_proc "?dtor$4@?0???_Gbad_cast@std@@UEAAPEAXI@Z@4HA"
.LBB88_4:
	movq	%rdx, 16(%rsp)
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	subq	$32, %rsp
	.seh_stackalloc 32
	leaq	48(%rdx), %rbp
	.seh_endprologue
	callq	__std_terminate
	int3
.Lfunc_end42:
	.seh_handlerdata
	.section	.text,"xr",discard,"??_Gbad_cast@std@@UEAAPEAXI@Z"
	.seh_endproc
	.section	.xdata,"dr",associative,"??_Gbad_cast@std@@UEAAPEAXI@Z",unique,42
	.p2align	2, 0x0
"$cppxdata$??_Gbad_cast@std@@UEAAPEAXI@Z":
	.long	429065506                       # MagicNumber
	.long	1                               # MaxState
	.long	"$stateUnwindMap$??_Gbad_cast@std@@UEAAPEAXI@Z"@IMGREL # UnwindMap
	.long	0                               # NumTryBlocks
	.long	0                               # TryBlockMap
	.long	3                               # IPMapEntries
	.long	"$ip2state$??_Gbad_cast@std@@UEAAPEAXI@Z"@IMGREL # IPToStateXData
	.long	40                              # UnwindHelp
	.long	0                               # ESTypeList
	.long	1                               # EHFlags
"$stateUnwindMap$??_Gbad_cast@std@@UEAAPEAXI@Z":
	.long	-1                              # ToState
	.long	"?dtor$4@?0???_Gbad_cast@std@@UEAAPEAXI@Z@4HA"@IMGREL # Action
"$ip2state$??_Gbad_cast@std@@UEAAPEAXI@Z":
	.long	.Lfunc_begin42@IMGREL           # IP
	.long	-1                              # ToState
	.long	.Ltmp258@IMGREL                 # IP
	.long	0                               # ToState
	.long	.Ltmp259@IMGREL                 # IP
	.long	-1                              # ToState
	.section	.text,"xr",discard,"??_Gbad_cast@std@@UEAAPEAXI@Z"
                                        # -- End function
	.section	.bss,"bw",discard,_Avx2WmemEnabledWeakValue
	.globl	_Avx2WmemEnabledWeakValue       # @_Avx2WmemEnabledWeakValue
	.p2align	2, 0x0
_Avx2WmemEnabledWeakValue:
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_08FPNBJDNJ@Result?3?5?$AA@"
	.globl	"??_C@_08FPNBJDNJ@Result?3?5?$AA@" # @"??_C@_08FPNBJDNJ@Result?3?5?$AA@"
"??_C@_08FPNBJDNJ@Result?3?5?$AA@":
	.asciz	"Result: "

	.section	.rdata,"dr",discard,"??_C@_09JFIKKFNB@?5?$HM?5Time?3?5?$AA@"
	.globl	"??_C@_09JFIKKFNB@?5?$HM?5Time?3?5?$AA@" # @"??_C@_09JFIKKFNB@?5?$HM?5Time?3?5?$AA@"
"??_C@_09JFIKKFNB@?5?$HM?5Time?3?5?$AA@":
	.asciz	" | Time: "

	.section	.rdata,"dr",discard,"??_C@_04JNAIDGLL@?5ms?6?$AA@"
	.globl	"??_C@_04JNAIDGLL@?5ms?6?$AA@"  # @"??_C@_04JNAIDGLL@?5ms?6?$AA@"
"??_C@_04JNAIDGLL@?5ms?6?$AA@":
	.asciz	" ms\n"

	.section	.bss,"bw",discard,"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"
	.globl	"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A" # @"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"
	.p2align	3, 0x0
"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A":
	.zero	8

	.section	.bss,"bw",discard,"?id@?$numpunct@D@std@@2V0locale@2@A"
	.globl	"?id@?$numpunct@D@std@@2V0locale@2@A" # @"?id@?$numpunct@D@std@@2V0locale@2@A"
	.p2align	3, 0x0
"?id@?$numpunct@D@std@@2V0locale@2@A":
	.zero	8

	.section	.rdata,"dr",discard,"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"
	.globl	"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@" # @"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@"
"??_C@_0BF@PHHKMMFD@ios_base?3?3badbit?5set?$AA@":
	.asciz	"ios_base::badbit set"

	.section	.rdata,"dr",discard,"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"
	.globl	"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@" # @"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@"
"??_C@_0BG@FMKFHCIL@ios_base?3?3failbit?5set?$AA@":
	.asciz	"ios_base::failbit set"

	.section	.rdata,"dr",discard,"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"
	.globl	"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@" # @"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@"
"??_C@_0BF@OOHOMBOF@ios_base?3?3eofbit?5set?$AA@":
	.asciz	"ios_base::eofbit set"

	.section	.data,"dw",discard,"??_R0?AVfailure@ios_base@std@@@8"
	.globl	"??_R0?AVfailure@ios_base@std@@@8" # @"??_R0?AVfailure@ios_base@std@@@8"
	.p2align	4, 0x0
"??_R0?AVfailure@ios_base@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVfailure@ios_base@std@@"
	.zero	5

	.section	.xdata,"dr",discard,"_CT??_R0?AVfailure@ios_base@std@@@8??0failure@ios_base@std@@QEAA@AEBV012@@Z40"
	.globl	"_CT??_R0?AVfailure@ios_base@std@@@8??0failure@ios_base@std@@QEAA@AEBV012@@Z40" # @"_CT??_R0?AVfailure@ios_base@std@@@8??0failure@ios_base@std@@QEAA@AEBV012@@Z40"
	.p2align	4, 0x0
"_CT??_R0?AVfailure@ios_base@std@@@8??0failure@ios_base@std@@QEAA@AEBV012@@Z40":
	.long	0                               # 0x0
	.long	"??_R0?AVfailure@ios_base@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	40                              # 0x28
	.long	"??0failure@ios_base@std@@QEAA@AEBV012@@Z"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVsystem_error@std@@@8"
	.globl	"??_R0?AVsystem_error@std@@@8"  # @"??_R0?AVsystem_error@std@@@8"
	.p2align	4, 0x0
"??_R0?AVsystem_error@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVsystem_error@std@@"
	.zero	1

	.section	.xdata,"dr",discard,"_CT??_R0?AVsystem_error@std@@@8??0system_error@std@@QEAA@AEBV01@@Z40"
	.globl	"_CT??_R0?AVsystem_error@std@@@8??0system_error@std@@QEAA@AEBV01@@Z40" # @"_CT??_R0?AVsystem_error@std@@@8??0system_error@std@@QEAA@AEBV01@@Z40"
	.p2align	4, 0x0
"_CT??_R0?AVsystem_error@std@@@8??0system_error@std@@QEAA@AEBV01@@Z40":
	.long	0                               # 0x0
	.long	"??_R0?AVsystem_error@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	40                              # 0x28
	.long	"??0system_error@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV_System_error@std@@@8"
	.globl	"??_R0?AV_System_error@std@@@8" # @"??_R0?AV_System_error@std@@@8"
	.p2align	4, 0x0
"??_R0?AV_System_error@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV_System_error@std@@"

	.section	.xdata,"dr",discard,"_CT??_R0?AV_System_error@std@@@8??0_System_error@std@@QEAA@AEBV01@@Z40"
	.globl	"_CT??_R0?AV_System_error@std@@@8??0_System_error@std@@QEAA@AEBV01@@Z40" # @"_CT??_R0?AV_System_error@std@@@8??0_System_error@std@@QEAA@AEBV01@@Z40"
	.p2align	4, 0x0
"_CT??_R0?AV_System_error@std@@@8??0_System_error@std@@QEAA@AEBV01@@Z40":
	.long	0                               # 0x0
	.long	"??_R0?AV_System_error@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	40                              # 0x28
	.long	"??0_System_error@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVruntime_error@std@@@8"
	.globl	"??_R0?AVruntime_error@std@@@8" # @"??_R0?AVruntime_error@std@@@8"
	.p2align	4, 0x0
"??_R0?AVruntime_error@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVruntime_error@std@@"

	.section	.xdata,"dr",discard,"_CT??_R0?AVruntime_error@std@@@8??0runtime_error@std@@QEAA@AEBV01@@Z24"
	.globl	"_CT??_R0?AVruntime_error@std@@@8??0runtime_error@std@@QEAA@AEBV01@@Z24" # @"_CT??_R0?AVruntime_error@std@@@8??0runtime_error@std@@QEAA@AEBV01@@Z24"
	.p2align	4, 0x0
"_CT??_R0?AVruntime_error@std@@@8??0runtime_error@std@@QEAA@AEBV01@@Z24":
	.long	0                               # 0x0
	.long	"??_R0?AVruntime_error@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	24                              # 0x18
	.long	"??0runtime_error@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVexception@std@@@8"
	.globl	"??_R0?AVexception@std@@@8"     # @"??_R0?AVexception@std@@@8"
	.p2align	4, 0x0
"??_R0?AVexception@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVexception@std@@"
	.zero	4

	.section	.xdata,"dr",discard,"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24"
	.globl	"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24" # @"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24"
	.p2align	4, 0x0
"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24":
	.long	0                               # 0x0
	.long	"??_R0?AVexception@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	24                              # 0x18
	.long	"??0exception@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.xdata,"dr",discard,"_CTA5?AVfailure@ios_base@std@@"
	.globl	"_CTA5?AVfailure@ios_base@std@@" # @"_CTA5?AVfailure@ios_base@std@@"
	.p2align	4, 0x0
"_CTA5?AVfailure@ios_base@std@@":
	.long	5                               # 0x5
	.long	"_CT??_R0?AVfailure@ios_base@std@@@8??0failure@ios_base@std@@QEAA@AEBV012@@Z40"@IMGREL
	.long	"_CT??_R0?AVsystem_error@std@@@8??0system_error@std@@QEAA@AEBV01@@Z40"@IMGREL
	.long	"_CT??_R0?AV_System_error@std@@@8??0_System_error@std@@QEAA@AEBV01@@Z40"@IMGREL
	.long	"_CT??_R0?AVruntime_error@std@@@8??0runtime_error@std@@QEAA@AEBV01@@Z24"@IMGREL
	.long	"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24"@IMGREL

	.section	.xdata,"dr",discard,"_TI5?AVfailure@ios_base@std@@"
	.globl	"_TI5?AVfailure@ios_base@std@@" # @"_TI5?AVfailure@ios_base@std@@"
	.p2align	3, 0x0
"_TI5?AVfailure@ios_base@std@@":
	.long	0                               # 0x0
	.long	"??1exception@std@@UEAA@XZ"@IMGREL
	.long	0                               # 0x0
	.long	"_CTA5?AVfailure@ios_base@std@@"@IMGREL

	.section	.data,"dw",discard,"?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A"
	.globl	"?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A" # @"?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A"
	.p2align	3, 0x0
"?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A":
	.quad	"??_7_Iostream_error_category2@std@@6B@"
	.quad	5                               # 0x5

	.section	.rdata,"dr",largest,"??_7_Iostream_error_category2@std@@6B@"
	.p2align	4, 0x0                          # @0
.L__unnamed_1:
	.quad	"??_R4_Iostream_error_category2@std@@6B@"
	.quad	"??_E_Iostream_error_category2@std@@UEAAPEAXI@Z"
	.quad	"?name@_Iostream_error_category2@std@@UEBAPEBDXZ"
	.quad	"?message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@H@Z"
	.quad	"?default_error_condition@error_category@std@@UEBA?AVerror_condition@2@H@Z"
	.quad	"?equivalent@error_category@std@@UEBA_NAEBVerror_code@2@H@Z"
	.quad	"?equivalent@error_category@std@@UEBA_NHAEBVerror_condition@2@@Z"

	.section	.bss,"bw",discard,"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"
	.globl	"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA" # @"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"
	.p2align	2, 0x0
"?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA":
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R4_Iostream_error_category2@std@@6B@"
	.globl	"??_R4_Iostream_error_category2@std@@6B@" # @"??_R4_Iostream_error_category2@std@@6B@"
	.p2align	4, 0x0
"??_R4_Iostream_error_category2@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV_Iostream_error_category2@std@@@8"@IMGREL
	.long	"??_R3_Iostream_error_category2@std@@8"@IMGREL
	.long	"??_R4_Iostream_error_category2@std@@6B@"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV_Iostream_error_category2@std@@@8"
	.globl	"??_R0?AV_Iostream_error_category2@std@@@8" # @"??_R0?AV_Iostream_error_category2@std@@@8"
	.p2align	4, 0x0
"??_R0?AV_Iostream_error_category2@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV_Iostream_error_category2@std@@"
	.zero	4

	.section	.rdata,"dr",discard,"??_R3_Iostream_error_category2@std@@8"
	.globl	"??_R3_Iostream_error_category2@std@@8" # @"??_R3_Iostream_error_category2@std@@8"
	.p2align	3, 0x0
"??_R3_Iostream_error_category2@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	2                               # 0x2
	.long	"??_R2_Iostream_error_category2@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2_Iostream_error_category2@std@@8"
	.globl	"??_R2_Iostream_error_category2@std@@8" # @"??_R2_Iostream_error_category2@std@@8"
	.p2align	2, 0x0
"??_R2_Iostream_error_category2@std@@8":
	.long	"??_R1A@?0A@EA@_Iostream_error_category2@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@error_category@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@_Iostream_error_category2@std@@8"
	.globl	"??_R1A@?0A@EA@_Iostream_error_category2@std@@8" # @"??_R1A@?0A@EA@_Iostream_error_category2@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@_Iostream_error_category2@std@@8":
	.long	"??_R0?AV_Iostream_error_category2@std@@@8"@IMGREL
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3_Iostream_error_category2@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@error_category@std@@8"
	.globl	"??_R1A@?0A@EA@error_category@std@@8" # @"??_R1A@?0A@EA@error_category@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@error_category@std@@8":
	.long	"??_R0?AVerror_category@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3error_category@std@@8"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVerror_category@std@@@8"
	.globl	"??_R0?AVerror_category@std@@@8" # @"??_R0?AVerror_category@std@@@8"
	.p2align	4, 0x0
"??_R0?AVerror_category@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVerror_category@std@@"
	.zero	7

	.section	.rdata,"dr",discard,"??_R3error_category@std@@8"
	.globl	"??_R3error_category@std@@8"    # @"??_R3error_category@std@@8"
	.p2align	3, 0x0
"??_R3error_category@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	"??_R2error_category@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2error_category@std@@8"
	.globl	"??_R2error_category@std@@8"    # @"??_R2error_category@std@@8"
	.p2align	2, 0x0
"??_R2error_category@std@@8":
	.long	"??_R1A@?0A@EA@error_category@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_08LLGCOLLL@iostream?$AA@"
	.globl	"??_C@_08LLGCOLLL@iostream?$AA@" # @"??_C@_08LLGCOLLL@iostream?$AA@"
"??_C@_08LLGCOLLL@iostream?$AA@":
	.asciz	"iostream"

	.section	.rdata,"dr",discard,"?_Iostream_error@?4??message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@3@H@Z@4QBDB"
	.globl	"?_Iostream_error@?4??message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@3@H@Z@4QBDB" # @"?_Iostream_error@?4??message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@3@H@Z@4QBDB"
	.p2align	4, 0x0
"?_Iostream_error@?4??message@_Iostream_error_category2@std@@UEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@3@H@Z@4QBDB":
	.asciz	"iostream stream error"

	.section	.rdata,"dr",discard,"??_C@_0BA@JFNIOLAK@string?5too?5long?$AA@"
	.globl	"??_C@_0BA@JFNIOLAK@string?5too?5long?$AA@" # @"??_C@_0BA@JFNIOLAK@string?5too?5long?$AA@"
"??_C@_0BA@JFNIOLAK@string?5too?5long?$AA@":
	.asciz	"string too long"

	.section	.data,"dw",discard,"??_R0?AVbad_array_new_length@std@@@8"
	.globl	"??_R0?AVbad_array_new_length@std@@@8" # @"??_R0?AVbad_array_new_length@std@@@8"
	.p2align	4, 0x0
"??_R0?AVbad_array_new_length@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVbad_array_new_length@std@@"
	.zero	1

	.section	.xdata,"dr",discard,"_CT??_R0?AVbad_array_new_length@std@@@8??0bad_array_new_length@std@@QEAA@AEBV01@@Z24"
	.globl	"_CT??_R0?AVbad_array_new_length@std@@@8??0bad_array_new_length@std@@QEAA@AEBV01@@Z24" # @"_CT??_R0?AVbad_array_new_length@std@@@8??0bad_array_new_length@std@@QEAA@AEBV01@@Z24"
	.p2align	4, 0x0
"_CT??_R0?AVbad_array_new_length@std@@@8??0bad_array_new_length@std@@QEAA@AEBV01@@Z24":
	.long	0                               # 0x0
	.long	"??_R0?AVbad_array_new_length@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	24                              # 0x18
	.long	"??0bad_array_new_length@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVbad_alloc@std@@@8"
	.globl	"??_R0?AVbad_alloc@std@@@8"     # @"??_R0?AVbad_alloc@std@@@8"
	.p2align	4, 0x0
"??_R0?AVbad_alloc@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVbad_alloc@std@@"
	.zero	4

	.section	.xdata,"dr",discard,"_CT??_R0?AVbad_alloc@std@@@8??0bad_alloc@std@@QEAA@AEBV01@@Z24"
	.globl	"_CT??_R0?AVbad_alloc@std@@@8??0bad_alloc@std@@QEAA@AEBV01@@Z24" # @"_CT??_R0?AVbad_alloc@std@@@8??0bad_alloc@std@@QEAA@AEBV01@@Z24"
	.p2align	4, 0x0
"_CT??_R0?AVbad_alloc@std@@@8??0bad_alloc@std@@QEAA@AEBV01@@Z24":
	.long	16                              # 0x10
	.long	"??_R0?AVbad_alloc@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	24                              # 0x18
	.long	"??0bad_alloc@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.xdata,"dr",discard,"_CTA3?AVbad_array_new_length@std@@"
	.globl	"_CTA3?AVbad_array_new_length@std@@" # @"_CTA3?AVbad_array_new_length@std@@"
	.p2align	3, 0x0
"_CTA3?AVbad_array_new_length@std@@":
	.long	3                               # 0x3
	.long	"_CT??_R0?AVbad_array_new_length@std@@@8??0bad_array_new_length@std@@QEAA@AEBV01@@Z24"@IMGREL
	.long	"_CT??_R0?AVbad_alloc@std@@@8??0bad_alloc@std@@QEAA@AEBV01@@Z24"@IMGREL
	.long	"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24"@IMGREL

	.section	.xdata,"dr",discard,"_TI3?AVbad_array_new_length@std@@"
	.globl	"_TI3?AVbad_array_new_length@std@@" # @"_TI3?AVbad_array_new_length@std@@"
	.p2align	3, 0x0
"_TI3?AVbad_array_new_length@std@@":
	.long	0                               # 0x0
	.long	"??1exception@std@@UEAA@XZ"@IMGREL
	.long	0                               # 0x0
	.long	"_CTA3?AVbad_array_new_length@std@@"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_0BF@KINCDENJ@bad?5array?5new?5length?$AA@"
	.globl	"??_C@_0BF@KINCDENJ@bad?5array?5new?5length?$AA@" # @"??_C@_0BF@KINCDENJ@bad?5array?5new?5length?$AA@"
"??_C@_0BF@KINCDENJ@bad?5array?5new?5length?$AA@":
	.asciz	"bad array new length"

	.section	.rdata,"dr",largest,"??_7bad_array_new_length@std@@6B@"
	.p2align	4, 0x0                          # @1
.L__unnamed_2:
	.quad	"??_R4bad_array_new_length@std@@6B@"
	.quad	"??_Ebad_array_new_length@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4bad_array_new_length@std@@6B@"
	.globl	"??_R4bad_array_new_length@std@@6B@" # @"??_R4bad_array_new_length@std@@6B@"
	.p2align	4, 0x0
"??_R4bad_array_new_length@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVbad_array_new_length@std@@@8"@IMGREL
	.long	"??_R3bad_array_new_length@std@@8"@IMGREL
	.long	"??_R4bad_array_new_length@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_R3bad_array_new_length@std@@8"
	.globl	"??_R3bad_array_new_length@std@@8" # @"??_R3bad_array_new_length@std@@8"
	.p2align	3, 0x0
"??_R3bad_array_new_length@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	3                               # 0x3
	.long	"??_R2bad_array_new_length@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2bad_array_new_length@std@@8"
	.globl	"??_R2bad_array_new_length@std@@8" # @"??_R2bad_array_new_length@std@@8"
	.p2align	2, 0x0
"??_R2bad_array_new_length@std@@8":
	.long	"??_R1A@?0A@EA@bad_array_new_length@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@bad_alloc@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@bad_array_new_length@std@@8"
	.globl	"??_R1A@?0A@EA@bad_array_new_length@std@@8" # @"??_R1A@?0A@EA@bad_array_new_length@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@bad_array_new_length@std@@8":
	.long	"??_R0?AVbad_array_new_length@std@@@8"@IMGREL
	.long	2                               # 0x2
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3bad_array_new_length@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@bad_alloc@std@@8"
	.globl	"??_R1A@?0A@EA@bad_alloc@std@@8" # @"??_R1A@?0A@EA@bad_alloc@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@bad_alloc@std@@8":
	.long	"??_R0?AVbad_alloc@std@@@8"@IMGREL
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3bad_alloc@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R3bad_alloc@std@@8"
	.globl	"??_R3bad_alloc@std@@8"         # @"??_R3bad_alloc@std@@8"
	.p2align	3, 0x0
"??_R3bad_alloc@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	2                               # 0x2
	.long	"??_R2bad_alloc@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2bad_alloc@std@@8"
	.globl	"??_R2bad_alloc@std@@8"         # @"??_R2bad_alloc@std@@8"
	.p2align	2, 0x0
"??_R2bad_alloc@std@@8":
	.long	"??_R1A@?0A@EA@bad_alloc@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@exception@std@@8"
	.globl	"??_R1A@?0A@EA@exception@std@@8" # @"??_R1A@?0A@EA@exception@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@exception@std@@8":
	.long	"??_R0?AVexception@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3exception@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R3exception@std@@8"
	.globl	"??_R3exception@std@@8"         # @"??_R3exception@std@@8"
	.p2align	3, 0x0
"??_R3exception@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	"??_R2exception@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2exception@std@@8"
	.globl	"??_R2exception@std@@8"         # @"??_R2exception@std@@8"
	.p2align	2, 0x0
"??_R2exception@std@@8":
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",largest,"??_7bad_alloc@std@@6B@"
	.p2align	4, 0x0                          # @2
.L__unnamed_3:
	.quad	"??_R4bad_alloc@std@@6B@"
	.quad	"??_Ebad_alloc@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4bad_alloc@std@@6B@"
	.globl	"??_R4bad_alloc@std@@6B@"       # @"??_R4bad_alloc@std@@6B@"
	.p2align	4, 0x0
"??_R4bad_alloc@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVbad_alloc@std@@@8"@IMGREL
	.long	"??_R3bad_alloc@std@@8"@IMGREL
	.long	"??_R4bad_alloc@std@@6B@"@IMGREL

	.section	.rdata,"dr",largest,"??_7exception@std@@6B@"
	.p2align	4, 0x0                          # @3
.L__unnamed_4:
	.quad	"??_R4exception@std@@6B@"
	.quad	"??_Eexception@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4exception@std@@6B@"
	.globl	"??_R4exception@std@@6B@"       # @"??_R4exception@std@@6B@"
	.p2align	4, 0x0
"??_R4exception@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVexception@std@@@8"@IMGREL
	.long	"??_R3exception@std@@8"@IMGREL
	.long	"??_R4exception@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_0BC@EOODALEL@Unknown?5exception?$AA@"
	.globl	"??_C@_0BC@EOODALEL@Unknown?5exception?$AA@" # @"??_C@_0BC@EOODALEL@Unknown?5exception?$AA@"
"??_C@_0BC@EOODALEL@Unknown?5exception?$AA@":
	.asciz	"Unknown exception"

	.section	.rdata,"dr",largest,"??_7failure@ios_base@std@@6B@"
	.p2align	4, 0x0                          # @4
.L__unnamed_5:
	.quad	"??_R4failure@ios_base@std@@6B@"
	.quad	"??_Efailure@ios_base@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4failure@ios_base@std@@6B@"
	.globl	"??_R4failure@ios_base@std@@6B@" # @"??_R4failure@ios_base@std@@6B@"
	.p2align	4, 0x0
"??_R4failure@ios_base@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVfailure@ios_base@std@@@8"@IMGREL
	.long	"??_R3failure@ios_base@std@@8"@IMGREL
	.long	"??_R4failure@ios_base@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_R3failure@ios_base@std@@8"
	.globl	"??_R3failure@ios_base@std@@8"  # @"??_R3failure@ios_base@std@@8"
	.p2align	3, 0x0
"??_R3failure@ios_base@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	5                               # 0x5
	.long	"??_R2failure@ios_base@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2failure@ios_base@std@@8"
	.globl	"??_R2failure@ios_base@std@@8"  # @"??_R2failure@ios_base@std@@8"
	.p2align	4, 0x0
"??_R2failure@ios_base@std@@8":
	.long	"??_R1A@?0A@EA@failure@ios_base@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@system_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_System_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@runtime_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@failure@ios_base@std@@8"
	.globl	"??_R1A@?0A@EA@failure@ios_base@std@@8" # @"??_R1A@?0A@EA@failure@ios_base@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@failure@ios_base@std@@8":
	.long	"??_R0?AVfailure@ios_base@std@@@8"@IMGREL
	.long	4                               # 0x4
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3failure@ios_base@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@system_error@std@@8"
	.globl	"??_R1A@?0A@EA@system_error@std@@8" # @"??_R1A@?0A@EA@system_error@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@system_error@std@@8":
	.long	"??_R0?AVsystem_error@std@@@8"@IMGREL
	.long	3                               # 0x3
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3system_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R3system_error@std@@8"
	.globl	"??_R3system_error@std@@8"      # @"??_R3system_error@std@@8"
	.p2align	3, 0x0
"??_R3system_error@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	4                               # 0x4
	.long	"??_R2system_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2system_error@std@@8"
	.globl	"??_R2system_error@std@@8"      # @"??_R2system_error@std@@8"
	.p2align	4, 0x0
"??_R2system_error@std@@8":
	.long	"??_R1A@?0A@EA@system_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_System_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@runtime_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@_System_error@std@@8"
	.globl	"??_R1A@?0A@EA@_System_error@std@@8" # @"??_R1A@?0A@EA@_System_error@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@_System_error@std@@8":
	.long	"??_R0?AV_System_error@std@@@8"@IMGREL
	.long	2                               # 0x2
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3_System_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R3_System_error@std@@8"
	.globl	"??_R3_System_error@std@@8"     # @"??_R3_System_error@std@@8"
	.p2align	3, 0x0
"??_R3_System_error@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	3                               # 0x3
	.long	"??_R2_System_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2_System_error@std@@8"
	.globl	"??_R2_System_error@std@@8"     # @"??_R2_System_error@std@@8"
	.p2align	2, 0x0
"??_R2_System_error@std@@8":
	.long	"??_R1A@?0A@EA@_System_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@runtime_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@runtime_error@std@@8"
	.globl	"??_R1A@?0A@EA@runtime_error@std@@8" # @"??_R1A@?0A@EA@runtime_error@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@runtime_error@std@@8":
	.long	"??_R0?AVruntime_error@std@@@8"@IMGREL
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3runtime_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R3runtime_error@std@@8"
	.globl	"??_R3runtime_error@std@@8"     # @"??_R3runtime_error@std@@8"
	.p2align	3, 0x0
"??_R3runtime_error@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	2                               # 0x2
	.long	"??_R2runtime_error@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2runtime_error@std@@8"
	.globl	"??_R2runtime_error@std@@8"     # @"??_R2runtime_error@std@@8"
	.p2align	2, 0x0
"??_R2runtime_error@std@@8":
	.long	"??_R1A@?0A@EA@runtime_error@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",largest,"??_7system_error@std@@6B@"
	.p2align	4, 0x0                          # @5
.L__unnamed_6:
	.quad	"??_R4system_error@std@@6B@"
	.quad	"??_Esystem_error@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4system_error@std@@6B@"
	.globl	"??_R4system_error@std@@6B@"    # @"??_R4system_error@std@@6B@"
	.p2align	4, 0x0
"??_R4system_error@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVsystem_error@std@@@8"@IMGREL
	.long	"??_R3system_error@std@@8"@IMGREL
	.long	"??_R4system_error@std@@6B@"@IMGREL

	.section	.rdata,"dr",largest,"??_7_System_error@std@@6B@"
	.p2align	4, 0x0                          # @6
.L__unnamed_7:
	.quad	"??_R4_System_error@std@@6B@"
	.quad	"??_E_System_error@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4_System_error@std@@6B@"
	.globl	"??_R4_System_error@std@@6B@"   # @"??_R4_System_error@std@@6B@"
	.p2align	4, 0x0
"??_R4_System_error@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV_System_error@std@@@8"@IMGREL
	.long	"??_R3_System_error@std@@8"@IMGREL
	.long	"??_R4_System_error@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_02LMMGGCAJ@?3?5?$AA@"
	.globl	"??_C@_02LMMGGCAJ@?3?5?$AA@"    # @"??_C@_02LMMGGCAJ@?3?5?$AA@"
"??_C@_02LMMGGCAJ@?3?5?$AA@":
	.asciz	": "

	.section	.rdata,"dr",largest,"??_7runtime_error@std@@6B@"
	.p2align	4, 0x0                          # @7
.L__unnamed_8:
	.quad	"??_R4runtime_error@std@@6B@"
	.quad	"??_Eruntime_error@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4runtime_error@std@@6B@"
	.globl	"??_R4runtime_error@std@@6B@"   # @"??_R4runtime_error@std@@6B@"
	.p2align	4, 0x0
"??_R4runtime_error@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVruntime_error@std@@@8"@IMGREL
	.long	"??_R3runtime_error@std@@8"@IMGREL
	.long	"??_R4runtime_error@std@@6B@"@IMGREL

	.section	.bss,"bw",discard,"?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB"
	.globl	"?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB" # @"?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB"
	.p2align	3, 0x0
"?_Psave@?$_Facetptr@V?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@std@@2PEBVfacet@locale@2@EB":
	.quad	0

	.section	.rdata,"dr",discard,"??_C@_00CNPNBAHC@?$AA@"
	.globl	"??_C@_00CNPNBAHC@?$AA@"        # @"??_C@_00CNPNBAHC@?$AA@"
"??_C@_00CNPNBAHC@?$AA@":
	.zero	1

	.section	.rdata,"dr",discard,"??_C@_0BA@ELKIONDK@bad?5locale?5name?$AA@"
	.globl	"??_C@_0BA@ELKIONDK@bad?5locale?5name?$AA@" # @"??_C@_0BA@ELKIONDK@bad?5locale?5name?$AA@"
"??_C@_0BA@ELKIONDK@bad?5locale?5name?$AA@":
	.asciz	"bad locale name"

	.section	.rdata,"dr",largest,"??_7?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
	.p2align	4, 0x0                          # @8
.L__unnamed_9:
	.quad	"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
	.quad	"??_E?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
	.quad	"?_Incref@facet@locale@std@@UEAAXXZ"
	.quad	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DPEBX@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DO@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DN@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_K@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_J@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DK@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@DJ@Z"
	.quad	"?do_put@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEBA?AV?$ostreambuf_iterator@DU?$char_traits@D@std@@@2@V32@AEAVios_base@2@D_N@Z"

	.section	.rdata,"dr",discard,"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
	.globl	"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@" # @"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
	.p2align	4, 0x0
"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8"@IMGREL
	.long	"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"@IMGREL
	.long	"??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8"
	.globl	"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8" # @"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8"
	.p2align	4, 0x0
"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@"
	.zero	6

	.section	.rdata,"dr",discard,"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.globl	"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8" # @"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.p2align	3, 0x0
"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8":
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	4                               # 0x4
	.long	"??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.globl	"??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8" # @"??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.p2align	4, 0x0
"??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8":
	.long	"??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@facet@locale@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	"??_R17?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.globl	"??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8" # @"??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8":
	.long	"??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8"@IMGREL
	.long	3                               # 0x3
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@facet@locale@std@@8"
	.globl	"??_R1A@?0A@EA@facet@locale@std@@8" # @"??_R1A@?0A@EA@facet@locale@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@facet@locale@std@@8":
	.long	"??_R0?AVfacet@locale@std@@@8"@IMGREL
	.long	2                               # 0x2
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3facet@locale@std@@8"@IMGREL

	.section	.data,"dw",discard,"??_R0?AVfacet@locale@std@@@8"
	.globl	"??_R0?AVfacet@locale@std@@@8"  # @"??_R0?AVfacet@locale@std@@@8"
	.p2align	4, 0x0
"??_R0?AVfacet@locale@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVfacet@locale@std@@"
	.zero	1

	.section	.rdata,"dr",discard,"??_R3facet@locale@std@@8"
	.globl	"??_R3facet@locale@std@@8"      # @"??_R3facet@locale@std@@8"
	.p2align	3, 0x0
"??_R3facet@locale@std@@8":
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	3                               # 0x3
	.long	"??_R2facet@locale@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2facet@locale@std@@8"
	.globl	"??_R2facet@locale@std@@8"      # @"??_R2facet@locale@std@@8"
	.p2align	2, 0x0
"??_R2facet@locale@std@@8":
	.long	"??_R1A@?0A@EA@facet@locale@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	"??_R17?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@_Facet_base@std@@8"
	.globl	"??_R1A@?0A@EA@_Facet_base@std@@8" # @"??_R1A@?0A@EA@_Facet_base@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@_Facet_base@std@@8":
	.long	"??_R0?AV_Facet_base@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3_Facet_base@std@@8"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV_Facet_base@std@@@8"
	.globl	"??_R0?AV_Facet_base@std@@@8"   # @"??_R0?AV_Facet_base@std@@@8"
	.p2align	4, 0x0
"??_R0?AV_Facet_base@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV_Facet_base@std@@"
	.zero	2

	.section	.rdata,"dr",discard,"??_R3_Facet_base@std@@8"
	.globl	"??_R3_Facet_base@std@@8"       # @"??_R3_Facet_base@std@@8"
	.p2align	3, 0x0
"??_R3_Facet_base@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	"??_R2_Facet_base@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2_Facet_base@std@@8"
	.globl	"??_R2_Facet_base@std@@8"       # @"??_R2_Facet_base@std@@8"
	.p2align	2, 0x0
"??_R2_Facet_base@std@@8":
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R17?0A@EA@_Crt_new_delete@std@@8"
	.globl	"??_R17?0A@EA@_Crt_new_delete@std@@8" # @"??_R17?0A@EA@_Crt_new_delete@std@@8"
	.p2align	4, 0x0
"??_R17?0A@EA@_Crt_new_delete@std@@8":
	.long	"??_R0?AU_Crt_new_delete@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	8                               # 0x8
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3_Crt_new_delete@std@@8"@IMGREL

	.section	.data,"dw",discard,"??_R0?AU_Crt_new_delete@std@@@8"
	.globl	"??_R0?AU_Crt_new_delete@std@@@8" # @"??_R0?AU_Crt_new_delete@std@@@8"
	.p2align	4, 0x0
"??_R0?AU_Crt_new_delete@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AU_Crt_new_delete@std@@"
	.zero	6

	.section	.rdata,"dr",discard,"??_R3_Crt_new_delete@std@@8"
	.globl	"??_R3_Crt_new_delete@std@@8"   # @"??_R3_Crt_new_delete@std@@8"
	.p2align	3, 0x0
"??_R3_Crt_new_delete@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	"??_R2_Crt_new_delete@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2_Crt_new_delete@std@@8"
	.globl	"??_R2_Crt_new_delete@std@@8"   # @"??_R2_Crt_new_delete@std@@8"
	.p2align	2, 0x0
"??_R2_Crt_new_delete@std@@8":
	.long	"??_R1A@?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@_Crt_new_delete@std@@8"
	.globl	"??_R1A@?0A@EA@_Crt_new_delete@std@@8" # @"??_R1A@?0A@EA@_Crt_new_delete@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@_Crt_new_delete@std@@8":
	.long	"??_R0?AU_Crt_new_delete@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3_Crt_new_delete@std@@8"@IMGREL

	.section	.rdata,"dr",largest,"??_7facet@locale@std@@6B@"
	.p2align	4, 0x0                          # @9
.L__unnamed_10:
	.quad	"??_R4facet@locale@std@@6B@"
	.quad	"??_Efacet@locale@std@@MEAAPEAXI@Z"
	.quad	"?_Incref@facet@locale@std@@UEAAXXZ"
	.quad	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"

	.section	.rdata,"dr",discard,"??_R4facet@locale@std@@6B@"
	.globl	"??_R4facet@locale@std@@6B@"    # @"??_R4facet@locale@std@@6B@"
	.p2align	4, 0x0
"??_R4facet@locale@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVfacet@locale@std@@@8"@IMGREL
	.long	"??_R3facet@locale@std@@8"@IMGREL
	.long	"??_R4facet@locale@std@@6B@"@IMGREL

	.section	.rdata,"dr",largest,"??_7_Facet_base@std@@6B@"
	.p2align	4, 0x0                          # @10
.L__unnamed_11:
	.quad	"??_R4_Facet_base@std@@6B@"
	.quad	"??_E_Facet_base@std@@UEAAPEAXI@Z"
	.quad	_purecall
	.quad	_purecall

	.section	.rdata,"dr",discard,"??_R4_Facet_base@std@@6B@"
	.globl	"??_R4_Facet_base@std@@6B@"     # @"??_R4_Facet_base@std@@6B@"
	.p2align	4, 0x0
"??_R4_Facet_base@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV_Facet_base@std@@@8"@IMGREL
	.long	"??_R3_Facet_base@std@@8"@IMGREL
	.long	"??_R4_Facet_base@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_02BBAHNLBA@?$CFp?$AA@"
	.globl	"??_C@_02BBAHNLBA@?$CFp?$AA@"   # @"??_C@_02BBAHNLBA@?$CFp?$AA@"
"??_C@_02BBAHNLBA@?$CFp?$AA@":
	.asciz	"%p"

	.section	.bss,"bw",discard,"?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB"
	.globl	"?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB" # @"?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB"
	.p2align	3, 0x0
"?_Psave@?$_Facetptr@V?$ctype@D@std@@@std@@2PEBVfacet@locale@2@EB":
	.quad	0

	.section	.rdata,"dr",largest,"??_7?$ctype@D@std@@6B@"
	.p2align	4, 0x0                          # @11
.L__unnamed_12:
	.quad	"??_R4?$ctype@D@std@@6B@"
	.quad	"??_E?$ctype@D@std@@MEAAPEAXI@Z"
	.quad	"?_Incref@facet@locale@std@@UEAAXXZ"
	.quad	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"
	.quad	"?do_tolower@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
	.quad	"?do_tolower@?$ctype@D@std@@MEBADD@Z"
	.quad	"?do_toupper@?$ctype@D@std@@MEBAPEBDPEADPEBD@Z"
	.quad	"?do_toupper@?$ctype@D@std@@MEBADD@Z"
	.quad	"?do_widen@?$ctype@D@std@@MEBAPEBDPEBD0PEAD@Z"
	.quad	"?do_widen@?$ctype@D@std@@MEBADD@Z"
	.quad	"?do_narrow@?$ctype@D@std@@MEBAPEBDPEBD0DPEAD@Z"
	.quad	"?do_narrow@?$ctype@D@std@@MEBADDD@Z"

	.section	.rdata,"dr",discard,"??_R4?$ctype@D@std@@6B@"
	.globl	"??_R4?$ctype@D@std@@6B@"       # @"??_R4?$ctype@D@std@@6B@"
	.p2align	4, 0x0
"??_R4?$ctype@D@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV?$ctype@D@std@@@8"@IMGREL
	.long	"??_R3?$ctype@D@std@@8"@IMGREL
	.long	"??_R4?$ctype@D@std@@6B@"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV?$ctype@D@std@@@8"
	.globl	"??_R0?AV?$ctype@D@std@@@8"     # @"??_R0?AV?$ctype@D@std@@@8"
	.p2align	4, 0x0
"??_R0?AV?$ctype@D@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV?$ctype@D@std@@"
	.zero	4

	.section	.rdata,"dr",discard,"??_R3?$ctype@D@std@@8"
	.globl	"??_R3?$ctype@D@std@@8"         # @"??_R3?$ctype@D@std@@8"
	.p2align	3, 0x0
"??_R3?$ctype@D@std@@8":
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	5                               # 0x5
	.long	"??_R2?$ctype@D@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2?$ctype@D@std@@8"
	.globl	"??_R2?$ctype@D@std@@8"         # @"??_R2?$ctype@D@std@@8"
	.p2align	4, 0x0
"??_R2?$ctype@D@std@@8":
	.long	"??_R1A@?0A@EA@?$ctype@D@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@ctype_base@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@facet@locale@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	"??_R17?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@?$ctype@D@std@@8"
	.globl	"??_R1A@?0A@EA@?$ctype@D@std@@8" # @"??_R1A@?0A@EA@?$ctype@D@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@?$ctype@D@std@@8":
	.long	"??_R0?AV?$ctype@D@std@@@8"@IMGREL
	.long	4                               # 0x4
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3?$ctype@D@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@ctype_base@std@@8"
	.globl	"??_R1A@?0A@EA@ctype_base@std@@8" # @"??_R1A@?0A@EA@ctype_base@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@ctype_base@std@@8":
	.long	"??_R0?AUctype_base@std@@@8"@IMGREL
	.long	3                               # 0x3
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3ctype_base@std@@8"@IMGREL

	.section	.data,"dw",discard,"??_R0?AUctype_base@std@@@8"
	.globl	"??_R0?AUctype_base@std@@@8"    # @"??_R0?AUctype_base@std@@@8"
	.p2align	4, 0x0
"??_R0?AUctype_base@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AUctype_base@std@@"
	.zero	3

	.section	.rdata,"dr",discard,"??_R3ctype_base@std@@8"
	.globl	"??_R3ctype_base@std@@8"        # @"??_R3ctype_base@std@@8"
	.p2align	3, 0x0
"??_R3ctype_base@std@@8":
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	4                               # 0x4
	.long	"??_R2ctype_base@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2ctype_base@std@@8"
	.globl	"??_R2ctype_base@std@@8"        # @"??_R2ctype_base@std@@8"
	.p2align	4, 0x0
"??_R2ctype_base@std@@8":
	.long	"??_R1A@?0A@EA@ctype_base@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@facet@locale@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	"??_R17?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",largest,"??_7ctype_base@std@@6B@"
	.p2align	4, 0x0                          # @12
.L__unnamed_13:
	.quad	"??_R4ctype_base@std@@6B@"
	.quad	"??_Ectype_base@std@@UEAAPEAXI@Z"
	.quad	"?_Incref@facet@locale@std@@UEAAXXZ"
	.quad	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"

	.section	.rdata,"dr",discard,"??_R4ctype_base@std@@6B@"
	.globl	"??_R4ctype_base@std@@6B@"      # @"??_R4ctype_base@std@@6B@"
	.p2align	4, 0x0
"??_R4ctype_base@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AUctype_base@std@@@8"@IMGREL
	.long	"??_R3ctype_base@std@@8"@IMGREL
	.long	"??_R4ctype_base@std@@6B@"@IMGREL

	.section	.bss,"bw",discard,"?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB"
	.globl	"?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB" # @"?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB"
	.p2align	3, 0x0
"?_Psave@?$_Facetptr@V?$numpunct@D@std@@@std@@2PEBVfacet@locale@2@EB":
	.quad	0

	.section	.rdata,"dr",largest,"??_7?$numpunct@D@std@@6B@"
	.p2align	4, 0x0                          # @13
.L__unnamed_14:
	.quad	"??_R4?$numpunct@D@std@@6B@"
	.quad	"??_E?$numpunct@D@std@@MEAAPEAXI@Z"
	.quad	"?_Incref@facet@locale@std@@UEAAXXZ"
	.quad	"?_Decref@facet@locale@std@@UEAAPEAV_Facet_base@3@XZ"
	.quad	"?do_decimal_point@?$numpunct@D@std@@MEBADXZ"
	.quad	"?do_thousands_sep@?$numpunct@D@std@@MEBADXZ"
	.quad	"?do_grouping@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
	.quad	"?do_falsename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"
	.quad	"?do_truename@?$numpunct@D@std@@MEBA?AV?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@2@XZ"

	.section	.rdata,"dr",discard,"??_R4?$numpunct@D@std@@6B@"
	.globl	"??_R4?$numpunct@D@std@@6B@"    # @"??_R4?$numpunct@D@std@@6B@"
	.p2align	4, 0x0
"??_R4?$numpunct@D@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AV?$numpunct@D@std@@@8"@IMGREL
	.long	"??_R3?$numpunct@D@std@@8"@IMGREL
	.long	"??_R4?$numpunct@D@std@@6B@"@IMGREL

	.section	.data,"dw",discard,"??_R0?AV?$numpunct@D@std@@@8"
	.globl	"??_R0?AV?$numpunct@D@std@@@8"  # @"??_R0?AV?$numpunct@D@std@@@8"
	.p2align	4, 0x0
"??_R0?AV?$numpunct@D@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AV?$numpunct@D@std@@"
	.zero	1

	.section	.rdata,"dr",discard,"??_R3?$numpunct@D@std@@8"
	.globl	"??_R3?$numpunct@D@std@@8"      # @"??_R3?$numpunct@D@std@@8"
	.p2align	3, 0x0
"??_R3?$numpunct@D@std@@8":
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	4                               # 0x4
	.long	"??_R2?$numpunct@D@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2?$numpunct@D@std@@8"
	.globl	"??_R2?$numpunct@D@std@@8"      # @"??_R2?$numpunct@D@std@@8"
	.p2align	4, 0x0
"??_R2?$numpunct@D@std@@8":
	.long	"??_R1A@?0A@EA@?$numpunct@D@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@facet@locale@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@_Facet_base@std@@8"@IMGREL
	.long	"??_R17?0A@EA@_Crt_new_delete@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@?$numpunct@D@std@@8"
	.globl	"??_R1A@?0A@EA@?$numpunct@D@std@@8" # @"??_R1A@?0A@EA@?$numpunct@D@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@?$numpunct@D@std@@8":
	.long	"??_R0?AV?$numpunct@D@std@@@8"@IMGREL
	.long	3                               # 0x3
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3?$numpunct@D@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_05LAPONLG@false?$AA@"
	.globl	"??_C@_05LAPONLG@false?$AA@"    # @"??_C@_05LAPONLG@false?$AA@"
"??_C@_05LAPONLG@false?$AA@":
	.asciz	"false"

	.section	.rdata,"dr",discard,"??_C@_04LOAJBDKD@true?$AA@"
	.globl	"??_C@_04LOAJBDKD@true?$AA@"    # @"??_C@_04LOAJBDKD@true?$AA@"
"??_C@_04LOAJBDKD@true?$AA@":
	.asciz	"true"

	.section	.rdata,"dr",discard,"??_C@_0BI@CFPLBAOH@invalid?5string?5position?$AA@"
	.globl	"??_C@_0BI@CFPLBAOH@invalid?5string?5position?$AA@" # @"??_C@_0BI@CFPLBAOH@invalid?5string?5position?$AA@"
"??_C@_0BI@CFPLBAOH@invalid?5string?5position?$AA@":
	.asciz	"invalid string position"

	.section	.bss,"bw",discard,"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.globl	"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA" # @"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.p2align	3, 0x0
"?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA":
	.quad	0                               # 0x0

	.section	.rdata,"dr",discard,"??_C@_02MDKMJEGG@eE?$AA@"
	.globl	"??_C@_02MDKMJEGG@eE?$AA@"      # @"??_C@_02MDKMJEGG@eE?$AA@"
"??_C@_02MDKMJEGG@eE?$AA@":
	.asciz	"eE"

	.section	.rdata,"dr",discard,"??_C@_02OOPEBDOJ@pP?$AA@"
	.globl	"??_C@_02OOPEBDOJ@pP?$AA@"      # @"??_C@_02OOPEBDOJ@pP?$AA@"
"??_C@_02OOPEBDOJ@pP?$AA@":
	.asciz	"pP"

	.section	.data,"dw",discard,"??_R0?AVbad_cast@std@@@8"
	.globl	"??_R0?AVbad_cast@std@@@8"      # @"??_R0?AVbad_cast@std@@@8"
	.p2align	4, 0x0
"??_R0?AVbad_cast@std@@@8":
	.quad	"??_7type_info@@6B@"
	.quad	0
	.asciz	".?AVbad_cast@std@@"
	.zero	5

	.section	.xdata,"dr",discard,"_CT??_R0?AVbad_cast@std@@@8??0bad_cast@std@@QEAA@AEBV01@@Z24"
	.globl	"_CT??_R0?AVbad_cast@std@@@8??0bad_cast@std@@QEAA@AEBV01@@Z24" # @"_CT??_R0?AVbad_cast@std@@@8??0bad_cast@std@@QEAA@AEBV01@@Z24"
	.p2align	4, 0x0
"_CT??_R0?AVbad_cast@std@@@8??0bad_cast@std@@QEAA@AEBV01@@Z24":
	.long	0                               # 0x0
	.long	"??_R0?AVbad_cast@std@@@8"@IMGREL
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	24                              # 0x18
	.long	"??0bad_cast@std@@QEAA@AEBV01@@Z"@IMGREL

	.section	.xdata,"dr",discard,"_CTA2?AVbad_cast@std@@"
	.globl	"_CTA2?AVbad_cast@std@@"        # @"_CTA2?AVbad_cast@std@@"
	.p2align	3, 0x0
"_CTA2?AVbad_cast@std@@":
	.long	2                               # 0x2
	.long	"_CT??_R0?AVbad_cast@std@@@8??0bad_cast@std@@QEAA@AEBV01@@Z24"@IMGREL
	.long	"_CT??_R0?AVexception@std@@@8??0exception@std@@QEAA@AEBV01@@Z24"@IMGREL

	.section	.xdata,"dr",discard,"_TI2?AVbad_cast@std@@"
	.globl	"_TI2?AVbad_cast@std@@"         # @"_TI2?AVbad_cast@std@@"
	.p2align	3, 0x0
"_TI2?AVbad_cast@std@@":
	.long	0                               # 0x0
	.long	"??1exception@std@@UEAA@XZ"@IMGREL
	.long	0                               # 0x0
	.long	"_CTA2?AVbad_cast@std@@"@IMGREL

	.section	.rdata,"dr",discard,"??_C@_08EPJLHIJG@bad?5cast?$AA@"
	.globl	"??_C@_08EPJLHIJG@bad?5cast?$AA@" # @"??_C@_08EPJLHIJG@bad?5cast?$AA@"
"??_C@_08EPJLHIJG@bad?5cast?$AA@":
	.asciz	"bad cast"

	.section	.rdata,"dr",largest,"??_7bad_cast@std@@6B@"
	.p2align	4, 0x0                          # @14
.L__unnamed_15:
	.quad	"??_R4bad_cast@std@@6B@"
	.quad	"??_Ebad_cast@std@@UEAAPEAXI@Z"
	.quad	"?what@exception@std@@UEBAPEBDXZ"

	.section	.rdata,"dr",discard,"??_R4bad_cast@std@@6B@"
	.globl	"??_R4bad_cast@std@@6B@"        # @"??_R4bad_cast@std@@6B@"
	.p2align	4, 0x0
"??_R4bad_cast@std@@6B@":
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	"??_R0?AVbad_cast@std@@@8"@IMGREL
	.long	"??_R3bad_cast@std@@8"@IMGREL
	.long	"??_R4bad_cast@std@@6B@"@IMGREL

	.section	.rdata,"dr",discard,"??_R3bad_cast@std@@8"
	.globl	"??_R3bad_cast@std@@8"          # @"??_R3bad_cast@std@@8"
	.p2align	3, 0x0
"??_R3bad_cast@std@@8":
	.long	0                               # 0x0
	.long	0                               # 0x0
	.long	2                               # 0x2
	.long	"??_R2bad_cast@std@@8"@IMGREL

	.section	.rdata,"dr",discard,"??_R2bad_cast@std@@8"
	.globl	"??_R2bad_cast@std@@8"          # @"??_R2bad_cast@std@@8"
	.p2align	2, 0x0
"??_R2bad_cast@std@@8":
	.long	"??_R1A@?0A@EA@bad_cast@std@@8"@IMGREL
	.long	"??_R1A@?0A@EA@exception@std@@8"@IMGREL
	.long	0                               # 0x0

	.section	.rdata,"dr",discard,"??_R1A@?0A@EA@bad_cast@std@@8"
	.globl	"??_R1A@?0A@EA@bad_cast@std@@8" # @"??_R1A@?0A@EA@bad_cast@std@@8"
	.p2align	4, 0x0
"??_R1A@?0A@EA@bad_cast@std@@8":
	.long	"??_R0?AVbad_cast@std@@@8"@IMGREL
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	4294967295                      # 0xffffffff
	.long	0                               # 0x0
	.long	64                              # 0x40
	.long	"??_R3bad_cast@std@@8"@IMGREL

	.section	.CRT$XCU,"dr",associative,"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A",unique,0
	.p2align	3, 0x0
	.quad	"??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ"
	.section	.CRT$XCU,"dr",associative,"?id@?$numpunct@D@std@@2V0locale@2@A",unique,0
	.p2align	3, 0x0
	.quad	"??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ"
	.section	.drectve,"yni"
	.ascii	" /FAILIFMISMATCH:\"_MSC_VER=1900\""
	.ascii	" /FAILIFMISMATCH:\"_ITERATOR_DEBUG_LEVEL=0\""
	.ascii	" /FAILIFMISMATCH:\"RuntimeLibrary=MT_StaticRelease\""
	.ascii	" /DEFAULTLIB:libcpmt.lib"
	.ascii	" /FAILIFMISMATCH:\"_CRT_STDIO_ISO_WIDE_SPECIFIERS=0\""
	.ascii	" /alternatename:_Avx2WmemEnabled=_Avx2WmemEnabledWeakValue"
	.ascii	" /FAILIFMISMATCH:\"annotate_string=0\""
	.ascii	" /FAILIFMISMATCH:\"annotate_vector=0\""
	.ascii	" /INCLUDE:\"?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A\""
	.ascii	" /INCLUDE:\"?id@?$numpunct@D@std@@2V0locale@2@A\""
	.globl	"??_7_Iostream_error_category2@std@@6B@"
"??_7_Iostream_error_category2@std@@6B@" = .L__unnamed_1+8
	.weak	"??_E_Iostream_error_category2@std@@UEAAPEAXI@Z"
	.def	"??_E_Iostream_error_category2@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E_Iostream_error_category2@std@@UEAAPEAXI@Z" = "??_G_Iostream_error_category2@std@@UEAAPEAXI@Z"
	.globl	"??_7bad_array_new_length@std@@6B@"
"??_7bad_array_new_length@std@@6B@" = .L__unnamed_2+8
	.globl	"??_7bad_alloc@std@@6B@"
"??_7bad_alloc@std@@6B@" = .L__unnamed_3+8
	.globl	"??_7exception@std@@6B@"
"??_7exception@std@@6B@" = .L__unnamed_4+8
	.weak	"??_Eexception@std@@UEAAPEAXI@Z"
	.def	"??_Eexception@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Eexception@std@@UEAAPEAXI@Z" = "??_Gexception@std@@UEAAPEAXI@Z"
	.weak	"??_Ebad_alloc@std@@UEAAPEAXI@Z"
	.def	"??_Ebad_alloc@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Ebad_alloc@std@@UEAAPEAXI@Z" = "??_Gbad_alloc@std@@UEAAPEAXI@Z"
	.weak	"??_Ebad_array_new_length@std@@UEAAPEAXI@Z"
	.def	"??_Ebad_array_new_length@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Ebad_array_new_length@std@@UEAAPEAXI@Z" = "??_Gbad_array_new_length@std@@UEAAPEAXI@Z"
	.globl	"??_7failure@ios_base@std@@6B@"
"??_7failure@ios_base@std@@6B@" = .L__unnamed_5+8
	.globl	"??_7system_error@std@@6B@"
"??_7system_error@std@@6B@" = .L__unnamed_6+8
	.globl	"??_7_System_error@std@@6B@"
"??_7_System_error@std@@6B@" = .L__unnamed_7+8
	.globl	"??_7runtime_error@std@@6B@"
"??_7runtime_error@std@@6B@" = .L__unnamed_8+8
	.weak	"??_Eruntime_error@std@@UEAAPEAXI@Z"
	.def	"??_Eruntime_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Eruntime_error@std@@UEAAPEAXI@Z" = "??_Gruntime_error@std@@UEAAPEAXI@Z"
	.weak	"??_E_System_error@std@@UEAAPEAXI@Z"
	.def	"??_E_System_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E_System_error@std@@UEAAPEAXI@Z" = "??_G_System_error@std@@UEAAPEAXI@Z"
	.weak	"??_Esystem_error@std@@UEAAPEAXI@Z"
	.def	"??_Esystem_error@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Esystem_error@std@@UEAAPEAXI@Z" = "??_Gsystem_error@std@@UEAAPEAXI@Z"
	.weak	"??_Efailure@ios_base@std@@UEAAPEAXI@Z"
	.def	"??_Efailure@ios_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Efailure@ios_base@std@@UEAAPEAXI@Z" = "??_Gfailure@ios_base@std@@UEAAPEAXI@Z"
	.globl	"??_7?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
"??_7?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@" = .L__unnamed_9+8
	.globl	"??_7facet@locale@std@@6B@"
"??_7facet@locale@std@@6B@" = .L__unnamed_10+8
	.globl	"??_7_Facet_base@std@@6B@"
"??_7_Facet_base@std@@6B@" = .L__unnamed_11+8
	.weak	"??_E_Facet_base@std@@UEAAPEAXI@Z"
	.def	"??_E_Facet_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E_Facet_base@std@@UEAAPEAXI@Z" = "??_G_Facet_base@std@@UEAAPEAXI@Z"
	.weak	"??_Efacet@locale@std@@MEAAPEAXI@Z"
	.def	"??_Efacet@locale@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Efacet@locale@std@@MEAAPEAXI@Z" = "??_Gfacet@locale@std@@MEAAPEAXI@Z"
	.weak	"??_E?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
	.def	"??_E?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z" = "??_G?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@MEAAPEAXI@Z"
	.globl	"??_7?$ctype@D@std@@6B@"
"??_7?$ctype@D@std@@6B@" = .L__unnamed_12+8
	.globl	"??_7ctype_base@std@@6B@"
"??_7ctype_base@std@@6B@" = .L__unnamed_13+8
	.weak	"??_Ectype_base@std@@UEAAPEAXI@Z"
	.def	"??_Ectype_base@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Ectype_base@std@@UEAAPEAXI@Z" = "??_Gctype_base@std@@UEAAPEAXI@Z"
	.weak	"??_E?$ctype@D@std@@MEAAPEAXI@Z"
	.def	"??_E?$ctype@D@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E?$ctype@D@std@@MEAAPEAXI@Z" = "??_G?$ctype@D@std@@MEAAPEAXI@Z"
	.globl	"??_7?$numpunct@D@std@@6B@"
"??_7?$numpunct@D@std@@6B@" = .L__unnamed_14+8
	.weak	"??_E?$numpunct@D@std@@MEAAPEAXI@Z"
	.def	"??_E?$numpunct@D@std@@MEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_E?$numpunct@D@std@@MEAAPEAXI@Z" = "??_G?$numpunct@D@std@@MEAAPEAXI@Z"
	.globl	"??_7bad_cast@std@@6B@"
"??_7bad_cast@std@@6B@" = .L__unnamed_15+8
	.weak	"??_Ebad_cast@std@@UEAAPEAXI@Z"
	.def	"??_Ebad_cast@std@@UEAAPEAXI@Z";
	.scl	2;
	.type	32;
	.endef
"??_Ebad_cast@std@@UEAAPEAXI@Z" = "??_Gbad_cast@std@@UEAAPEAXI@Z"
	.section	.debug$S,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	.long	241
	.long	.Ltmp261-.Ltmp260               # Subsection size
.Ltmp260:
	.short	.Ltmp263-.Ltmp262               # Record length
.Ltmp262:
	.short	4353                            # Record kind: S_OBJNAME
	.long	0                               # Signature
	.byte	0                               # Object name
	.p2align	2, 0x0
.Ltmp263:
	.short	.Ltmp265-.Ltmp264               # Record length
.Ltmp264:
	.short	4412                            # Record kind: S_COMPILE3
	.long	1                               # Flags and language
	.short	208                             # CPUType
	.short	22                              # Frontend version
	.short	1
	.short	8
	.short	0
	.short	22018                           # Backend version
	.short	0
	.short	0
	.short	0
	.asciz	"clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)" # Null-terminated compiler version string
	.p2align	2, 0x0
.Ltmp265:
.Ltmp261:
	.p2align	2, 0x0
	.addrsig
	.addrsig_sym "??__E?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A@@YAXXZ"
	.addrsig_sym "??__E?id@?$numpunct@D@std@@2V0locale@2@A@@YAXXZ"
	.addrsig_sym __CxxFrameHandler3
	.addrsig_sym "?cout@std@@3V?$basic_ostream@DU?$char_traits@D@std@@@1@A"
	.addrsig_sym "?id@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@2V0locale@2@A"
	.addrsig_sym "?id@?$numpunct@D@std@@2V0locale@2@A"
	.addrsig_sym "??_7type_info@@6B@"
	.addrsig_sym "??_R0?AVfailure@ios_base@std@@@8"
	.addrsig_sym __ImageBase
	.addrsig_sym "??_R0?AVsystem_error@std@@@8"
	.addrsig_sym "??_R0?AV_System_error@std@@@8"
	.addrsig_sym "??_R0?AVruntime_error@std@@@8"
	.addrsig_sym "??_R0?AVexception@std@@@8"
	.addrsig_sym "?_Static@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4V21@A"
	.addrsig_sym "?$TSS0@?1???$_Immortalize_memcpy_image@V_Iostream_error_category2@std@@@std@@YAAEBV_Iostream_error_category2@1@XZ@4HA"
	.addrsig_sym "??_R4_Iostream_error_category2@std@@6B@"
	.addrsig_sym "??_R0?AV_Iostream_error_category2@std@@@8"
	.addrsig_sym "??_R3_Iostream_error_category2@std@@8"
	.addrsig_sym "??_R2_Iostream_error_category2@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@_Iostream_error_category2@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@error_category@std@@8"
	.addrsig_sym "??_R0?AVerror_category@std@@@8"
	.addrsig_sym "??_R3error_category@std@@8"
	.addrsig_sym "??_R2error_category@std@@8"
	.addrsig_sym "??_R0?AVbad_array_new_length@std@@@8"
	.addrsig_sym "??_R0?AVbad_alloc@std@@@8"
	.addrsig_sym "??_R4bad_array_new_length@std@@6B@"
	.addrsig_sym "??_R3bad_array_new_length@std@@8"
	.addrsig_sym "??_R2bad_array_new_length@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@bad_array_new_length@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@bad_alloc@std@@8"
	.addrsig_sym "??_R3bad_alloc@std@@8"
	.addrsig_sym "??_R2bad_alloc@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@exception@std@@8"
	.addrsig_sym "??_R3exception@std@@8"
	.addrsig_sym "??_R2exception@std@@8"
	.addrsig_sym "??_R4bad_alloc@std@@6B@"
	.addrsig_sym "??_R4exception@std@@6B@"
	.addrsig_sym "??_R4failure@ios_base@std@@6B@"
	.addrsig_sym "??_R3failure@ios_base@std@@8"
	.addrsig_sym "??_R2failure@ios_base@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@failure@ios_base@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@system_error@std@@8"
	.addrsig_sym "??_R3system_error@std@@8"
	.addrsig_sym "??_R2system_error@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@_System_error@std@@8"
	.addrsig_sym "??_R3_System_error@std@@8"
	.addrsig_sym "??_R2_System_error@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@runtime_error@std@@8"
	.addrsig_sym "??_R3runtime_error@std@@8"
	.addrsig_sym "??_R2runtime_error@std@@8"
	.addrsig_sym "??_R4system_error@std@@6B@"
	.addrsig_sym "??_R4_System_error@std@@6B@"
	.addrsig_sym "??_R4runtime_error@std@@6B@"
	.addrsig_sym "??_R4?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@6B@"
	.addrsig_sym "??_R0?AV?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@@8"
	.addrsig_sym "??_R3?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.addrsig_sym "??_R2?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@?$num_put@DV?$ostreambuf_iterator@DU?$char_traits@D@std@@@std@@@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@facet@locale@std@@8"
	.addrsig_sym "??_R0?AVfacet@locale@std@@@8"
	.addrsig_sym "??_R3facet@locale@std@@8"
	.addrsig_sym "??_R2facet@locale@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@_Facet_base@std@@8"
	.addrsig_sym "??_R0?AV_Facet_base@std@@@8"
	.addrsig_sym "??_R3_Facet_base@std@@8"
	.addrsig_sym "??_R2_Facet_base@std@@8"
	.addrsig_sym "??_R17?0A@EA@_Crt_new_delete@std@@8"
	.addrsig_sym "??_R0?AU_Crt_new_delete@std@@@8"
	.addrsig_sym "??_R3_Crt_new_delete@std@@8"
	.addrsig_sym "??_R2_Crt_new_delete@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@_Crt_new_delete@std@@8"
	.addrsig_sym "??_R4facet@locale@std@@6B@"
	.addrsig_sym "??_R4_Facet_base@std@@6B@"
	.addrsig_sym "??_R4?$ctype@D@std@@6B@"
	.addrsig_sym "??_R0?AV?$ctype@D@std@@@8"
	.addrsig_sym "??_R3?$ctype@D@std@@8"
	.addrsig_sym "??_R2?$ctype@D@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@?$ctype@D@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@ctype_base@std@@8"
	.addrsig_sym "??_R0?AUctype_base@std@@@8"
	.addrsig_sym "??_R3ctype_base@std@@8"
	.addrsig_sym "??_R2ctype_base@std@@8"
	.addrsig_sym "??_R4ctype_base@std@@6B@"
	.addrsig_sym "??_R4?$numpunct@D@std@@6B@"
	.addrsig_sym "??_R0?AV?$numpunct@D@std@@@8"
	.addrsig_sym "??_R3?$numpunct@D@std@@8"
	.addrsig_sym "??_R2?$numpunct@D@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@?$numpunct@D@std@@8"
	.addrsig_sym "?_OptionsStorage@?1??__local_stdio_printf_options@@9@4_KA"
	.addrsig_sym "??_R0?AVbad_cast@std@@@8"
	.addrsig_sym "??_R4bad_cast@std@@6B@"
	.addrsig_sym "??_R3bad_cast@std@@8"
	.addrsig_sym "??_R2bad_cast@std@@8"
	.addrsig_sym "??_R1A@?0A@EA@bad_cast@std@@8"
	.globl	_fltused
