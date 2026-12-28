; expect: 0
; count 2: icmp ult
; gone: add i8 %.*, -1
; A number that is known to be one is one or two, which is asked in one: is one less than it less than two? Of what is below
; ten, whether five less is below five is still to be asked, and that five more is below 15 is known.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

define i32 @kind(i8 %k) noinline {
  %one = icmp eq i8 %k, 1
  br i1 %one, label %yes, label %no
yes:
  %less = add i8 %k, -1
  %few = icmp ult i8 %less, 2
  %r = select i1 %few, i32 5, i32 6
  ret i32 %r
no:
  ret i32 7
}

define i32 @below_ten(i8 %k) noinline {
  %small = icmp ult i8 %k, 10
  br i1 %small, label %yes, label %no
yes:
  %less = add i8 %k, -5
  %few = icmp ult i8 %less, 5
  %r = select i1 %few, i32 1, i32 2
  %more = add i8 %k, 5
  %all = icmp ult i8 %more, 15
  %s = select i1 %all, i32 10, i32 20
  %t = add i32 %r, %s
  ret i32 %t
no:
  ret i32 0
}

define i32 @main() {
  %a = call i32 @kind(i8 1)
  %b = call i32 @kind(i8 2)
  %c = mul i32 %a, 10
  %d = add i32 %c, %b
  %e = call i32 @below_ten(i8 7)
  %f = call i32 @below_ten(i8 3)
  %g = call i32 @below_ten(i8 -2)
  %h = mul i32 %e, 1000
  %i = mul i32 %f, 100000
  %j = add i32 %d, %h
  %k = add i32 %j, %i
  %l = add i32 %k, %g
  %r = sub i32 %l, 1211057
  ret i32 %r
}
