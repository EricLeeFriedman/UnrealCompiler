target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?one@@3V<lambda_1>@0@A" = comdat any

@"?many@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?many@@3V<lambda_1>@0@A" = comdat any

@"?packed@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?packed@@3V<lambda_1>@0@A" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?value@?$Y@$02@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"?count@?$X@$00$01$02@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr @"?one@@3V<lambda_1>@0@A", ptr %v52)
  %t1 = call i32 @"lambda.3"(ptr %v48, i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"lambda.5"(ptr @"?many@@3V<lambda_1>@0@A", ptr %v53)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"lambda.7"(ptr @"?packed@@3V<lambda_1>@0@A", ptr %v54)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?value@?$Y@$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?value@?$Y@$02@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$X@$00$01$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"?count@?$X@$00$01$02@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

