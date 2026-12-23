target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$S@$00@@QEAAHXZ"(ptr %v33)
  %t1 = call i32 @"?f@?$S@$01@@QEAAHXZ"(ptr %v34)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?g@?$S@$00@@QEAAHXZ"(ptr %v33)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?g@?$S@$01@@QEAAHXZ"(ptr %v34)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$size@D@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$size@F@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$size@H@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?f@?$S@$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?f@?$S@$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@$01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"?f@?$S@$01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?g@?$S@$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@$01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@?$S@$01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@D@@YAHXZ"() comdat {
L0:
  ret i32 100
}

$"??$size@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@F@@YAHXZ"() comdat {
L0:
  ret i32 200
}

$"??$size@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@H@@YAHXZ"() comdat {
L0:
  ret i32 400
}

$"??$size@H@@YAHXZ" = comdat any

