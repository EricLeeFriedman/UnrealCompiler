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
  %t13 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store i64 2, ptr %t13, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  %t15 = call ptr @"??0V@@QEAA@H@Z"(ptr %t14, i32 6)
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  %t17 = call ptr @"??0V@@QEAA@H@Z"(ptr %t16, i32 7)
  store ptr %t14, ptr %v46, align 8
  %t18 = load ptr, ptr %v46, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v47, align 4
  %t23 = load ptr, ptr %v46, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L1, label %L2
L1:
  %t25 = getelementptr inbounds i8, ptr %t23, i64 -8
  %t26 = load i64, ptr %t25, align 8
  store i64 %t26, ptr %m0, align 8
  br label %L3
L3:
  %t27 = load i64, ptr %m0, align 8
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = sub i64 %t27, 1
  store i64 %t29, ptr %m0, align 8
  %t30 = getelementptr inbounds [4 x i8], ptr %t23, i64 %t29
  call void @"??1V@@QEAA@XZ"(ptr %t30)
  br label %L3
L5:
  %t31 = mul i64 %t26, 4
  %t32 = add i64 %t31, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t25, i64 %t32)
  br label %L2
L2:
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %v36, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %v37, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 100
  %t42 = add nsw i32 %t36, %t41
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v37, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t42, %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v38, i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = mul nsw i32 %t51, 1000
  %t53 = add nsw i32 %t47, %t52
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %v39, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = mul nsw i32 %t57, 3
  %t59 = add nsw i32 %t53, %t58
  %t60 = getelementptr inbounds i8, ptr %v39, i64 12
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = mul nsw i32 %t64, 5
  %t66 = add nsw i32 %t59, %t65
  %t67 = call i32 @"??$pk@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t68 = add nsw i32 %t66, %t67
  %t69 = sext i32 1 to i64
  %t70 = mul i64 %t69, 8
  %t71 = getelementptr inbounds i8, ptr %v43, i64 %t70
  %t72 = load ptr, ptr %t71, align 8
  %t73 = sext i32 0 to i64
  %t74 = getelementptr inbounds i8, ptr %t72, i64 %t73
  %t75 = load i8, ptr %t74, align 1
  %t76 = sext i8 %t75 to i32
  %t77 = add nsw i32 %t68, %t76
  %t78 = sext i32 1 to i64
  %t79 = mul i64 %t78, 8
  %t80 = getelementptr inbounds i8, ptr %v44, i64 %t79
  %t81 = sext i32 0 to i64
  %t82 = mul i64 %t81, 4
  %t83 = getelementptr inbounds i8, ptr %t80, i64 %t82
  %t84 = load i32, ptr %t83, align 4
  %t85 = mul nsw i32 %t84, 7
  %t86 = add nsw i32 %t77, %t85
  %t87 = sext i32 1 to i64
  %t88 = mul i64 %t87, 4
  %t89 = getelementptr inbounds i8, ptr @"static.45.0", i64 %t88
  %t90 = load i32, ptr %t89, align 4
  %t91 = mul nsw i32 %t90, 11
  %t92 = add nsw i32 %t86, %t91
  %t93 = load i32, ptr %v47, align 4
  %t94 = mul nsw i32 %t93, 13
  %t95 = add nsw i32 %t92, %t94
  %t96 = sext i32 0 to i64
  %t97 = mul i64 %t96, 8
  %t98 = getelementptr inbounds i8, ptr %v42, i64 %t97
  %t99 = load ptr, ptr %t98, align 8
  %t100 = icmp eq ptr %t99, null
  %t101 = zext i1 %t100 to i32
  %t102 = add nsw i32 %t95, %t101
  %t103 = getelementptr inbounds i8, ptr %v39, i64 12
  %t104 = getelementptr inbounds i8, ptr %t103, i64 4
  call void @"??1V@@QEAA@XZ"(ptr %t104)
  call void @"??1V@@QEAA@XZ"(ptr %t103)
  %t105 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @"??1V@@QEAA@XZ"(ptr %t105)
  call void @"??1V@@QEAA@XZ"(ptr %v36)
  ret i32 %t102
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

