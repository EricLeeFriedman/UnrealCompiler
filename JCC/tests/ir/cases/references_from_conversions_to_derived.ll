target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

@"?bad@@3HA" = dso_local global i32 0, align 4

@"?at@@3HA" = dso_local global i32 0, align 4

@"?object@@3UDerived@@A" = dso_local global [8 x i8] c"\02\00\00\00\01\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m0)
  %t1 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr @"?global@@3AEBUBase@@EB", align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?global@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"?check@@YAX_N@Z"(i1 zeroext %a0) {
L0:
  %v14 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v14, align 1
  %t1 = load i32, ptr @"?at@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?at@@3HA", align 4
  %t3 = load i8, ptr %v14, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = xor i1 %t4, true
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr @"?bad@@3HA", align 4
  %t7 = icmp eq i32 %t6, 0
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr @"?at@@3HA", align 4
  store i32 %t9, ptr @"?bad@@3HA", align 4
  br label %L4
L4:
  ret void
}

define dso_local void @"?locals@@YAX_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v45 = alloca i8, align 1
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v45, align 1
  %t1 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v47, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m0)
  %t4 = load i32, ptr @"?alive@@3HA", align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v47, align 8
  %t7 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t8 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t9 = select i1 %t7, ptr null, ptr %t8
  %t10 = icmp eq ptr %t6, %t9
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t11)
  %t12 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m1)
  %t13 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m1)
  store ptr %t13, ptr %v48, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m1)
  %t14 = load i32, ptr @"?alive@@3HA", align 4
  %t15 = icmp eq i32 %t14, 0
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load ptr, ptr %v48, align 8
  %t17 = icmp eq ptr %t16, @"?object@@3UDerived@@A"
  br label %L4
L4:
  %t18 = phi i1 [ false, %L2 ], [ %t17, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t18)
  %t19 = call ptr @"??0GivesValue@@QEAA@XZ"(ptr %m2)
  %t20 = call ptr @"??BGivesValue@@QEAA$$QEAUDerived@@XZ"(ptr %m2)
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  store ptr %t21, ptr %v49, align 8
  call void @"??1GivesValue@@QEAA@XZ"(ptr %m2)
  %t22 = load i32, ptr @"?alive@@3HA", align 4
  %t23 = icmp eq i32 %t22, 0
  br i1 %t23, label %L5, label %L6
L5:
  %t24 = load ptr, ptr %v49, align 8
  %t25 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t26 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t27 = select i1 %t25, ptr null, ptr %t26
  %t28 = icmp eq ptr %t24, %t27
  br label %L6
L6:
  %t29 = phi i1 [ false, %L4 ], [ %t28, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t29)
  %t30 = load i8, ptr %v45, align 1
  %t31 = trunc i8 %t30 to i1
  br i1 %t31, label %L7, label %L8
L7:
  %t32 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m3)
  br label %L9
L8:
  %t33 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m3)
  br label %L9
L9:
  %t34 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m3)
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %v50, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m3)
  %t36 = load i32, ptr @"?alive@@3HA", align 4
  %t37 = icmp eq i32 %t36, 0
  br i1 %t37, label %L10, label %L11
L10:
  %t38 = load ptr, ptr %v50, align 8
  %t39 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t40 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t41 = select i1 %t39, ptr null, ptr %t40
  %t42 = icmp eq ptr %t38, %t41
  br label %L11
L11:
  %t43 = phi i1 [ false, %L9 ], [ %t42, %L10 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t43)
  call void @"?check@@YAX_N@Z"(i1 zeroext true)
  %t44 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m4)
  %t45 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m4)
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  store ptr %t46, ptr %v51, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m4)
  %t47 = load i32, ptr @"?alive@@3HA", align 4
  %t48 = icmp eq i32 %t47, 0
  br i1 %t48, label %L12, label %L13
L12:
  %t49 = load ptr, ptr %v51, align 8
  %t50 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t51 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t52 = select i1 %t50, ptr null, ptr %t51
  %t53 = icmp eq ptr %t49, %t52
  br label %L13
