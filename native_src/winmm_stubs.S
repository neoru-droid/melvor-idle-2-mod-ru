.intel_syntax noprefix
.extern g_wmProcs
.extern ResolveWinmmProc
.text

.globl _wm_stub_0
_wm_stub_0:
    mov rax, QWORD PTR [rip + g_wmProcs + 0]
    test rax, rax
    jnz .Lgo_0
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 0
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_0
.Lgo_0:
    jmp rax
.Lret0_0:
    xor eax, eax
    ret

.globl _wm_stub_1
_wm_stub_1:
    mov rax, QWORD PTR [rip + g_wmProcs + 8]
    test rax, rax
    jnz .Lgo_1
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 1
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_1
.Lgo_1:
    jmp rax
.Lret0_1:
    xor eax, eax
    ret

.globl _wm_stub_2
_wm_stub_2:
    mov rax, QWORD PTR [rip + g_wmProcs + 16]
    test rax, rax
    jnz .Lgo_2
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 2
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_2
.Lgo_2:
    jmp rax
.Lret0_2:
    xor eax, eax
    ret

.globl _wm_stub_3
_wm_stub_3:
    mov rax, QWORD PTR [rip + g_wmProcs + 24]
    test rax, rax
    jnz .Lgo_3
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 3
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_3
.Lgo_3:
    jmp rax
.Lret0_3:
    xor eax, eax
    ret

.globl _wm_stub_4
_wm_stub_4:
    mov rax, QWORD PTR [rip + g_wmProcs + 32]
    test rax, rax
    jnz .Lgo_4
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 4
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_4
.Lgo_4:
    jmp rax
.Lret0_4:
    xor eax, eax
    ret

.globl _wm_stub_5
_wm_stub_5:
    mov rax, QWORD PTR [rip + g_wmProcs + 40]
    test rax, rax
    jnz .Lgo_5
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 5
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_5
.Lgo_5:
    jmp rax
.Lret0_5:
    xor eax, eax
    ret

.globl _wm_stub_6
_wm_stub_6:
    mov rax, QWORD PTR [rip + g_wmProcs + 48]
    test rax, rax
    jnz .Lgo_6
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 6
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_6
.Lgo_6:
    jmp rax
.Lret0_6:
    xor eax, eax
    ret

.globl _wm_stub_7
_wm_stub_7:
    mov rax, QWORD PTR [rip + g_wmProcs + 56]
    test rax, rax
    jnz .Lgo_7
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 7
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_7
.Lgo_7:
    jmp rax
.Lret0_7:
    xor eax, eax
    ret

.globl _wm_stub_8
_wm_stub_8:
    mov rax, QWORD PTR [rip + g_wmProcs + 64]
    test rax, rax
    jnz .Lgo_8
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 8
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_8
.Lgo_8:
    jmp rax
.Lret0_8:
    xor eax, eax
    ret

.globl _wm_stub_9
_wm_stub_9:
    mov rax, QWORD PTR [rip + g_wmProcs + 72]
    test rax, rax
    jnz .Lgo_9
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 9
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_9
.Lgo_9:
    jmp rax
.Lret0_9:
    xor eax, eax
    ret

.globl _wm_stub_10
_wm_stub_10:
    mov rax, QWORD PTR [rip + g_wmProcs + 80]
    test rax, rax
    jnz .Lgo_10
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 10
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_10
.Lgo_10:
    jmp rax
.Lret0_10:
    xor eax, eax
    ret

.globl _wm_stub_11
_wm_stub_11:
    mov rax, QWORD PTR [rip + g_wmProcs + 88]
    test rax, rax
    jnz .Lgo_11
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 11
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_11
.Lgo_11:
    jmp rax
.Lret0_11:
    xor eax, eax
    ret

.globl _wm_stub_12
_wm_stub_12:
    mov rax, QWORD PTR [rip + g_wmProcs + 96]
    test rax, rax
    jnz .Lgo_12
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 12
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_12
.Lgo_12:
    jmp rax
.Lret0_12:
    xor eax, eax
    ret

.globl _wm_stub_13
_wm_stub_13:
    mov rax, QWORD PTR [rip + g_wmProcs + 104]
    test rax, rax
    jnz .Lgo_13
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 13
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_13
.Lgo_13:
    jmp rax
.Lret0_13:
    xor eax, eax
    ret

.globl _wm_stub_14
_wm_stub_14:
    mov rax, QWORD PTR [rip + g_wmProcs + 112]
    test rax, rax
    jnz .Lgo_14
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 14
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_14
.Lgo_14:
    jmp rax
.Lret0_14:
    xor eax, eax
    ret

.globl _wm_stub_15
_wm_stub_15:
    mov rax, QWORD PTR [rip + g_wmProcs + 120]
    test rax, rax
    jnz .Lgo_15
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 15
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_15
.Lgo_15:
    jmp rax
.Lret0_15:
    xor eax, eax
    ret

.globl _wm_stub_16
_wm_stub_16:
    mov rax, QWORD PTR [rip + g_wmProcs + 128]
    test rax, rax
    jnz .Lgo_16
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 16
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_16
.Lgo_16:
    jmp rax
.Lret0_16:
    xor eax, eax
    ret

.globl _wm_stub_17
_wm_stub_17:
    mov rax, QWORD PTR [rip + g_wmProcs + 136]
    test rax, rax
    jnz .Lgo_17
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 17
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_17
.Lgo_17:
    jmp rax
.Lret0_17:
    xor eax, eax
    ret

.globl _wm_stub_18
_wm_stub_18:
    mov rax, QWORD PTR [rip + g_wmProcs + 144]
    test rax, rax
    jnz .Lgo_18
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 18
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_18
.Lgo_18:
    jmp rax
.Lret0_18:
    xor eax, eax
    ret

.globl _wm_stub_19
_wm_stub_19:
    mov rax, QWORD PTR [rip + g_wmProcs + 152]
    test rax, rax
    jnz .Lgo_19
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 19
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_19
.Lgo_19:
    jmp rax
.Lret0_19:
    xor eax, eax
    ret

.globl _wm_stub_20
_wm_stub_20:
    mov rax, QWORD PTR [rip + g_wmProcs + 160]
    test rax, rax
    jnz .Lgo_20
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 20
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_20
.Lgo_20:
    jmp rax
.Lret0_20:
    xor eax, eax
    ret

.globl _wm_stub_21
_wm_stub_21:
    mov rax, QWORD PTR [rip + g_wmProcs + 168]
    test rax, rax
    jnz .Lgo_21
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 21
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_21
.Lgo_21:
    jmp rax
.Lret0_21:
    xor eax, eax
    ret

