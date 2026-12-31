; The bits of a byte copied from another one at a time, as a class with bit-fields is assigned: all at once, and nothing but the byte
; itself when that is all of them. What some of them are set to comes last.
; gone: lshr|shl
; count 4: = and i8
; count 3: = or i8
; count 1: fence syncscope\("singlethread"\) seq_cst
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@failed = internal global i32 0
@from = internal global i8 -91
@to = internal global i8 60


; Three bits of the eight: 60 & ~7 | -91 & 7 = 61.
define internal i8 @three(i8 %from, i8 %to) noinline {
  %a = and i8 %from, 1
  %a.rest = and i8 %to, -2
  %a.set = or i8 %a, %a.rest
  %b.down = lshr i8 %from, 1
  %b = and i8 %b.down, 1
  %b.up = shl i8 %b, 1
  %b.rest = and i8 %a.set, -3
  %b.set = or i8 %b.rest, %b.up
  %c.down = lshr i8 %from, 2
  %c = and i8 %c.down, 1
  %c.up = shl i8 %c, 2
  %c.rest = and i8 %b.set, -5
  %c.set = or i8 %c.rest, %c.up
  ret i8 %c.set
}

; All of them, in three parts.
define internal i8 @all(i8 %from, i8 %to) noinline {
  %a = and i8 %from, 15
  %a.rest = and i8 %to, -16
  %a.set = or i8 %a, %a.rest
  %b.down = lshr i8 %from, 4
  %b = and i8 %b.down, 7
  %b.up = shl i8 %b, 4
  %b.rest = and i8 %a.set, -113
  %b.set = or i8 %b.rest, %b.up
  %c.down = lshr i8 %from, 7
  %c.up = shl i8 %c.down, 7
  %c.rest = and i8 %b.set, 127
  %c.set = or i8 %c.rest, %c.up
  ret i8 %c.set
}

; One is copied, the next is set, the one after is copied: 60 & ~7 | 2 | -91 & 5 = 63.
define internal i8 @one_set(i8 %from, i8 %to) noinline {
  %a = and i8 %from, 1
  %a.rest = and i8 %to, -2
  %a.set = or i8 %a, %a.rest
  %b.set = or i8 %a.set, 2
  %c.down = lshr i8 %from, 2
  %c = and i8 %c.down, 1
  %c.up = shl i8 %c, 2
  %c.rest = and i8 %b.set, -5
  %c.set = or i8 %c.rest, %c.up
  ret i8 %c.set
}

define i32 @main() {
  %from = load volatile i8, ptr @from
  %to = load volatile i8, ptr @to
  %three = call i8 @three(i8 %from, i8 %to)
  %all = call i8 @all(i8 %from, i8 %to)
  %one = call i8 @one_set(i8 %from, i8 %to)
  %three.ok = icmp eq i8 %three, 61
  %all.ok = icmp eq i8 %all, -91
  %one.ok = icmp eq i8 %one, 63
  %some.ok = and i1 %three.ok, %all.ok
  %ok = and i1 %some.ok, %one.ok
  br i1 %ok, label %good, label %bad
bad:
  store volatile i32 1, ptr @failed
  br label %good
good:
  fence syncscope("singlethread") seq_cst
  %r = load volatile i32, ptr @failed
  ret i32 %r
}
