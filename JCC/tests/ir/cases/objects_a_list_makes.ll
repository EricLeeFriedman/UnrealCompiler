target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 @"?at_file@@3PAUValues@@A", i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?at_file@@3PAUValues@@A", ptr %m1)
  %t2 = getelementptr inbounds i8, ptr @"?at_file@@3PAUValues@@A", i64 4
  store ptr null, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m3)
  ret void
}

@"?at_file@@3PAUValues@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 @"?holds_at_file@@3UHolds@@A", i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?holds_at_file@@3UHolds@@A", ptr %m1)
  ret void
}

@"?holds_at_file@@3UHolds@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?at_file@@3PAUValues@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 7
  br i1 %t4, label %L2, label %L1
L1:
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?at_file@@3PAUValues@@A", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp ne i32 %t8, 7
  br label %L2
L2:
  %t10 = phi i1 [ true, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L4, label %L3
L3:
  %t11 = load i32, ptr @"?holds_at_file@@3UHolds@@A", align 4
  %t12 = icmp ne i32 %t11, 7
  br label %L4
L4:
  %t13 = phi i1 [ true, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t14 = call i32 @"?statics@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 0
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t17 = call i32 @"?elements@@YAHXZ"()
  %t18 = icmp ne i32 %t17, 0
  %t19 = xor i1 %t18, true
  br i1 %t19, label %L9, label %L10
L9:
  ret i32 3
L10:
  %t20 = call i32 @"?references@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 0
  %t22 = xor i1 %t21, true
  br i1 %t22, label %L11, label %L12
L11:
  ret i32 4
L12:
  %t23 = call i32 @"?numbers@@YAHH@Z"(i32 6)
  %t24 = icmp ne i32 %t23, 0
  br i1 %t24, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t25 = phi i32 [ 0, %L13 ], [ 5, %L14 ]
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %v26, align 8
  %t3 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t2)
  store ptr %t3, ptr %m0, align 8
  %t4 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t2)
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %v28, align 4
  %t10 = load i32, ptr %v28, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0Values@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define internal i32 @"?statics@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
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
  store ptr null, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v53, ptr %m1)
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  %t8 = load atomic i32, ptr @"static.54.1.guard" unordered, align 4
  %t9 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp sgt i32 %t8, %t10
  br i1 %t11, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.54.1.guard")
  %t12 = load atomic i32, ptr @"static.54.1.guard" unordered, align 4
  %t13 = icmp eq i32 %t12, -1
  br i1 %t13, label %L5, label %L6
L5:
  %v54 = getelementptr inbounds i8, ptr @"static.54.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store ptr null, ptr %m2, align 8
  %t14 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t15 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v54, ptr %m3)
  %t16 = getelementptr inbounds i8, ptr %v54, i64 4
  store ptr null, ptr %m4, align 8
  %t17 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr null, ptr %t17, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 16, i1 false)
  %t18 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t16, ptr %m5)
  call void @_Init_thread_footer(ptr @"static.54.1.guard")
  br label %L6
L6:
  %t19 = load atomic i32, ptr @"static.55.2.guard" unordered, align 4
  %t20 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp sgt i32 %t19, %t21
  br i1 %t22, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.55.2.guard")
  %t23 = load atomic i32, ptr @"static.55.2.guard" unordered, align 4
  %t24 = icmp eq i32 %t23, -1
  br i1 %t24, label %L8, label %L9
L8:
  %v55 = getelementptr inbounds i8, ptr @"static.55.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  store ptr null, ptr %m6, align 8
  %t25 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr null, ptr %t25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 16, i1 false)
  %t26 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v55, ptr %m7)
  call void @_Init_thread_footer(ptr @"static.55.2.guard")
  br label %L9
L9:
  %t27 = load atomic i32, ptr @"static.56.3.guard" unordered, align 4
  %t28 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t29 = load i32, ptr %t28, align 4
  %t30 = icmp sgt i32 %t27, %t29
  br i1 %t30, label %L10, label %L12, !prof !{!"branch_weights", i32 1, i32 2000}
L10:
  call void @_Init_thread_header(ptr @"static.56.3.guard")
  %t31 = load atomic i32, ptr @"static.56.3.guard" unordered, align 4
  %t32 = icmp eq i32 %t31, -1
  br i1 %t32, label %L11, label %L12
L11:
  %v56 = getelementptr inbounds i8, ptr @"static.56.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  store i32 1, ptr %m9, align 4
  store ptr %m9, ptr %m8, align 8
  %t33 = getelementptr inbounds i8, ptr %m8, i64 8
  %t34 = getelementptr inbounds i8, ptr %m9, i64 4
  store ptr %t34, ptr %t33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m8, i64 16, i1 false)
  %t35 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v56, ptr %m10)
  %t36 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 2, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %v56, i64 8
  store ptr null, ptr %m11, align 8
  %t38 = getelementptr inbounds i8, ptr %m11, i64 8
  store ptr null, ptr %t38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m11, i64 16, i1 false)
  %t39 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t37, ptr %m12)
  call void @_Init_thread_footer(ptr @"static.56.3.guard")
  br label %L12