.globl _wm_stub_22
_wm_stub_22:
    mov rax, QWORD PTR [rip + g_wmProcs + 176]
    test rax, rax
    jnz .Lgo_22
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 22
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_22
.Lgo_22:
    jmp rax
.Lret0_22:
    xor eax, eax
    ret

.globl _wm_stub_23
_wm_stub_23:
    mov rax, QWORD PTR [rip + g_wmProcs + 184]
    test rax, rax
    jnz .Lgo_23
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 23
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_23
.Lgo_23:
    jmp rax
.Lret0_23:
    xor eax, eax
    ret

.globl _wm_stub_24
_wm_stub_24:
    mov rax, QWORD PTR [rip + g_wmProcs + 192]
    test rax, rax
    jnz .Lgo_24
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 24
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_24
.Lgo_24:
    jmp rax
.Lret0_24:
    xor eax, eax
    ret

.globl _wm_stub_25
_wm_stub_25:
    mov rax, QWORD PTR [rip + g_wmProcs + 200]
    test rax, rax
    jnz .Lgo_25
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 25
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_25
.Lgo_25:
    jmp rax
.Lret0_25:
    xor eax, eax
    ret

.globl _wm_stub_26
_wm_stub_26:
    mov rax, QWORD PTR [rip + g_wmProcs + 208]
    test rax, rax
    jnz .Lgo_26
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 26
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_26
.Lgo_26:
    jmp rax
.Lret0_26:
    xor eax, eax
    ret

.globl _wm_stub_27
_wm_stub_27:
    mov rax, QWORD PTR [rip + g_wmProcs + 216]
    test rax, rax
    jnz .Lgo_27
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 27
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_27
.Lgo_27:
    jmp rax
.Lret0_27:
    xor eax, eax
    ret

.globl _wm_stub_28
_wm_stub_28:
    mov rax, QWORD PTR [rip + g_wmProcs + 224]
    test rax, rax
    jnz .Lgo_28
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 28
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_28
.Lgo_28:
    jmp rax
.Lret0_28:
    xor eax, eax
    ret

.globl _wm_stub_29
_wm_stub_29:
    mov rax, QWORD PTR [rip + g_wmProcs + 232]
    test rax, rax
    jnz .Lgo_29
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 29
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_29
.Lgo_29:
    jmp rax
.Lret0_29:
    xor eax, eax
    ret

.globl _wm_stub_30
_wm_stub_30:
    mov rax, QWORD PTR [rip + g_wmProcs + 240]
    test rax, rax
    jnz .Lgo_30
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 30
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_30
.Lgo_30:
    jmp rax
.Lret0_30:
    xor eax, eax
    ret

.globl _wm_stub_31
_wm_stub_31:
    mov rax, QWORD PTR [rip + g_wmProcs + 248]
    test rax, rax
    jnz .Lgo_31
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 31
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_31
.Lgo_31:
    jmp rax
.Lret0_31:
    xor eax, eax
    ret

.globl _wm_stub_32
_wm_stub_32:
    mov rax, QWORD PTR [rip + g_wmProcs + 256]
    test rax, rax
    jnz .Lgo_32
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 32
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_32
.Lgo_32:
    jmp rax
.Lret0_32:
    xor eax, eax
    ret

.globl _wm_stub_33
_wm_stub_33:
    mov rax, QWORD PTR [rip + g_wmProcs + 264]
    test rax, rax
    jnz .Lgo_33
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 33
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_33
.Lgo_33:
    jmp rax
.Lret0_33:
    xor eax, eax
    ret

.globl _wm_stub_34
_wm_stub_34:
    mov rax, QWORD PTR [rip + g_wmProcs + 272]
    test rax, rax
    jnz .Lgo_34
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 34
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_34
.Lgo_34:
    jmp rax
.Lret0_34:
    xor eax, eax
    ret

.globl _wm_stub_35
_wm_stub_35:
    mov rax, QWORD PTR [rip + g_wmProcs + 280]
    test rax, rax
    jnz .Lgo_35
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 35
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_35
.Lgo_35:
    jmp rax
.Lret0_35:
    xor eax, eax
    ret

.globl _wm_stub_36
_wm_stub_36:
    mov rax, QWORD PTR [rip + g_wmProcs + 288]
    test rax, rax
    jnz .Lgo_36
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 36
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_36
.Lgo_36:
    jmp rax
.Lret0_36:
    xor eax, eax
    ret

.globl _wm_stub_37
_wm_stub_37:
    mov rax, QWORD PTR [rip + g_wmProcs + 296]
    test rax, rax
    jnz .Lgo_37
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 37
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_37
.Lgo_37:
    jmp rax
.Lret0_37:
    xor eax, eax
    ret

.globl _wm_stub_38
_wm_stub_38:
    mov rax, QWORD PTR [rip + g_wmProcs + 304]
    test rax, rax
    jnz .Lgo_38
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 38
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_38
.Lgo_38:
    jmp rax
.Lret0_38:
    xor eax, eax
    ret

.globl _wm_stub_39
_wm_stub_39:
    mov rax, QWORD PTR [rip + g_wmProcs + 312]
    test rax, rax
    jnz .Lgo_39
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 39
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_39
.Lgo_39:
    jmp rax
.Lret0_39:
    xor eax, eax
    ret

.globl _wm_stub_40
_wm_stub_40:
    mov rax, QWORD PTR [rip + g_wmProcs + 320]
    test rax, rax
    jnz .Lgo_40
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 40
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_40
.Lgo_40:
    jmp rax
.Lret0_40:
    xor eax, eax
    ret

.globl _wm_stub_41
_wm_stub_41:
    mov rax, QWORD PTR [rip + g_wmProcs + 328]
    test rax, rax
    jnz .Lgo_41
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 41
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_41
.Lgo_41:
    jmp rax
.Lret0_41:
    xor eax, eax
    ret

.globl _wm_stub_42
_wm_stub_42:
    mov rax, QWORD PTR [rip + g_wmProcs + 336]
    test rax, rax
    jnz .Lgo_42
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 42
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_42
.Lgo_42:
    jmp rax
.Lret0_42:
    xor eax, eax
    ret

.globl _wm_stub_43
_wm_stub_43:
    mov rax, QWORD PTR [rip + g_wmProcs + 344]
    test rax, rax
    jnz .Lgo_43
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 43
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_43
.Lgo_43:
    jmp rax
.Lret0_43:
    xor eax, eax
    ret

.globl _wm_stub_44
_wm_stub_44:
    mov rax, QWORD PTR [rip + g_wmProcs + 352]
    test rax, rax
    jnz .Lgo_44
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 44
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_44
.Lgo_44:
    jmp rax
.Lret0_44:
    xor eax, eax
    ret

