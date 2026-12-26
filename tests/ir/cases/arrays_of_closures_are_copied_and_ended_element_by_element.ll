target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?gone@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v43, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  store i32 0, ptr %v41, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v42, i32 3)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v42)
  %t2 = call i32 @"??$use@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m0)
  store i32 %t2, ptr %v41, align 4
  call void @"??1C@@QEAA@XZ"(ptr %v42)
  %t3 = load i32, ptr %v41, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr @"?copies@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?gone@@3HA", align 4
  %t9 = srem i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?copies@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?copies@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = call i32 @"lambda.0"(ptr %t3, i32 1)
  %t5 = load ptr, ptr %v33, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = call i32 @"lambda.0"(ptr %t8, i32 2)
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$use@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v22 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca [16 x i8], align 4
  %v27 = alloca ptr, align 8
  %v31 = alloca [8 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v26, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v26, i64 4
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  %t6 = load ptr, ptr %v22, align 8
  %t7 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load ptr, ptr %v22, align 8
  %t10 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9)
  %t11 = load i32, ptr %v25, align 4
  %t12 = mul nsw i32 %t11, 7
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v26, i64 %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = call i32 @"lambda.0"(ptr %t18, i32 1)
  %t20 = add nsw i32 %t12, %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %v26, i64 %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = call i32 @"lambda.0"(ptr %t26, i32 2)
  %t28 = add nsw i32 %t20, %t27
  store i32 %t28, ptr %v25, align 4
  %t29 = getelementptr inbounds i8, ptr %v26, i64 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t30)
  call void @"??1C@@QEAA@XZ"(ptr %t29)
  %t31 = getelementptr inbounds i8, ptr %v26, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t31)
  call void @"??1C@@QEAA@XZ"(ptr %v26)
  %t32 = sext i32 3 to i64
  %t33 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 20)
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  store i64 3, ptr %t33, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t34, i8 0, i64 12, i1 false)
  %t35 = load ptr, ptr %v22, align 8
  %t36 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t34, ptr %t35)
  %t37 = getelementptr inbounds i8, ptr %t34, i64 4
  %t38 = load ptr, ptr %v22, align 8
  %t39 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t37, ptr %t38)
  %t40 = getelementptr inbounds i8, ptr %t34, i64 8
  %t41 = load ptr, ptr %v22, align 8
  %t42 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t40, ptr %t41)
  store ptr %t34, ptr %v27, align 8
  %t43 = load i32, ptr %v25, align 4
  %t44 = mul nsw i32 %t43, 7
  %t45 = load ptr, ptr %v27, align 8
  %t46 = sext i32 2 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = call i32 @"lambda.0"(ptr %t48, i32 1)
  %t50 = add nsw i32 %t44, %t49
  store i32 %t50, ptr %v25, align 4
  %t51 = load ptr, ptr %v27, align 8
  %t52 = icmp ne ptr %t51, null
  br i1 %t52, label %L1, label %L2
L1:
  %t53 = getelementptr inbounds i8, ptr %t51, i64 -8
  %t54 = load i64, ptr %t53, align 8
  store i64 %t54, ptr %m0, align 8
  br label %L3
L3:
  %t55 = load i64, ptr %m0, align 8
  %t56 = icmp ne i64 %t55, 0
  br i1 %t56, label %L4, label %L5
L4:
  %t57 = sub i64 %t55, 1
  store i64 %t57, ptr %m0, align 8
  %t58 = getelementptr inbounds [4 x i8], ptr %t51, i64 %t57
  call void @"??1C@@QEAA@XZ"(ptr %t58)
  br label %L3
L5:
  %t59 = mul i64 %t54, 4
  %t60 = add i64 %t59, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t53, i64 %t60)
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  %t61 = load ptr, ptr %v22, align 8
  %t62 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v31, ptr %t61)
  %t63 = getelementptr inbounds i8, ptr %v31, i64 4
  %t64 = load ptr, ptr %v22, align 8
  %t65 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t63, ptr %t64)
  %t66 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t67 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t66, ptr %v31)
  %t68 = getelementptr inbounds i8, ptr %t66, i64 4
  %t69 = getelementptr inbounds i8, ptr %v31, i64 4
  %t70 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t68, ptr %t69)
  store ptr %t66, ptr %v32, align 8
  %t71 = load i32, ptr %v25, align 4
  %t72 = mul nsw i32 %t71, 7
  %t73 = load ptr, ptr %v32, align 8
  %t74 = sext i32 1 to i64
  %t75 = mul i64 %t74, 4
  %t76 = getelementptr inbounds i8, ptr %t73, i64 %t75
  %t77 = call i32 @"lambda.0"(ptr %t76, i32 1)
  %t78 = add nsw i32 %t72, %t77
  store i32 %t78, ptr %v25, align 4
  %t79 = load ptr, ptr %v32, align 8
  %t80 = icmp ne ptr %t79, null
  br i1 %t80, label %L6, label %L7
