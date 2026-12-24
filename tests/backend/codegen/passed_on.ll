; An argument that is only passed on stays in the register it came in, though another way through the function writes zeroes with a
; vector. A jump to a jump goes to where that one does (the next two). What a call returns is counted up in rax, though a phi
; is in rax at the end of that block (the last).
; optimized bytes 1: 3b53107d0d
; optimized bytes 1: 488903eb22
; optimized bytes 1: 48894308eb13
; optimized bytes 1: e800000000ffc0
target triple = "x86_64-pc-windows-msvc"
@pool = global [64 x { ptr, ptr, i32, i32 }] zeroinitializer, align 16
; Puts a number into a tree: a node is made from the pool that %free is in when there is none.
define ptr @insert(ptr %node, i32 %number, ptr %free) noinline {
entry:
  %there = icmp ne ptr %node, null
  br i1 %there, label %look, label %make
look:
  %at = getelementptr inbounds i8, ptr %node, i64 16
  %own = load i32, ptr %at
  %less = icmp slt i32 %number, %own
  br i1 %less, label %left, label %right
left:
  %l = load ptr, ptr %node
  %newl = call ptr @insert(ptr %l, i32 %number, ptr %free)
  store ptr %newl, ptr %node
  br label %both
right:
  %rat = getelementptr inbounds i8, ptr %node, i64 8
  %r = load ptr, ptr %rat
  %newr = call ptr @insert(ptr %r, i32 %number, ptr %free)
  store ptr %newr, ptr %rat
  br label %both
both:
  br label %done
make:
  %new = load ptr, ptr %free
  %zeroes = freeze <2 x i64> zeroinitializer
  store <2 x i64> %zeroes, ptr %new, align 8
  %nat = getelementptr inbounds i8, ptr %new, i64 16
  store i32 %number, ptr %nat
  %next = getelementptr inbounds i8, ptr %new, i64 24
  store ptr %next, ptr %free
  br label %done
done:
  %result = phi ptr [ %node, %both ], [ %new, %make ]
  ret ptr %result
}
; The numbers in order, each a digit.
define i32 @walk(ptr %node, i32 %before) noinline {
entry:
  %there = icmp ne ptr %node, null
  br i1 %there, label %look, label %done
look:
  %l = load ptr, ptr %node
  %left = call i32 @walk(ptr %l, i32 %before)
  %at = getelementptr inbounds i8, ptr %node, i64 16
  %own = load i32, ptr %at
  %ten = mul i32 %left, 10
  %with = add i32 %ten, %own
  %rat = getelementptr inbounds i8, ptr %node, i64 8
  %r = load ptr, ptr %rat
  %right = call i32 @walk(ptr %r, i32 %with)
  br label %done
done:
  %result = phi i32 [ %before, %entry ], [ %right, %look ]
  ret i32 %result
}
define i32 @seven(ptr %p) noinline {
  store i32 5, ptr %p
  ret i32 7
}
define i32 @one_more(ptr %p) noinline {
entry:
  %there = icmp ne ptr %p, null
  br i1 %there, label %look, label %done
look:
  %x = call i32 @seven(ptr %p)
  %more = add i32 %x, 1
  br label %done
done:
  %result = phi i32 [ 0, %entry ], [ %more, %look ]
  ret i32 %result
}
define i32 @main() {
  %free = alloca ptr
  store ptr @pool, ptr %free
  %a = call ptr @insert(ptr null, i32 4, ptr %free)
  %b = call ptr @insert(ptr %a, i32 2, ptr %free)
  %c = call ptr @insert(ptr %b, i32 7, ptr %free)
  %d = call ptr @insert(ptr %c, i32 3, ptr %free)
  %e = call ptr @insert(ptr %d, i32 5, ptr %free)
  %all = call i32 @walk(ptr %e, i32 0)
  %p = alloca i32
  %y = call i32 @one_more(ptr %p)
  %x = load i32, ptr %p
  %some = add i32 %x, %y
  %sum = add i32 %all, %some
  %wrong = sub i32 %sum, 23470
  ret i32 %wrong
}
