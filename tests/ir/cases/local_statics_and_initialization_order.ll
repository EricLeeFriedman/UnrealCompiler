target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3PAHA" = dso_local global [8 x i32] zeroinitializer, align 4

@"?order_n@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r1@@3UR@@A", i32 1)
  ret void
}

@"?r1@@3UR@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r2@@3UR@@A", i32 2)
  ret void
}

@"?r2@@3UR@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define linkonce_odr dso_local void @"??__Er3@@3UR@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0R@@QEAA@H@Z"(ptr @"?r3@@3UR@@A", i32 3)
  ret void
}

$"??__Er3@@3UR@@A@@YAXXZ" = comdat any

$"?r3@@3UR@@A" = comdat any

@"?r3@@3UR@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.26.0.guard")
  %t4 = load atomic i32, ptr @"static.26.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v26 = getelementptr inbounds i8, ptr @"static.26.0", i64 0
  %t6 = call ptr @"??0Counter@@QEAA@XZ"(ptr %v26)
  call void @_Init_thread_footer(ptr @"static.26.0.guard")
  br label %L3
L3:
  %t7 = load i32, ptr @"static.26.0", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"static.26.0", align 4
  %t9 = load i32, ptr @"static.26.0", align 4
  ret i32 %t9
}

define dso_local i32 @"?konst@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.28.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.28.0.guard")
  %t4 = load atomic i32, ptr @"static.28.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v28 = getelementptr inbounds i8, ptr @"static.28.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 12, i1 false)
  store i32 4, ptr %v28, align 4
  %t6 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 6, ptr %t7, align 4
  call void @_Init_thread_footer(ptr @"static.28.0.guard")
  br label %L3
L3:
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"static.28.0", i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr @"static.29.0", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 0, ptr %v31, align 4
  %t0 = sub nsw i32 0, 1
  store i32 %t0, ptr %v32, align 4
  %t1 = sub nsw i32 0, 1
  store i32 %t1, ptr %v33, align 4
  %t2 = sub nsw i32 0, 1
  store i32 %t2, ptr %v34, align 4
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v35, align 4
  %t4 = load i32, ptr @"?order_n@@3HA", align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v35, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?order@@3PAHA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load i32, ptr %v35, align 4
  store i32 %t12, ptr %v32, align 4
  br label %L6
L6:
  %t13 = load i32, ptr %v35, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?order@@3PAHA", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp eq i32 %t17, 2
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = load i32, ptr %v35, align 4
  store i32 %t19, ptr %v33, align 4
  br label %L8
L8:
  %t20 = load i32, ptr %v35, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr @"?order@@3PAHA", i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp eq i32 %t24, 3
  br i1 %t25, label %L9, label %L10
L9:
  %t26 = load i32, ptr %v35, align 4
  store i32 %t26, ptr %v34, align 4
  br label %L10
L10:
  br label %L3
L3:
  %t27 = load i32, ptr %v35, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v35, align 4
  br label %L1
L4:
  %t29 = load i32, ptr @"?order_n@@3HA", align 4
  %t30 = icmp eq i32 %t29, 3
  br i1 %t30, label %L11, label %L12
L11:
  %t31 = load i32, ptr %v32, align 4
  %t32 = icmp sge i32 %t31, 0
  br label %L12
L12:
  %t33 = phi i1 [ false, %L4 ], [ %t32, %L11 ]
  br i1 %t33, label %L13, label %L14
L13:
  %t34 = load i32, ptr %v33, align 4
  %t35 = load i32, ptr %v32, align 4
  %t36 = add nsw i32 %t35, 1
  %t37 = icmp eq i32 %t34, %t36
  br label %L14
L14:
  %t38 = phi i1 [ false, %L12 ], [ %t37, %L13 ]
  br i1 %t38, label %L15, label %L16
L15:
  %t39 = load i32, ptr %v34, align 4
  %t40 = icmp sge i32 %t39, 0
  br label %L16
L16:
  %t41 = phi i1 [ false, %L14 ], [ %t40, %L15 ]
  br i1 %t41, label %L17, label %L18
L17:
  %t42 = load i32, ptr %v31, align 4
  %t43 = or i32 %t42, 1
  store i32 %t43, ptr %v31, align 4
  br label %L18
L18:
  %t44 = load i32, ptr @"?order_n@@3HA", align 4
  store i32 %t44, ptr %v36, align 4
  %t45 = call i32 @"?next@@YAHXZ"()
  store i32 %t45, ptr %v37, align 4
  %t46 = call i32 @"?next@@YAHXZ"()
  store i32 %t46, ptr %v38, align 4
  %t47 = load i32, ptr %v37, align 4
  %t48 = icmp eq i32 %t47, 101
  br i1 %t48, label %L19, label %L20
L19:
  %t49 = load i32, ptr %v38, align 4
  %t50 = icmp eq i32 %t49, 102
  br label %L20
L20:
  %t51 = phi i1 [ false, %L18 ], [ %t50, %L19 ]
  br i1 %t51, label %L21, label %L22
L21:
  %t52 = load i32, ptr @"?order_n@@3HA", align 4
  %t53 = load i32, ptr %v36, align 4
  %t54 = add nsw i32 %t53, 1
  %t55 = icmp eq i32 %t52, %t54
  br label %L22
L22:
  %t56 = phi i1 [ false, %L20 ], [ %t55, %L21 ]
  br i1 %t56, label %L23, label %L24
L23:
  %t57 = load i32, ptr %v31, align 4
  %t58 = or i32 %t57, 2
  store i32 %t58, ptr %v31, align 4
  br label %L24
L24:
  %t59 = call i32 @"?konst@@YAHXZ"()
  %t60 = icmp eq i32 %t59, 13
  br i1 %t60, label %L25, label %L26
L25:
  %t61 = load i32, ptr %v31, align 4
  %t62 = or i32 %t61, 4
  store i32 %t62, ptr %v31, align 4
  br label %L26
L26:
  %t63 = load i32, ptr %v31, align 4
  ret i32 %t63
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v16, align 4
  %t4 = load i32, ptr @"?order_n@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?order_n@@3HA", align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?order@@3PAHA", i64 %t7
  store i32 %t3, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0R@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t1, align 4
  %t2 = load i32, ptr @"?order_n@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?order_n@@3HA", align 4
  %t4 = sext i32 %t2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?order@@3PAHA", i64 %t5
  store i32 9, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Counter@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__Er3@@3UR@@A@@YAXXZ", ptr @"?r3@@3UR@@A" }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.26.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.26.0.guard" = internal global i32 0, align 4

@"static.28.0" = internal global [12 x i8] zeroinitializer, align 4

@"static.28.0.guard" = internal global i32 0, align 4

@"static.29.0" = internal global i32 7, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

