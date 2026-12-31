target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?to_name@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.20.0.guard")
  %t4 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v20 = getelementptr inbounds i8, ptr @"static.20.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  %t6 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v20, i32 1)
  %t7 = getelementptr inbounds i8, ptr %v20, i64 4
  %t8 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %t7, ptr @.str.0)
  %t9 = getelementptr inbounds i8, ptr %v20, i64 8
  %t10 = call ptr @"??0Name@@QEAA@H@Z"(ptr %t9, i32 7)
  call void @_Init_thread_footer(ptr @"static.20.0.guard")
  br label %L3
L3:
  %t11 = load i32, ptr %v18, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr @"static.20.0", i64 %t13
  %t15 = load i32, ptr %t14, align 4
  ret i32 %t15
}

define dso_local i64 @"?word_of@@YA_KUView@@@Z"(i64 %a0) {
L0:
  %v37 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v37, align 8
  %t0 = call ptr @"??0View@@QEAA@W4ENoInit@@@Z"(ptr %v39, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %v37, i64 8, i1 false)
  %t1 = load i64, ptr %v39, align 8
  ret i64 %t1
}

define dso_local i32 @"?d2@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?default_check@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

define dso_local i32 @"?make@@YA?AUStrided@@II@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 2
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v85, align 4
  %t1 = trunc i32 %t0 to i16
  store i16 %t1, ptr %m0, align 2
  %t2 = getelementptr inbounds i8, ptr %m0, i64 2
  %t3 = load i32, ptr %v86, align 4
  %t4 = udiv i32 %t3, 8
  %t5 = trunc i32 %t4 to i16
  store i16 %t5, ptr %t2, align 2
  %t6 = load i32, ptr %m0, align 2
  ret i32 %t6
}

define dso_local i32 @"?local_cast@@YAHI@Z"(i32 %a0) {
L0:
  %v88 = alloca i32, align 4
  %v90 = alloca i64, align 8
  store i32 %a0, ptr %v88, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v90, align 8
  %t1 = load i32, ptr %v88, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = sext i32 1 to i64
  %t4 = ashr i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v92 = alloca [8 x i8], align 8
  %v93 = alloca [4 x i8], align 2
  %t0 = call ptr @"??0View@@QEAA@XZ"(ptr %v92)
  %t1 = call i32 @"?make@@YA?AUStrided@@II@Z"(i32 3, i32 40)
  store i32 %t1, ptr %v93, align 2
  %t2 = call i32 @"?to_name@@YAHH@Z"(i32 0)
  %t3 = call i32 @"?to_name@@YAHH@Z"(i32 1)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?to_name@@YAHH@Z"(i32 2)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v92, i64 8, i1 false)
  %t9 = load i64, ptr %m0, align 8
  %t10 = call i64 @"?word_of@@YA_KUView@@@Z"(i64 %t9)
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t8, %t12
  %t14 = call i32 @"??$pick@PEQS@@I@@YAHPEQS@@I@Z"(i32 0)
  %t15 = mul nsw i32 %t14, 7
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$pick@P8S@@EAAHH@Z@@YAHP8S@@EAAHH@Z@Z"(ptr @"?f@S@@QEAAHH@Z")
  %t18 = mul nsw i32 %t17, 11
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?d2@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 13
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?default_check@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 17
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i16, ptr %v93, align 2
  %t27 = zext i16 %t26 to i32
  %t28 = mul nsw i32 %t27, 19
  %t29 = add nsw i32 %t25, %t28
  %t30 = getelementptr inbounds i8, ptr %v93, i64 2
  %t31 = load i16, ptr %t30, align 2
  %t32 = zext i16 %t31 to i32
  %t33 = mul nsw i32 %t32, 23
  %t34 = add nsw i32 %t29, %t33
  %t35 = call i32 @"?local_cast@@YAHI@Z"(i32 9)
  %t36 = mul nsw i32 %t35, 29
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  %t3 = mul nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@W4ENoInit@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0View@@QEAA@W4ENoInit@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 5 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0View@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@PEQS@@I@@YAHPEQS@@I@Z"(i32 %a0) comdat {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 2
}

$"??$pick@PEQS@@I@@YAHPEQS@@I@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  ret i32 %t0
}

$"?f@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@P8S@@EAAHH@Z@@YAHP8S@@EAAHH@Z@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret i32 1
}

$"??$pick@P8S@@EAAHH@Z@@YAHP8S@@EAAHH@Z@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@"static.20.0" = internal global [12 x i8] zeroinitializer, align 4

@"static.20.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