L13:
  %t54 = phi i1 [ false, %L11 ], [ %t53, %L12 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t54)
  ret void
}

define dso_local void @"?statics@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.53.0.guard")
  %t4 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v53 = getelementptr inbounds i8, ptr @"static.53.0", i64 0
  %t6 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m0)
  %t7 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m0)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store ptr %t8, ptr %v53, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  %t9 = load atomic i32, ptr @"static.54.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.54.1.guard")
  %t13 = load atomic i32, ptr @"static.54.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L5, label %L6
L5:
  %v54 = getelementptr inbounds i8, ptr @"static.54.1", i64 0
  %t15 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m1)
  %t16 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m1)
  store ptr %t16, ptr %v54, align 8
  call void @"??1Gives@@QEAA@XZ"(ptr %m1)
  call void @_Init_thread_footer(ptr @"static.54.1.guard")
  br label %L6
L6:
  %t17 = load i32, ptr @"?alive@@3HA", align 4
  %t18 = icmp eq i32 %t17, 0
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = load ptr, ptr @"static.53.0", align 8
  %t20 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t21 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t22 = select i1 %t20, ptr null, ptr %t21
  %t23 = icmp eq ptr %t19, %t22
  br label %L8
L8:
  %t24 = phi i1 [ false, %L6 ], [ %t23, %L7 ]
  br i1 %t24, label %L9, label %L10
L9:
  %t25 = load ptr, ptr @"static.54.1", align 8
  %t26 = icmp eq ptr %t25, @"?object@@3UDerived@@A"
  br label %L10
L10:
  %t27 = phi i1 [ false, %L8 ], [ %t26, %L9 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t27)
  ret void
}

define dso_local void @"?members@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 4
  %v56 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m0)
  %t1 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr %v56, align 8
  %t3 = getelementptr inbounds i8, ptr %v56, i64 8
  %t4 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m1)
  %t5 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m1)
  store ptr %t5, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %v56, i64 16
  %t7 = call ptr @"??0GivesValue@@QEAA@XZ"(ptr %m2)
  %t8 = call ptr @"??BGivesValue@@QEAA$$QEAUDerived@@XZ"(ptr %m2)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store ptr %t9, ptr %t6, align 8
  call void @"??1GivesValue@@QEAA@XZ"(ptr %m2)
  call void @"??1Gives@@QEAA@XZ"(ptr %m1)
  call void @"??1Gives@@QEAA@XZ"(ptr %m0)
  %t10 = load i32, ptr @"?alive@@3HA", align 4
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = load ptr, ptr %v56, align 8
  %t13 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t14 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t15 = select i1 %t13, ptr null, ptr %t14
  %t16 = icmp eq ptr %t12, %t15
  br label %L2
L2:
  %t17 = phi i1 [ false, %L0 ], [ %t16, %L1 ]
  br i1 %t17, label %L3, label %L4
L3:
  %t18 = getelementptr inbounds i8, ptr %v56, i64 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = icmp eq ptr %t19, @"?object@@3UDerived@@A"
  br label %L4
L4:
  %t21 = phi i1 [ false, %L2 ], [ %t20, %L3 ]
  br i1 %t21, label %L5, label %L6
L5:
  %t22 = getelementptr inbounds i8, ptr %v56, i64 16
  %t23 = load ptr, ptr %t22, align 8
  %t24 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t25 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t26 = select i1 %t24, ptr null, ptr %t25
  %t27 = icmp eq ptr %t23, %t26
  br label %L6
L6:
  %t28 = phi i1 [ false, %L4 ], [ %t27, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t28)
  %t29 = load atomic i32, ptr @"static.57.2.guard" unordered, align 4
  %t30 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp sgt i32 %t29, %t31
  br i1 %t32, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.57.2.guard")
  %t33 = load atomic i32, ptr @"static.57.2.guard" unordered, align 4
  %t34 = icmp eq i32 %t33, -1
  br i1 %t34, label %L8, label %L9
