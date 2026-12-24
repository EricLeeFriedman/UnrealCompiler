; Whether a loop has anything to do is asked before it, and mostly it has: so what is made for the loop between the question and
; its first round is worth a register more than what only the loop around it needs, which is read once in a round of that.
; Here the loop reads no pointer and no distance from the stack.
; bytes 0: 488b5424
; bytes 0: 488b1424
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%Work = type { i32, i32, ptr, ptr, ptr, i64, i64 }
@one = global [4 x i64] [i64 5, i64 9, i64 12, i64 255]
@two = global [4 x i64] [i64 3, i64 10, i64 6, i64 1]
@out = global [4 x i64] zeroinitializer
@work = global %Work { i32 4, i32 3, ptr @one, ptr @two, ptr @out, i64 0, i64 0 }

define void @run(ptr %w) noinline {
entry:
  %rounds.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 1
  %rounds = load i32, ptr %rounds.at
  %any = icmp ne i32 %rounds, 0
  br i1 %any, label %round, label %end
round:
  %sum = phi i64 [ 0, %entry ], [ %sum.3, %next ]
  %bits = phi i64 [ 0, %entry ], [ %bits.4, %next ]
  %r = phi i32 [ 0, %entry ], [ %r.1, %next ]
  %nine = urem i32 %r, 9
  %n = load i32, ptr %w
  %some = icmp ne i32 %n, 0
  br i1 %some, label %before, label %next
before:
  %seven = mul i32 %nine, 7
  %left = add i32 %seven, 1
  %right = sub i32 64, %left
  %left.64 = zext i32 %left to i64
  %right.64 = zext i32 %right to i64
  %one.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 2
  %a = load ptr, ptr %one.at
  %two.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 3
  %b = load ptr, ptr %two.at
  %out.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 4
  %o = load ptr, ptr %out.at
  br label %loop
loop:
  %sum.1 = phi i64 [ %sum, %before ], [ %sum.2, %loop ]
  %i = phi i32 [ 0, %before ], [ %i.1, %loop ]
  %at = zext i32 %i to i64
  %a.at = getelementptr i64, ptr %a, i64 %at
  %x = load i64, ptr %a.at
  %b.at = getelementptr i64, ptr %b, i64 %at
  %y = load i64, ptr %b.at
  %both = or i64 %x, %y
  %up = shl i64 %y, %left.64
  %down = lshr i64 %y, %right.64
  %turned = or i64 %up, %down
  %same = and i64 %x, %turned
  %z = xor i64 %both, %same
  %o.at = getelementptr i64, ptr %o, i64 %at
  store i64 %z, ptr %o.at
  %sum.2 = add i64 %sum.1, %z
  %i.1 = add i32 %i, 1
  %n.1 = load i32, ptr %w
  %more = icmp ult i32 %i.1, %n.1
  br i1 %more, label %loop, label %after
after:
  %again = icmp ne i32 %n.1, 0
  br i1 %again, label %count, label %next
count:
  %bits.1 = phi i64 [ %bits, %after ], [ %bits.2, %count ]
  %k = phi i32 [ 0, %after ], [ %k.1, %count ]
  %k.64 = zext i32 %k to i64
  %k.at = getelementptr i64, ptr %o, i64 %k.64
  %m = load i64, ptr %k.at
  %m.7 = and i64 %m, 7
  %bits.2 = add i64 %bits.1, %m.7
  %k.1 = add i32 %k, 1
  %n.2 = load i32, ptr %w
  %on = icmp ult i32 %k.1, %n.2
  br i1 %on, label %count, label %next
next:
  %sum.3 = phi i64 [ %sum, %round ], [ %sum.2, %after ], [ %sum.2, %count ]
  %bits.4 = phi i64 [ %bits, %round ], [ %bits, %after ], [ %bits.2, %count ]
  %r.1 = add i32 %r, 1
  %rounds.1 = load i32, ptr %rounds.at
  %others = icmp ult i32 %r.1, %rounds.1
  br i1 %others, label %round, label %end
end:
  %all = phi i64 [ 0, %entry ], [ %sum.3, %next ]
  %bits.5 = phi i64 [ 0, %entry ], [ %bits.4, %next ]
  %all.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 5
  store i64 %all, ptr %all.at
  %bits.at = getelementptr inbounds %Work, ptr %w, i64 0, i32 6
  store i64 %bits.5, ptr %bits.at
  ret void
}

define i32 @main() {
  call void @run(ptr @work)
  %all.at = getelementptr inbounds %Work, ptr @work, i64 0, i32 5
  %all = load i64, ptr %all.at
  %bits.at = getelementptr inbounds %Work, ptr @work, i64 0, i32 6
  %bits = load i64, ptr %bits.at
  %t = mul i64 %all, 100
  %u = add i64 %t, %bits
  %wrong = icmp ne i64 %u, 84359
  %code = zext i1 %wrong to i32
  ret i32 %code
}
