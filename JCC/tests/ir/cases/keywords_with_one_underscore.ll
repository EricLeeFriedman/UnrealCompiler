target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?member@@3PEQLater@@HEQ1@" = dso_local global i32 4294967295, align 4

define internal void @"?fin$0@0@left@@YAHPEAH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?left@@YAHPEAH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define dso_local i32 @"?left@@YAHPEAH@Z"(ptr %a0) personality ptr @__C_specific_handler {
L0:
  %v19 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v21)
  store ptr %a0, ptr %v19, align 8
  store i32 0, ptr %v21, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  store i32 1, ptr %v21, align 4
  %t0 = load ptr, ptr %v19, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L3, label %L4
L3:
  br label %L1
L4:
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v21, align 4
  br label %L1
L1:
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@left@@YAHPEAH@Z"(i8 noundef 0, ptr noundef %t4)
  %t5 = load i32, ptr %v21, align 4
  ret i32 %t5
}

define dso_local i32 @"?sum@@YAHPEIBHPEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  store ptr %a2, ptr %v24, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v24, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 4
  store i32 5, ptr %v27, align 4
  store ptr %v27, ptr %v28, align 8
  store i32 6, ptr %v29, align 4
  store i32 4, ptr @"?member@@3PEQLater@@HEQ1@", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  store i32 1, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %v28, align 8
  %t2 = call i32 @"?left@@YAHPEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"?left@@YAHPEAH@Z"(ptr null)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?twice@@YAHH@Z"(i32 3)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?sum@@YAHPEIBHPEAH1@Z"(ptr %v27, ptr %v29, ptr %v27)
  %t9 = add nsw i32 %t7, %t8
  %t10 = trunc i64 8 to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr @"?member@@3PEQLater@@HEQ1@", align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %v30, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) alwaysinline comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@@YAHH@Z" = comdat any

declare i32 @__C_specific_handler(...)

declare ptr @llvm.localaddress()

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare void @llvm.localescape(...)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

