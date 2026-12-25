; Two blocks that do the same and go on to the same are one, whichever way chose between them: a buffer that is made larger, where the
; program also says something about what it was before. Not when one of them does something else, nor when a debugger may stop in one.
; count 3: call i32 @grow
; count 2: call void @llvm.debugtrap
; gone: br i1 %v\d+, label (%b\d+), label \1$
target triple = "x86_64-pc-windows-msvc"

@places = global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16
@told = global i32 0, align 4

define internal i32 @grow(ptr %p, i32 %by) noinline {
  %old = load i32, ptr %p, align 4
  %new = add i32 %old, %by
  store i32 %new, ptr %p, align 4
  ret i32 %new
}

define i32 @same(ptr %p, i32 %n, i1 %early) noinline {
b0:
  %flag = alloca i32, align 4
  br label %head
head:  ; (a loop that asks first: what leaves two blocks alike mostly comes with more)
  %i = phi i32 [ 0, %b0 ], [ %i1, %round ]
  %more = icmp slt i32 %i, %n
  br i1 %more, label %round, label %out
round:
  %t = load volatile i32, ptr @told, align 4
  %i1 = add i32 %i, 1
  br label %head
out:
  br i1 %early, label %yes, label %no
yes:
  store i32 1, ptr %flag, align 4
  br label %ask
no:
  store i32 0, ptr %flag, align 4
  br label %ask
ask:
  %f = load i32, ptr %flag, align 4
  %is = icmp eq i32 %f, 0
  br i1 %is, label %one, label %two
one:
  %p1 = getelementptr i8, ptr %p, i64 4
  %r1 = call i32 @grow(ptr %p1, i32 %n)
  %s1 = add i32 %r1, 7
  br label %end
two:
  %p2 = getelementptr i8, ptr %p, i64 4
  %r2 = call i32 @grow(ptr %p2, i32 %n)
  %s2 = add i32 %r2, 7
  br label %end
end:
  %r = phi i32 [ %s1, %one ], [ %s2, %two ]
  ret i32 %r
}

define i32 @other(ptr %p, i32 %n, i1 %early) noinline {
b0:
  %flag = alloca i32, align 4
  br label %head
head:  ; (a loop that asks first: what leaves two blocks alike mostly comes with more)
  %i = phi i32 [ 0, %b0 ], [ %i1, %round ]
  %more = icmp slt i32 %i, %n
  br i1 %more, label %round, label %out
round:
  %t = load volatile i32, ptr @told, align 4
  %i1 = add i32 %i, 1
  br label %head
out:
  br i1 %early, label %yes, label %no
yes:
  store i32 1, ptr %flag, align 4
  br label %ask
no:
  store i32 0, ptr %flag, align 4
  br label %ask
ask:
  %f = load i32, ptr %flag, align 4
  %is = icmp eq i32 %f, 0
  br i1 %is, label %one, label %two
one:
  %r1 = call i32 @grow(ptr %p, i32 %n)
  %s1 = add i32 %r1, 7
  br label %end
two:
  %r2 = call i32 @grow(ptr %p, i32 %n)
  %s2 = sub i32 %r2, 7
  br label %end
end:
  %r = phi i32 [ %s1, %one ], [ %s2, %two ]
  ret i32 %r
}

define i32 @stops(i32 %n, i1 %early, i1 %deep) noinline {
b0:
  %flag = alloca i32, align 4
  br label %head
head:  ; (a loop that asks first: what leaves two blocks alike mostly comes with more)
  %i = phi i32 [ 0, %b0 ], [ %i1, %round ]
  %more = icmp slt i32 %i, %n
  br i1 %more, label %round, label %out
round:
  %t = load volatile i32, ptr @told, align 4
  %i1 = add i32 %i, 1
  br label %head
out:
  br i1 %early, label %yes, label %no
yes:
  store i32 1, ptr %flag, align 4
  br label %ask
no:
  store i32 0, ptr %flag, align 4
  br label %ask
ask:
  %f = load i32, ptr %flag, align 4
  %is = icmp eq i32 %f, 0
  br i1 %is, label %one, label %two
one:
  br i1 %deep, label %stop1, label %end
stop1:
  store i32 %n, ptr @told, align 4
  call void @llvm.debugtrap()
  br label %end
two:
  br i1 %deep, label %stop2, label %end
stop2:
  store i32 %n, ptr @told, align 4
  call void @llvm.debugtrap()
  br label %end
end:
  ret i32 %n
}
declare void @llvm.debugtrap()

define i32 @main() {
  %a = call i32 @same(ptr @places, i32 5, i1 true)   ; 2 + 5 + 7 = 14
  %b = call i32 @same(ptr @places, i32 1, i1 false)  ; 8 + 7 = 15
  %c = call i32 @other(ptr @places, i32 2, i1 true)  ; 3 - 7 = -4
  %d = call i32 @other(ptr @places, i32 2, i1 false) ; 5 + 7 = 12
  %e = call i32 @stops(i32 3, i1 true, i1 false)
  %s0 = add i32 %a, %b
  %s1 = add i32 %s0, %c
  %s2 = add i32 %s1, %d
  %s3 = add i32 %s2, %e
  %ok = icmp ne i32 %s3, 40
  %r = zext i1 %ok to i32
  ret i32 %r
}
