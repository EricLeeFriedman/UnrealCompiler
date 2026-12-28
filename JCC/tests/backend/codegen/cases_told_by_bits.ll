; A switch whose cases go to few places asks for a bit of a constant, as for the characters that a string of JSON escapes: once,
; and not for one case after the other. With small numbers and with ones that start higher or are negative, to one, two or three
; places, with some that are far from the others on either side, of 8 to 64 bits, and with values that the ways give.
; bytes 1: 83f922771049bb0037000004000000490fa3cb7208
target triple = "x86_64-pc-windows-msvc"

define i32 @escaped(i16 %c) noinline {
  %x = zext i16 %c to i32
  switch i32 %x, label %no [
    i32 8, label %yes
    i32 9, label %yes
    i32 10, label %yes
    i32 12, label %yes
    i32 13, label %yes
    i32 34, label %yes
    i32 92, label %yes
  ]
yes:
  ret i32 1
no:
  ret i32 0
}

define i32 @letters(i8 %c) noinline {
  switch i8 %c, label %no [
    i8 97, label %vowel
    i8 101, label %vowel
    i8 105, label %vowel
    i8 111, label %vowel
    i8 117, label %vowel
    i8 121, label %half
    i8 119, label %half
    i8 -1, label %end
  ]
vowel:
  ret i32 1
half:
  ret i32 2
end:
  ret i32 3
no:
  ret i32 0
}

define i32 @given(i64 %n) noinline {
entry:
  switch i64 %n, label %join [
    i64 -30, label %join
    i64 -28, label %a
    i64 -26, label %a
    i64 -20, label %a
    i64 -19, label %b
    i64 -10, label %b
    i64 -1, label %b
    i64 -5, label %c
    i64 -6, label %c
    i64 -7, label %c
    i64 9000000000, label %a
    i64 -9000000000, label %b
  ]
a:
  br label %join
b:
  br label %join
c:
  br label %join
join:
  %r = phi i32 [ 0, %entry ], [ 0, %entry ], [ 1, %a ], [ 2, %b ], [ 3, %c ]
  ret i32 %r
}

; Far from all others is one row, in the middle.
define i32 @middle(i32 %n) noinline {
  switch i32 %n, label %no [
    i32 0, label %one
    i32 1000, label %yes
    i32 1003, label %yes
    i32 1009, label %yes
    i32 1031, label %yes
    i32 1040, label %one
    i32 1063, label %yes
    i32 1064, label %yes
    i32 5000, label %one
    i32 9000, label %yes
    i32 90000, label %one
  ]
yes:
  ret i32 1
one:
  ret i32 2
no:
  ret i32 0
}

; The bits of one place are all among the first 32, those of the other are not.
define i32 @apart(i32 %n) noinline {
  switch i32 %n, label %no [
    i32 1, label %low
    i32 3, label %low
    i32 9, label %low
    i32 40, label %high
    i32 50, label %high
  ]
low:
  ret i32 1
high:
  ret i32 2
no:
  ret i32 0
}

; No case is left: all go where the other numbers do.
define i32 @none(i32 %n) noinline {
  switch i32 %n, label %all [
    i32 1, label %all
    i32 3, label %all
  ]
all:
  ret i32 0
}

define i64 @sum(i64 %from, i64 %to) noinline {
entry:
  br label %head
head:
  %i = phi i64 [ %from, %entry ], [ %next, %head ]
  %s = phi i64 [ 0, %entry ], [ %t5, %head ]
  %h = trunc i64 %i to i16
  %b = trunc i64 %i to i8
  %w = trunc i64 %i to i32
  %a1 = call i32 @escaped(i16 %h)
  %a2 = call i32 @letters(i8 %b)
  %a3 = call i32 @given(i64 %i)
  %a4 = call i32 @middle(i32 %w)
  %a5 = call i32 @apart(i32 %w)
  %a6 = call i32 @none(i32 %w)
  %b6 = add i32 %a5, %a6
  %b5 = mul i32 %b6, 1009
  %b2 = mul i32 %a2, 7
  %b3 = mul i32 %a3, 31
  %b4 = mul i32 %a4, 101
  %c1 = add i32 %a1, %b2
  %c2 = add i32 %b3, %b4
  %c5 = add i32 %c1, %b5
  %c3 = add i32 %c5, %c2
  %m = mul i32 %w, 3
  %m1 = add i32 %m, 1
  %c4 = mul i32 %c3, %m1
  %t1 = sext i32 %c4 to i64
  %t5 = add i64 %s, %t1
  %next = add i64 %i, 1
  %go = icmp slt i64 %next, %to
  br i1 %go, label %head, label %out
out:
  ret i64 %t5
}

define i32 @main() {
  %s0 = call i64 @sum(i64 -300, i64 9100)
  %e0 = icmp eq i64 %s0, 50197324
  %r0 = select i1 %e0, i32 0, i32 1
  %s1 = call i64 @sum(i64 89990, i64 90010)
  %e1 = icmp eq i64 %s1, 54540202
  %r1 = select i1 %e1, i32 %r0, i32 2
  %s2 = call i64 @sum(i64 8999999930, i64 9000000070)
  %e2 = icmp eq i64 %s2, -454305803
  %r2 = select i1 %e2, i32 %r1, i32 3
  %s3 = call i64 @sum(i64 -9000000070, i64 -8999999930)
  %e3 = icmp eq i64 %s3, 972928532
  %r3 = select i1 %e3, i32 %r2, i32 4
  ret i32 %r3
}
