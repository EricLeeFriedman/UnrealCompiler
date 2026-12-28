; Tests of some bits of a number, where they are: a bit-field that is compared is not moved down first, two tests that lead
; to one place are one, and a number of 64 bits is in a range by one test. An "if" in an "if" that only makes numbers is two
; choices. A bit-field written after another, and a store that another one writes over, leave one store.
; count 0: lshr
; count 3: ^  br
; count 3: = select
; count 5: ^  store
target triple = "x86_64-pc-windows-msvc"

@state = global i32 0
@hits = global i32 0

; writer == 0 && waiting == 0, of { readers : 20, waiting : 11, writer : 1 }
define zeroext i1 @nobody(i32 %s) noinline {
entry:
  %w = lshr i32 %s, 31
  %no_writer = icmp eq i32 %w, 0
  br i1 %no_writer, label %more, label %done
more:
  %q = lshr i32 %s, 20
  %m = and i32 %q, 2047
  %none = icmp eq i32 %m, 0
  br label %done
done:
  %r = phi i1 [ false, %entry ], [ %none, %more ]
  ret i1 %r
}
define void @either(i32 %f) noinline {
entry:
  %a = and i32 %f, 1
  %x = icmp ne i32 %a, 0
  br i1 %x, label %hit, label %next
next:
  %b = and i32 %f, 4
  %y = icmp ne i32 %b, 0
  br i1 %y, label %hit, label %third
third:
  %z = icmp slt i32 %f, 0
  br i1 %z, label %hit, label %end
hit:
  %n = load i32, ptr @hits
  %n1 = add i32 %n, 1
  store i32 %n1, ptr @hits
  br label %end
end:
  ret void
}
define i64 @in_range(i64 %a) noinline {
entry:
  %low = icmp sge i64 %a, 0
  br i1 %low, label %more, label %out
more:
  %high = icmp slt i64 %a, 35184372088832
  br i1 %high, label %end, label %out
out:
  br label %end
end:
  %r = phi i64 [ %a, %more ], [ -1, %out ]
  ret i64 %r
}
define i32 @between(i32 %x, i32 %low, i32 %high) noinline {
entry:
  %l = icmp slt i32 %x, %low
  br i1 %l, label %end, label %else
else:
  %h = icmp sgt i32 %x, %high
  br i1 %h, label %top, label %same
top:
  br label %join
same:
  br label %join
join:
  %c = phi i32 [ %high, %top ], [ %x, %same ]
  br label %end
end:
  %r = phi i32 [ %low, %entry ], [ %c, %join ]
  ret i32 %r
}
; kind : 3 = 3, full : 1 = 0, used : 12 = 100
define void @fields(ptr %p) noinline {
  %a = load i32, ptr %p
  %b = and i32 %a, -8
  %c = or i32 %b, 3
  store i32 %c, ptr %p
  %d = load i32, ptr %p
  %e = and i32 %d, -9
  store i32 %e, ptr %p
  %f = load i32, ptr %p
  %g = and i32 %f, -65521
  %h = or i32 %g, 1600
  store i32 %h, ptr %p
  ret void
}
; The first is read before it is written over.
define i32 @kept(ptr %p, ptr %q) noinline {
  store i32 5, ptr %p
  %v = load i32, ptr %q
  store i32 6, ptr %p
  ret i32 %v
}
define i32 @main() {
entry:
  %n0 = call zeroext i1 @nobody(i32 1048575)
  %n1 = call zeroext i1 @nobody(i32 1048576)
  %n2 = call zeroext i1 @nobody(i32 -2147483648)
  %n0w = zext i1 %n0 to i32
  %n1w = zext i1 %n1 to i32
  %n2w = zext i1 %n2 to i32
  %s1 = shl i32 %n1w, 1
  %s2 = shl i32 %n2w, 2
  %s3 = or i32 %n0w, %s1
  %s = or i32 %s3, %s2
  %ok0 = icmp eq i32 %s, 1
  call void @either(i32 2)
  call void @either(i32 4)
  call void @either(i32 -8)
  call void @either(i32 5)
  %hits = load i32, ptr @hits
  %ok1 = icmp eq i32 %hits, 3
  %r0 = call i64 @in_range(i64 35184372088831)
  %r1 = call i64 @in_range(i64 35184372088832)
  %r2 = call i64 @in_range(i64 -5)
  %r01 = add i64 %r0, %r1
  %r012 = add i64 %r01, %r2
  %ok2 = icmp eq i64 %r012, 35184372088829
  %b0 = call i32 @between(i32 -9, i32 -3, i32 7)
  %b1 = call i32 @between(i32 9, i32 -3, i32 7)
  %b2 = call i32 @between(i32 5, i32 -3, i32 7)
  %b01 = mul i32 %b0, %b1
  %b012 = mul i32 %b01, %b2
  %ok3 = icmp eq i32 %b012, -105
  store i32 -1, ptr @state
  call void @fields(ptr @state)
  %f = load i32, ptr @state
  %ok4 = icmp eq i32 %f, -63933
  %k = call i32 @kept(ptr @state, ptr @state)
  %last = load i32, ptr @state
  %ks = add i32 %k, %last
  %ok5 = icmp eq i32 %ks, 11
  %a1 = and i1 %ok0, %ok1
  %a2 = and i1 %a1, %ok2
  %a3 = and i1 %a2, %ok3
  %a4 = and i1 %a3, %ok4
  %a5 = and i1 %a4, %ok5
  %fail = xor i1 %a5, true
  %code = zext i1 %fail to i32
  ret i32 %code
}
