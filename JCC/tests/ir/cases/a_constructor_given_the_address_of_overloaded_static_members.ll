target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 8
  %t0 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.52.0.guard")
  %t4 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v52 = getelementptr inbounds i8, ptr @"static.52.0", i64 0
  %t6 = sext i32 1 to i64
  %t7 = call ptr @"??0FC@@QEAA@PEBD_KHPEAU0@P6AHAEBUV@@AEBUN@@@Z@Z"(ptr %v52, ptr @.str.0, i64 %t6, i32 0, ptr null, ptr @"?Construct@Fld@@SAHAEBUV@@AEBUN@@@Z")
  call void @_Init_thread_footer(ptr @"static.52.0.guard")
  br label %L3
L3:
  %t8 = sext i32 2 to i64
  %t9 = call ptr @"??0FC@@QEAA@PEBD_KHPEAU0@P6AHAEBUV@@AEBUN@@@Z@Z"(ptr %v53, ptr @.str.1, i64 %t8, i32 0, ptr null, ptr @"?Construct@Fld@@SAHAEBUV@@AEBUN@@@Z")
  %t10 = load ptr, ptr @"static.52.0", align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t11 = call i32 %t10(ptr %m1, ptr %m0)
  %t12 = load ptr, ptr %v53, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 1, ptr %m3, align 4
  %t13 = call i32 %t12(ptr %m3, ptr %m2)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?Construct@Fld@@SAHAEBUV@@AEBUN@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?Construct@Fld@@SAHAEBUV@@AEBUN@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FC@@QEAA@PEBD_KHPEAU0@P6AHAEBUV@@AEBUN@@@Z@Z"(ptr %this, ptr %a0, i64 %a1, i32 %a2, ptr %a3, ptr %a4) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i64, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i64 %a1, ptr %v27, align 8
  store i32 %a2, ptr %v28, align 4
  store ptr %a3, ptr %v29, align 8
  store ptr %a4, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FC@@QEAA@PEBD_KHPEAU0@P6AHAEBUV@@AEBUN@@@Z@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@"static.52.0" = internal global [8 x i8] zeroinitializer, align 8

@"static.52.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