L12:
  %t40 = load i32, ptr @"static.53.0", align 4
  %t41 = icmp eq i32 %t40, 7
  br i1 %t41, label %L13, label %L14
L13:
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr @"static.54.1", i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp eq i32 %t45, 7
  br label %L14
L14:
  %t47 = phi i1 [ false, %L12 ], [ %t46, %L13 ]
  br i1 %t47, label %L15, label %L16
L15:
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr @"static.54.1", i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = icmp eq i32 %t51, 7
  br label %L16
L16:
  %t53 = phi i1 [ false, %L14 ], [ %t52, %L15 ]
  br i1 %t53, label %L17, label %L18
L17:
  %t54 = load i32, ptr @"static.55.2", align 4
  %t55 = icmp eq i32 %t54, 7
  br label %L18
L18:
  %t56 = phi i1 [ false, %L16 ], [ %t55, %L17 ]
  br i1 %t56, label %L19, label %L20
L19:
  %t57 = getelementptr inbounds i8, ptr @"static.55.2", i64 4
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 0
  br label %L20
L20:
  %t60 = phi i1 [ false, %L18 ], [ %t59, %L19 ]
  br i1 %t60, label %L21, label %L22
L21:
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 8
  %t63 = getelementptr inbounds i8, ptr @"static.56.3", i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = icmp eq i32 %t64, 8
  br label %L22
L22:
  %t66 = phi i1 [ false, %L20 ], [ %t65, %L21 ]
  br i1 %t66, label %L23, label %L24
L23:
  %t67 = sext i32 1 to i64
  %t68 = mul i64 %t67, 8
  %t69 = getelementptr inbounds i8, ptr @"static.56.3", i64 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = icmp eq i32 %t70, 7
  br label %L24
L24:
  %t72 = phi i1 [ false, %L22 ], [ %t71, %L23 ]
  br i1 %t72, label %L25, label %L26
L25:
  %t73 = sext i32 1 to i64
  %t74 = mul i64 %t73, 8
  %t75 = getelementptr inbounds i8, ptr @"static.56.3", i64 %t74
  %t76 = getelementptr inbounds i8, ptr %t75, i64 4
  %t77 = load i32, ptr %t76, align 4
  %t78 = icmp eq i32 %t77, 0
  br label %L26
L26:
  %t79 = phi i1 [ false, %L24 ], [ %t78, %L25 ]
  %t80 = zext i1 %t79 to i32
  ret i32 %t80
}

define internal i32 @"?elements@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %v58 = alloca [3 x [8 x i8]], align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v58, ptr %m2)
  %t3 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v58, i64 8
  store ptr null, ptr %m3, align 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr null, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 16, i1 false)
  %t6 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t4, ptr %m4)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 8
  store ptr null, ptr %m5, align 8
  %t8 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr null, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m5, i64 16, i1 false)
  %t9 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t7, ptr %m6)
  %t10 = sext i32 2 to i64
  %t11 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  store i32 1, ptr %m8, align 4
  %t12 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 2, ptr %t12, align 4
  store ptr %m8, ptr %m7, align 8
  %t13 = getelementptr inbounds i8, ptr %m7, i64 8
  %t14 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr %t14, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t15 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t11, ptr %m9)
  %t16 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 3, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr null, ptr %m10, align 8
  %t18 = getelementptr inbounds i8, ptr %m10, i64 8
  store ptr null, ptr %t18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 16, i1 false)
  %t19 = call ptr @"??0Values@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t17, ptr %m11)
  store ptr %t11, ptr %v59, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %v58, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v58, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t24, %t29
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %v58, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t30, %t34
  %t36 = load ptr, ptr %v59, align 8
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t35, %t40
  %t42 = load ptr, ptr %v59, align 8
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t41, %t46
  store i32 %t47, ptr %v60, align 4
  %t48 = load ptr, ptr %v59, align 8
  %t49 = icmp ne ptr %t48, null
  br i1 %t49, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t48)
  br label %L2
L2:
  %t50 = load i32, ptr %v60, align 4
  %t51 = add nsw i32 1200, 70
  %t52 = add nsw i32 %t51, 7
  %t53 = add nsw i32 %t52, 10
  %t54 = add nsw i32 %t53, 7
  %t55 = icmp eq i32 %t50, %t54
  %t56 = zext i1 %t55 to i32
  ret i32 %t56
}

