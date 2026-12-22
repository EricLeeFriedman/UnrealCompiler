; not interpreted: the interpreter does not read the text of inline assembly.
;
; Constraints of inline assembly: registers by letter and by name, inputs in the place of outputs,
; early clobbers, memory, constants, flags, the x87 stack, clobbered registers that hold variables,
; more operands than there are caller-saved registers, labels, and a stack pointer that moves.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@table = global [4 x i32] [i32 10, i32 20, i32 30, i32 40]
@counter = global i32 5

declare void @callee(i32)

define i32 @check(i32 %code, i64 %got, i64 %want) {
  %same = icmp eq i64 %got, %want
  %r = select i1 %same, i32 0, i32 %code
  ret i32 %r
}

define internal i64 @three_outputs(i64 %a, i64 %b) {
  %r = call { i64, i32, i64 } asm "leaq ($3,$4), $0\0A\09movl $$7, $1\0A\09movq $3, $2", "=&r,=&r,=&{r8},r,r,~{cc}"(i64 %a, i64 %b)
  %x = extractvalue { i64, i32, i64 } %r, 0
  %y = extractvalue { i64, i32, i64 } %r, 1
  %z = extractvalue { i64, i32, i64 } %r, 2
  %y64 = zext i32 %y to i64
  %s = add i64 %x, %y64
  %t = mul i64 %z, 1000
  %u = add i64 %s, %t
  ret i64 %u
}

define internal i32 @tied(i32 %a, i32 %b) {
  %r = call i32 asm "addl $2, $0", "=r,0,rm"(i32 %a, i32 %b)
  %s = add i32 %r, %a
  ret i32 %s
}

define internal { i32, i32 } @swapped(i32 %a, i32 %b) {
  %r = call { i32, i32 } asm "", "={ax},={dx},1,0"(i32 %a, i32 %b)
  ret { i32, i32 } %r
}

define internal i32 @memory(ptr %p, i64 %i) {
  %q = getelementptr i32, ptr %p, i64 %i
  call void asm "addl $1, $0", "=*m,ri,*m,~{cc}"(ptr elementtype(i32) %q, i32 100, ptr elementtype(i32) %q)
  call void asm "incl $0", "=*m,*m"(ptr elementtype(i32) @counter, ptr elementtype(i32) @counter)
  call void asm "", "=*imr,0"(ptr elementtype(i32) %p, i32 77)
  %v = load i32, ptr %q
  %c = load i32, ptr @counter
  %w = load i32, ptr %p
  %s = add i32 %v, %c
  %t = add i32 %s, %w
  ret i32 %t
}

define internal i32 @flags(i32 %a, i32 %b) {
  %r = call { i8, i8, i32 } asm "cmpl $4, $3\0A\09leal 1($3), $2", "={@ccl},={@cce},=r,r,r"(i32 %a, i32 %b)
  %x = extractvalue { i8, i8, i32 } %r, 0
  %y = extractvalue { i8, i8, i32 } %r, 1
  %z = extractvalue { i8, i8, i32 } %r, 2
  %x32 = zext i8 %x to i32
  %y32 = zext i8 %y to i32
  %y2 = shl i32 %y32, 1
  %s = or i32 %x32, %y2
  %z4 = shl i32 %z, 2
  %t = or i32 %s, %z4
  ret i32 %t
}