.globl _wm_stub_45
_wm_stub_45:
    mov rax, QWORD PTR [rip + g_wmProcs + 360]
    test rax, rax
    jnz .Lgo_45
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 45
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_45
.Lgo_45:
    jmp rax
.Lret0_45:
    xor eax, eax
    ret

.globl _wm_stub_46
_wm_stub_46:
    mov rax, QWORD PTR [rip + g_wmProcs + 368]
    test rax, rax
    jnz .Lgo_46
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 46
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_46
.Lgo_46:
    jmp rax
.Lret0_46:
    xor eax, eax
    ret

.globl _wm_stub_47
_wm_stub_47:
    mov rax, QWORD PTR [rip + g_wmProcs + 376]
    test rax, rax
    jnz .Lgo_47
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 47
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_47
.Lgo_47:
    jmp rax
.Lret0_47:
    xor eax, eax
    ret

.globl _wm_stub_48
_wm_stub_48:
    mov rax, QWORD PTR [rip + g_wmProcs + 384]
    test rax, rax
    jnz .Lgo_48
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 48
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_48
.Lgo_48:
    jmp rax
.Lret0_48:
    xor eax, eax
    ret

.globl _wm_stub_49
_wm_stub_49:
    mov rax, QWORD PTR [rip + g_wmProcs + 392]
    test rax, rax
    jnz .Lgo_49
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 49
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_49
.Lgo_49:
    jmp rax
.Lret0_49:
    xor eax, eax
    ret

.globl _wm_stub_50
_wm_stub_50:
    mov rax, QWORD PTR [rip + g_wmProcs + 400]
    test rax, rax
    jnz .Lgo_50
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 50
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_50
.Lgo_50:
    jmp rax
.Lret0_50:
    xor eax, eax
    ret

.globl _wm_stub_51
_wm_stub_51:
    mov rax, QWORD PTR [rip + g_wmProcs + 408]
    test rax, rax
    jnz .Lgo_51
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 51
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_51
.Lgo_51:
    jmp rax
.Lret0_51:
    xor eax, eax
    ret

.globl _wm_stub_52
_wm_stub_52:
    mov rax, QWORD PTR [rip + g_wmProcs + 416]
    test rax, rax
    jnz .Lgo_52
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 52
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_52
.Lgo_52:
    jmp rax
.Lret0_52:
    xor eax, eax
    ret

.globl _wm_stub_53
_wm_stub_53:
    mov rax, QWORD PTR [rip + g_wmProcs + 424]
    test rax, rax
    jnz .Lgo_53
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 53
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_53
.Lgo_53:
    jmp rax
.Lret0_53:
    xor eax, eax
    ret

.globl _wm_stub_54
_wm_stub_54:
    mov rax, QWORD PTR [rip + g_wmProcs + 432]
    test rax, rax
    jnz .Lgo_54
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 54
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_54
.Lgo_54:
    jmp rax
.Lret0_54:
    xor eax, eax
    ret

.globl _wm_stub_55
_wm_stub_55:
    mov rax, QWORD PTR [rip + g_wmProcs + 440]
    test rax, rax
    jnz .Lgo_55
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 55
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_55
.Lgo_55:
    jmp rax
.Lret0_55:
    xor eax, eax
    ret

.globl _wm_stub_56
_wm_stub_56:
    mov rax, QWORD PTR [rip + g_wmProcs + 448]
    test rax, rax
    jnz .Lgo_56
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 56
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_56
.Lgo_56:
    jmp rax
.Lret0_56:
    xor eax, eax
    ret

.globl _wm_stub_57
_wm_stub_57:
    mov rax, QWORD PTR [rip + g_wmProcs + 456]
    test rax, rax
    jnz .Lgo_57
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 57
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_57
.Lgo_57:
    jmp rax
.Lret0_57:
    xor eax, eax
    ret

.globl _wm_stub_58
_wm_stub_58:
    mov rax, QWORD PTR [rip + g_wmProcs + 464]
    test rax, rax
    jnz .Lgo_58
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 58
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_58
.Lgo_58:
    jmp rax
.Lret0_58:
    xor eax, eax
    ret

.globl _wm_stub_59
_wm_stub_59:
    mov rax, QWORD PTR [rip + g_wmProcs + 472]
    test rax, rax
    jnz .Lgo_59
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 59
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_59
.Lgo_59:
    jmp rax
.Lret0_59:
    xor eax, eax
    ret

.globl _wm_stub_60
_wm_stub_60:
    mov rax, QWORD PTR [rip + g_wmProcs + 480]
    test rax, rax
    jnz .Lgo_60
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 60
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_60
.Lgo_60:
    jmp rax
.Lret0_60:
    xor eax, eax
    ret

.globl _wm_stub_61
_wm_stub_61:
    mov rax, QWORD PTR [rip + g_wmProcs + 488]
    test rax, rax
    jnz .Lgo_61
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 61
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_61
.Lgo_61:
    jmp rax
.Lret0_61:
    xor eax, eax
    ret

.globl _wm_stub_62
_wm_stub_62:
    mov rax, QWORD PTR [rip + g_wmProcs + 496]
    test rax, rax
    jnz .Lgo_62
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 62
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_62
.Lgo_62:
    jmp rax
.Lret0_62:
    xor eax, eax
    ret

.globl _wm_stub_63
_wm_stub_63:
    mov rax, QWORD PTR [rip + g_wmProcs + 504]
    test rax, rax
    jnz .Lgo_63
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 63
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_63
.Lgo_63:
    jmp rax
.Lret0_63:
    xor eax, eax
    ret

.globl _wm_stub_64
_wm_stub_64:
    mov rax, QWORD PTR [rip + g_wmProcs + 512]
    test rax, rax
    jnz .Lgo_64
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 64
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_64
.Lgo_64:
    jmp rax
.Lret0_64:
    xor eax, eax
    ret

.globl _wm_stub_65
_wm_stub_65:
    mov rax, QWORD PTR [rip + g_wmProcs + 520]
    test rax, rax
    jnz .Lgo_65
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 65
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_65
.Lgo_65:
    jmp rax
.Lret0_65:
    xor eax, eax
    ret

.globl _wm_stub_66
_wm_stub_66:
    mov rax, QWORD PTR [rip + g_wmProcs + 528]
    test rax, rax
    jnz .Lgo_66
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 66
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_66
.Lgo_66:
    jmp rax
.Lret0_66:
    xor eax, eax
    ret

.globl _wm_stub_67
_wm_stub_67:
    mov rax, QWORD PTR [rip + g_wmProcs + 536]
    test rax, rax
    jnz .Lgo_67
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 67
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_67
.Lgo_67:
    jmp rax
.Lret0_67:
    xor eax, eax
    ret

