target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?several@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.16.1073741824", align 8
  %t1 = icmp eq ptr %t0, @"static.16.1073741824"
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"static.17.1073741825", align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 3
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"static.18.2", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = icmp eq ptr %t11, @"static.17.1073741825"
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  %t14 = zext i1 %t13 to i32
  ret i32 %t14
}

define dso_local void @"?k@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?m@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t@H@@YAHXZ"()
  %t1 = call i8 @"??$t@D@@YADXZ"()
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v36, align 4
  %t3 = load ptr, ptr @"static.35.6", align 8
  %t4 = load i32, ptr %v36, align 4
  %t5 = sub nsw i32 %t4, 1
  %t6 = call i32 %t3(i32 %t5)
  %t7 = add nsw i32 %t2, %t6
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ %t7, %L1 ], [ 0, %L2 ]
  ret i32 %t8
}

define dso_local i32 @"?rec@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load ptr, ptr @"static.35.6", align 8
  %t1 = call i32 %t0(i32 4)
  ret i32 %t1
}

define dso_local i32 @"?ds@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.49.7.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.49.7.guard")
  %t4 = load atomic i32, ptr @"static.49.7.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v49 = getelementptr inbounds i8, ptr @"static.49.7", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 8, i1 false)
  store ptr @"static.49.7", ptr %v49, align 8
  %t6 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.49.7.guard")
  br label %L3
L3:
  %t7 = load ptr, ptr @"static.49.7", align 8
  %t8 = icmp eq ptr %t7, @"static.49.7"
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"?ct@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.57.8.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.57.8.guard")
  %t4 = load atomic i32, ptr @"static.57.8.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v57 = getelementptr inbounds i8, ptr @"static.57.8", i64 0
  %t6 = call ptr @"??0Ct@@QEAA@XZ"(ptr %v57)
  call void @_Init_thread_footer(ptr @"static.57.8.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.58.9.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.58.9.guard")
  %t11 = load atomic i32, ptr @"static.58.9.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v58 = getelementptr inbounds i8, ptr @"static.58.9", i64 0
  %t13 = call ptr @"??0Ct@@QEAA@PEAU0@@Z"(ptr %v58, ptr @"static.58.9")
  call void @_Init_thread_footer(ptr @"static.58.9.guard")
  br label %L6
L6:
  %t14 = load atomic i32, ptr @"static.59.10.guard" unordered, align 4
  %t15 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp sgt i32 %t14, %t16
  br i1 %t17, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.59.10.guard")
  %t18 = load atomic i32, ptr @"static.59.10.guard" unordered, align 4
  %t19 = icmp eq i32 %t18, -1
  br i1 %t19, label %L8, label %L9
L8:
  %v59 = getelementptr inbounds i8, ptr @"static.59.10", i64 0
  %t20 = call ptr @"??0Ct@@QEAA@PEAU0@@Z"(ptr %v59, ptr @"static.59.10")
  call void @_Init_thread_footer(ptr @"static.59.10.guard")
  br label %L9
L9:
  %t21 = load ptr, ptr @"static.57.8", align 8
  %t22 = icmp eq ptr %t21, @"static.57.8"
  %t23 = load ptr, ptr @"static.58.9", align 8
  %t24 = icmp eq ptr %t23, @"static.58.9"
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 %t22 to i32
  %t28 = add nsw i32 %t27, %t26
  %t29 = load ptr, ptr @"static.59.10", align 8
  %t30 = icmp eq ptr %t29, @"static.59.10"
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 4
  %t33 = add nsw i32 %t28, %t32
  ret i32 %t33
}

define dso_local i32 @"?tl@@YAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.61.11")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.61.11.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v61 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call ptr @llvm.threadlocal.address.p0(ptr @"static.61.11")
  store ptr %t6, ptr %v61, align 8
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.61.11")
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr @llvm.threadlocal.address.p0(ptr @"static.61.11")
  %t10 = icmp eq ptr %t8, %t9
  %t11 = zext i1 %t10 to i32
  ret i32 %t11
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load ptr, ptr @"static.29.1073741836", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?several@@YAHXZ"()
  %t1 = call i32 @"?m@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.1"(ptr @"?g@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?rec@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?in@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?ds@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 10000000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?ct@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 20000000
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?tl@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 3
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Ds@@QEAA@XZ"(ptr @"static.49.7")
  ret void
}