; Nine values live across assembly that changes every callee-saved register.
define internal i64 @clobbers(i64 %n, ptr %p) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %a = phi i64 [ 1, %entry ], [ %b, %loop ]
  %b = phi i64 [ 2, %entry ], [ %c, %loop ]
  %c = phi i64 [ 3, %entry ], [ %d, %loop ]
  %d = phi i64 [ 4, %entry ], [ %e, %loop ]
  %e = phi i64 [ 5, %entry ], [ %sum, %loop ]
  %f = phi double [ 1.0, %entry ], [ %f1, %loop ]
  %ab = add i64 %a, %b
  %sum = add i64 %ab, %i
  %f1 = fadd double %f, %f
  %x = call i64 asm sideeffect "xorl %ebx, %ebx\0A\09xorl %esi, %esi\0A\09xorl %edi, %edi\0A\09xorl %ebp, %ebp\0A\09xorl %r12d, %r12d\0A\09xorl %r13d, %r13d\0A\09xorl %r14d, %r14d\0A\09xorl %r15d, %r15d\0A\09pxor %xmm6, %xmm6\0A\09pxor %xmm7, %xmm7\0A\09movl $$1, ${0:k}", "=r,~{rbx},~{rsi},~{rdi},~{rbp},~{r12},~{r13},~{r14},~{r15},~{xmm6},~{xmm7},~{memory}"()
  %i1 = add i64 %i, %x
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %done
done:
  %fi = fptoui double %f1 to i64
  store i64 %e, ptr %p
  %s = add i64 %sum, %fi
  ret i64 %s
}

define internal i64 @many(i64 %a) {
  %b = add i64 %a, 1
  %c = add i64 %a, 2
  %d = add i64 %a, 3
  %e = add i64 %a, 4
  %f = add i64 %a, 5
  %g = add i64 %a, 6
  %h = add i64 %a, 7
  %i = add i64 %a, 8
  %j = add i64 %a, 9
  %k = add i64 %a, 10
  %r = call i64 asm "movq $1, $0\0Aaddq $2, $0\0Aaddq $3, $0\0Aaddq $4, $0\0Aaddq $5, $0\0Aaddq $6, $0\0Aaddq $7, $0\0Aaddq $8, $0\0Aaddq $9, $0\0Aaddq $10, $0\0Aaddq $11, $0", "=&r,r,r,r,r,r,r,r,r,r,r,r"(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, i64 %f, i64 %g, i64 %h, i64 %i, i64 %j, i64 %k)
  ret i64 %r
}

; The largest power of two that a loop reaches, with labels of the text's own.
define internal i32 @labels(i32 %n) {
  %r = call { i32, i32 } asm "movl $$1, $0\0A1:\0A\09cmpl $1, $0\0A\09jae 2f\0A\09addl $0, $0\0A\09jmp 1b\0A2:\0A\09testl $0, $0\0A\09jne .Lend${:uid}\0A\09ud2\0A.Lend${:uid}:", "=&r,=r,1"(i32 %n)
  %x = extractvalue { i32, i32 } %r, 0
  ret i32 %x
}

define internal i32 @stack(i32 %a) {
  %slot = alloca i32
  store i32 %a, ptr %slot
  call void asm sideeffect "pushq %rax\0A\09addl $$3, $0\0A\09popq %rax", "=*m,*m,~{memory}"(ptr elementtype(i32) %slot, ptr elementtype(i32) %slot)
  %v = load i32, ptr %slot
  ret i32 %v
}

define internal double @x87(double %a, double %b) {
  %s = call double asm "fsqrt", "={st},0"(double %a)
  %d = call double asm "fdivrp %st, %st(1)", "={st},0,{st(1)},~{st(1)}"(double %b, double %s)
  %two = call { double, double } asm "fld %st(0)\0Afadd %st(0), %st(0)", "={st},={st(1)},0"(double %d)
  %x = extractvalue { double, double } %two, 0
  %y = extractvalue { double, double } %two, 1
  %r = fadd double %x, %y
  ret double %r
}

define internal float @vectors(float %f, <4 x float> %v) {
  %a = insertelement <4 x float> zeroinitializer, float %f, i32 0
  %r = call <4 x float> asm "shufps $$0, $0, $0\0A\09addps $2, $0", "=x,0,x"(<4 x float> %a, <4 x float> %v)
  %x = extractelement <4 x float> %r, i32 2
  ret float %x
}

