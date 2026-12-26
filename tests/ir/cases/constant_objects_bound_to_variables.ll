target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3UData@@A" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", align 4

@"?at_global@@3URecord@@B" = internal constant <{ ptr, [8 x i8], ptr }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?global@@3UData@@A" }>, align 8

@"?ref_global@@3UByRef@@B" = internal constant <{ ptr }> <{ ptr @"?global@@3UData@@A" }>, align 8

@"?base_global@@3UOfBase@@B" = internal constant <{ ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?global@@3UData@@A", i64 4), ptr getelementptr inbounds (i8, ptr @"?global@@3UData@@A", i64 4) }>, align 8

define dso_local i32 @"?log@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.81.1", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"static.81.1", i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t1
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr @"static.80.0", i64 12
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr @"static.81.1", i64 16
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp eq ptr %t10, @"static.80.0"
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr @"static.81.1", align 8
  %t15 = sext i32 1 to i64
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define dso_local i32 @"?shapes@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.95.6.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.95.6.guard")
  %t4 = load atomic i32, ptr @"static.95.6.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v95 = getelementptr inbounds i8, ptr @"static.95.6", i64 0
  %t6 = call ptr @"??0Reads@@QEAA@AEAUData@@@Z"(ptr %v95, ptr @"static.91.2")
  call void @_Init_thread_footer(ptr @"static.95.6.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.96.7.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.96.7.guard")
  %t11 = load atomic i32, ptr @"static.96.7.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v96 = getelementptr inbounds i8, ptr @"static.96.7", i64 0
  %t13 = call ptr @"??0Writes@@QEAA@AEAUData@@@Z"(ptr %v96, ptr @"static.91.2")
  call void @_Init_thread_footer(ptr @"static.96.7.guard")
  br label %L6
L6:
  %t14 = load ptr, ptr @"static.92.3", align 8
  %t15 = icmp eq ptr %t14, @"static.91.2"
  %t16 = load ptr, ptr @"static.93.4", align 8
  %t17 = icmp eq ptr @"static.91.2", null
  %t18 = getelementptr inbounds i8, ptr @"static.91.2", i64 4
  %t19 = select i1 %t17, ptr null, ptr %t18
  %t20 = icmp eq ptr %t16, %t19
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = getelementptr inbounds i8, ptr @"static.93.4", i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load ptr, ptr @"static.93.4", align 8
  %t24 = icmp eq ptr %t22, %t23
  br label %L8
L8:
  %t25 = phi i1 [ false, %L6 ], [ %t24, %L7 ]
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 2, %t26
  %t28 = zext i1 %t15 to i32
  %t29 = add nsw i32 %t28, %t27
  %t30 = load ptr, ptr @"static.94.5", align 8
  %t31 = icmp eq ptr %t30, @"static.91.2"
  br i1 %t31, label %L9, label %L10
L9:
  %t32 = getelementptr inbounds i8, ptr @"static.94.5", i64 8
  %t33 = load ptr, ptr %t32, align 8
  %t34 = getelementptr inbounds i8, ptr @"static.93.4", i64 8
  %t35 = load ptr, ptr %t34, align 8
  %t36 = icmp eq ptr %t33, %t35
  br label %L10
L10:
  %t37 = phi i1 [ false, %L8 ], [ %t36, %L9 ]
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 4, %t38
  %t40 = add nsw i32 %t29, %t39
  %t41 = getelementptr inbounds i8, ptr @"static.95.6", i64 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = icmp eq i32 %t42, 5
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 8, %t44
  %t46 = add nsw i32 %t40, %t45
  %t47 = load ptr, ptr @"static.96.7", align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 12
  %t49 = load i32, ptr %t48, align 4
  %t50 = icmp eq i32 %t49, 77
  %t51 = zext i1 %t50 to i32
  %t52 = mul nsw i32 16, %t51
  %t53 = add nsw i32 %t46, %t52
  ret i32 %t53
}

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.99.9", i64 8
  %t1 = load ptr, ptr %t0, align 8
  store i32 40, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"static.98.8", i64 16
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr @"static.99.9", align 8
  %t6 = getelementptr inbounds i8, ptr @"static.98.8", i64 16
  %t7 = icmp eq ptr %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  %t0 = call i32 @"?log@@YAHXZ"()
  store i32 %t0, ptr %v101, align 4
  %t1 = call i32 @"?log@@YAHXZ"()
  store i32 %t1, ptr %v102, align 4
  %t2 = load i32, ptr %v101, align 4
  %t3 = load i32, ptr %v102, align 4
  %t4 = mul nsw i32 3, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$of_instance@UData@@@@YAHXZ"()
  %t7 = mul nsw i32 1000, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$of_instance@H@@YAHXZ"()
  %t10 = mul nsw i32 5000, %t9
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?shapes@@YAHXZ"()
  %t13 = mul nsw i32 30000, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?members@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = getelementptr inbounds i8, ptr @"?at_global@@3URecord@@B", i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp eq ptr %t18, @"?global@@3UData@@A"
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = load ptr, ptr @"?ref_global@@3UByRef@@B", align 8
  %t21 = icmp eq ptr %t20, @"?global@@3UData@@A"
  br label %L2
L2:
  %t22 = phi i1 [ false, %L0 ], [ %t21, %L1 ]
  br i1 %t22, label %L3, label %L4
