target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 5, ptr %v22, align 4
  store ptr %v22, ptr %v24, align 8
  %t0 = load atomic i32, ptr @"static.25.7.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.25.7.guard")
  %t4 = load atomic i32, ptr @"static.25.7.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v25 = getelementptr inbounds i8, ptr @"static.25.7", i64 0
  %t6 = load ptr, ptr %v24, align 8
  store ptr %t6, ptr %v25, align 8
  call void @_Init_thread_footer(ptr @"static.25.7.guard")
  br label %L3
L3:
  %t7 = load ptr, ptr @"static.17.1", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr @"static.18.2", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr @"static.21.5", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr @"static.23.6", align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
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
  %t0 = load ptr, ptr @"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$g@UD@@@@YAHXZ@4UD@@A", i64 12
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr @"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$g@UD@@@@YAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.16.0" = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"static.17.1" = internal constant ptr getelementptr inbounds (i8, ptr @"static.16.0", i64 4), align 8

@"static.18.2" = internal global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.16.0", i64 4) }>, align 8

@"static.19.3" = internal global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"static.20.4" = internal constant ptr getelementptr inbounds (i8, ptr @"static.19.3", i64 8), align 8

@"static.21.5" = internal global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.19.3", i64 8) }>, align 8

@"static.23.6" = internal constant ptr @"static.16.0", align 8

@"static.25.7" = internal global ptr null, align 8

@"static.25.7.guard" = internal global i32 0, align 4

$"?t@?1???$g@UD@@@@YAHXZ@4UD@@A" = comdat any

@"?t@?1???$g@UD@@@@YAHXZ@4UD@@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 4

$"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA" = comdat any

@"?c@?1???$g@UD@@@@YAHXZ@4AEAUC@@EA" = linkonce_odr dso_local constant ptr getelementptr inbounds (i8, ptr @"?t@?1???$g@UD@@@@YAHXZ@4UD@@A", i64 8), comdat, align 8

$"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA" = comdat any

@"?py@?1???$g@UD@@@@YAHXZ@4PEAHEA" = linkonce_odr dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?t@?1???$g@UD@@@@YAHXZ@4UD@@A", i64 12) }>, comdat, align 8

