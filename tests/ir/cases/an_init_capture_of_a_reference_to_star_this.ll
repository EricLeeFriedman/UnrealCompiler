target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  store i32 5, ptr %v23, align 4
  %t0 = call i32 @"?Go@S@@QEAAHXZ"(ptr %v23)
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v19, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v20, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v19, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v20, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?Go@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %v19, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  call void @"??$Visit@V<lambda_1>@?0??Go@S@@QEAAHXZ@@S@@QEAAXV<lambda_1>@?0??Go@0@QEAAHXZ@@Z"(ptr %t0, ptr %m0)
  %t5 = load i32, ptr %v19, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?Go@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Visit@V<lambda_1>@?0??Go@S@@QEAAHXZ@@S@@QEAAXV<lambda_1>@?0??Go@0@QEAAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  call void @"lambda.0"(ptr %t0, i32 2)
  %t1 = load ptr, ptr %v15, align 8
  call void @"lambda.0"(ptr %t1, i32 3)
  ret void
}

$"??$Visit@V<lambda_1>@?0??Go@S@@QEAAHXZ@@S@@QEAAXV<lambda_1>@?0??Go@0@QEAAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