L3:
  %t23 = getelementptr inbounds i8, ptr @"?base_global@@3UOfBase@@B", i64 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp eq ptr @"?global@@3UData@@A", null
  %t26 = getelementptr inbounds i8, ptr @"?global@@3UData@@A", i64 4
  %t27 = select i1 %t25, ptr null, ptr %t26
  %t28 = icmp eq ptr %t24, %t27
  br label %L4
L4:
  %t29 = phi i1 [ false, %L2 ], [ %t28, %L3 ]
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t16, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0Reads@@QEAA@AEAUData@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v56, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 12
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Reads@@QEAA@AEAUData@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Writes@@QEAA@AEAUData@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v61, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %v61, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  store i32 77, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Writes@@QEAA@AEAUData@@@Z" = comdat any

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load ptr, ptr @"?of@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4U?$Of@UData@@@@B", align 8
  %t1 = icmp eq ptr %t0, @"?own@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4UData@@A"
  ret i1 %t1
}

define linkonce_odr dso_local i32 @"??$of_instance@UData@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v87, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr @"?of@?1???$of_instance@UData@@@@YAHXZ@4U?$Of@UData@@@@B", align 8
  %t1 = icmp eq ptr %t0, @"?data@?1???$of_instance@UData@@@@YAHXZ@4UData@@A"
  %t2 = call zeroext i1 @"lambda.0"(ptr %v87)
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t1 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"??$of_instance@UData@@@@YAHXZ" = comdat any

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v89 = getelementptr inbounds i8, ptr @"?of@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4U?$Of@H@@B", i64 0
  %t6 = call ptr @"??0?$Of@H@@QEAA@AEAH@Z"(ptr %v89, ptr @"?own@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?of@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4U?$Of@H@@B", align 8
  %t8 = icmp eq ptr %t7, @"?own@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA"
  ret i1 %t8
}

define linkonce_odr dso_local i32 @"??$of_instance@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v86 = getelementptr inbounds i8, ptr @"?of@?1???$of_instance@H@@YAHXZ@4U?$Of@H@@B", i64 0
  %t6 = call ptr @"??0?$Of@H@@QEAA@AEAH@Z"(ptr %v86, ptr @"?data@?1???$of_instance@H@@YAHXZ@4HA")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA")
  br label %L3
L3:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v87, ptr align 1 %m0, i64 1, i1 false)
  %t7 = load ptr, ptr @"?of@?1???$of_instance@H@@YAHXZ@4U?$Of@H@@B", align 8
  %t8 = icmp eq ptr %t7, @"?data@?1???$of_instance@H@@YAHXZ@4HA"
  %t9 = call zeroext i1 @"lambda.1"(ptr %v87)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 2, %t10
  %t12 = zext i1 %t8 to i32
  %t13 = add nsw i32 %t12, %t11
  ret i32 %t13
}

$"??$of_instance@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Of@H@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v73, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Of@H@@QEAA@AEAH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"g\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"file\00", align 1

@"static.80.0" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", align 4

@"static.81.1" = internal constant <{ ptr, [8 x i8], ptr }> <{ ptr @.str.1, [8 x i8] c"\0C\00\00\00\00\00\00\00", ptr @"static.80.0" }>, align 8

@"static.91.2" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", align 4

@"static.92.3" = internal constant <{ ptr }> <{ ptr @"static.91.2" }>, align 8

@"static.93.4" = internal constant <{ ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.91.2", i64 4), ptr getelementptr inbounds (i8, ptr @"static.91.2", i64 4) }>, align 8

@"static.94.5" = internal constant <{ ptr, ptr, [8 x i8] }> <{ ptr @"static.91.2", ptr getelementptr inbounds (i8, ptr @"static.91.2", i64 4), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"static.95.6" = internal global [16 x i8] zeroinitializer, align 8

@"static.95.6.guard" = internal global i32 0, align 4

@"static.96.7" = internal global [8 x i8] zeroinitializer, align 8

@"static.96.7.guard" = internal global i32 0, align 4

@"static.98.8" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", align 4

@"static.99.9" = internal constant <{ ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.98.8", i64 16), ptr getelementptr inbounds (i8, ptr @"static.98.8", i64 20) }>, align 8

$"?data@?1???$of_instance@UData@@@@YAHXZ@4UData@@A" = comdat any

@"?data@?1???$of_instance@UData@@@@YAHXZ@4UData@@A" = linkonce_odr dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", comdat, align 4

$"?of@?1???$of_instance@UData@@@@YAHXZ@4U?$Of@UData@@@@B" = comdat any

@"?of@?1???$of_instance@UData@@@@YAHXZ@4U?$Of@UData@@@@B" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?data@?1???$of_instance@UData@@@@YAHXZ@4UData@@A" }>, comdat, align 8

$"?own@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4UData@@A" = comdat any

@"?own@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4UData@@A" = linkonce_odr dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\08\00\00\00", comdat, align 4

$"?of@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4U?$Of@UData@@@@B" = comdat any

@"?of@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4U?$Of@UData@@@@B" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?own@?1???R<lambda_1>@?1???$of_instance@UData@@@@YAHXZ@QEBA@XZ@4UData@@A" }>, comdat, align 8

$"?data@?1???$of_instance@H@@YAHXZ@4HA" = comdat any

@"?data@?1???$of_instance@H@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???$of_instance@H@@YAHXZ@4U?$Of@H@@B" = comdat any

@"?of@?1???$of_instance@H@@YAHXZ@4U?$Of@H@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$of_instance@H@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?own@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" = comdat any

@"?own@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?of@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4U?$Of@H@@B" = comdat any

@"?of@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4U?$Of@H@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$of_instance@H@@YAHXZ@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

