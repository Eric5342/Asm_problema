section .note.GNU-stack

default rel

extern malloc
extern calloc
extern realloc
extern free

section .text

global check_langford
global generate_langford_sequences


check_langford:
	push rbp
	mov rbp, rsp
	push rbx
	push r12
	push r13
	push r14

	mov rbx, rdi
	mov r12d, esi

	mov r13d, esi
	; 1 = impartire la 2 prin shift (n = len / 2)
	sar r13d, 1

	xor ecx, ecx
.cl_range:
	cmp ecx, r12d
	jge .cl_range_done
	; 4 = sizeof(int) pentru seq[i]
	mov eax, [rbx + rcx*4]
	; 1 = valoarea minima valida
	cmp eax, 1
	jl .cl_false
	cmp eax, r13d
	jg .cl_false
	inc ecx
	jmp .cl_range
.cl_range_done:

	; 1 = incepem de la k = 1
	mov r14d, 1
.cl_kloop:
	cmp r14d, r13d
	jg .cl_true

	; -1 = prima aparitie inca negasita
	mov edx, -1
	xor r8d, r8d
	xor ecx, ecx
.cl_scan:
	cmp ecx, r12d
	jge .cl_scan_done
	; 4 = sizeof(int)
	mov eax, [rbx + rcx*4]
	cmp eax, r14d
	jne .cl_scan_next
	inc r8d
	; 1 = prima aparitie a lui k
	cmp r8d, 1
	jne .cl_second
	mov edx, ecx
	jmp .cl_scan_next
.cl_second:
	; 2 = a doua aparitie a lui k
	cmp r8d, 2
	jne .cl_scan_next
	mov eax, ecx
	sub eax, edx
	mov r9d, r14d
	; (k+1) = distanta ceruta intre cele doua aparitii
	inc r9d
	cmp eax, r9d
	jne .cl_false
.cl_scan_next:
	inc ecx
	jmp .cl_scan
.cl_scan_done:
	; 2 = fiecare valoare trebuie sa apara exact de doua ori
	cmp r8d, 2
	jne .cl_false
	inc r14d
	jmp .cl_kloop

.cl_true:
	; 1 = este secventa langford
	mov eax, 1
	jmp .cl_ret
.cl_false:
	xor eax, eax
.cl_ret:
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret

generate_langford_sequences:
	push rbp
	mov rbp, rsp
	push rbx
	push r12
	push r13
	push r14
	push r15
	; 56 = spatiu local pentru ctx (40 bytes) + aliniere la 16
	sub rsp, 56
	mov r15, rsp

	mov r13d, edi
	mov r14, rsi

	lea eax, [r13 + r13]
	; 32 = offsetul campului n
	mov [rsection .note.GNU-stack

extern printf
extern puts

section .data
    str_heavy db "The number is heavy", 0
    str_not db "The number is not heavy", 0
    fmt_int db "%d", 10, 0

section .text

global ave
global switch_cases
global heavy
global flat_matrix

ave:
    push rbp
    mov rbp, rsp
    mov rcx, rdi
    mov r8, rsi
    movsxd r9, edx
.ave_loop:
    movzx eax, byte [rcx]
    test al, al
    jz .ave_end
    movsx eax, al
    sub eax, 65
    add eax, r9d
    mov r10d, 31
    cdq
    idiv r10d
    add edx, 65
    mov byte [r8], dl
    inc rcx
    inc r8
    jmp .ave_loop
.ave_end:
    mov byte [r8], 0
    leave
    ret

switch_cases:
    push rbp
    mov rbp, rsp
    mov rcx, rdi
    mov r8, rsi
.sw_loop:
    movzx eax, byte [rcx]
    test al, al
    jz .sw_end
    cmp al, 65
    jl .sw_store
    cmp al, 90
    jle .sw_upper
    cmp al, 97
    jl .sw_store
    cmp al, 122
    jle .sw_lower
    jmp .sw_store
.sw_upper:
    add al, 32
    jmp .sw_store
.sw_lower:
    sub al, 32
.sw_store:
    mov byte [r8], al
    inc rcx
    inc r8
    jmp .sw_loop
.sw_end:
    mov byte [r8], 0
    leave
    ret

heavy:
    push rbp
    mov rbp, rsp
    test edi, 0x80000000
    jz .not_heavy
    mov eax, edi
    shr eax, 16
    and eax, 0xFF
    mov ebx, edi
    shr ebx, 24
    and ebx, 0xFF
    shl eax, 8
    or eax, ebx
    cmp eax, 255
    jle .not_heavy
.is_heavy:
    lea rdi, [rel str_heavy]
    call puts wrt ..plt
    jmp .heavy_end
.not_heavy:
    lea rdi, [rel str_not]
    call puts wrt ..plt
.heavy_end:
    leave
    ret

flat_matrix:
    push rbp
    mov rbp, rsp
    push r12
    push r13
    push r14
    push r15
    push rbx
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    xor r14d, r14d
.col_loop:
    cmp r14d, r13d
    jge .col_done
    movsxd rax, r14d
    mov r15d, dword [r12 + rax*4]
    mov ebx, 1
.row_loop:
    cmp ebx, r13d
    jge .row_done
    mov eax, ebx
    imul eax, r13d
    add eax, r14d
    movsxd rax, eax
    mov edx, dword [r12 + rax*4]
    cmp edx, r15d
    jle .skip_max
    mov r15d, edx
.skip_max:
    inc ebx
    jmp .row_loop
.row_done:
    lea rdi, [rel fmt_int]
    mov esi, r15d
    xor eax, eax
    call printf wrt ..plt
    inc r14d
    jmp .col_loop
.col_done:
    add rsp, 8
    pop rbx
    pop r15
    pop r14
    pop r13
    pop r12
    leave
    ret15 + 32], r13d
	; 36 = offsetul campului len
	mov [r15 + 36], eax

	; work = calloc(len, sizeof(int))
	movsxd rdi, eax
	; 4 = sizeof(int)
	mov esi, 4
	call calloc wrt ..plt
	; 0 = offsetul campului work
	mov [r15 + 0], rax

	; used = calloc(n + 1, sizeof(int))
	; 1 = avem nevoie de indicii 0..n
	lea edi, [r13 + 1]
	movsxd rdi, edi
	; 4 = sizeof(int)
	mov esi, 4
	call calloc wrt ..plt
	; 8 = offsetul campului used
	mov [r15 + 8], rax

	; results = malloc(cap * sizeof(int*))
	; 128 = capacitate initiala 16 * 8 bytes per pointer
	mov edi, 128
	call malloc wrt ..plt
	; 16 = offsetul campului results
	mov [r15 + 16], rax

	; 24 = offset count; 0 = nicio solutie inca
	mov dword [r15 + 24], 0
	; 28 = offset cap; 16 = capacitatea initiala
	mov dword [r15 + 28], 16

	xor edi, edi
	call gl_solve

	; *seq_num = count
	; 24 = offsetul campului count
	mov eax, [r15 + 24]
	mov [r14], eax

	; 0 = offsetul campului work
	mov rdi, [r15 + 0]
	call free wrt ..plt
	; 8 = offsetul campului used
	mov rdi, [r15 + 8]
	call free wrt ..plt

	; 24 = offsetul campului count
	mov eax, [r15 + 24]
	test eax, eax
	jnz .gen_have

	; nicio solutie: eliberam results si intoarcem NULL
	; 16 = offsetul campului results
	mov rdi, [r15 + 16]
	call free wrt ..plt
	xor eax, eax
	jmp .gen_done
.gen_have:
	; 16 = offsetul campului results
	mov rax, [r15 + 16]
.gen_done:
	; 56 = eliberam spatiul local
	add rsp, 56
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	leave
	ret

gl_solve:
	push rbp
	mov rbp, rsp
	push rbx
	push r12

	mov ebx, edi

	; 36 = offsetul campului len
	mov ecx, [r15 + 36]
.gs_adv:
	cmp ebx, ecx
	jge .gs_complete
	; 0 = offsetul campului work
	mov rax, [r15 + 0]
	; 4 = sizeof(int) pentru work[pos]
	mov edx, [rax + rbx*4]
	test edx, edx
	jz .gs_branch
	inc ebx
	jmp .gs_adv

