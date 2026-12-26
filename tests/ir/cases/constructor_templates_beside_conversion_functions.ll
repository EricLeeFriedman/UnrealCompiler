target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = internal global i32 0, align 4

@"?g_derived@@3UDerived@@A" = internal global [1 x i8] c"\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  store i32 0, ptr @"?h@@3HA", align 4
  call void @"??BByValue@@QEBA?AUDerived@@XZ"(ptr %v35, ptr sret([1 x i8]) align 1 %m0)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0UDerived@@@Holder@@QEAA@UDerived@@@Z"(ptr %v37, i8 %t0)
  call void @"?note@@YAXH@Z"(i32 4)
  %t2 = call ptr @"??BByReference@@QEBAAEBUDerived@@XZ"(ptr %v36)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call ptr @"??$?0UDerived@@@Holder@@QEAA@UDerived@@@Z"(ptr %v38, i8 %t3)
  call void @"?note@@YAXH@Z"(i32 4)
  %t5 = call ptr @"??BByReference@@QEBAAEBUDerived@@XZ"(ptr %v36)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"?which@@YAHUDerived@@@Z"(i8 %t6)
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t8
}

define linkonce_odr dso_local void @"??BByValue@@QEBA?AUDerived@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  ret void
}

$"??BByValue@@QEBA?AUDerived@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDerived@@@Holder@@QEAA@UDerived@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v18, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UDerived@@@Holder@@QEAA@UDerived@@@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??BByReference@@QEBAAEBUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret ptr @"?g_derived@@3UDerived@@A"
}

$"??BByReference@@QEBAAEBUDerived@@XZ" = comdat any

define internal i32 @"?which@@YAHUDerived@@@Z"(i8 %a0) {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  ret i32 2
}