.globl _wm_stub_68
_wm_stub_68:
    mov rax, QWORD PTR [rip + g_wmProcs + 544]
    test rax, rax
    jnz .Lgo_68
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 68
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_68
.Lgo_68:
    jmp rax
.Lret0_68:
    xor eax, eax
    ret

.globl _wm_stub_69
_wm_stub_69:
    mov rax, QWORD PTR [rip + g_wmProcs + 552]
    test rax, rax
    jnz .Lgo_69
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 69
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_69
.Lgo_69:
    jmp rax
.Lret0_69:
    xor eax, eax
    ret

.globl _wm_stub_70
_wm_stub_70:
    mov rax, QWORD PTR [rip + g_wmProcs + 560]
    test rax, rax
    jnz .Lgo_70
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 70
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_70
.Lgo_70:
    jmp rax
.Lret0_70:
    xor eax, eax
    ret

.globl _wm_stub_71
_wm_stub_71:
    mov rax, QWORD PTR [rip + g_wmProcs + 568]
    test rax, rax
    jnz .Lgo_71
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 71
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_71
.Lgo_71:
    jmp rax
.Lret0_71:
    xor eax, eax
    ret

.globl _wm_stub_72
_wm_stub_72:
    mov rax, QWORD PTR [rip + g_wmProcs + 576]
    test rax, rax
    jnz .Lgo_72
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 72
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_72
.Lgo_72:
    jmp rax
.Lret0_72:
    xor eax, eax
    ret

.globl _wm_stub_73
_wm_stub_73:
    mov rax, QWORD PTR [rip + g_wmProcs + 584]
    test rax, rax
    jnz .Lgo_73
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 73
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_73
.Lgo_73:
    jmp rax
.Lret0_73:
    xor eax, eax
    ret

.globl _wm_stub_74
_wm_stub_74:
    mov rax, QWORD PTR [rip + g_wmProcs + 592]
    test rax, rax
    jnz .Lgo_74
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 74
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_74
.Lgo_74:
    jmp rax
.Lret0_74:
    xor eax, eax
    ret

.globl _wm_stub_75
_wm_stub_75:
    mov rax, QWORD PTR [rip + g_wmProcs + 600]
    test rax, rax
    jnz .Lgo_75
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 75
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_75
.Lgo_75:
    jmp rax
.Lret0_75:
    xor eax, eax
    ret

.globl _wm_stub_76
_wm_stub_76:
    mov rax, QWORD PTR [rip + g_wmProcs + 608]
    test rax, rax
    jnz .Lgo_76
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 76
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_76
.Lgo_76:
    jmp rax
.Lret0_76:
    xor eax, eax
    ret

.globl _wm_stub_77
_wm_stub_77:
    mov rax, QWORD PTR [rip + g_wmProcs + 616]
    test rax, rax
    jnz .Lgo_77
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 77
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_77
.Lgo_77:
    jmp rax
.Lret0_77:
    xor eax, eax
    ret

.globl _wm_stub_78
_wm_stub_78:
    mov rax, QWORD PTR [rip + g_wmProcs + 624]
    test rax, rax
    jnz .Lgo_78
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 78
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_78
.Lgo_78:
    jmp rax
.Lret0_78:
    xor eax, eax
    ret

.globl _wm_stub_79
_wm_stub_79:
    mov rax, QWORD PTR [rip + g_wmProcs + 632]
    test rax, rax
    jnz .Lgo_79
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 79
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_79
.Lgo_79:
    jmp rax
.Lret0_79:
    xor eax, eax
    ret

.globl _wm_stub_80
_wm_stub_80:
    mov rax, QWORD PTR [rip + g_wmProcs + 640]
    test rax, rax
    jnz .Lgo_80
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 80
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_80
.Lgo_80:
    jmp rax
.Lret0_80:
    xor eax, eax
    ret

.globl _wm_stub_81
_wm_stub_81:
    mov rax, QWORD PTR [rip + g_wmProcs + 648]
    test rax, rax
    jnz .Lgo_81
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 81
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_81
.Lgo_81:
    jmp rax
.Lret0_81:
    xor eax, eax
    ret

.globl _wm_stub_82
_wm_stub_82:
    mov rax, QWORD PTR [rip + g_wmProcs + 656]
    test rax, rax
    jnz .Lgo_82
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 82
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_82
.Lgo_82:
    jmp rax
.Lret0_82:
    xor eax, eax
    ret

.globl _wm_stub_83
_wm_stub_83:
    mov rax, QWORD PTR [rip + g_wmProcs + 664]
    test rax, rax
    jnz .Lgo_83
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 83
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_83
.Lgo_83:
    jmp rax
.Lret0_83:
    xor eax, eax
    ret

.globl _wm_stub_84
_wm_stub_84:
    mov rax, QWORD PTR [rip + g_wmProcs + 672]
    test rax, rax
    jnz .Lgo_84
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 84
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_84
.Lgo_84:
    jmp rax
.Lret0_84:
    xor eax, eax
    ret

.globl _wm_stub_85
_wm_stub_85:
    mov rax, QWORD PTR [rip + g_wmProcs + 680]
    test rax, rax
    jnz .Lgo_85
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 85
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_85
.Lgo_85:
    jmp rax
.Lret0_85:
    xor eax, eax
    ret

.globl _wm_stub_86
_wm_stub_86:
    mov rax, QWORD PTR [rip + g_wmProcs + 688]
    test rax, rax
    jnz .Lgo_86
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 86
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_86
.Lgo_86:
    jmp rax
.Lret0_86:
    xor eax, eax
    ret

.globl _wm_stub_87
_wm_stub_87:
    mov rax, QWORD PTR [rip + g_wmProcs + 696]
    test rax, rax
    jnz .Lgo_87
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 87
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_87
.Lgo_87:
    jmp rax
.Lret0_87:
    xor eax, eax
    ret

.globl _wm_stub_88
_wm_stub_88:
    mov rax, QWORD PTR [rip + g_wmProcs + 704]
    test rax, rax
    jnz .Lgo_88
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 88
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_88
.Lgo_88:
    jmp rax
.Lret0_88:
    xor eax, eax
    ret

.globl _wm_stub_89
_wm_stub_89:
    mov rax, QWORD PTR [rip + g_wmProcs + 712]
    test rax, rax
    jnz .Lgo_89
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 89
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_89
.Lgo_89:
    jmp rax
.Lret0_89:
    xor eax, eax
    ret

.globl _wm_stub_90
_wm_stub_90:
    mov rax, QWORD PTR [rip + g_wmProcs + 720]
    test rax, rax
    jnz .Lgo_90
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 90
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_90
.Lgo_90:
    jmp rax
.Lret0_90:
    xor eax, eax
    ret

