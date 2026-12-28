target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [4 x i8], align 4
  store i32 0, ptr %v50, align 4
  call void @"?tb@?$X@H@@QEAAXAEAUL@@@Z"(ptr %v49, ptr %v50)
  %t0 = load i32, ptr %v50, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"?tb@?$X@H@@QEAAXAEAUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %m0, align 1
  call void @"??$in@U?$X@H@@@?$X@H@@SAXUQ0@0@AEAU0@AEAUL@@@Z"(i8 %t2, ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v46, align 8
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"??$two@UL@@@?$X@H@@SAHUQ0@0@AEAUL@@@Z"(i8 %t4, ptr %t3)
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v46, align 8
  %t8 = load i8, ptr %m2, align 1
  %t9 = call i32 @"??$two@UL@@@?$X@H@@SAHUQ1@0@AEAUL@@@Z"(i8 %t8, ptr %t7)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v46, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, %t11
  store i32 %t14, ptr %t12, align 4
  ret void
}

$"?tb@?$X@H@@QEAAXAEAUL@@@Z" = comdat any

define linkonce_odr dso_local void @"??$in@U?$X@H@@@?$X@H@@SAXUQ0@0@AEAU0@AEAUL@@@Z"(i8 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store i8 %a0, ptr %v25, align 1
  store ptr %a1, ptr %v26, align 8
  store ptr %a2, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  call void @"?br@?$X@H@@QEAAXAEAUL@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$in@U?$X@H@@@?$X@H@@SAXUQ0@0@AEAU0@AEAUL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two@UL@@@?$X@H@@SAHUQ0@0@AEAUL@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  store i8 %a0, ptr %v42, align 1
  store ptr %a1, ptr %v43, align 8
  ret i32 5
}

$"??$two@UL@@@?$X@H@@SAHUQ0@0@AEAUL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two@UL@@@?$X@H@@SAHUQ1@0@AEAUL@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca ptr, align 8
  store i8 %a0, ptr %v37, align 1
  store ptr %a1, ptr %v38, align 8
  ret i32 2
}

$"??$two@UL@@@?$X@H@@SAHUQ1@0@AEAUL@@@Z" = comdat any

define linkonce_odr dso_local void @"?br@?$X@H@@QEAAXAEAUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  store i32 1, ptr %t0, align 4
  ret void
}

$"?br@?$X@H@@QEAAXAEAUL@@@Z" = comdat any