define internal i32 @"?references@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca [2 x i32], align 4
  %v68 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  store ptr %m0, ptr %v62, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0Pair@@QEAA@XZ"(ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = call ptr @"??0Pair@@QEAA@XZ"(ptr %t2)
  store ptr %m1, ptr %v63, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  %t4 = call ptr @"??0Pair@@QEAA@HH@Z"(ptr %m2, i32 1, i32 2)
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  %t6 = call ptr @"??0Pair@@QEAA@XZ"(ptr %t5)
  store ptr %m2, ptr %v64, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  store ptr %m3, ptr %v65, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 12, i1 false)
  store i32 5, ptr %m4, align 4
  store ptr %m4, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 8, i1 false)
  store i32 8, ptr %v67, align 4
  %t9 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 9, ptr %t9, align 4
  store ptr %v67, ptr %v68, align 8
  %t10 = load ptr, ptr %v68, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store i32 10, ptr %t13, align 4
  %t14 = load ptr, ptr %v62, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp eq i32 %t18, 4
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = load ptr, ptr %v63, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp eq i32 %t24, 3
  br label %L2
L2:
  %t26 = phi i1 [ false, %L0 ], [ %t25, %L1 ]
  br i1 %t26, label %L3, label %L4
L3:
  %t27 = load ptr, ptr %v63, align 8
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp eq i32 %t32, 4
  br label %L4
L4:
  %t34 = phi i1 [ false, %L2 ], [ %t33, %L3 ]
  br i1 %t34, label %L5, label %L6
L5:
  %t35 = load ptr, ptr %v64, align 8
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = icmp eq i32 %t40, 2
  br label %L6
L6:
  %t42 = phi i1 [ false, %L4 ], [ %t41, %L5 ]
  br i1 %t42, label %L7, label %L8
L7:
  %t43 = load ptr, ptr %v64, align 8
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp eq i32 %t47, 3
  br label %L8
L8:
  %t49 = phi i1 [ false, %L6 ], [ %t48, %L7 ]
  br i1 %t49, label %L9, label %L10
L9:
  %t50 = load ptr, ptr %v65, align 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = icmp eq i32 %t51, 0
  br label %L10
L10:
  %t53 = phi i1 [ false, %L8 ], [ %t52, %L9 ]
  br i1 %t53, label %L11, label %L12
L11:
  %t54 = load ptr, ptr %v65, align 8
  %t55 = getelementptr inbounds i8, ptr %t54, i64 8
  %t56 = load i64, ptr %t55, align 8
  %t57 = sext i32 3 to i64
  %t58 = icmp eq i64 %t56, %t57
  br label %L12
L12:
  %t59 = phi i1 [ false, %L10 ], [ %t58, %L11 ]
  br i1 %t59, label %L13, label %L14
L13:
  %t60 = load ptr, ptr %v66, align 8
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = icmp eq i32 %t64, 5
  br label %L14
L14:
  %t66 = phi i1 [ false, %L12 ], [ %t65, %L13 ]
  br i1 %t66, label %L15, label %L16
L15:
  %t67 = load ptr, ptr %v66, align 8
  %t68 = sext i32 2 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %t67, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = icmp eq i32 %t71, 0
  br label %L16
L16:
  %t73 = phi i1 [ false, %L14 ], [ %t72, %L15 ]
  br i1 %t73, label %L17, label %L18
L17:
  %t74 = sext i32 1 to i64
  %t75 = mul i64 %t74, 4
  %t76 = getelementptr inbounds i8, ptr %v67, i64 %t75
  %t77 = load i32, ptr %t76, align 4
  %t78 = icmp eq i32 %t77, 10
  br label %L18
L18:
  %t79 = phi i1 [ false, %L16 ], [ %t78, %L17 ]
  %t80 = zext i1 %t79 to i32
  ret i32 %t80
}

define internal i32 @"?numbers@@YAHH@Z"(i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  %v71 = alloca [3 x i32], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v69, align 4
  store i32 %t0, ptr %v71, align 4
  %t1 = getelementptr inbounds i8, ptr %v71, i64 4
  %t2 = load i32, ptr %v69, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v71, i64 8
  %t4 = load i32, ptr %v69, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v71, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v69, align 4
  %t10 = icmp eq i32 %t8, %t9
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v71, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v69, align 4
  %t16 = icmp eq i32 %t14, %t15
  br label %L2
L2:
  %t17 = phi i1 [ false, %L0 ], [ %t16, %L1 ]
  br i1 %t17, label %L3, label %L4
L3:
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v71, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load i32, ptr %v69, align 4
  %t23 = icmp eq i32 %t21, %t22
  br label %L4
L4:
  %t24 = phi i1 [ false, %L2 ], [ %t23, %L3 ]
  %t25 = zext i1 %t24 to i32
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  br label %L1
L3:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0Text@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Pair@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v48, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pair@@QEAA@HH@Z" = comdat any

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

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [5 x i8] c"four\00", align 1

@"static.53.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.53.0.guard" = internal global i32 0, align 4

@"static.54.1" = internal global [8 x i8] zeroinitializer, align 4

@"static.54.1.guard" = internal global i32 0, align 4

@"static.55.2" = internal global [8 x i8] zeroinitializer, align 4

@"static.55.2.guard" = internal global i32 0, align 4

@"static.56.3" = internal global [16 x i8] zeroinitializer, align 16

@"static.56.3.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