.globl _wm_stub_91
_wm_stub_91:
    mov rax, QWORD PTR [rip + g_wmProcs + 728]
    test rax, rax
    jnz .Lgo_91
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 91
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_91
.Lgo_91:
    jmp rax
.Lret0_91:
    xor eax, eax
    ret

.globl _wm_stub_92
_wm_stub_92:
    mov rax, QWORD PTR [rip + g_wmProcs + 736]
    test rax, rax
    jnz .Lgo_92
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 92
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_92
.Lgo_92:
    jmp rax
.Lret0_92:
    xor eax, eax
    ret

.globl _wm_stub_93
_wm_stub_93:
    mov rax, QWORD PTR [rip + g_wmProcs + 744]
    test rax, rax
    jnz .Lgo_93
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 93
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_93
.Lgo_93:
    jmp rax
.Lret0_93:
    xor eax, eax
    ret

.globl _wm_stub_94
_wm_stub_94:
    mov rax, QWORD PTR [rip + g_wmProcs + 752]
    test rax, rax
    jnz .Lgo_94
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 94
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_94
.Lgo_94:
    jmp rax
.Lret0_94:
    xor eax, eax
    ret

.globl _wm_stub_95
_wm_stub_95:
    mov rax, QWORD PTR [rip + g_wmProcs + 760]
    test rax, rax
    jnz .Lgo_95
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 95
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_95
.Lgo_95:
    jmp rax
.Lret0_95:
    xor eax, eax
    ret

.globl _wm_stub_96
_wm_stub_96:
    mov rax, QWORD PTR [rip + g_wmProcs + 768]
    test rax, rax
    jnz .Lgo_96
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 96
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_96
.Lgo_96:
    jmp rax
.Lret0_96:
    xor eax, eax
    ret

.globl _wm_stub_97
_wm_stub_97:
    mov rax, QWORD PTR [rip + g_wmProcs + 776]
    test rax, rax
    jnz .Lgo_97
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 97
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_97
.Lgo_97:
    jmp rax
.Lret0_97:
    xor eax, eax
    ret

.globl _wm_stub_98
_wm_stub_98:
    mov rax, QWORD PTR [rip + g_wmProcs + 784]
    test rax, rax
    jnz .Lgo_98
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 98
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_98
.Lgo_98:
    jmp rax
.Lret0_98:
    xor eax, eax
    ret

.globl _wm_stub_99
_wm_stub_99:
    mov rax, QWORD PTR [rip + g_wmProcs + 792]
    test rax, rax
    jnz .Lgo_99
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 99
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_99
.Lgo_99:
    jmp rax
.Lret0_99:
    xor eax, eax
    ret

.globl _wm_stub_100
_wm_stub_100:
    mov rax, QWORD PTR [rip + g_wmProcs + 800]
    test rax, rax
    jnz .Lgo_100
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 100
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_100
.Lgo_100:
    jmp rax
.Lret0_100:
    xor eax, eax
    ret

.globl _wm_stub_101
_wm_stub_101:
    mov rax, QWORD PTR [rip + g_wmProcs + 808]
    test rax, rax
    jnz .Lgo_101
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 101
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_101
.Lgo_101:
    jmp rax
.Lret0_101:
    xor eax, eax
    ret

.globl _wm_stub_102
_wm_stub_102:
    mov rax, QWORD PTR [rip + g_wmProcs + 816]
    test rax, rax
    jnz .Lgo_102
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 102
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_102
.Lgo_102:
    jmp rax
.Lret0_102:
    xor eax, eax
    ret

.globl _wm_stub_103
_wm_stub_103:
    mov rax, QWORD PTR [rip + g_wmProcs + 824]
    test rax, rax
    jnz .Lgo_103
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 103
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_103
.Lgo_103:
    jmp rax
.Lret0_103:
    xor eax, eax
    ret

.globl _wm_stub_104
_wm_stub_104:
    mov rax, QWORD PTR [rip + g_wmProcs + 832]
    test rax, rax
    jnz .Lgo_104
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 104
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_104
.Lgo_104:
    jmp rax
.Lret0_104:
    xor eax, eax
    ret

.globl _wm_stub_105
_wm_stub_105:
    mov rax, QWORD PTR [rip + g_wmProcs + 840]
    test rax, rax
    jnz .Lgo_105
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 105
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_105
.Lgo_105:
    jmp rax
.Lret0_105:
    xor eax, eax
    ret

.globl _wm_stub_106
_wm_stub_106:
    mov rax, QWORD PTR [rip + g_wmProcs + 848]
    test rax, rax
    jnz .Lgo_106
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 106
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_106
.Lgo_106:
    jmp rax
.Lret0_106:
    xor eax, eax
    ret

.globl _wm_stub_107
_wm_stub_107:
    mov rax, QWORD PTR [rip + g_wmProcs + 856]
    test rax, rax
    jnz .Lgo_107
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 107
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_107
.Lgo_107:
    jmp rax
.Lret0_107:
    xor eax, eax
    ret

.globl _wm_stub_108
_wm_stub_108:
    mov rax, QWORD PTR [rip + g_wmProcs + 864]
    test rax, rax
    jnz .Lgo_108
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 108
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_108
.Lgo_108:
    jmp rax
.Lret0_108:
    xor eax, eax
    ret

.globl _wm_stub_109
_wm_stub_109:
    mov rax, QWORD PTR [rip + g_wmProcs + 872]
    test rax, rax
    jnz .Lgo_109
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 109
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_109
.Lgo_109:
    jmp rax
.Lret0_109:
    xor eax, eax
    ret

.globl _wm_stub_110
_wm_stub_110:
    mov rax, QWORD PTR [rip + g_wmProcs + 880]
    test rax, rax
    jnz .Lgo_110
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 110
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_110
.Lgo_110:
    jmp rax
.Lret0_110:
    xor eax, eax
    ret

.globl _wm_stub_111
_wm_stub_111:
    mov rax, QWORD PTR [rip + g_wmProcs + 888]
    test rax, rax
    jnz .Lgo_111
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 111
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_111
.Lgo_111:
    jmp rax
.Lret0_111:
    xor eax, eax
    ret

.globl _wm_stub_112
_wm_stub_112:
    mov rax, QWORD PTR [rip + g_wmProcs + 896]
    test rax, rax
    jnz .Lgo_112
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 112
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_112
.Lgo_112:
    jmp rax
.Lret0_112:
    xor eax, eax
    ret

.globl _wm_stub_113
_wm_stub_113:
    mov rax, QWORD PTR [rip + g_wmProcs + 904]
    test rax, rax
    jnz .Lgo_113
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 113
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_113
.Lgo_113:
    jmp rax
.Lret0_113:
    xor eax, eax
    ret