L8:
  %v57 = getelementptr inbounds i8, ptr @"static.57.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 24, i1 false)
  %t35 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m3)
  %t36 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m3)
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  store ptr %t37, ptr %v57, align 8
  %t38 = getelementptr inbounds i8, ptr %v57, i64 8
  %t39 = call ptr @"??0Gives@@QEAA@XZ"(ptr %m4)
  %t40 = call ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %m4)
  store ptr %t40, ptr %t38, align 8
  %t41 = getelementptr inbounds i8, ptr %v57, i64 16
  %t42 = call ptr @"??0GivesValue@@QEAA@XZ"(ptr %m5)
  %t43 = call ptr @"??BGivesValue@@QEAA$$QEAUDerived@@XZ"(ptr %m5)
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  store ptr %t44, ptr %t41, align 8
  call void @"??1GivesValue@@QEAA@XZ"(ptr %m5)
  call void @"??1Gives@@QEAA@XZ"(ptr %m4)
  call void @"??1Gives@@QEAA@XZ"(ptr %m3)
  call void @_Init_thread_footer(ptr @"static.57.2.guard")
  br label %L9
L9:
  %t45 = load i32, ptr @"?alive@@3HA", align 4
  %t46 = icmp eq i32 %t45, 0
  br i1 %t46, label %L10, label %L11
L10:
  %t47 = load ptr, ptr @"static.57.2", align 8
  %t48 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t49 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t50 = select i1 %t48, ptr null, ptr %t49
  %t51 = icmp eq ptr %t47, %t50
  br label %L11
L11:
  %t52 = phi i1 [ false, %L9 ], [ %t51, %L10 ]
  br i1 %t52, label %L12, label %L13
L12:
  %t53 = getelementptr inbounds i8, ptr @"static.57.2", i64 8
  %t54 = load ptr, ptr %t53, align 8
  %t55 = icmp eq ptr %t54, @"?object@@3UDerived@@A"
  br label %L13
L13:
  %t56 = phi i1 [ false, %L11 ], [ %t55, %L12 ]
  br i1 %t56, label %L14, label %L15
L14:
  %t57 = getelementptr inbounds i8, ptr @"static.57.2", i64 16
  %t58 = load ptr, ptr %t57, align 8
  %t59 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t60 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t61 = select i1 %t59, ptr null, ptr %t60
  %t62 = icmp eq ptr %t58, %t61
  br label %L15
L15:
  %t63 = phi i1 [ false, %L13 ], [ %t62, %L14 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t63)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"?global@@3AEBUBase@@EB", align 8
  %t3 = icmp eq ptr @"?object@@3UDerived@@A", null
  %t4 = getelementptr inbounds i8, ptr @"?object@@3UDerived@@A", i64 4
  %t5 = select i1 %t3, ptr null, ptr %t4
  %t6 = icmp eq ptr %t2, %t5
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t7)
  call void @"?locals@@YAX_N@Z"(i1 zeroext true)
  call void @"?statics@@YAXXZ"()
  call void @"?members@@YAXXZ"()
  %t8 = load i32, ptr @"?bad@@3HA", align 4
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0Gives@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?alive@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?alive@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Gives@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BGives@@QEAAAEAUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?object@@3UDerived@@A"
}

$"??BGives@@QEAAAEAUDerived@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Gives@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Gives@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0GivesValue@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load i32, ptr @"?alive@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?alive@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0GivesValue@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BGivesValue@@QEAA$$QEAUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?object@@3UDerived@@A"
}

$"??BGivesValue@@QEAA$$QEAUDerived@@XZ" = comdat any

define linkonce_odr dso_local void @"??1GivesValue@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1GivesValue@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.53.0" = internal global ptr null, align 8

@"static.53.0.guard" = internal global i32 0, align 4

@"static.54.1" = internal global ptr null, align 8

@"static.54.1.guard" = internal global i32 0, align 4

@"static.57.2" = internal global [24 x i8] zeroinitializer, align 8

@"static.57.2.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

