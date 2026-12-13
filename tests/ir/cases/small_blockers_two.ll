target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?assumed@@YAPEAHPEAH@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  %v31 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 3, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 0, ptr %v29, align 4
  store i32 5, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr %v30, ptr %v31, align 8
  %t0 = call zeroext i1 @"??7Flag@@QEBA_NXZ"(ptr %v28)
  %t1 = call zeroext i1 @"??7Flag@@QEBA_NXZ"(ptr %v29)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %v28)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %v29)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = call ptr @"??BPtr@@QEBAPEAHXZ"(ptr %v31)
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?once@@YAHH@Z"(i32 10)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?once@@YAHH@Z"(i32 50)
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  %t23 = call ptr @"?assumed@@YAPEAHPEAH@Z"(ptr %v30)
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define linkonce_odr dso_local zeroext i1 @"??7Flag@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  ret i1 %t2
}

$"??7Flag@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BFlag@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BFlag@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPtr@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BPtr@@QEBAPEAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v24 = getelementptr inbounds i8, ptr @"?first@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v20, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 2
  store i32 %t8, ptr %v24, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA")
  br label %L3
L3:
  %t9 = load i32, ptr @"?calls@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA", align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @"?calls@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA", align 4
  %t11 = load i32, ptr @"?calls@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA", align 4
  %t12 = load i32, ptr @"?first@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?once@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v22, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v22)
  %t2 = call i32 @"lambda.0"(ptr %v22)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?once@@YAHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?calls@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?calls@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?first@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?first@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?0??once@@YAHH@Z@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

