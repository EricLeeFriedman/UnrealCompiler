target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v29, i64 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 5, ptr %t7, align 4
  %t8 = call i32 @"?Execute@C@@QEAAHXZ"(ptr %v29)
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?Execute@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v27, align 8
  %t7 = load ptr, ptr %v27, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v26, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v26, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v26, align 4
  ret i32 %t13
}

$"?Execute@C@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

