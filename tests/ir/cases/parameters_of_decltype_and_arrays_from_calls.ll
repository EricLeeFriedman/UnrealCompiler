target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?AllocHook@Private@Trace@UE@@3P6APEAX_KI@ZEA" = dso_local global ptr null, align 8

@"?FreeHook@Private@Trace@UE@@3P6AXPEAX_K@ZEA" = dso_local global ptr null, align 8

define dso_local void @"?SetHooks@Private@Trace@UE@@YAXP6APEAX_KI@ZP6AXPEAX0@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr @"?AllocHook@Private@Trace@UE@@3P6APEAX_KI@ZEA", align 8
  %t1 = load ptr, ptr %v22, align 8
  store ptr %t1, ptr @"?FreeHook@Private@Trace@UE@@3P6AXPEAX_K@ZEA", align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 2
  %v50 = alloca [16 x i8], align 8
  %t0 = call i32 @"?Arrays@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 312
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sub nsw i32 0, 1
  ret i32 %t2
L2:
  call void @"?SetHooks@Private@Trace@UE@@YAXP6APEAX_KI@ZP6AXPEAX0@Z@Z"(ptr @"?A@Private@Trace@UE@@YAPEAX_KI@Z", ptr @"?F@Private@Trace@UE@@YAXPEAX_K@Z")
  %t3 = shl i32 3, 8
  %t4 = sext i32 %t3 to i64
  %t5 = or i64 2, %t4
  %t6 = trunc i64 %t5 to i16
  store i16 %t6, ptr %v49, align 2
  %t7 = getelementptr inbounds i8, ptr %v49, i64 2
  %t8 = trunc i32 7 to i16
  store i16 %t8, ptr %t7, align 2
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store ptr null, ptr %v50, align 8
  %t9 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 5, ptr %t9, align 4
  %t10 = load ptr, ptr @"?AllocHook@Private@Trace@UE@@3P6APEAX_KI@ZEA", align 8
  %t11 = sext i32 3 to i64
  %t12 = call ptr %t10(i64 %t11, i32 0)
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = trunc i64 %t13 to i32
  %t15 = load i16, ptr %v49, align 2
  %t16 = zext i16 %t15 to i32
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t14, %t17
  %t19 = call i32 @"?Sum@Ring@Private@Trace@UE@@QEAAHXZ"(ptr %v50)
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local void @"?Mk@@YA?AUFR2@@H@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr null, ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  %t1 = load i32, ptr %v55, align 4
  store i32 %t1, ptr %t0, align 4
  ret void
}

define dso_local ptr @"?Ref@@YAAEBUFR2@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.58.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.58.0.guard")
  %t4 = load atomic i32, ptr @"static.58.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v58 = getelementptr inbounds i8, ptr @"static.58.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  store ptr null, ptr %v58, align 8
  %t6 = getelementptr inbounds i8, ptr %v58, i64 8
  store i32 9, ptr %t6, align 4
  call void @_Init_thread_footer(ptr @"static.58.0.guard")
  br label %L3
L3:
  ret ptr @"static.58.0"
}

define dso_local i32 @"?Arrays@@YAHXZ"() {
L0:
  %v60 = alloca [3 x [16 x i8]], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 48, i1 false)
  call void @"?Mk@@YA?AUFR2@@H@Z"(ptr sret([16 x i8]) align 8 %v60, i32 1)
  %t0 = getelementptr inbounds i8, ptr %v60, i64 16
  call void @"?Mk@@YA?AUFR2@@H@Z"(ptr sret([16 x i8]) align 8 %t0, i32 2)
  %t1 = getelementptr inbounds i8, ptr %v60, i64 32
  %t2 = call ptr @"?Ref@@YAAEBUFR2@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = udiv i64 48, 16
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %v60, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %v60, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t11, %t16
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 16
  %t20 = getelementptr inbounds i8, ptr %v60, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define internal ptr @"?A@Private@Trace@UE@@YAPEAX_KI@Z"(i64 %a0, i32 %a1) {
L0:
  %v24 = alloca i64, align 8
  %v25 = alloca i32, align 4
  store i64 %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load i64, ptr %v24, align 8
  %t1 = inttoptr i64 %t0 to ptr
  ret ptr %t1
}

define internal void @"?F@Private@Trace@UE@@YAXPEAX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i64, align 8
  store ptr %a0, ptr %v27, align 8
  store i64 %a1, ptr %v28, align 8
  ret void
}

define linkonce_odr dso_local i32 @"?Sum@Ring@Private@Trace@UE@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca [2 x [16 x i8]], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?Back@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %v45)
  %t1 = getelementptr inbounds i8, ptr %v45, i64 16
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?Front@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ"(ptr %t2, ptr sret([16 x i8]) align 8 %t1)
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %v45, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 16
  %t10 = getelementptr inbounds i8, ptr %v45, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

$"?Sum@Ring@Private@Trace@UE@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Back@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

$"?Back@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ" = comdat any

define linkonce_odr dso_local void @"?Front@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  ret void
}

$"?Front@Ring@Private@Trace@UE@@QEBA?AUFR@234@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.58.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.58.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

