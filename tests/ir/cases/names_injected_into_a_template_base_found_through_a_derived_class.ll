target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 1, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 2, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 3, ptr %v32, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v32, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca [8 x i8], align 8
  %t0 = load atomic i32, ptr @"static.63.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.63.0.guard")
  %t4 = load atomic i32, ptr @"static.63.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v63 = getelementptr inbounds i8, ptr @"static.63.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 7, ptr %v63, align 4
  call void @_Init_thread_footer(ptr @"static.63.0.guard")
  br label %L3
L3:
  %t6 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t7 = call ptr @"??0?$Base@UOrtSession@@@detail@Ort@@QEAA@PEAUOrtSession@@@Z"(ptr %t6, ptr @"static.63.0")
  store ptr %t6, ptr %v64, align 8
  %t8 = load ptr, ptr %v64, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v65, align 4
  %t11 = call ptr @"??0?$Base@UOrtSession@@@detail@Ort@@QEAA@PEAUOrtSession@@@Z"(ptr %v66, ptr @"static.63.0")
  %t12 = load i32, ptr %v65, align 4
  %t13 = load ptr, ptr %v66, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?run1@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$Base@UOrtSession@@@detail@Ort@@QEAA@PEAUOrtSession@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@UOrtSession@@@detail@Ort@@QEAA@PEAUOrtSession@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"static.63.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.63.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

