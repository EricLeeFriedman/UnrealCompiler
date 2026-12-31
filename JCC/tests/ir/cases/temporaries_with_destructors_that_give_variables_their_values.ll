target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 5)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr @"?a@@3HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?a@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 6)
  %t1 = call i32 @"?both@E@@QEBAHXZ"(ptr %m0)
  store i32 %t1, ptr @"?b@@3HB", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?b@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 7)
  store i32 3, ptr @"?c@@3HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?c@@3HA" = internal global [4 x i8] zeroinitializer, align 4

$"?d@@3HA" = comdat any

@"?d@@3HA" = linkonce_odr dso_local global i32 1, comdat, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 10)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?e@@3US@@A", ptr align 4 %m0, i64 4, i1 false)
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?e@@3US@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 11)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?f@@YAHH@Z"(i32 %t2)
  store i32 %t3, ptr @"?g@@3HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?g@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.6"() {
L0:
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  store i32 %t0, ptr @"?before@@3HA", align 4
  ret void
}

@"?before@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.38.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.38.0.guard")
  %t4 = load atomic i32, ptr @"static.38.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v38 = getelementptr inbounds i8, ptr @"static.38.0", i64 0
  %t6 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 20)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v38, align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.38.0.guard")
  br label %L3
L3:
  %t9 = load atomic i32, ptr @"static.39.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.39.1.guard")
  %t13 = load atomic i32, ptr @"static.39.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L5, label %L6
L5:
  %v39 = getelementptr inbounds i8, ptr @"static.39.1", i64 0
  %t15 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 30)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m1, i64 4, i1 false)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  call void @_Init_thread_footer(ptr @"static.39.1.guard")
  br label %L6
L6:
  %t16 = call ptr @"??0E@@QEAA@H@Z"(ptr %m2, i32 40)
  %t17 = getelementptr inbounds i8, ptr %m2, i64 4
  %t18 = load i32, ptr %t17, align 4
  store i32 %t18, ptr %v40, align 4
  call void @"??1E@@QEAA@XZ"(ptr %m2)
  %t19 = call ptr @"??0E@@QEAA@H@Z"(ptr %m3, i32 50)
  %t20 = call i32 @"?both@E@@QEBAHXZ"(ptr %m3)
  store i32 %t20, ptr %v41, align 4
  call void @"??1E@@QEAA@XZ"(ptr %m3)
  %t21 = load i32, ptr @"static.38.0", align 4
  %t22 = load i32, ptr @"static.39.1", align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = load i32, ptr %v40, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v41, align 4
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@@3HA", align 4
  %t1 = icmp ne i32 %t0, 12
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load i32, ptr @"?b@@3HB", align 4
  %t3 = icmp ne i32 %t2, 19
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = load i32, ptr @"?c@@3HA", align 4
  %t6 = icmp ne i32 %t5, 3
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = load i32, ptr @"?m@M@@2HA", align 4
  %t9 = icmp ne i32 %t8, 10
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = load i32, ptr @"?e@@3US@@A", align 4
  %t12 = icmp ne i32 %t11, 11
  br label %L8
L8:
  %t13 = phi i1 [ true, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = load i32, ptr @"?g@@3HA", align 4
  %t15 = icmp ne i32 %t14, 13
  br label %L10
L10:
  %t16 = phi i1 [ true, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L12, label %L11
L11:
  %t17 = load i32, ptr @"?d@@3HA", align 4
  %t18 = icmp ne i32 %t17, 9
  br label %L12
L12:
  %t19 = phi i1 [ true, %L10 ], [ %t18, %L11 ]
  br i1 %t19, label %L13, label %L14
L13:
  ret i32 1
L14:
  %t20 = load i32, ptr @"?before@@3HA", align 4
  %t21 = add nsw i32 6, 7
  %t22 = add nsw i32 %t21, 8
  %t23 = add nsw i32 %t22, 9
  %t24 = add nsw i32 %t23, 10
  %t25 = add nsw i32 %t24, 11
  %t26 = add nsw i32 %t25, 12
  %t27 = icmp ne i32 %t20, %t26
  br i1 %t27, label %L15, label %L16
L15:
  ret i32 2
L16:
  store i32 0, ptr @"?gone@@3HA", align 4
  %t28 = call i32 @"?h@@YAHXZ"()
  %t29 = add nsw i32 12, 31
  %t30 = add nsw i32 %t29, 12
  %t31 = add nsw i32 %t30, 63
  %t32 = icmp ne i32 %t28, %t31
  br i1 %t32, label %L18, label %L17
L17:
  %t33 = load i32, ptr @"?gone@@3HA", align 4
  %t34 = add nsw i32 21, 31
  %t35 = add nsw i32 %t34, 41
  %t36 = add nsw i32 %t35, 51
  %t37 = icmp ne i32 %t33, %t36
  br label %L18
L18:
  %t38 = phi i1 [ true, %L16 ], [ %t37, %L17 ]
  br i1 %t38, label %L19, label %L20
L19:
  ret i32 3
L20:
  store i32 0, ptr @"?gone@@3HA", align 4
  %t39 = call i32 @"?h@@YAHXZ"()
  %t40 = add nsw i32 12, 31
  %t41 = add nsw i32 %t40, 12
  %t42 = add nsw i32 %t41, 63
  %t43 = icmp ne i32 %t39, %t42
  br i1 %t43, label %L22, label %L21
L21:
  %t44 = load i32, ptr @"?gone@@3HA", align 4
  %t45 = add nsw i32 41, 51
  %t46 = icmp ne i32 %t44, %t45
  br label %L22
L22:
  %t47 = phi i1 [ true, %L20 ], [ %t46, %L21 ]
  br i1 %t47, label %L23, label %L24
L23:
  ret i32 4
L24:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 12, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?gone@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?both@E@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?both@E@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?m@M@@2HA@@YAXXZ", ptr @"?m@M@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?m@M@@2HA"], section "llvm.metadata"

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

define linkonce_odr dso_local void @"??__E?m@M@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 9)
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr @"?m@M@@2HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret void
}

$"??__E?m@M@@2HA@@YAXXZ" = comdat any

$"?m@M@@2HA" = comdat any

@"?m@M@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"static.38.0" = internal global i32 0, align 4

@"static.38.0.guard" = internal global i32 0, align 4

@"static.39.1" = internal global [4 x i8] zeroinitializer, align 4

@"static.39.1.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