define internal i32 @intel(ptr %p, i32 %k) {
  %r = call i32 asm sideeffect inteldialect "mov ecx, dword ptr $2\0A\09mov rdx, 8\0A\09mov eax, dword ptr $1[rdx]\0A\09cmp ecx, $$3\0A\09je .L__MSASMLABEL_.${:uid}__done\0A\09add eax, 0ffh\0A.L__MSASMLABEL_.${:uid}__done:\0A\09lock inc dword ptr $1", "={eax},=*m,*m,~{ecx},~{rdx},~{memory}"(ptr elementtype([4 x i32]) @table, ptr elementtype(i32) %p)
  ret i32 %r
}

define internal i32 @bytes(i32 %a) {
  %r = call i32 asm "movb ${1:h}, ${0:b}\0A\09movzbl ${0:b}, ${0:k}", "=&q,Q"(i32 %a)
  ret i32 %r
}

define internal i32 @exchange(ptr %p, i32 %old, i32 %new) {
  %r = call { i32, i8 } asm sideeffect "lock cmpxchgl $3, $1; sete $2", "={ax},=*m,=q,r,0,*m,~{memory},~{cc}"(ptr elementtype(i32) %p, i32 %new, i32 %old, ptr elementtype(i32) %p)
  %x = extractvalue { i32, i8 } %r, 0
  %y = extractvalue { i32, i8 } %r, 1
  %z = zext i8 %y to i32
  %s = shl i32 %x, 1
  %t = or i32 %s, %z
  ret i32 %t
}

define internal i64 @string(ptr %to, ptr %from, i64 %n) {
  %r = call { ptr, ptr, i64 } asm sideeffect "rep movsb", "={di},={si},={cx},0,1,2,~{memory}"(ptr %to, ptr %from, i64 %n)
  %e = extractvalue { ptr, ptr, i64 } %r, 0
  %a = ptrtoint ptr %e to i64
  %b = ptrtoint ptr %to to i64
  %d = sub i64 %a, %b
  ret i64 %d
}

define internal i32 @double_it(i32 %x) {
  %y = shl i32 %x, 1
  ret i32 %y
}

define internal i32 @calls(i32 %x) {
  %r = call i32 asm sideeffect "call ${1:P}", "={ax},i,{cx},~{rdx},~{r8},~{r9},~{r10},~{r11},~{memory},~{cc}"(ptr @double_it, i32 %x)
  ret i32 %r
}

; No prologue: the third argument and the return address are where the caller left them.
define internal i32 @bare(i32 %a, i32 %b, i32 %c) naked {
  call void asm sideeffect "pushq %rbx\0A\09movl %r8d, %ebx\0A\09leal (%ebx,%ecx,2), %eax\0A\09subl %edx, %eax\0A\09popq %rbx\0A\09ret", "~{rbx},~{rax}"()
  unreachable
}

