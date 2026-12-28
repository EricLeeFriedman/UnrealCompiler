target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  store i32 4, ptr %m0, align 4
  %t0 = call ptr @"??0?$Var@H@@QEAA@PEBDAEBH@Z"(ptr %v34, ptr @.str.0, ptr %m0)
  %t1 = call i32 @"?get@?$Var@H@@QEBAHXZ"(ptr %v34)
  ret i32 %t1
}

define weak_odr dso_local dllexport ptr @"??0?$Var@H@@QEAA@PEBDAEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v22, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Var@H@@QEAA@PEBDAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Var@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?get@?$Var@H@@QEBAHXZ" = comdat any

define weak_odr dso_local float @"?get@?$Var@M@@QEBAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = sitofp i32 2 to float
  %t3 = fmul float %t1, %t2
  ret float %t3
}

$"?get@?$Var@M@@QEBAMXZ" = comdat any

define weak_odr dso_local i32 @"?other@?$Var@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?other@?$Var@H@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

