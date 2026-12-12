target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local zeroext i1 @"?ask@@YA_NPEBUSecond@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call zeroext i1 %t3(ptr %t0)
  ret i1 %t4
}

define dso_local i32 @"?statics@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.35.0.guard")
  %t4 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v35 = getelementptr inbounds i8, ptr @"static.35.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 100, ptr %v35, align 4
  %t6 = getelementptr inbounds i8, ptr %v35, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 4, i1 false)
  store i32 200, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v35, i64 8
  %t8 = getelementptr inbounds i8, ptr %v35, i64 12
  %t9 = getelementptr inbounds i8, ptr %v35, i64 16
  %t10 = getelementptr inbounds i8, ptr %v35, i64 20
  %t11 = getelementptr inbounds i8, ptr %v35, i64 24
  %t12 = getelementptr inbounds i8, ptr %v35, i64 28
  %t13 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.35.0.guard")
  br label %L3
L3:
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"static.35.0", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = load i32, ptr %v33, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca [32 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  store ptr @"??_7Holder@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %m0, align 8
  %t3 = icmp ult i64 %t2, 12
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = mul i64 %t2, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = add i64 %t2, 1
  store i64 %t6, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t0, ptr %v37, align 8
  store i32 0, ptr %v38, align 4
  br label %L4
L4:
  %t7 = load i32, ptr %v38, align 4
  %t8 = icmp slt i32 %t7, 12
  br i1 %t8, label %L5, label %L7
L5:
  %t9 = load i32, ptr %v38, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = load ptr, ptr %v37, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %v38, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  store i32 %t10, ptr %t16, align 4
  br label %L6
L6:
  %t17 = load i32, ptr %v38, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v38, align 4
  br label %L4
L7:
  %t19 = load ptr, ptr %v37, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L8, label %L9
L8:
  %t21 = load ptr, ptr %t19, align 8
  %t22 = getelementptr inbounds ptr, ptr %t21, i64 0
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call ptr %t23(ptr %t19, i32 1)
  br label %L9
L9:
  store ptr @"??_7First@@6B@", ptr %v39, align 8
  %t25 = getelementptr inbounds i8, ptr %v39, i64 16
  store ptr @"??_7Second@@6B@", ptr %t25, align 8
  store ptr @"??_7Both@@6BFirst@@@", ptr %v39, align 8
  %t26 = getelementptr inbounds i8, ptr %v39, i64 16
  store ptr @"??_7Both@@6BSecond@@@", ptr %t26, align 8
  %t27 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 2, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v39, i64 24
  store i32 2, ptr %t28, align 4
  %t29 = load i32, ptr @"?ended@@3HA", align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = icmp eq ptr %v39, null
  %t32 = getelementptr inbounds i8, ptr %v39, i64 16
  %t33 = select i1 %t31, ptr null, ptr %t32
  %t34 = call zeroext i1 @"?ask@@YA_NPEBUSecond@@@Z"(ptr %t33)
  br i1 %t34, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t35 = phi i32 [ 1, %L10 ], [ 0, %L11 ]
  %t36 = add nsw i32 %t30, %t35
  %t37 = call i32 @"?statics@@YAHH@Z"(i32 0)
  %t38 = mul nsw i32 %t37, 1000
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define internal void @"static.end.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 8, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ne i64 %t0, 0
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = sub i64 %t0, 1
  store i64 %t2, ptr %m0, align 8
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"static.35.0", i64 %t3
  call void @"??1Part@@QEAA@XZ"(ptr %t4)
  br label %L1
L3:
  ret void
}

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

@"??_7Holder@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GHolder@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Holder@@6B@" = comdat any

@"??_7First@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?ready@First@@UEBA_NXZ"], comdat, align 8

$"??_7First@@6B@" = comdat any

@"??_7Second@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?ready@Second@@UEBA_NXZ"], comdat, align 8

$"??_7Second@@6B@" = comdat any

@"??_7Both@@6BFirst@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?ready@Both@@UEBA_NXZ"], comdat, align 8

$"??_7Both@@6BFirst@@@" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ready@Both@@WBA@EBA_NXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call zeroext i1 @"?ready@Both@@UEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

$"?ready@Both@@WBA@EBA_NXZ" = comdat any

@"??_7Both@@6BSecond@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?ready@Both@@WBA@EBA_NXZ"], comdat, align 8

$"??_7Both@@6BSecond@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GHolder@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Holder@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GHolder@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ready@First@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?ready@First@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ready@Second@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?ready@Second@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ready@Both@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = icmp sgt i32 %t6, 3
  ret i1 %t7
}

$"?ready@Both@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1Holder@@UEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Holder@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 12, ptr %m0, align 8
  br label %L2
L2:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ne i64 %t3, 0
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = sub i64 %t3, 1
  store i64 %t5, ptr %m0, align 8
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  call void @"??1Part@@QEAA@XZ"(ptr %t7)
  br label %L2
L4:
  ret void
}

$"??1Holder@@UEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"static.35.0" = internal global [32 x i8] zeroinitializer, align 4

@"static.35.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