define i32 @main() {
  %v0 = call i64 @three_outputs(i64 5, i64 6)
  %c0 = call i32 @check(i32 1, i64 %v0, i64 5018)
  %f0 = icmp ne i32 %c0, 0
  br i1 %f0, label %bad0, label %l1
bad0:
  ret i32 1
l1:
  %v1 = call i32 @tied(i32 30, i32 4)
  %f1 = icmp ne i32 %v1, 64
  br i1 %f1, label %bad1, label %l2
bad1:
  ret i32 2
l2:
  %v2 = call { i32, i32 } @swapped(i32 3, i32 9)
  %v2a = extractvalue { i32, i32 } %v2, 0
  %v2b = extractvalue { i32, i32 } %v2, 1
  %v2c = mul i32 %v2a, 10
  %v2d = add i32 %v2c, %v2b
  %f2 = icmp ne i32 %v2d, 93
  br i1 %f2, label %bad2, label %l3
bad2:
  ret i32 3
l3:
  %arr = alloca [3 x i32]
  %arr2 = getelementptr i32, ptr %arr, i64 2
  store i32 1000, ptr %arr2
  %v3 = call i32 @memory(ptr %arr, i64 2)
  %f3 = icmp ne i32 %v3, 1183
  br i1 %f3, label %bad3, label %l4
bad3:
  ret i32 4
l4:
  %v4 = call i32 @flags(i32 5, i32 6)
  %v4b = call i32 @flags(i32 6, i32 6)
  %v4c = mul i32 %v4, 100
  %v4d = add i32 %v4c, %v4b
  %f4 = icmp ne i32 %v4d, 2530
  br i1 %f4, label %bad4, label %l5
bad4:
  ret i32 5
l5:
  %slot = alloca i64
  %v5 = call i64 @clobbers(i64 6, ptr %slot)
  %v5e = load i64, ptr %slot
  %v5s = mul i64 %v5e, 1000
  %v5t = add i64 %v5s, %v5
  %f5 = icmp ne i64 %v5t, 12078
  br i1 %f5, label %bad5, label %l6
bad5:
  ret i32 6
l6:
  %v6 = call i64 @many(i64 100)
  %f6 = icmp ne i64 %v6, 1155
  br i1 %f6, label %bad6, label %l7
bad6:
  ret i32 7
l7:
  %v7 = call i32 @labels(i32 100)
  %f7 = icmp ne i32 %v7, 128
  br i1 %f7, label %bad7, label %l8
bad7:
  ret i32 8
l8:
  %v8 = call i32 @stack(i32 39)
  %f8 = icmp ne i32 %v8, 42
  br i1 %f8, label %bad8, label %l9
bad8:
  ret i32 9
l9:
  %v9 = call double @x87(double 16.0, double 2.0)
  %f9 = fcmp une double %v9, 6.0
  br i1 %f9, label %bad9, label %l10
bad9:
  ret i32 10
l10:
  %v10 = call float @vectors(float 1.5, <4 x float> <float 1.0, float 2.0, float 3.0, float 4.0>)
  %f10 = fcmp une float %v10, 4.5
  br i1 %f10, label %bad10, label %l11
bad10:
  ret i32 11
l11:
  %three = alloca i32
  store i32 3, ptr %three
  %v11 = call i32 @intel(ptr %three, i32 0)
  store i32 4, ptr %three
  %v11b = call i32 @intel(ptr %three, i32 0)
  %first = load i32, ptr @table
  %v11c = add i32 %v11, %v11b
  %v11d = add i32 %v11c, %first
  %f11 = icmp ne i32 %v11d, 327
  br i1 %f11, label %bad11, label %l12
bad11:
  ret i32 12
l12:
  %v12 = call i32 @bytes(i32 305419896)
  %f12 = icmp ne i32 %v12, 86
  br i1 %f12, label %bad12, label %l13
bad12:
  ret i32 13
l13:
  store i32 8, ptr %three
  %v13 = call i32 @exchange(ptr %three, i32 8, i32 9)
  %v13b = call i32 @exchange(ptr %three, i32 8, i32 10)
  %v13c = load i32, ptr %three
  %v13d = mul i32 %v13, 100
  %v13e = add i32 %v13d, %v13b
  %v13f = mul i32 %v13e, 10
  %v13g = add i32 %v13f, %v13c
  %f13 = icmp ne i32 %v13g, 17189
  br i1 %f13, label %bad13, label %l14
bad13:
  ret i32 14
l14:
  %v14 = call i64 @string(ptr %arr, ptr @table, i64 9)
  %v14b = getelementptr i32, ptr %arr, i64 1
  %v14c = load i32, ptr %v14b
  %v14d = zext i32 %v14c to i64
  %v14e = add i64 %v14, %v14d
  %f14 = icmp ne i64 %v14e, 29
  br i1 %f14, label %bad14, label %l15
bad14:
  ret i32 15
l15:
  %v15 = call i32 @calls(i32 21)
  %f15 = icmp ne i32 %v15, 42
  br i1 %f15, label %bad15, label %l16
bad15:
  ret i32 16
l16:
  %v16 = call i32 @bare(i32 100, i32 1, i32 7)
  %f16 = icmp ne i32 %v16, 206
  br i1 %f16, label %bad16, label %good
bad16:
  ret i32 17
good:
  ret i32 0
}
