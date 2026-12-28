target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?adopt@@3Uadopt_t@@B" = comdat any

@"?adopt@@3Uadopt_t@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$Lock@$$V@@QEAA@Uadopt_t@@@Z"(ptr %v31, i8 %t0)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??0?$Lock@UM@@U1@@@QEAA@Uadopt_t@@AEAUM@@1@Z"(ptr %v32, i8 %t2, ptr %v29, ptr %v30)
  %t4 = call ptr @"??0?$Lock@UM@@@@QEAA@AEAUM@@@Z"(ptr %v33, ptr %v29)
  %t5 = load i32, ptr %v31, align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = load i32, ptr %v32, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v33, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0?$Lock@$$V@@QEAA@Uadopt_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 100 to i64
  %t3 = add i64 %t2, 0
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Lock@$$V@@QEAA@Uadopt_t@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lock@UM@@U1@@@QEAA@Uadopt_t@@AEAUM@@1@Z"(ptr %this, i8 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  store ptr %a1, ptr %v35, align 8
  store ptr %a2, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 100 to i64
  %t3 = add i64 %t2, 2
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Lock@UM@@U1@@@QEAA@Uadopt_t@@AEAUM@@1@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lock@UM@@@@QEAA@AEAUM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Lock@UM@@@@QEAA@AEAUM@@@Z" = comdat any