.gs_branch:
	; 1 = pornim cu valoarea v = 1
	mov r12d, 1
.gs_vloop:
	; 32 = offsetul campului n
	mov edx, [r15 + 32]
	cmp r12d, edx
	jg .gs_done

	; 8 = offsetul campului used
	mov rsi, [r15 + 8]
	; 4 = sizeof(int) pentru used[v]
	mov edx, [rsi + r12*4]
	test edx, edx
	jnz .gs_vnext

	; j = pos + v + 1 (sunt v elemente intre aparitii)
	; 1 = decalajul minim
	lea edi, [rbx + r12 + 1]
	; 36 = offsetul campului len
	mov ecx, [r15 + 36]
	cmp edi, ecx
	jge .gs_vnext
	; 0 = offsetul campului work
	mov rax, [r15 + 0]
	; 4 = sizeof(int) pentru work[j]
	mov edx, [rax + rdi*4]
	test edx, edx
	jnz .gs_vnext

	; 4 = sizeof(int); plasam work[pos] = v
	mov [rax + rbx*4], r12d
	; 4 = sizeof(int); plasam work[j] = v
	mov [rax + rdi*4], r12d
	; 8 = offsetul campului used
	mov rsi, [r15 + 8]
	; 4 = sizeof(int); 1 = marcaj "folosit"
	mov dword [rsi + r12*4], 1

	; gl_solve(pos + 1)
	; 1 = pozitia urmatoare
	lea edi, [rbx + 1]
	call gl_solve

	; backtracking
	; 0 = offsetul campului work
	mov rax, [r15 + 0]
	; 4 = sizeof(int); 0 = gol
	mov dword [rax + rbx*4], 0
	; 1 = recalculam j = pos + v + 1
	lea edi, [rbx + r12 + 1]
	; 4 = sizeof(int); 0 = gol
	mov dword [rax + rdi*4], 0
	; 8 = offsetul campului used
	mov rsi, [r15 + 8]
	; 4 = sizeof(int); 0 = nefolosit
	mov dword [rsi + r12*4], 0

.gs_vnext:
	inc r12d
	jmp .gs_vloop

.gs_done:
	pop r12
	pop rbx
	leave
	ret

.gs_complete:
	call gl_record
	pop r12
	pop rbx
	leave
	ret

gl_record:
	push rbp
	mov rbp, rsp
	push rbx
	; 8 = aliniere stiva la 16
	sub rsp, 8

	; 24 = offsetul campului count
	mov eax, [r15 + 24]
	; 28 = offsetul campului cap
	mov ecx, [r15 + 28]
	cmp eax, ecx
	jl .rec_no_grow

	add ecx, ecx
	; 28 = offsetul campului cap
	mov [r15 + 28], ecx
	; 16 = offsetul campului results
	mov rdi, [r15 + 16]
	movsxd rsi, ecx
	; 3 = inmultire cu 8 (sizeof pointer) prin shift
	shl rsi, 3
	call realloc wrt ..plt
	; 16 = offsetul campului results
	mov [r15 + 16], rax
.rec_no_grow:
	; 36 = offsetul campului len
	mov eax, [r15 + 36]
	movsxd rdi, eax
	; 2 = inmultire cu 4 (sizeof int) prin shift
	shl rdi, 2
	call malloc wrt ..plt
	mov rbx, rax

	; 0 = offsetul campului work
	mov rsi, [r15 + 0]
	; 36 = offsetul campului len
	mov ecx, [r15 + 36]
	xor edx, edx
.rec_copy:
	cmp edx, ecx
	jge .rec_copy_done
	; 4 = sizeof(int)
	mov r8d, [rsi + rdx*4]
	; 4 = sizeof(int)
	mov [rbx + rdx*4], r8d
	inc edx
	jmp .rec_copy
.rec_copy_done:
	; 16 = offsetul campului results
	mov rax, [r15 + 16]
	; 24 = offsetul campului count
	mov ecx, [r15 + 24]
	; 8 = sizeof pointer pentru results[count]
	mov [rax + rcx*8], rbx
	inc ecx
	; 24 = offsetul campului count
	mov [r15 + 24], ecx

	; 8 = eliberam alinierea
	add rsp, 8
	pop rbx
	leave
	ret
