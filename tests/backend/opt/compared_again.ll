; One comparison decides branches of several blocks, in a loop and after it, and is a number as well. Each branch compares again.
target triple = "x86_64-pc-windows-msvc"

define i32 @several(i32 %n, i32 %limit, double %x, double %y) noinline {
entry:
  %small = icmp ult i32 %n, %limit
  %less = fcmp olt double %x, %y
  %number = zext i1 %less to i32
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %latch ]
  %sum = phi i32 [ 0, %entry ], [ %sum.next, %latch ]
  br i1 %small, label %one, label %two
one:
  %a = add i32 %sum, 3
  br label %middle
two:
  %b = xor i32 %sum, 5
  br label %middle
middle:
  %c = phi i32 [ %a, %one ], [ %b, %two ]
  %d = mul i32 %c, 7
  store volatile i32 %d, ptr @seen, align 4
  br i1 %less, label %three, label %latch
three:
  %e = add i32 %d, %i
  store volatile i32 %e, ptr @seen, align 4
  br label %latch
latch:
  %sum.next = phi i32 [ %d, %middle ], [ %e, %three ]
  %next = add i32 %i, 1
  %more = icmp ult i32 %next, 4
  br i1 %more, label %loop, label %after
after:
  %f = add i32 %sum.next, %number
  br i1 %small, label %four, label %done
four:
  %g = add i32 %f, 1000
  store volatile i32 %g, ptr @seen, align 4
  br label %done
done:
  %r = phi i32 [ %f, %after ], [ %g, %four ]
  ret i32 %r
}

@seen = internal global i32 0, align 4

define i32 @main() {
  ; 3*7=21; 24*7+1=169; 172*7+2=1206; 1209*7+3=8466; and 1 and 1000
  %a = call i32 @several(i32 1, i32 2, double 1.0, double 2.0)
  %a.wrong = icmp ne i32 %a, 9467
  ; 5*7=35; (35^5)*7=266; (266^5)*7=1897; (1897^5)*7=13300
  %b = call i32 @several(i32 2, i32 2, double 2.0, double 2.0)
  %b.wrong = icmp ne i32 %b, 13300
  %c = call i32 @several(i32 2, i32 2, double 0x7FF8000000000000, double 2.0)
  %c.wrong = icmp ne i32 %c, 13300
  %1 = or i1 %a.wrong, %b.wrong
  %2 = or i1 %1, %c.wrong
  %r = zext i1 %2 to i32
  ret i32 %r
}
