target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.33.0", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"static.33.0", align 4
  %t2 = load i32, ptr @"static.33.0", align 4
  %t3 = getelementptr inbounds i8, ptr @"static.33.0", i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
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
  %t6 = call ptr @"??0Q@@QEAA@HPEBD@Z"(ptr %v35, i32 3, ptr @.str.0)
  %t7 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.35.0.guard")
  br label %L3
L3:
  %t8 = load i32, ptr @"static.35.0", align 4
  %t9 = getelementptr inbounds i8, ptr @"static.35.0", i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t8, %t14
  %t16 = getelementptr inbounds i8, ptr @"static.36.0", i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.39.0.guard")
  %t4 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v39 = getelementptr inbounds i8, ptr @"static.39.0", i64 0
  %t6 = load i32, ptr %v37, align 4
  %t7 = call ptr @"??0R@@QEAA@H@Z"(ptr %v39, i32 %t6)
  call void @_Init_thread_footer(ptr @"static.39.0.guard")
  br label %L3
L3:
  %t8 = load i32, ptr @"static.39.0", align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  store i32 0, ptr %v45, align 4
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 13
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?f@@YAHXZ"()
  %t3 = icmp eq i32 %t2, 23
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr %v45, align 4
  %t6 = or i32 %t5, 1
  store i32 %t6, ptr %v45, align 4
  br label %L4
L4:
  %t7 = call i32 @"?g@@YAHXZ"()
  %t8 = sext i8 121 to i32
  %t9 = add nsw i32 3, %t8
  %t10 = add nsw i32 %t9, 5
  %t11 = icmp eq i32 %t7, %t10
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load i32, ptr %v45, align 4
  %t13 = or i32 %t12, 2
  store i32 %t13, ptr %v45, align 4
  br label %L6
L6:
  %t14 = call i32 @"?h@@YAHH@Z"(i32 7)
  %t15 = icmp eq i32 %t14, 7
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = call i32 @"?h@@YAHH@Z"(i32 9)
  %t17 = icmp eq i32 %t16, 7
  br label %L8
L8:
  %t18 = phi i1 [ false, %L6 ], [ %t17, %L7 ]
  br i1 %t18, label %L9, label %L10
L9:
  %t19 = load i32, ptr @"?made@@3HA", align 4
  %t20 = icmp eq i32 %t19, 1
  br label %L10
L10:
  %t21 = phi i1 [ false, %L8 ], [ %t20, %L9 ]
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v45, align 4
  %t23 = or i32 %t22, 4
  store i32 %t23, ptr %v45, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$t@D@@YAHXZ"()
  %t25 = icmp eq i32 %t24, 1
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = call i32 @"??$t@H@@YAHXZ"()
  %t27 = icmp eq i32 %t26, 4
  br label %L14
L14:
  %t28 = phi i1 [ false, %L12 ], [ %t27, %L13 ]
  br i1 %t28, label %L15, label %L16
L15:
  %t29 = call i32 @"??$t@D@@YAHXZ"()
  %t30 = icmp eq i32 %t29, 1
  br label %L16
L16:
  %t31 = phi i1 [ false, %L14 ], [ %t30, %L15 ]
  br i1 %t31, label %L17, label %L18
L17:
  %t32 = load i32, ptr @"?made@@3HA", align 4
  %t33 = icmp eq i32 %t32, 3
  br label %L18
L18:
  %t34 = phi i1 [ false, %L16 ], [ %t33, %L17 ]
  br i1 %t34, label %L19, label %L20
L19:
  %t35 = load i32, ptr %v45, align 4
  %t36 = or i32 %t35, 8
  store i32 %t36, ptr %v45, align 4
  br label %L20
L20:
  %t37 = load i32, ptr %v45, align 4
  ret i32 %t37
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Q@@QEAA@XZ"(ptr @"static.35.0")
  ret void
}

define linkonce_odr dso_local ptr @"??0Q@@QEAA@HPEBD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v24, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Q@@QEAA@HPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0R@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$t@D@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$t@D@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$t@D@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?r@?1???$t@D@@YAHXZ@4UR@@A", i64 0
  %t6 = trunc i64 1 to i32
  %t7 = call ptr @"??0R@@QEAA@H@Z"(ptr %v43, i32 %t6)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$t@D@@YAHXZ@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?r@?1???$t@D@@YAHXZ@4UR@@A", align 4
  ret i32 %t8
}

$"??$t@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$t@H@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$t@H@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$t@H@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?r@?1???$t@H@@YAHXZ@4UR@@A", i64 0
  %t6 = trunc i64 4 to i32
  %t7 = call ptr @"??0R@@QEAA@H@Z"(ptr %v43, i32 %t6)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$t@H@@YAHXZ@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?r@?1???$t@H@@YAHXZ@4UR@@A", align 4
  ret i32 %t8
}

$"??$t@H@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@"static.33.0" = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"static.35.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.35.0.guard" = internal global i32 0, align 4

@"static.36.0" = internal constant [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"static.39.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.39.0.guard" = internal global i32 0, align 4

$"?r@?1???$t@D@@YAHXZ@4UR@@A" = comdat any

@"?r@?1???$t@D@@YAHXZ@4UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$t@D@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$t@D@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?r@?1???$t@H@@YAHXZ@4UR@@A" = comdat any

@"?r@?1???$t@H@@YAHXZ@4UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$t@H@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$t@H@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

