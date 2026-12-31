target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca i32, align 4
  store i32 0, ptr %v44, align 4
  %t0 = call ptr @"??$Get@M@@YAAEBUDesc@@XZ"()
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = zext i8 1 to i32
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = call ptr @"??$Get@M@@YAAEBUDesc@@XZ"()
  %t7 = getelementptr inbounds i8, ptr %t6, i64 32
  %t8 = load i8, ptr %t7, align 1
  %t9 = zext i8 %t8 to i32
  %t10 = zext i8 0 to i32
  %t11 = icmp eq i32 %t9, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load i32, ptr %v44, align 4
  %t14 = or i32 %t13, 1
  store i32 %t14, ptr %v44, align 4
  br label %L4
L4:
  %t15 = call ptr @"??$Get@N@@YAAEBUDesc@@XZ"()
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i8, ptr %t16, align 1
  %t18 = zext i8 %t17 to i32
  %t19 = zext i8 2 to i32
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = call ptr @"??$Get@N@@YAAEBUDesc@@XZ"()
  %t22 = getelementptr inbounds i8, ptr %t21, i64 32
  %t23 = load i8, ptr %t22, align 1
  %t24 = zext i8 %t23 to i32
  %t25 = zext i8 1 to i32
  %t26 = icmp eq i32 %t24, %t25
  br label %L6
L6:
  %t27 = phi i1 [ false, %L4 ], [ %t26, %L5 ]
  br i1 %t27, label %L7, label %L8
L7:
  %t28 = call ptr @"??$Get@N@@YAAEBUDesc@@XZ"()
  %t29 = call ptr @"??$Get@N@@YAAEBUDesc@@XZ"()
  %t30 = icmp eq ptr %t28, %t29
  br label %L8
L8:
  %t31 = phi i1 [ false, %L6 ], [ %t30, %L7 ]
  br i1 %t31, label %L9, label %L10
L9:
  %t32 = load i32, ptr %v44, align 4
  %t33 = or i32 %t32, 2
  store i32 %t33, ptr %v44, align 4
  br label %L10
L10:
  %t34 = call ptr @"??$Get@M@@YAAEBUDesc@@XZ"()
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = icmp eq ptr %t36, null
  br i1 %t37, label %L11, label %L12
L11:
  %t38 = load i32, ptr @"?ended@@3HA", align 4
  %t39 = icmp eq i32 %t38, 0
  br label %L12
L12:
  %t40 = phi i1 [ false, %L10 ], [ %t39, %L11 ]
  br i1 %t40, label %L13, label %L14
L13:
  %t41 = load i32, ptr %v44, align 4
  %t42 = or i32 %t41, 4
  store i32 %t42, ptr %v44, align 4
  br label %L14
L14:
  %t43 = load i32, ptr %v44, align 4
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??$Get@M@@YAAEBUDesc@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v40 = getelementptr inbounds i8, ptr @"?TypedDesc@?1???$Get@M@@YAAEBUDesc@@XZ@4U1@B", i64 0
  %t6 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?TypedDesc@?1???$Get@M@@YAAEBUDesc@@XZ@4U1@B"
}

$"??$Get@M@@YAAEBUDesc@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@N@@YAAEBUDesc@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v42 = getelementptr inbounds i8, ptr @"?TypedDesc@?1???$Get@N@@YAAEBUDesc@@XZ@4U1@B", i64 0
  %t6 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?TypedDesc@?1???$Get@N@@YAAEBUDesc@@XZ@4U1@B"
}

$"??$Get@N@@YAAEBUDesc@@XZ" = comdat any

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?TypedDesc@?1???$Get@M@@YAAEBUDesc@@XZ@4U1@B", i64 8
  call void @"??1Arr@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?TypedDesc@?1???$Get@N@@YAAEBUDesc@@XZ@4U1@B", i64 8
  call void @"??1Arr@@QEAA@XZ"(ptr %t0)
  ret void
}

define linkonce_odr dso_local void @"??1Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Arr@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?TypedDesc@?1???$Get@M@@YAAEBUDesc@@XZ@4U1@B" = comdat any

@"?TypedDesc@?1???$Get@M@@YAAEBUDesc@@XZ@4U1@B" = linkonce_odr dso_local global [40 x i8] c"\00\00\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 8

$"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA" = comdat any

@"?$TSS0@?1???$Get@M@@YAAEBUDesc@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?TypedDesc@?1???$Get@N@@YAAEBUDesc@@XZ@4U1@B" = comdat any

@"?TypedDesc@?1???$Get@N@@YAAEBUDesc@@XZ@4U1@B" = linkonce_odr dso_local global [40 x i8] c"\00\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", comdat, align 8

$"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA" = comdat any

@"?$TSS0@?1???$Get@N@@YAAEBUDesc@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