L6:
  %t81 = getelementptr inbounds i8, ptr %t79, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t81)
  call void @"??1C@@QEAA@XZ"(ptr %t79)
  call void @"??3@YAXPEAX_K@Z"(ptr %t79, i64 8)
  br label %L7
L7:
  %t82 = getelementptr inbounds i8, ptr %v31, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t82)
  call void @"??1C@@QEAA@XZ"(ptr %v31)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t83 = load ptr, ptr %v22, align 8
  %t84 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v33, ptr %t83)
  %t85 = getelementptr inbounds i8, ptr %v33, i64 4
  %t86 = load ptr, ptr %v22, align 8
  %t87 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t85, ptr %t86)
  %t88 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v34, ptr %v33)
  %t89 = getelementptr inbounds i8, ptr %v34, i64 4
  %t90 = getelementptr inbounds i8, ptr %v33, i64 4
  %t91 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t89, ptr %t90)
  %t92 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v35, ptr %v34)
  %t93 = getelementptr inbounds i8, ptr %v35, i64 4
  %t94 = getelementptr inbounds i8, ptr %v34, i64 4
  %t95 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t93, ptr %t94)
  %t96 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v33)
  %t97 = getelementptr inbounds i8, ptr %v36, i64 4
  %t98 = getelementptr inbounds i8, ptr %v33, i64 4
  %t99 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t97, ptr %t98)
  store ptr %v36, ptr %v37, align 8
  %t100 = getelementptr inbounds i8, ptr %v36, i64 4
  store ptr %t100, ptr %v38, align 8
  store ptr %v33, ptr %m1, align 8
  %t101 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr %t101, ptr %m2, align 8
  br label %L8
L8:
  %t102 = load ptr, ptr %m1, align 8
  %t103 = load ptr, ptr %m2, align 8
  %t104 = icmp ne ptr %t102, %t103
  br i1 %t104, label %L9, label %L11
L9:
  %t105 = load ptr, ptr %m1, align 8
  %t106 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v39, ptr %t105)
  %t107 = load i32, ptr %v25, align 4
  %t108 = mul nsw i32 %t107, 7
  %t109 = call i32 @"lambda.0"(ptr %v39, i32 2)
  %t110 = add nsw i32 %t108, %t109
  store i32 %t110, ptr %v25, align 4
  call void @"??1C@@QEAA@XZ"(ptr %v39)
  br label %L10
L10:
  %t111 = load ptr, ptr %m1, align 8
  %t112 = getelementptr inbounds i8, ptr %t111, i64 4
  store ptr %t112, ptr %m1, align 8
  br label %L8
L11:
  %t113 = load i32, ptr %v25, align 4
  %t114 = mul nsw i32 %t113, 7
  %t115 = call i32 @"lambda.1"(ptr %v35)
  %t116 = add nsw i32 %t114, %t115
  %t117 = load ptr, ptr %v37, align 8
  %t118 = call i32 @"lambda.0"(ptr %t117, i32 3)
  %t119 = add nsw i32 %t116, %t118
  %t120 = load ptr, ptr %v38, align 8
  %t121 = call i32 @"lambda.0"(ptr %t120, i32 4)
  %t122 = add nsw i32 %t119, %t121
  store i32 %t122, ptr %v25, align 4
  %t123 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t123)
  call void @"??1C@@QEAA@XZ"(ptr %v36)
  %t124 = getelementptr inbounds i8, ptr %v35, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t124)
  call void @"??1C@@QEAA@XZ"(ptr %v35)
  %t125 = getelementptr inbounds i8, ptr %v34, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t125)
  call void @"??1C@@QEAA@XZ"(ptr %v34)
  %t126 = getelementptr inbounds i8, ptr %v33, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t126)
  call void @"??1C@@QEAA@XZ"(ptr %v33)
  %t127 = load i32, ptr %v25, align 4
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t127
}

$"??$use@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

