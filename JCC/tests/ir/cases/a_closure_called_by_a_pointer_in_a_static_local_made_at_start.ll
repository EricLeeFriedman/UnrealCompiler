target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??RFn@@QEAAHXZ"(ptr @"static.27.0")
  %t1 = call i32 @"??RFn@@QEAAHXZ"(ptr @"static.28.1")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??RFn@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call i32 %t1(ptr %t3)
  ret i32 %t4
}

$"??RFn@@QEAAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 3
}

define linkonce_odr dso_local i32 @"??$call_@V<lambda_1>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  store ptr %t0, ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 @"lambda.0"(ptr %t1)
  ret i32 %t2
}

$"??$call_@V<lambda_1>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 40
}

define linkonce_odr dso_local i32 @"??$call_@V<lambda_2>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  store ptr %t0, ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 @"lambda.1"(ptr %t1)
  ret i32 %t2
}

$"??$call_@V<lambda_2>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z" = comdat any

@"static.27.0" = internal global <{ ptr, [8 x i8] }> <{ ptr @"??$call_@V<lambda_1>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"static.28.1" = internal global <{ ptr, [8 x i8] }> <{ ptr @"??$call_@V<lambda_2>@?1??run@@YAHXZ@@Fn@@SAHPEAX@Z", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

