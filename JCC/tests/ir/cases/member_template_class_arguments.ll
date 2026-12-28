target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca i32, align 4
  %v64 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$I@H@?$c_p@_J@@QEAA@H@Z"(ptr %v62, i32 2)
  store i32 7, ptr %v63, align 4
  %t1 = call ptr @"??$?0H@?$I@H@?$c_o@F@@QEAA@PEAH@Z"(ptr %v64, ptr %v63)
  %t2 = call i32 @"?f@?$c_o@H@@QEAAHXZ"(ptr %m0)
  %t3 = call i32 @"??$c_dependent@D@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v62, align 4
  %t7 = trunc i64 4 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t5, %t9
  %t11 = load i32, ptr %v64, align 4
  %t12 = mul nsw i32 %t11, 1000000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?g@c_d@@SAHXZ"()
  %t15 = mul nsw i32 %t14, 10000000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0?$I@H@?$c_p@_J@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$I@H@?$c_p@_J@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$I@H@?$c_o@F@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@?$I@H@?$c_o@F@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$c_o@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 4, ptr %v39, align 4
  %t0 = call ptr @"??$?0H@?$I@H@?$c_o@H@@QEAA@PEAH@Z"(ptr %v40, ptr %v39)
  %t1 = call ptr @"??$?0D@?$I@D@?$c_o@H@@QEAA@DH@Z"(ptr %v41, i8 97, i32 1)
  %t2 = load i32, ptr %v40, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"?f@?$c_o@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_dependent@D@@YAHXZ"() comdat {
L0:
  %v56 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$I@H@?$c_p@D@@QEAA@H@Z"(ptr %v56, i32 3)
  %t1 = load i32, ptr %v56, align 4
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$c_dependent@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@c_d@@SAHXZ"() comdat {
L0:
  %v60 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$I@D@?$c_p@J@@QEAA@D@Z"(ptr %v60, i8 99)
  %t1 = load i8, ptr %v60, align 1
  %t2 = trunc i64 1 to i32
  %t3 = sext i8 %t1 to i32
  %t4 = add nsw i32 %t3, %t2
  ret i32 %t4
}

$"?g@c_d@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$I@H@?$c_o@H@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@?$I@H@?$c_o@H@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@?$I@D@?$c_o@H@@QEAA@DH@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  store i32 %a1, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v25, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0D@?$I@D@?$c_o@H@@QEAA@DH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$I@H@?$c_p@D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$I@H@?$c_p@D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$I@D@?$c_p@J@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v51, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v51, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$I@D@?$c_p@J@@QEAA@D@Z" = comdat any

