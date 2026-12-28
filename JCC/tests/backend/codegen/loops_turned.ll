; Loops whose last block goes before the first (turn_loops): one with a branch past what is sometimes done, one with an if and
; an else, two after each other, one in another, one with a jump table in it, and loops that stay as they are between them.
target triple = "x86_64-pc-windows-msvc"

@t = global [8 x i32] [i32 5, i32 9, i32 2, i32 7, i32 11, i32 3, i32 8, i32 1]

declare i32 @abs(i32)

; The sum of the odd ones, times 3, plus how many there are.
define i32 @some(ptr %p, i32 %n) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %more, %last ]
  %sum = phi i32 [ 0, %entry ], [ %next, %last ]
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %at
  %odd = and i32 %v, 1
  %is = icmp ne i32 %odd, 0
  br i1 %is, label %add, label %last
add:
  %x = mul i32 %v, 3
  %y = add i32 %sum, %x
  br label %last
last:
  %next = phi i32 [ %sum, %head ], [ %y, %add ]
  %more = add i32 %i, 1
  %go = icmp ult i32 %more, %n
  br i1 %go, label %head, label %out
out:
  %r = add i32 %next, %more
  ret i32 %r
}

; Two loops with an if in them, a plain one between them, all in a loop of their own. The second calls, and has an else.
define i32 @nested(ptr %p, i32 %times) noinline {
entry:
  br label %outer
outer:
  %k = phi i32 [ 0, %entry ], [ %k1, %again ]
  %all = phi i32 [ 0, %entry ], [ %all1, %again ]
  br label %h1
h1:
  %i = phi i32 [ 0, %outer ], [ %i1, %l1 ]
  %s = phi i32 [ %all, %outer ], [ %s1, %l1 ]
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %at
  %big = icmp sgt i32 %v, 6
  br i1 %big, label %b1, label %l1
b1:
  store i32 %s, ptr %at
  %plus = add i32 %s, %v
  store i32 %v, ptr %at
  br label %l1
l1:
  %s1 = phi i32 [ %s, %h1 ], [ %plus, %b1 ]
  %i1 = add i32 %i, 1
  %go1 = icmp ult i32 %i1, 8
  br i1 %go1, label %h1, label %plain
plain:
  %j = phi i32 [ 0, %l1 ], [ %j1, %plain ]
  %m = phi i32 [ %s1, %l1 ], [ %m1, %plain ]
  %m1 = xor i32 %m, %j
  %j1 = add i32 %j, 1
  %go2 = icmp ult i32 %j1, 5
  br i1 %go2, label %plain, label %h2
h2:
  %q = phi i32 [ 0, %plain ], [ %q1, %l2 ]
  %u = phi i32 [ %m1, %plain ], [ %u1, %l2 ]
  %bit = and i32 %q, 1
  %even = icmp eq i32 %bit, 0
  br i1 %even, label %yes, label %no
yes:
  %minus = sub i32 %q, 9
  %abs = call i32 @abs(i32 %minus)
  %uy = add i32 %u, %abs
  br label %l2
no:
  %un = sub i32 %u, 1
  br label %l2
l2:
  %u1 = phi i32 [ %uy, %yes ], [ %un, %no ]
  %q1 = add i32 %q, 1
  %go3 = icmp ne i32 %q1, 6
  br i1 %go3, label %h2, label %again
again:
  %all1 = phi i32 [ %u1, %l2 ]
  %k1 = add i32 %k, 1
  %go4 = icmp ult i32 %k1, %times
  br i1 %go4, label %outer, label %out
out:
  ret i32 %all1
}

; A jump table to blocks of the loop, and a compare of floats, which may take two jumps, at its end.
define i32 @cases(i32 %n, double %end) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %more, %last ]
  %d = phi double [ 0.0, %entry ], [ %d1, %last ]
  %sum = phi i32 [ 0, %entry ], [ %next, %last ]
  switch i32 %i, label %last [
    i32 0, label %c0
    i32 1, label %c1
    i32 2, label %c2
    i32 3, label %c3
    i32 4, label %c4
  ]
c0:
  %a0 = add i32 %sum, %n
  br label %last
c1:
  %a1 = mul i32 %sum, 5
  br label %last
c2:
  %a2 = xor i32 %sum, 77
  br label %last
c3:
  %a3 = sub i32 %sum, %n
  br label %last
c4:
  %a4 = shl i32 %sum, 2
  br label %last
