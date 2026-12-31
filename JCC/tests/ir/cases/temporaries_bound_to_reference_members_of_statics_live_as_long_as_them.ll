target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?spread@@3PAUItem@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?spread@@3PAUItem@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?$RT1@spread@@3PAUItem@@A", ptr @.str.0)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@spread@@3PAUItem@@A", ptr @"?spread@@3PAUItem@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?spread@@3PAUItem@@A", i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?spread@@3PAUItem@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?$RT2@spread@@3PAUItem@@A", ptr @.str.1)
  %t5 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"?$RT2@spread@@3PAUItem@@A", ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t6, align 4
  ret void
}

@"?spread@@3PAUItem@@A" = dso_local global [32 x i8] zeroinitializer, align 16

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?single@@3UItem@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?$RT1@single@@3UItem@@A", ptr @.str.2)
  %t1 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"?$RT1@single@@3UItem@@A", ptr @"?single@@3UItem@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?single@@3UItem@@A", i64 8
  store i32 3, ptr %t2, align 4
  ret void
}

@"?single@@3UItem@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?letters@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.27.0.guard")
  %t4 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v27 = getelementptr inbounds i8, ptr @"static.27.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  %t6 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"static.27.0.rt1", ptr @.str.3)
  %t7 = call i32 @atexit(ptr @"static.end.3")
  store ptr @"static.27.0.rt1", ptr %v27, align 8
  %t8 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v27, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t9, i8 0, i64 16, i1 false)
  %t10 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"static.27.0.rt2", ptr @.str.4)
  %t11 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"static.27.0.rt2", ptr %t9, align 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 2, ptr %t12, align 4
  call void @_Init_thread_footer(ptr @"static.27.0.guard")
  br label %L3
L3:
  %t13 = load atomic i32, ptr @"static.28.1.guard" unordered, align 4
  %t14 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp sgt i32 %t13, %t15
  br i1 %t16, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.28.1.guard")
  %t17 = load atomic i32, ptr @"static.28.1.guard" unordered, align 4
  %t18 = icmp eq i32 %t17, -1
  br i1 %t18, label %L5, label %L6
L5:
  %v28 = getelementptr inbounds i8, ptr @"static.28.1", i64 0
  %t19 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"static.28.1.rt1", ptr @.str.5)
  store ptr @"static.28.1.rt1", ptr %v28, align 8
  %t20 = call i32 @atexit(ptr @"static.end.5")
  call void @_Init_thread_footer(ptr @"static.28.1.guard")
  br label %L6
L6:
  %t21 = load atomic i32, ptr @"static.29.2.guard" unordered, align 4
  %t22 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp sgt i32 %t21, %t23
  br i1 %t24, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.29.2.guard")
  %t25 = load atomic i32, ptr @"static.29.2.guard" unordered, align 4
  %t26 = icmp eq i32 %t25, -1
  br i1 %t26, label %L8, label %L9
L8:
  %v29 = getelementptr inbounds i8, ptr @"static.29.2", i64 0
  %t27 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"static.29.2.rt1", ptr @.str.6)
  store ptr @"static.29.2.rt1", ptr %v29, align 8
  %t28 = call i32 @atexit(ptr @"static.end.6")
  call void @_Init_thread_footer(ptr @"static.29.2.guard")
  br label %L9
L9:
  store i32 0, ptr %v30, align 4
  store ptr @"static.27.0", ptr %m0, align 8
  %t29 = getelementptr inbounds i8, ptr @"static.27.0", i64 32
  store ptr %t29, ptr %m1, align 8
  br label %L10
L10:
  %t30 = load ptr, ptr %m0, align 8
  %t31 = load ptr, ptr %m1, align 8
  %t32 = icmp ne ptr %t30, %t31
  br i1 %t32, label %L11, label %L13
L11:
  %t33 = load ptr, ptr %m0, align 8
  store ptr %t33, ptr %v31, align 8
  %t34 = load ptr, ptr %v31, align 8
  %t35 = load ptr, ptr %t34, align 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L14, label %L15
L14:
  %t38 = load ptr, ptr %v31, align 8
  %t39 = load ptr, ptr %t38, align 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = sext i32 0 to i64
  %t42 = getelementptr inbounds i8, ptr %t40, i64 %t41
  %t43 = load i8, ptr %t42, align 1
  %t44 = load ptr, ptr %v31, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = sext i8 97 to i32
  %t48 = add nsw i32 %t47, %t46
  %t49 = sub nsw i32 %t48, 1
  %t50 = sext i8 %t43 to i32
  %t51 = icmp eq i32 %t50, %t49
  br label %L15
L15:
  %t52 = phi i1 [ false, %L11 ], [ %t51, %L14 ]
  %t53 = load i32, ptr %v30, align 4
  %t54 = zext i1 %t52 to i32
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v30, align 4
  br label %L12
L12:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 16
  store ptr %t57, ptr %m0, align 8
  br label %L10
L13:
  %t58 = load ptr, ptr @"static.28.1", align 8
  %t59 = load ptr, ptr %t58, align 8
  %t60 = icmp ne ptr %t59, null
  br i1 %t60, label %L16, label %L17