define linkonce_odr dso_local i32 @"??$t@H@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?z@?1???$t@H@@YAHXZ@4UL@@A", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$t@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??$t@D@@YADXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?z@?1???$t@D@@YADXZ@4UL@@A", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = trunc i32 %t2 to i8
  ret i8 %t3
}

$"??$t@D@@YADXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ct@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ct@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ct@@QEAA@PEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ct@@QEAA@PEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?in@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??in@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??in@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??in@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?mm@?1??in@@YAHXZ@4UM@@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 32, i1 false)
  %t6 = getelementptr inbounds i8, ptr @"?mm@?1??in@@YAHXZ@4UM@@A", i64 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t9, ptr %v43, align 8
  %t10 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 12, i1 false)
  store i32 1, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 2, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 3, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v43, i64 24
  store ptr @"?mm@?1??in@@YAHXZ@4UM@@A", ptr %t13, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??in@@YAHXZ@4HA")
  br label %L3
L3:
  %t14 = getelementptr inbounds i8, ptr @"?mm@?1??in@@YAHXZ@4UM@@A", i64 8
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %t17, align 4
  %t20 = getelementptr inbounds i8, ptr @"?mm@?1??in@@YAHXZ@4UM@@A", i64 24
  %t21 = load ptr, ptr %t20, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load i32, ptr %t22, align 4
  ret i32 %t23
}

$"?in@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Ds@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ds@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.16.1073741824" = internal global <{ ptr }> <{ ptr @"static.16.1073741824" }>, align 8

@"static.17.1073741825" = internal global <{ ptr, [8 x i8] }> <{ ptr @"static.17.1073741825", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"static.18.2" = internal global <{ ptr, ptr }> <{ ptr @"static.17.1073741825", ptr @"static.17.1073741825" }>, align 8

@"static.20.1073741827" = internal global <{ ptr }> <{ ptr @"static.20.1073741827" }>, align 8

@"static.21.1073741828" = internal constant <{ ptr }> <{ ptr @"static.21.1073741828" }>, align 8

@"static.22.1073741829" = internal global <{ ptr, [8 x i8] }> <{ ptr @"static.22.1073741829", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.35.6" = internal global <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

@"static.49.7" = internal global [8 x i8] zeroinitializer, align 8

@"static.49.7.guard" = internal global i32 0, align 4

@"static.57.8" = internal global [8 x i8] zeroinitializer, align 8

@"static.57.8.guard" = internal global i32 0, align 4

@"static.58.9" = internal global [8 x i8] zeroinitializer, align 8

@"static.58.9.guard" = internal global i32 0, align 4

@"static.59.10" = internal global [8 x i8] zeroinitializer, align 8

@"static.59.10.guard" = internal global i32 0, align 4

@"static.61.11" = internal thread_local global ptr null, align 8

@"static.61.11.thread" = internal thread_local global i32 0, align 4

@"static.29.1073741836" = internal global <{ ptr, [8 x i8] }> <{ ptr @"static.29.1073741836", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

$"?z@?1???$t@H@@YAHXZ@4UL@@A" = comdat any

@"?z@?1???$t@H@@YAHXZ@4UL@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?z@?1???$t@H@@YAHXZ@4UL@@A", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, comdat, align 8

$"?z@?1???$t@D@@YADXZ@4UL@@A" = comdat any

@"?z@?1???$t@D@@YADXZ@4UL@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?z@?1???$t@D@@YADXZ@4UL@@A", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, comdat, align 8

$"?mm@?1??in@@YAHXZ@4UM@@A" = comdat any

@"?mm@?1??in@@YAHXZ@4UM@@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1??in@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1??in@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