last:
  %next = phi i32 [ %sum, %head ], [ %a0, %c0 ], [ %a1, %c1 ], [ %a2, %c2 ], [ %a3, %c3 ], [ %a4, %c4 ]
  %more = add i32 %i, 1
  %d1 = fadd double %d, 1.0
  %go = fcmp une double %d1, %end
  br i1 %go, label %head, label %out
out:
  %r = add i32 %next, %more
  ret i32 %r
}

; What is done on a way out of the loop comes right before the last block, which is jumped to from elsewhere too, and a
; second way out has something to do as well.
define i32 @leaves(ptr %p, i32 %n, i32 %stop) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %more, %goes ]
  %sum = phi i32 [ 1, %entry ], [ %next, %goes ]
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %at
  %odd = and i32 %v, 1
  %is = icmp ne i32 %odd, 0
  br i1 %is, label %add, label %look
add:
  %x = mul i32 %v, 3
  %y = add i32 %sum, %x
  br label %last
look:
  %stops = icmp eq i32 %v, %stop
  br i1 %stops, label %found, label %last
found:
  %had = phi i32 [ %sum, %look ], [ 9, %last ]
  %f = mul i32 %had, 7
  br label %out
last:
  %next = phi i32 [ %sum, %look ], [ %y, %add ]
  %more = add i32 %i, 1
  %large = icmp ugt i32 %next, 100
  br i1 %large, label %found, label %goes
goes:
  %go = icmp ult i32 %more, %n
  br i1 %go, label %head, label %end
end:
  %e = sub i32 0, %next
  br label %out
out:
  %r = phi i32 [ %f, %found ], [ %e, %end ]
  ret i32 %r
}
; The way out is only the values of a phi.
define i32 @finds(ptr %p, i32 %n, i32 %want) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %more, %next ]
  %twice = shl i32 %i, 1
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %at
  %is = icmp eq i32 %v, %want
  br i1 %is, label %out, label %next
next:
  %more = add i32 %i, 1
  %go = icmp ne i32 %more, %n
  br i1 %go, label %head, label %none
none:
  br label %out
out:
  %r = phi i32 [ %twice, %head ], [ -1, %none ]
  %again = add i32 %r, %n
  ret i32 %again
}

define i32 @main() {
  %a = call i32 @some(ptr @t, i32 8)
  %a.ok = icmp eq i32 %a, 116
  br i1 %a.ok, label %one, label %bad1
one:
  %a1 = call i32 @some(ptr @t, i32 1)
  %a1.ok = icmp eq i32 %a1, 16
  br i1 %a1.ok, label %two, label %bad2
two:
  %b = call i32 @nested(ptr @t, i32 3)
  %b.ok = icmp eq i32 %b, 155
  br i1 %b.ok, label %three, label %bad3
three:
  %c = call i32 @cases(i32 3, double 7.0)
  %c.ok = icmp eq i32 %c, 259
  br i1 %c.ok, label %good, label %bad4
good:
  %l0 = call i32 @leaves(ptr @t, i32 8, i32 100)
  %x0 = xor i32 %l0, 63
  %o0 = or i32 %x0, 0
  %l1 = call i32 @leaves(ptr @t, i32 8, i32 2)
  %x1 = xor i32 %l1, 301
  %o1 = or i32 %o0, %x1
  %l2 = call i32 @leaves(ptr @t, i32 8, i32 8)
  %x2 = xor i32 %l2, 63
  %o2 = or i32 %o1, %x2
  %l3 = call i32 @leaves(ptr @t, i32 1, i32 2)
  %x3 = xor i32 %l3, -16
  %o3 = or i32 %o2, %x3
  %l4 = call i32 @finds(ptr @t, i32 8, i32 5)
  %x4 = xor i32 %l4, 8
  %o4 = or i32 %o3, %x4
  %l5 = call i32 @finds(ptr @t, i32 8, i32 8)
  %x5 = xor i32 %l5, 20
  %o5 = or i32 %o4, %x5
  %l6 = call i32 @finds(ptr @t, i32 8, i32 77)
  %x6 = xor i32 %l6, 7
  %o6 = or i32 %o5, %x6
  %l7 = call i32 @finds(ptr @t, i32 1, i32 9)
  %x7 = xor i32 %l7, 0
  %o7 = or i32 %o6, %x7
  %bad = icmp ne i32 %o7, 0
  %code = select i1 %bad, i32 5, i32 0
  ret i32 %code
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
bad4:
  ret i32 4
}
