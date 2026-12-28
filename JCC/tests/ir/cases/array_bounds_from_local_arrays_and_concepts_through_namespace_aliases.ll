target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?count_of@@3UCountFn@@B" = comdat any

@"?count_of@@3UCountFn@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?size@rg@@3UCountFn@@B" = comdat any

@"?size@rg@@3UCountFn@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [4 x [4 x i8]], align 4
  %v46 = alloca [4 x [4 x i8]], align 4
  %v47 = alloca [5 x i32], align 4
  %v48 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0W@@QEAA@H@Z"(ptr %v45, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v45, i64 4
  %t2 = call ptr @"??0W@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v45, i64 8
  %t4 = call ptr @"??0W@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = getelementptr inbounds i8, ptr %v45, i64 12
  %t6 = call ptr @"??0W@@QEAA@H@Z"(ptr %t5, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  %t7 = call ptr @"??0W@@QEAA@H@Z"(ptr %v46, i32 5)
  %t8 = getelementptr inbounds i8, ptr %v46, i64 4
  %t9 = call ptr @"??0W@@QEAA@H@Z"(ptr %t8, i32 6)
  %t10 = getelementptr inbounds i8, ptr %v46, i64 8
  %t11 = call ptr @"??0W@@QEAA@H@Z"(ptr %t10, i32 7)
  %t12 = getelementptr inbounds i8, ptr %v46, i64 12
  %t13 = call ptr @"??0W@@QEAA@H@Z"(ptr %t12, i32 8)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 20, i1 false)
  store i32 9, ptr %v48, align 4
  %t14 = sext i32 3 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v46, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = trunc i64 20 to i32
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v48, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"??$width@F@Table@@SAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$width@F@Table@@SAHXZ"() comdat {
L0:
  %v43 = alloca [3 x i16], align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v43, i8 0, i64 6, i1 false)
  %t0 = trunc i64 6 to i32
  ret i32 %t0
}

$"??$width@F@Table@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

