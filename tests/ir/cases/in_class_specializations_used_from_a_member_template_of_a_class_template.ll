target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$set@N@?$Base@UD@@@@QEAAHN@Z"(ptr %v32, double 0x3FF0000000000000)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$set@H@?$Base@UD@@@@QEAAHH@Z"(ptr %v32, i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$value@M@?$Base@UD@@@@QEAAHM@Z"(ptr %v32, float 0x3FF0000000000000)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?other@?$Base@UD@@@@QEAAHXZ"(ptr %v32)
  %t9 = icmp eq i32 %t8, 10
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$set@N@?$Base@UD@@@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v16, align 8
  ret i32 1
}

$"??$set@N@?$Base@UD@@@@QEAAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$set@H@?$Base@UD@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  ret i32 2
}

$"??$set@H@?$Base@UD@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$value@M@?$Base@UD@@@@QEAAHM@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v20, align 4
  %t0 = call zeroext i1 @"??$Supported@M@?$Base@UD@@@@CA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t1
}

$"??$value@M@?$Base@UD@@@@QEAAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"?other@?$Base@UD@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call zeroext i1 @"??$Supported@N@?$Base@UD@@@@CA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  ret i32 %t1
}

$"?other@?$Base@UD@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Supported@M@?$Base@UD@@@@CA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??$Supported@M@?$Base@UD@@@@CA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Supported@N@?$Base@UD@@@@CA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??$Supported@N@?$Base@UD@@@@CA_NXZ" = comdat any

