target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?nx@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@@3HA", align 4
  %t2 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca [2 x [4 x i8]], align 4
  %v37 = alloca [3 x i32], align 4
  %v38 = alloca [3 x i32], align 4
  %v39 = alloca [20 x i8], align 4
  %v42 = alloca [2 x ptr], align 8
  %v43 = alloca [2 x ptr], align 8
  %v44 = alloca [2 x [2 x i32]], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0V@@QEAA@H@Z"(ptr %v36, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  %t2 = call ptr @"??0V@@QEAA@HH@Z"(ptr %t1, i32 1, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 12, i1 false)
  %t3 = call i32 @"?nx@@YAHXZ"()
  store i32 %t3, ptr %v37, align 4
  %t4 = getelementptr inbounds i8, ptr %v37, i64 4
  %t5 = call i32 @"?nx@@YAHXZ"()
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  store i32 7, ptr %v38, align 4
  %t6 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = call ptr @"??0H@@QEAA@XZ"(ptr %v39)
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 16, i1 false)
  store ptr null, ptr %v42, align 8
  %t8 = getelementptr inbounds i8, ptr %v42, i64 8
  store ptr null, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v43, align 8
  %t9 = getelementptr inbounds i8, ptr %v43, i64 8
  store ptr @.str.1, ptr %t9, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 1, ptr %v44, align 4
  %t10 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v44, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  store i32 3, ptr %t11, align 4
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 4
  %t14 = add i64 %t13, 8
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t14)
  store i64 %t12, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t16, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0V@@QEAA@H@Z"(ptr %t16, i32 6)
  %t18 = getelementptr inbounds i8, ptr %t16, i64 4
  %t19 = call ptr @"??0V@@QEAA@H@Z"(ptr %t18, i32 7)
  store ptr %t16, ptr %v46, align 8
  %t20 = load ptr, ptr %v46, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  store i32 %t24, ptr %v47, align 4
  %t25 = load ptr, ptr %v46, align 8
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L1, label %L2
L1:
  %t27 = getelementptr inbounds i8, ptr %t25, i64 -8
  %t28 = load i64, ptr %t27, align 8
  store i64 %t28, ptr %m0, align 8
  br label %L3
L3:
  %t29 = load i64, ptr %m0, align 8
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %L4, label %L5
L4:
  %t31 = sub i64 %t29, 1
  store i64 %t31, ptr %m0, align 8
  %t32 = getelementptr inbounds [4 x i8], ptr %t25, i64 %t31
  call void @"??1V@@QEAA@XZ"(ptr %t32)
  br label %L3
L5:
  %t33 = mul i64 %t28, 4
  %t34 = add i64 %t33, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t27, i64 %t34)
  br label %L2
L2:
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %v36, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v37, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t38, %t43
  %t45 = sext i32 2 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v37, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t44, %t48
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %v38, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 1000
  %t55 = add nsw i32 %t49, %t54
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %v39, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 3
  %t61 = add nsw i32 %t55, %t60
  %t62 = getelementptr inbounds i8, ptr %v39, i64 12
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %t62, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 5
  %t68 = add nsw i32 %t61, %t67
  %t69 = call i32 @"??$pk@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t70 = add nsw i32 %t68, %t69
  %t71 = sext i32 1 to i64
  %t72 = mul i64 %t71, 8
  %t73 = getelementptr inbounds i8, ptr %v43, i64 %t72
  %t74 = load ptr, ptr %t73, align 8
  %t75 = sext i32 0 to i64
  %t76 = getelementptr inbounds i8, ptr %t74, i64 %t75
  %t77 = load i8, ptr %t76, align 1
  %t78 = sext i8 %t77 to i32
  %t79 = add nsw i32 %t70, %t78
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 8
  %t82 = getelementptr inbounds i8, ptr %v44, i64 %t81
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 4
  %t85 = getelementptr inbounds i8, ptr %t82, i64 %t84
  %t86 = load i32, ptr %t85, align 4
  %t87 = mul nsw i32 %t86, 7
  %t88 = add nsw i32 %t79, %t87
  %t89 = sext i32 1 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr @"static.45.0", i64 %t90
  %t92 = load i32, ptr %t91, align 4
  %t93 = mul nsw i32 %t92, 11
  %t94 = add nsw i32 %t88, %t93
  %t95 = load i32, ptr %v47, align 4
  %t96 = mul nsw i32 %t95, 13
  %t97 = add nsw i32 %t94, %t96
  %t98 = sext i32 0 to i64
  %t99 = mul i64 %t98, 8
  %t100 = getelementptr inbounds i8, ptr %v42, i64 %t99
  %t101 = load ptr, ptr %t100, align 8
  %t102 = icmp eq ptr %t101, null
  %t103 = zext i1 %t102 to i32
  %t104 = add nsw i32 %t97, %t103
  %t105 = getelementptr inbounds i8, ptr %v39, i64 12
  %t106 = getelementptr inbounds i8, ptr %t105, i64 4
  call void @"??1V@@QEAA@XZ"(ptr %t106)
  call void @"??1V@@QEAA@XZ"(ptr %t105)
  %t107 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @"??1V@@QEAA@XZ"(ptr %t107)
  call void @"??1V@@QEAA@XZ"(ptr %v36)
  ret i32 %t104
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v17, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0V@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = call ptr @"??0V@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call ptr @"??0V@@QEAA@H@Z"(ptr %t5, i32 4)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$pk@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v32 = alloca [3 x i32], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  store i32 %a2, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v49, align 4
  store i32 %t0, ptr %v32, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 4
  %t2 = load i32, ptr %v50, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v32, i64 8
  %t4 = load i32, ptr %v51, align 4
  store i32 %t4, ptr %t3, align 4
  store i32 0, ptr %v33, align 4
  store ptr %v32, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v32, i64 12
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v34, align 4
  %t11 = load i32, ptr %v33, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v34, align 4
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v33, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v33, align 4
  ret i32 %t17
}

$"??$pk@HHH@@YAHHHH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@"static.45.0" = internal global [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

