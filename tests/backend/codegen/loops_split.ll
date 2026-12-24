; A loop that asks two things at its head, of which the second leaves it, starts after that question (find_split), and nothing jumps
; twice in a round: a check of what is iterated over, with its report out of the way, one that leaves to somewhere else, and one with
; two ways through its body.
; bytes 1: 483bdd75eb
target triple = "x86_64-pc-windows-msvc"
declare void @llvm.debugtrap()
@items = global { ptr, [2 x i32], i32 } { ptr @numbers, [2 x i32] zeroinitializer, i32 5 }
@numbers = global [6 x i32] [i32 3, i32 5, i32 7, i32 9, i32 11, i32 0]
define internal i1 @report(i32 %x) noinline cold {
  %r = icmp eq i32 %x, 12345
  ret i1 %r
}
define i32 @checked(ptr %a, i32 %start) noinline {
entry:
  %data = load ptr, ptr %a
  %count = getelementptr inbounds i8, ptr %a, i64 16
  %n = load i32, ptr %count
  %w = sext i32 %n to i64
  %end = getelementptr inbounds i32, ptr %data, i64 %w
  br label %head
head:
  %p = phi ptr [ %data, %entry ], [ %next, %body ]
  %sum = phi i32 [ %start, %entry ], [ %more, %body ]
  %there = icmp eq ptr %count, null
  br i1 %there, label %ask, label %look
look:
  %now = load i32, ptr %count
  %same = icmp eq i32 %now, %n
  br i1 %same, label %ask, label %changed
changed:
  %stop = call i1 @report(i32 %now)
  br i1 %stop, label %trap, label %ask
trap:
  call void @llvm.debugtrap()
  br label %ask
ask:
  %done = icmp eq ptr %p, %end
  br i1 %done, label %out, label %body
body:
  %v = load volatile i32, ptr %p
  %x = mul i32 %sum, 3
  %more = add i32 %x, %v
  %next = getelementptr inbounds i32, ptr %p, i64 1
  br label %head
out:
  ret i32 %sum
}
define i32 @two_ends(ptr %p, i32 %n) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %j, %join ]
  %sum = phi i32 [ 0, %entry ], [ %s, %join ]
  %w = sext i32 %i to i64
  %q = getelementptr inbounds i32, ptr %p, i64 %w
  %v = load volatile i32, ptr %q
  %none = icmp eq i32 %v, 0
  br i1 %none, label %zero, label %second
second:
  %u = load volatile i32, ptr %q
  %far = icmp sge i32 %i, %n
  br i1 %far, label %out, label %body
body:
  %odd = and i32 %i, 1
  %is = icmp eq i32 %odd, 0
  br i1 %is, label %even, label %other
even:
  store volatile i32 %u, ptr %q
  %a = add i32 %sum, %u
  br label %join
other:
  store volatile i32 %v, ptr %q
  %b = sub i32 %sum, %v
  br label %join
join:
  %s = phi i32 [ %a, %even ], [ %b, %other ]
  %j = add i32 %i, 1
  br label %head
zero:
  %z = add i32 %sum, 1000
  ret i32 %z
out:
  ret i32 %sum
}
define i32 @main() {
  %a = call i32 @checked(ptr @items, i32 1)
  %b = call i32 @two_ends(ptr @numbers, i32 3)
  %c = call i32 @two_ends(ptr @numbers, i32 9)
  %ab = mul i32 %b, 10000
  %s = add i32 %a, %ab
  %t = add i32 %s, %c
  %r = sub i32 %t, 51729
  ret i32 %r
}
