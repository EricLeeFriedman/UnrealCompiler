; What the program seldom does, by the weights of a branch: a call there is not copied in, while the same one elsewhere is, and the
; code goes to the end of the function. Also right after a loop, in one, before the return, with an "if" of its own, and at both ends of a condition of two tests.
; count 1: call i32 @spend\(i32 1
; gone: call i32 @spend\(i32 [2-9]
; want: !prof
target triple = "x86_64-pc-windows-msvc"

@spent = global i32 0

define internal i32 @spend(i32 %by) {
  %a = load volatile i32, ptr @spent
  %b = add i32 %a, %by
  store volatile i32 %b, ptr @spent
  %c = load volatile i32, ptr @spent
  %d = xor i32 %c, 5
  store volatile i32 %d, ptr @spent
  %e = load volatile i32, ptr @spent
  %f = xor i32 %e, 5
  store volatile i32 %f, ptr @spent
  ret i32 %f
}

define i32 @one(i32 %n) noinline {
  %bad = icmp sgt i32 %n, 100
  br i1 %bad, label %seldom, label %on, !prof !{!"branch_weights", i32 1, i32 2000}
seldom:
  %x = call i32 @spend(i32 1)
  br label %on
on:
  %r = phi i32 [ %n, %0 ], [ %x, %seldom ]
  %y = call i32 @spend(i32 2)
  %s = add i32 %r, %y
  ret i32 %s
}

; The weights the other way around, two tests, and a loop before and after.
define i32 @two(ptr %p, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %more, %last ]
  %sum = phi i32 [ 0, %entry ], [ %next, %last ]
  %at = getelementptr i32, ptr %p, i32 %i
  %v = load i32, ptr %at
  %fine = icmp slt i32 %v, 50
  br i1 %fine, label %last, label %odd, !prof !{!"branch_weights", i32 2000, i32 1}
odd:
  %half = sdiv i32 %v, 7
  %even = icmp eq i32 %half, 9
  br i1 %even, label %nine, label %last
nine:
  store volatile i32 9, ptr @spent
  br label %last
last:
  %add = phi i32 [ %v, %loop ], [ %half, %odd ], [ 1, %nine ]
  %next = add i32 %sum, %add
  %more = add i32 %i, 1
  %go = icmp ult i32 %more, %n
  br i1 %go, label %loop, label %after
after:
  %big = icmp sgt i32 %next, 90
  %small = icmp slt i32 %next, 3
  %either = or i1 %big, %small
  br i1 %either, label %rare, label %again, !prof !{!"branch_weights", i32 1, i32 2000}
rare:
  %t = mul i32 %next, 3
  store volatile i32 %t, ptr @spent
  br label %again
again:
  %j = phi i32 [ 0, %after ], [ 0, %rare ], [ %k, %again ]
  %w = phi i32 [ %next, %after ], [ %t, %rare ], [ %z, %again ]
  %z = xor i32 %w, %j
  %k = add i32 %j, 1
  %on = icmp ult i32 %k, 5
  br i1 %on, label %again, label %out
out:
  %last_one = icmp eq i32 %z, 77
  br i1 %last_one, label %end, label %ret, !prof !{!"branch_weights", i32 1, i32 2000}
end:
  store volatile i32 0, ptr @spent
  br label %ret
ret:
  %answer = phi i32 [ %z, %out ], [ 5, %end ]
  ret i32 %answer
}

@few = global [3 x i32] [i32 4, i32 5, i32 6]
@many = global [4 x i32] [i32 63, i32 70, i32 49, i32 40]

define i32 @main() {
  %a = call i32 @one(i32 7)
  %a_ok = icmp eq i32 %a, 9
  %b = call i32 @one(i32 101)
  %b_ok = icmp eq i32 %b, 8
  ; 4 + 5 + 6 = 15, and 15 ^ 0 ^ 1 ^ 2 ^ 3 ^ 4 = 11
  %c = call i32 @two(ptr @few, i32 3)
  %c_ok = icmp eq i32 %c, 11
  ; 1 + 10 + 49 + 40 = 100, times 3 and ^ 4
  %d = call i32 @two(ptr @many, i32 4)
  %d_ok = icmp eq i32 %d, 296
  %s = load i32, ptr @spent
  %s_ok = icmp eq i32 %s, 300
  %x = and i1 %a_ok, %b_ok
  %y = and i1 %c_ok, %d_ok
  %z = and i1 %x, %y
  %all = and i1 %z, %s_ok
  %code = select i1 %all, i32 0, i32 1
  ret i32 %code
}
