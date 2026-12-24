; What was loaded before a loop is known in it and after it, when nothing in the loop may write there.
; (The loads here would not be moved: not every round comes to them, and they are of addresses that are known to be good.)
; count 1: load ptr, ptr @chain
target triple = "x86_64-pc-windows-msvc"

@counter = global i32 0
@chain = global ptr null
@table = global [4 x i32] [i32 3, i32 5, i32 7, i32 9]

define i32 @kept(i32 %key) noinline {
entry:
  %first = load ptr, ptr @chain
  %is = icmp eq ptr %first, null
  br i1 %is, label %out, label %head
head:
  %at = phi i32 [ 0, %entry ], [ %next, %more ]
  %rows = load ptr, ptr @chain
  %place = getelementptr i32, ptr %rows, i32 %at
  %x = load i32, ptr %place
  store i32 %x, ptr @counter
  %same = icmp eq i32 %x, %key
  br i1 %same, label %found, label %more
more:
  %next = add i32 %at, 1
  %done = icmp eq i32 %next, 4
  br i1 %done, label %out, label %head
found:
  %again = load ptr, ptr @chain
  %there = getelementptr i32, ptr %again, i32 %at
  %y = load i32, ptr %there
  store i32 %at, ptr %there                         ; (On the way out: no round comes after it.)
  ret i32 %y
out:
  ret i32 -1
}

; Written in the loop, by the round before.
define i32 @written(ptr %p, i32 %n) noinline {
entry:
  %start = load i32, ptr %p
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %next, %head ]
  %sum = phi i32 [ %start, %entry ], [ %more, %head ]
  %x = load i32, ptr %p
  %more = add i32 %sum, %x
  store i32 %more, ptr %p
  %next = add i32 %i, 1
  %done = icmp eq i32 %next, %n
  br i1 %done, label %out, label %head
out:
  ret i32 %more
}

; An element that one of the rounds writes is the one that was loaded.
define i32 @element(ptr %p, i32 %n) noinline {
entry:
  %place = getelementptr i32, ptr %p, i32 2
  %start = load i32, ptr %place
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %next, %head ]
  %sum = phi i32 [ %start, %entry ], [ %more, %head ]
  %x = load i32, ptr %place
  %more = add i32 %sum, %x
  %at = getelementptr i32, ptr %p, i32 %i
  store i32 %i, ptr %at
  %next = add i32 %i, 1
  %done = icmp eq i32 %next, %n
  br i1 %done, label %out, label %head
out:
  ret i32 %more
}

define void @bump() noinline {
  %x = load i32, ptr @counter
  %y = add i32 %x, 1
  store i32 %y, ptr @counter
  ret void
}

; A function called in the loop writes it.
define i32 @called(i32 %n) noinline {
entry:
  store i32 5, ptr @counter
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %next, %head ]
  %sum = phi i32 [ 0, %entry ], [ %more, %head ]
  %x = load i32, ptr @counter
  %more = add i32 %sum, %x
  call void @bump()
  %next = add i32 %i, 1
  %done = icmp eq i32 %next, %n
  br i1 %done, label %out, label %head
out:
  ret i32 %more
}

; Written in a loop inside this one, which copies.
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
define i32 @inside(ptr %p, i32 %n) noinline {
entry:
  store i32 1, ptr %p
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %next, %turn ]
  %sum = phi i32 [ 0, %entry ], [ %more, %turn ]
  %x = load i32, ptr %p
  %more = add i32 %sum, %x
  br label %inner
inner:
  %k = phi i32 [ 0, %head ], [ %step, %inner ]
  %from = getelementptr [4 x i32], ptr @table, i32 0, i32 %k
  call void @llvm.memcpy.p0.p0.i64(ptr %p, ptr %from, i64 4, i1 false)
  %step = add i32 %k, 1
  %last = icmp ugt i32 %step, %i
  br i1 %last, label %turn, label %inner
turn:
  %next = add i32 %i, 1
  %done = icmp eq i32 %next, %n
  br i1 %done, label %out, label %head
out:
  ret i32 %more
}

define i32 @main() {
  store ptr @table, ptr @chain
  %a = call i32 @kept(i32 7)            ; 7
  %p = alloca [4 x i32]
  store i32 1, ptr %p
  %b = call i32 @written(ptr %p, i32 3)             ; 2, 4, 8
  %two = getelementptr i32, ptr %p, i32 2
  store i32 10, ptr %two
  %c = call i32 @element(ptr %p, i32 4)             ; 10 + 10 + 10 + 10 + 2
  %d = call i32 @called(i32 3)                      ; 5 + 6 + 7
  %e = call i32 @inside(ptr %p, i32 3)              ; 1 + 3 + 5
  %ab = mul i32 %a, 1000
  %x0 = add i32 %ab, %b
  %cd = mul i32 %c, 1000
  %x1 = add i32 %cd, %d
  %x2 = sub i32 %x0, 7008
  %x3 = sub i32 %x1, 42018
  %x4 = sub i32 %e, 9
  %y0 = or i32 %x2, %x3
  %y1 = or i32 %y0, %x4
  %bad = icmp ne i32 %y1, 0
  %code = zext i1 %bad to i32
  ret i32 %code
}
