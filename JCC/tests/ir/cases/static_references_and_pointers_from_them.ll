target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.18.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.18.2.guard")
  %t4 = load atomic i32, ptr @"static.18.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v18 = getelementptr inbounds i8, ptr @"static.18.2", i64 0
  %t6 = load ptr, ptr @"static.17.1", align 8
  store ptr %t6, ptr %v18, align 8
  call void @_Init_thread_footer(ptr @"static.18.2.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.20.4.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.20.4.guard")
  %t11 = load atomic i32, ptr @"static.20.4.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v20 = getelementptr inbounds i8, ptr @"static.20.4", i64 0
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr @"static.19.3", i64 %t14
  store ptr %t15, ptr %v20, align 8
  call void @_Init_thread_footer(ptr @"static.20.4.guard")
  br label %L6
L6:
  %t16 = load atomic i32, ptr @"static.21.5.guard" unordered, align 4
  %t17 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp sgt i32 %t16, %t18
  br i1 %t19, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.21.5.guard")
  %t20 = load atomic i32, ptr @"static.21.5.guard" unordered, align 4
  %t21 = icmp eq i32 %t20, -1
  br i1 %t21, label %L8, label %L9
L8:
  %v21 = getelementptr inbounds i8, ptr @"static.21.5", i64 0
  %t22 = load ptr, ptr @"static.20.4", align 8
  store ptr %t22, ptr %v21, align 8
  call void @_Init_thread_footer(ptr @"static.21.5.guard")
  br label %L9
L9:
  store i32 5, ptr %v22, align 4
  store ptr %v22, ptr %v24, align 8
  %t23 = load atomic i32, ptr @"static.25.7.guard" unordered, align 4
  %t24 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp sgt i32 %t23, %t25
  br i1 %t26, label %L10, label %L12
L10:
  call void @_Init_thread_header(ptr @"static.25.7.guard")
  %t27 = load atomic i32, ptr @"static.25.7.guard" unordered, align 4
  %t28 = icmp eq i32 %t27, -1
  br i1 %t28, label %L11, label %L12
L11:
  %v25 = getelementptr inbounds i8, ptr @"static.25.7", i64 0
  %t29 = load ptr, ptr %v24, align 8
  store ptr %t29, ptr %v25, align 8
  call void @_Init_thread_footer(ptr @"static.25.7.guard")
  br label %L12
L12:
  %t30 = load ptr, ptr @"static.17.1", align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = load ptr, ptr @"static.18.2", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = load ptr, ptr @"static.21.5", align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = load ptr, ptr @"static.23.6", align 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 8
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"??$g@UD@@@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 8
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$g@UD@@@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v39 = getelementptr inbounds i8, ptr @"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA", i64 0
  %t6 = load ptr, ptr @"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA", align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store ptr %t7, ptr %v39, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA")
  br label %L3
L3:
  %t8 = load ptr, ptr @"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA", align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 4, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr @"?t@?1???$g@UD@@@@YAHXZ@4UD@@A", i64 12
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr @"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$g@UD@@@@YAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.16.0" = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"static.17.1" = internal constant ptr getelementptr inbounds (i8, ptr @"static.16.0", i64 4), align 8

@"static.18.2" = internal global ptr null, align 8

@"static.18.2.guard" = internal global i32 0, align 4

@"static.19.3" = internal global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"static.20.4" = internal global ptr null, align 8

@"static.20.4.guard" = internal global i32 0, align 4

@"static.21.5" = internal global ptr null, align 8

@"static.21.5.guard" = internal global i32 0, align 4

@"static.23.6" = internal constant ptr @"static.16.0", align 8

@"static.25.7" = internal global ptr null, align 8

@"static.25.7.guard" = internal global i32 0, align 4

$"?t@?1???$g@UD@@@@YAHXZ@4UD@@A" = comdat any

@"?t@?1???$g@UD@@@@YAHXZ@4UD@@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 4

$"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA" = comdat any

@"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA" = linkonce_odr dso_local constant ptr getelementptr inbounds (i8, ptr @"?t@?1???$g@UD@@@@YAHXZ@4UD@@A", i64 8), comdat, align 8

$"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA" = comdat any

@"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$g@UD@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