L16:
  %t61 = load ptr, ptr @"static.28.1", align 8
  %t62 = load ptr, ptr %t61, align 8
  %t63 = sext i32 0 to i64
  %t64 = getelementptr inbounds i8, ptr %t62, i64 %t63
  %t65 = load i8, ptr %t64, align 1
  %t66 = sext i8 %t65 to i32
  %t67 = sext i8 99 to i32
  %t68 = icmp eq i32 %t66, %t67
  br label %L17
L17:
  %t69 = phi i1 [ false, %L13 ], [ %t68, %L16 ]
  %t70 = load i32, ptr %v30, align 4
  %t71 = zext i1 %t69 to i32
  %t72 = add nsw i32 %t70, %t71
  store i32 %t72, ptr %v30, align 4
  %t73 = load ptr, ptr @"static.29.2", align 8
  %t74 = load ptr, ptr %t73, align 8
  %t75 = icmp ne ptr %t74, null
  br i1 %t75, label %L18, label %L19
L18:
  %t76 = load ptr, ptr @"static.29.2", align 8
  %t77 = load ptr, ptr %t76, align 8
  %t78 = sext i32 0 to i64
  %t79 = getelementptr inbounds i8, ptr %t77, i64 %t78
  %t80 = load i8, ptr %t79, align 1
  %t81 = sext i8 %t80 to i32
  %t82 = sext i8 100 to i32
  %t83 = icmp eq i32 %t81, %t82
  br label %L19
L19:
  %t84 = phi i1 [ false, %L17 ], [ %t83, %L18 ]
  %t85 = load i32, ptr %v30, align 4
  %t86 = zext i1 %t84 to i32
  %t87 = add nsw i32 %t85, %t86
  store i32 %t87, ptr %v30, align 4
  %t88 = load i32, ptr %v30, align 4
  ret i32 %t88
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %t0 = call i32 @"?letters@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t2, ptr %v33, align 4
  %t3 = call i32 @"?letters@@YAHXZ"()
  %t4 = icmp eq i32 %t3, 4
  br i1 %t4, label %L4, label %L5
L4:
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr %v33, align 4
  br label %L5
L5:
  %t7 = load i32, ptr @"?alive@@3HA", align 4
  %t8 = icmp eq i32 %t7, 7
  br i1 %t8, label %L6, label %L7
L6:
  %t9 = load i32, ptr %v33, align 4
  %t10 = add nsw i32 %t9, 4
  store i32 %t10, ptr %v33, align 4
  br label %L7
L7:
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr @"?spread@@3PAUItem@@A", i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L8, label %L9
L8:
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr @"?spread@@3PAUItem@@A", i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = sext i32 0 to i64
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = sext i8 %t24 to i32
  %t26 = sext i8 104 to i32
  %t27 = icmp eq i32 %t25, %t26
  br label %L9
L9:
  %t28 = phi i1 [ false, %L7 ], [ %t27, %L8 ]
  br i1 %t28, label %L10, label %L11
L10:
  %t29 = load ptr, ptr @"?single@@3UItem@@A", align 8
  %t30 = load ptr, ptr %t29, align 8
  %t31 = sext i32 0 to i64
  %t32 = getelementptr inbounds i8, ptr %t30, i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = sext i8 %t33 to i32
  %t35 = sext i8 105 to i32
  %t36 = icmp eq i32 %t34, %t35
  br label %L11
L11:
  %t37 = phi i1 [ false, %L9 ], [ %t36, %L10 ]
  br i1 %t37, label %L12, label %L13
L12:
  %t38 = load i32, ptr %v33, align 4
  %t39 = add nsw i32 %t38, 8
  store i32 %t39, ptr %v33, align 4
  br label %L13
L13:
  %t40 = load i32, ptr %v33, align 4
  ret i32 %t40
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"?$RT1@spread@@3PAUItem@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"?$RT2@spread@@3PAUItem@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"?$RT1@single@@3UItem@@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"static.27.0.rt1")
  ret void
}

define internal void @"static.end.4"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"static.27.0.rt2")
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"static.28.1.rt1")
  ret void
}

define internal void @"static.end.6"() {
L0:
  call void @"??1Name@@QEAA@XZ"(ptr @"static.29.2.rt1")
  ret void
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load i32, ptr @"?alive@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?alive@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"??1Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Name@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"g\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"i\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@"?$RT1@spread@@3PAUItem@@A" = internal global [8 x i8] zeroinitializer, align 8

@"?$RT2@spread@@3PAUItem@@A" = internal global [8 x i8] zeroinitializer, align 8

@"?$RT1@single@@3UItem@@A" = internal global [8 x i8] zeroinitializer, align 8

@"static.27.0" = internal global [32 x i8] zeroinitializer, align 16

@"static.27.0.guard" = internal global i32 0, align 4

@"static.27.0.rt1" = internal global [8 x i8] zeroinitializer, align 8

@"static.27.0.rt2" = internal global [8 x i8] zeroinitializer, align 8

@"static.28.1" = internal global ptr null, align 8

@"static.28.1.guard" = internal global i32 0, align 4

@"static.28.1.rt1" = internal global [8 x i8] zeroinitializer, align 8

@"static.29.2" = internal global ptr null, align 8

@"static.29.2.guard" = internal global i32 0, align 4

@"static.29.2.rt1" = internal global [8 x i8] zeroinitializer, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