.globl _wm_stub_114
_wm_stub_114:
    mov rax, QWORD PTR [rip + g_wmProcs + 912]
    test rax, rax
    jnz .Lgo_114
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 114
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_114
.Lgo_114:
    jmp rax
.Lret0_114:
    xor eax, eax
    ret

.globl _wm_stub_115
_wm_stub_115:
    mov rax, QWORD PTR [rip + g_wmProcs + 920]
    test rax, rax
    jnz .Lgo_115
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 115
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_115
.Lgo_115:
    jmp rax
.Lret0_115:
    xor eax, eax
    ret

.globl _wm_stub_116
_wm_stub_116:
    mov rax, QWORD PTR [rip + g_wmProcs + 928]
    test rax, rax
    jnz .Lgo_116
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 116
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_116
.Lgo_116:
    jmp rax
.Lret0_116:
    xor eax, eax
    ret

.globl _wm_stub_117
_wm_stub_117:
    mov rax, QWORD PTR [rip + g_wmProcs + 936]
    test rax, rax
    jnz .Lgo_117
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 117
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_117
.Lgo_117:
    jmp rax
.Lret0_117:
    xor eax, eax
    ret

.globl _wm_stub_118
_wm_stub_118:
    mov rax, QWORD PTR [rip + g_wmProcs + 944]
    test rax, rax
    jnz .Lgo_118
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 118
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_118
.Lgo_118:
    jmp rax
.Lret0_118:
    xor eax, eax
    ret

.globl _wm_stub_119
_wm_stub_119:
    mov rax, QWORD PTR [rip + g_wmProcs + 952]
    test rax, rax
    jnz .Lgo_119
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 119
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_119
.Lgo_119:
    jmp rax
.Lret0_119:
    xor eax, eax
    ret

.globl _wm_stub_120
_wm_stub_120:
    mov rax, QWORD PTR [rip + g_wmProcs + 960]
    test rax, rax
    jnz .Lgo_120
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 120
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_120
.Lgo_120:
    jmp rax
.Lret0_120:
    xor eax, eax
    ret

.globl _wm_stub_121
_wm_stub_121:
    mov rax, QWORD PTR [rip + g_wmProcs + 968]
    test rax, rax
    jnz .Lgo_121
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 121
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_121
.Lgo_121:
    jmp rax
.Lret0_121:
    xor eax, eax
    ret

.globl _wm_stub_122
_wm_stub_122:
    mov rax, QWORD PTR [rip + g_wmProcs + 976]
    test rax, rax
    jnz .Lgo_122
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 122
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_122
.Lgo_122:
    jmp rax
.Lret0_122:
    xor eax, eax
    ret

.globl _wm_stub_123
_wm_stub_123:
    mov rax, QWORD PTR [rip + g_wmProcs + 984]
    test rax, rax
    jnz .Lgo_123
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 123
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_123
.Lgo_123:
    jmp rax
.Lret0_123:
    xor eax, eax
    ret

.globl _wm_stub_124
_wm_stub_124:
    mov rax, QWORD PTR [rip + g_wmProcs + 992]
    test rax, rax
    jnz .Lgo_124
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 124
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_124
.Lgo_124:
    jmp rax
.Lret0_124:
    xor eax, eax
    ret

.globl _wm_stub_125
_wm_stub_125:
    mov rax, QWORD PTR [rip + g_wmProcs + 1000]
    test rax, rax
    jnz .Lgo_125
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 125
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_125
.Lgo_125:
    jmp rax
.Lret0_125:
    xor eax, eax
    ret

.globl _wm_stub_126
_wm_stub_126:
    mov rax, QWORD PTR [rip + g_wmProcs + 1008]
    test rax, rax
    jnz .Lgo_126
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 126
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_126
.Lgo_126:
    jmp rax
.Lret0_126:
    xor eax, eax
    ret

.globl _wm_stub_127
_wm_stub_127:
    mov rax, QWORD PTR [rip + g_wmProcs + 1016]
    test rax, rax
    jnz .Lgo_127
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 127
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_127
.Lgo_127:
    jmp rax
.Lret0_127:
    xor eax, eax
    ret

.globl _wm_stub_128
_wm_stub_128:
    mov rax, QWORD PTR [rip + g_wmProcs + 1024]
    test rax, rax
    jnz .Lgo_128
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 128
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_128
.Lgo_128:
    jmp rax
.Lret0_128:
    xor eax, eax
    ret

.globl _wm_stub_129
_wm_stub_129:
    mov rax, QWORD PTR [rip + g_wmProcs + 1032]
    test rax, rax
    jnz .Lgo_129
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 129
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_129
.Lgo_129:
    jmp rax
.Lret0_129:
    xor eax, eax
    ret

.globl _wm_stub_130
_wm_stub_130:
    mov rax, QWORD PTR [rip + g_wmProcs + 1040]
    test rax, rax
    jnz .Lgo_130
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 130
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_130
.Lgo_130:
    jmp rax
.Lret0_130:
    xor eax, eax
    ret

.globl _wm_stub_131
_wm_stub_131:
    mov rax, QWORD PTR [rip + g_wmProcs + 1048]
    test rax, rax
    jnz .Lgo_131
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 131
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_131
.Lgo_131:
    jmp rax
.Lret0_131:
    xor eax, eax
    ret

.globl _wm_stub_132
_wm_stub_132:
    mov rax, QWORD PTR [rip + g_wmProcs + 1056]
    test rax, rax
    jnz .Lgo_132
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 132
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_132
.Lgo_132:
    jmp rax
.Lret0_132:
    xor eax, eax
    ret

.globl _wm_stub_133
_wm_stub_133:
    mov rax, QWORD PTR [rip + g_wmProcs + 1064]
    test rax, rax
    jnz .Lgo_133
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 133
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_133
.Lgo_133:
    jmp rax
.Lret0_133:
    xor eax, eax
    ret

.globl _wm_stub_134
_wm_stub_134:
    mov rax, QWORD PTR [rip + g_wmProcs + 1072]
    test rax, rax
    jnz .Lgo_134
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 134
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_134
.Lgo_134:
    jmp rax
.Lret0_134:
    xor eax, eax
    ret

.globl _wm_stub_135
_wm_stub_135:
    mov rax, QWORD PTR [rip + g_wmProcs + 1080]
    test rax, rax
    jnz .Lgo_135
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 135
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_135
.Lgo_135:
    jmp rax
.Lret0_135:
    xor eax, eax
    ret

.globl _wm_stub_136
_wm_stub_136:
    mov rax, QWORD PTR [rip + g_wmProcs + 1088]
    test rax, rax
    jnz .Lgo_136
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 136
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_136
.Lgo_136:
    jmp rax
