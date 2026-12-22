; Branches on a comparison of two constants: the block they never go to is not generated, when nothing
; else leads to it (it holds another processor's instruction here), and a block that something else
; does lead to takes no value to be in a register from the one before it.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @not_reached(i32 %x) {
entry:
  %t = icmp ne i32 0, 0
  br i1 %t, label %fence, label %past
fence:
  call void asm sideeffect "dmb ishst", "~{memory}"()
  br label %past
past:
  %p = phi i32 [ 100, %fence ], [ %x, %entry ]
  ret i32 %p
}

; %shared is reached from %left alone, and is written after %right, whose branch never goes there.
define internal i32 @one_way(i32 %x, i32 %y) {
entry:
  %a = add i32 %x, 1
  %b = mul i32 %y, 3
  %c = icmp slt i32 %x, %y
  br i1 %c, label %left, label %right
left:
  %d = add i32 %a, %b
  br label %shared
right:
  %e = sub i32 %b, %a
  %f = xor i32 %e, 5
  %never = icmp eq i32 1, 2
  br i1 %never, label %shared, label %out
shared:
  %g = phi i32 [ %d, %left ], [ %f, %right ]
  %h = add i32 %g, %b
  %i = add i32 %h, %a
  br label %out
out:
  %j = phi i32 [ %i, %shared ], [ %f, %right ]
  %k = add i32 %j, %b
  ret i32 %k
}

define internal i32 @eq() {
  %t = icmp eq i8 0, 0
  br i1 %t, label %good, label %bad
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @ne() {
  %t = icmp ne i8 0, 0
  br i1 %t, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @ugt() {
  %t = icmp ugt i8 -1, 1
  br i1 %t, label %good, label %bad
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @uge() {
  %t = icmp uge i8 1, -1
  br i1 %t, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @ult() {
  %t = icmp ult i8 1, -1
  br i1 %t, label %good, label %bad
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @ule() {
  %t = icmp ule i8 -1, 1
  br i1 %t, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @sgt() {
  %t = icmp sgt i8 -1, 1
  br i1 %t, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @sge() {
  %t = icmp sge i8 1, -1
  br i1 %t, label %good, label %bad
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @slt() {
  %t = icmp slt i8 -128, 127
  br i1 %t, label %good, label %bad
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define internal i32 @sle() {
  %t = icmp sle i8 127, -128
  br i1 %t, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

; "if (!!0 || !!0)", as a frontend that folds nothing writes it.
define internal i32 @either() {
entry:
  %a = icmp ne i32 0, 0
  %b = xor i1 %a, true
  %c = xor i1 %b, true
  br i1 %c, label %known, label %second
second:
  %d = icmp ne i32 0, 0
  %e = and i1 %d, true
  %f = or i1 %e, %a
  br label %known
known:
  %g = phi i1 [ true, %entry ], [ %f, %second ]
  br i1 %g, label %bad, label %good
bad:
  call void asm sideeffect "dmb ishst", ""()
  ret i32 1
good:
  ret i32 0
}

define i32 @main() {
  %z = call i32 @either()
  %n0 = call i32 @not_reached(i32 7)
  %s00 = sub i32 %n0, 7
  %s0 = or i32 %s00, %z
  %n1 = call i32 @eq()
  %s1 = or i32 %s0, %n1
  %n2 = call i32 @ne()
  %s2 = or i32 %s1, %n2
  %n3 = call i32 @ugt()
  %s3 = or i32 %s2, %n3
  %n4 = call i32 @uge()
  %s4 = or i32 %s3, %n4
  %n5 = call i32 @ult()
  %s5 = or i32 %s4, %n5
  %n6 = call i32 @ule()
  %s6 = or i32 %s5, %n6
  %n7 = call i32 @sgt()
  %s7 = or i32 %s6, %n7
  %n8 = call i32 @sge()
  %s8 = or i32 %s7, %n8
  %n9 = call i32 @slt()
  %s9 = or i32 %s8, %n9
  %n10 = call i32 @sle()
  %s10 = or i32 %s9, %n10
  %n11 = call i32 @one_way(i32 3, i32 9)
  %m11 = sub i32 %n11, 89
  %s11 = or i32 %s10, %m11
  %n12 = call i32 @one_way(i32 9, i32 4)
  %m12 = sub i32 %n12, 19
  %s12 = or i32 %s11, %m12
  %bad = icmp ne i32 %s12, 0
  %r = zext i1 %bad to i32
  ret i32 %r
}
