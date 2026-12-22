target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [256 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v27)
  %t1 = call ptr @"??$at@HJ@@YAAEA_PAEAUS@@HJ@Z"(ptr %v27, i32 5, i32 4)
  store i32 7, ptr %t1, align 4
  %t2 = call ptr @"??$at@$$V@@YAAEA_PAEAUS@@@Z"(ptr %v27)
  store i32 3, ptr %t2, align 4
  %t3 = call ptr @"??$at@H@@YAAEA_PAEAUS@@H@Z"(ptr %v27, i32 9)
  store i32 4, ptr %t3, align 4
  %t4 = sext i32 37 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v27, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v27, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = sext i32 9 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v27, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 256, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$at@HJ@@YAAEA_PAEAUS@@HJ@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v29, align 4
  store i32 %a2, ptr %v30, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = call ptr @"??AS@@QEAAAEAHHJ@Z"(ptr %t0, i32 %t1, i32 %t2)
  ret ptr %t3
}

$"??$at@HJ@@YAAEA_PAEAUS@@HJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$at@$$V@@YAAEA_PAEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call ptr @"??AS@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"??$at@$$V@@YAAEA_PAEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$at@H@@YAAEA_PAEAUS@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t0, i32 %t1)
  ret ptr %t2
}

$"??$at@H@@YAAEA_PAEAUS@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??AS@@QEAAAEAHHJ@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = mul nsw i32 %t2, 8
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"??AS@@QEAAAEAHHJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??AS@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??AS@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AS@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v15, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AS@@QEAAAEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