.Lret0_136:
    xor eax, eax
    ret

.globl _wm_stub_137
_wm_stub_137:
    mov rax, QWORD PTR [rip + g_wmProcs + 1096]
    test rax, rax
    jnz .Lgo_137
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 137
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_137
.Lgo_137:
    jmp rax
.Lret0_137:
    xor eax, eax
    ret

.globl _wm_stub_138
_wm_stub_138:
    mov rax, QWORD PTR [rip + g_wmProcs + 1104]
    test rax, rax
    jnz .Lgo_138
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 138
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_138
.Lgo_138:
    jmp rax
.Lret0_138:
    xor eax, eax
    ret

.globl _wm_stub_139
_wm_stub_139:
    mov rax, QWORD PTR [rip + g_wmProcs + 1112]
    test rax, rax
    jnz .Lgo_139
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 139
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_139
.Lgo_139:
    jmp rax
.Lret0_139:
    xor eax, eax
    ret

.globl _wm_stub_140
_wm_stub_140:
    mov rax, QWORD PTR [rip + g_wmProcs + 1120]
    test rax, rax
    jnz .Lgo_140
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 140
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_140
.Lgo_140:
    jmp rax
.Lret0_140:
    xor eax, eax
    ret

.globl _wm_stub_141
_wm_stub_141:
    mov rax, QWORD PTR [rip + g_wmProcs + 1128]
    test rax, rax
    jnz .Lgo_141
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 141
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_141
.Lgo_141:
    jmp rax
.Lret0_141:
    xor eax, eax
    ret

.globl _wm_stub_142
_wm_stub_142:
    mov rax, QWORD PTR [rip + g_wmProcs + 1136]
    test rax, rax
    jnz .Lgo_142
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 142
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_142
.Lgo_142:
    jmp rax
.Lret0_142:
    xor eax, eax
    ret

.globl _wm_stub_143
_wm_stub_143:
    mov rax, QWORD PTR [rip + g_wmProcs + 1144]
    test rax, rax
    jnz .Lgo_143
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 143
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_143
.Lgo_143:
    jmp rax
.Lret0_143:
    xor eax, eax
    ret

.globl _wm_stub_144
_wm_stub_144:
    mov rax, QWORD PTR [rip + g_wmProcs + 1152]
    test rax, rax
    jnz .Lgo_144
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 144
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_144
.Lgo_144:
    jmp rax
.Lret0_144:
    xor eax, eax
    ret

.globl _wm_stub_145
_wm_stub_145:
    mov rax, QWORD PTR [rip + g_wmProcs + 1160]
    test rax, rax
    jnz .Lgo_145
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 145
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_145
.Lgo_145:
    jmp rax
.Lret0_145:
    xor eax, eax
    ret

.globl _wm_stub_146
_wm_stub_146:
    mov rax, QWORD PTR [rip + g_wmProcs + 1168]
    test rax, rax
    jnz .Lgo_146
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 146
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_146
.Lgo_146:
    jmp rax
.Lret0_146:
    xor eax, eax
    ret

.globl _wm_stub_147
_wm_stub_147:
    mov rax, QWORD PTR [rip + g_wmProcs + 1176]
    test rax, rax
    jnz .Lgo_147
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 147
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_147
.Lgo_147:
    jmp rax
.Lret0_147:
    xor eax, eax
    ret

.globl _wm_stub_148
_wm_stub_148:
    mov rax, QWORD PTR [rip + g_wmProcs + 1184]
    test rax, rax
    jnz .Lgo_148
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 148
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_148
.Lgo_148:
    jmp rax
.Lret0_148:
    xor eax, eax
    ret

.globl _wm_stub_149
_wm_stub_149:
    mov rax, QWORD PTR [rip + g_wmProcs + 1192]
    test rax, rax
    jnz .Lgo_149
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 149
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_149
.Lgo_149:
    jmp rax
.Lret0_149:
    xor eax, eax
    ret

.globl _wm_stub_150
_wm_stub_150:
    mov rax, QWORD PTR [rip + g_wmProcs + 1200]
    test rax, rax
    jnz .Lgo_150
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 150
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_150
.Lgo_150:
    jmp rax
.Lret0_150:
    xor eax, eax
    ret

.globl _wm_stub_151
_wm_stub_151:
    mov rax, QWORD PTR [rip + g_wmProcs + 1208]
    test rax, rax
    jnz .Lgo_151
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 151
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_151
.Lgo_151:
    jmp rax
.Lret0_151:
    xor eax, eax
    ret

.globl _wm_stub_152
_wm_stub_152:
    mov rax, QWORD PTR [rip + g_wmProcs + 1216]
    test rax, rax
    jnz .Lgo_152
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 152
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_152
.Lgo_152:
    jmp rax
.Lret0_152:
    xor eax, eax
    ret

.globl _wm_stub_153
_wm_stub_153:
    mov rax, QWORD PTR [rip + g_wmProcs + 1224]
    test rax, rax
    jnz .Lgo_153
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 153
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_153
.Lgo_153:
    jmp rax
.Lret0_153:
    xor eax, eax
    ret

.globl _wm_stub_154
_wm_stub_154:
    mov rax, QWORD PTR [rip + g_wmProcs + 1232]
    test rax, rax
    jnz .Lgo_154
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 154
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_154
.Lgo_154:
    jmp rax
.Lret0_154:
    xor eax, eax
    ret

.globl _wm_stub_155
_wm_stub_155:
    mov rax, QWORD PTR [rip + g_wmProcs + 1240]
    test rax, rax
    jnz .Lgo_155
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 155
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_155
.Lgo_155:
    jmp rax
.Lret0_155:
    xor eax, eax
    ret

.globl _wm_stub_156
_wm_stub_156:
    mov rax, QWORD PTR [rip + g_wmProcs + 1248]
    test rax, rax
    jnz .Lgo_156
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 156
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_156
.Lgo_156:
    jmp rax
.Lret0_156:
    xor eax, eax
    ret

.globl _wm_stub_157
_wm_stub_157:
    mov rax, QWORD PTR [rip + g_wmProcs + 1256]
    test rax, rax
    jnz .Lgo_157
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 157
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_157
.Lgo_157:
    jmp rax
.Lret0_157:
    xor eax, eax
    ret

.globl _wm_stub_158
_wm_stub_158:
    mov rax, QWORD PTR [rip + g_wmProcs + 1264]
    test rax, rax
    jnz .Lgo_158
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 158
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_158
.Lgo_158:
    jmp rax
.Lret0_158:
    xor eax, eax
    ret

.globl _wm_stub_159
_wm_stub_159:
    mov rax, QWORD PTR [rip + g_wmProcs + 1272]
    test rax, rax
    jnz .Lgo_159
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 159
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_159
.Lgo_159:
    jmp rax
