target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 5, ptr %v19, align 4
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = call ptr @"??0Draw@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call zeroext i1 @"??RDraw@@QEAA_NAEAH@Z"(ptr %m0, ptr %v20)
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v21, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v21, align 4
  br label %L1
L3:
  %t5 = load i32, ptr %v19, align 4
  %t6 = add nsw i32 %t5, 10
  %t7 = call ptr @"??0Draw@@QEAA@H@Z"(ptr %m1, i32 %t6)
  %t8 = call zeroext i1 @"??RDraw@@QEAA_NAEAH@Z"(ptr %m1, ptr %v20)
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = load i32, ptr %v21, align 4
  %t10 = add nsw i32 %t9, 100
  store i32 %t10, ptr %v21, align 4
  br label %L5
L5:
  br label %L6
L6:
  %t11 = load i32, ptr %v19, align 4
  %t12 = add nsw i32 %t11, 5
  %t13 = call ptr @"??0Draw@@QEAA@H@Z"(ptr %m2, i32 %t12)
  %t14 = call zeroext i1 @"??RDraw@@QEAA_NAEAH@Z"(ptr %m2, ptr %v20)
  br i1 %t14, label %L7, label %L9
L7:
  %t15 = load i32, ptr %v21, align 4
  %t16 = add nsw i32 %t15, 10
  store i32 %t16, ptr %v21, align 4
  br label %L8
L8:
  br label %L6
L9:
  %t17 = load i32, ptr %v21, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr %v20, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Draw@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Draw@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??RDraw@@QEAA_NAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp slt i32 %t3, %t5
  ret i1 %t6
}

$"??RDraw@@QEAA_NAEAH@Z" = comdat any

