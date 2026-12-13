target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?bytes@@YAHPEBX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i64, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i64, align 8
  store ptr %a0, ptr %v14, align 8
  store i64 %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %v17, align 8
  store i32 0, ptr %v18, align 4
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v19, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %v19, align 8
  %t3 = load i64, ptr %v15, align 8
  %t4 = icmp ult i64 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v18, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %v17, align 8
  %t8 = load i64, ptr %v19, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  store i32 %t12, ptr %v18, align 4
  br label %L3
L3:
  %t13 = load i64, ptr %v19, align 8
  %t14 = add i64 %t13, 1
  store i64 %t14, ptr %v19, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v18, align 4
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?bytes@@YAHPEBX_K@Z"(ptr @.str.0, i64 4)
  %t1 = call i32 @"?bytes@@YAHPEBX_K@Z"(ptr @.str.1, i64 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?g@S@@QEAAHXZ"(ptr %v28)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?g@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"?Add@S@@SAHH@Z", ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call i32 %t0(i32 4)
  ret i32 %t1
}

$"?g@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Add@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Add@S@@SAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"tesc", align 4

@.str.1 = private unnamed_addr constant [2 x i8] c"\02\00", align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