.Lret0_159:
    xor eax, eax
    ret

.globl _wm_stub_160
_wm_stub_160:
    mov rax, QWORD PTR [rip + g_wmProcs + 1280]
    test rax, rax
    jnz .Lgo_160
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 160
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_160
.Lgo_160:
    jmp rax
.Lret0_160:
    xor eax, eax
    ret

.globl _wm_stub_161
_wm_stub_161:
    mov rax, QWORD PTR [rip + g_wmProcs + 1288]
    test rax, rax
    jnz .Lgo_161
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 161
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_161
.Lgo_161:
    jmp rax
.Lret0_161:
    xor eax, eax
    ret

.globl _wm_stub_162
_wm_stub_162:
    mov rax, QWORD PTR [rip + g_wmProcs + 1296]
    test rax, rax
    jnz .Lgo_162
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 162
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_162
.Lgo_162:
    jmp rax
.Lret0_162:
    xor eax, eax
    ret

.globl _wm_stub_163
_wm_stub_163:
    mov rax, QWORD PTR [rip + g_wmProcs + 1304]
    test rax, rax
    jnz .Lgo_163
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 163
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_163
.Lgo_163:
    jmp rax
.Lret0_163:
    xor eax, eax
    ret

.globl _wm_stub_164
_wm_stub_164:
    mov rax, QWORD PTR [rip + g_wmProcs + 1312]
    test rax, rax
    jnz .Lgo_164
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 164
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_164
.Lgo_164:
    jmp rax
.Lret0_164:
    xor eax, eax
    ret

.globl _wm_stub_165
_wm_stub_165:
    mov rax, QWORD PTR [rip + g_wmProcs + 1320]
    test rax, rax
    jnz .Lgo_165
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 165
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_165
.Lgo_165:
    jmp rax
.Lret0_165:
    xor eax, eax
    ret

.globl _wm_stub_166
_wm_stub_166:
    mov rax, QWORD PTR [rip + g_wmProcs + 1328]
    test rax, rax
    jnz .Lgo_166
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 166
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_166
.Lgo_166:
    jmp rax
.Lret0_166:
    xor eax, eax
    ret

.globl _wm_stub_167
_wm_stub_167:
    mov rax, QWORD PTR [rip + g_wmProcs + 1336]
    test rax, rax
    jnz .Lgo_167
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 167
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_167
.Lgo_167:
    jmp rax
.Lret0_167:
    xor eax, eax
    ret

.globl _wm_stub_168
_wm_stub_168:
    mov rax, QWORD PTR [rip + g_wmProcs + 1344]
    test rax, rax
    jnz .Lgo_168
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 168
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_168
.Lgo_168:
    jmp rax
.Lret0_168:
    xor eax, eax
    ret

.globl _wm_stub_169
_wm_stub_169:
    mov rax, QWORD PTR [rip + g_wmProcs + 1352]
    test rax, rax
    jnz .Lgo_169
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 169
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_169
.Lgo_169:
    jmp rax
.Lret0_169:
    xor eax, eax
    ret

.globl _wm_stub_170
_wm_stub_170:
    mov rax, QWORD PTR [rip + g_wmProcs + 1360]
    test rax, rax
    jnz .Lgo_170
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 170
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_170
.Lgo_170:
    jmp rax
.Lret0_170:
    xor eax, eax
    ret

.globl _wm_stub_171
_wm_stub_171:
    mov rax, QWORD PTR [rip + g_wmProcs + 1368]
    test rax, rax
    jnz .Lgo_171
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 171
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_171
.Lgo_171:
    jmp rax
.Lret0_171:
    xor eax, eax
    ret

.globl _wm_stub_172
_wm_stub_172:
    mov rax, QWORD PTR [rip + g_wmProcs + 1376]
    test rax, rax
    jnz .Lgo_172
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 172
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_172
.Lgo_172:
    jmp rax
.Lret0_172:
    xor eax, eax
    ret

.globl _wm_stub_173
_wm_stub_173:
    mov rax, QWORD PTR [rip + g_wmProcs + 1384]
    test rax, rax
    jnz .Lgo_173
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 173
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_173
.Lgo_173:
    jmp rax
.Lret0_173:
    xor eax, eax
    ret

.globl _wm_stub_174
_wm_stub_174:
    mov rax, QWORD PTR [rip + g_wmProcs + 1392]
    test rax, rax
    jnz .Lgo_174
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 174
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_174
.Lgo_174:
    jmp rax
.Lret0_174:
    xor eax, eax
    ret

.globl _wm_stub_175
_wm_stub_175:
    mov rax, QWORD PTR [rip + g_wmProcs + 1400]
    test rax, rax
    jnz .Lgo_175
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 175
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_175
.Lgo_175:
    jmp rax
.Lret0_175:
    xor eax, eax
    ret

.globl _wm_stub_176
_wm_stub_176:
    mov rax, QWORD PTR [rip + g_wmProcs + 1408]
    test rax, rax
    jnz .Lgo_176
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 176
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_176
.Lgo_176:
    jmp rax
.Lret0_176:
    xor eax, eax
    ret

.globl _wm_stub_177
_wm_stub_177:
    mov rax, QWORD PTR [rip + g_wmProcs + 1416]
    test rax, rax
    jnz .Lgo_177
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 177
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_177
.Lgo_177:
    jmp rax
.Lret0_177:
    xor eax, eax
    ret

.globl _wm_stub_178
_wm_stub_178:
    mov rax, QWORD PTR [rip + g_wmProcs + 1424]
    test rax, rax
    jnz .Lgo_178
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 178
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_178
.Lgo_178:
    jmp rax
.Lret0_178:
    xor eax, eax
    ret

.globl _wm_stub_179
_wm_stub_179:
    mov rax, QWORD PTR [rip + g_wmProcs + 1432]
    test rax, rax
    jnz .Lgo_179
    sub rsp, 136
    mov [rsp + 32], rcx
    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9
    movdqu [rsp + 64], xmm0
    movdqu [rsp + 80], xmm1
    movdqu [rsp + 96], xmm2
    movdqu [rsp + 112], xmm3
    mov ecx, 179
    call ResolveWinmmProc
    mov rcx, [rsp + 32]
    mov rdx, [rsp + 40]
    mov r8, [rsp + 48]
    mov r9, [rsp + 56]
    movdqu xmm0, [rsp + 64]
    movdqu xmm1, [rsp + 80]
    movdqu xmm2, [rsp + 96]
    movdqu xmm3, [rsp + 112]
    add rsp, 136
    test rax, rax
    jz .Lret0_179
.Lgo_179:
    jmp rax
.Lret0_179:
    xor eax, eax
    ret
