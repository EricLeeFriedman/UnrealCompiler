target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 6, ptr %t2, align 4
  store ptr %t0, ptr %v27, align 8
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 7, ptr %t3, align 4
  store ptr %t3, ptr %v28, align 8
  %t4 = call ptr @"??$make@HHH@@YAPEAHHHH@Z"(i32 1, i32 2, i32 3)
  store ptr %t4, ptr %v29, align 8
  %t5 = call ptr @"??$make@H@@YAPEAHH@Z"(i32 8)
  store ptr %t5, ptr %v30, align 8
  %t6 = call ptr @"??$make@$$V@@YAPEAHXZ"()
  store ptr %t6, ptr %v31, align 8
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 2)
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 2, i1 false)
  store i8 97, ptr %t7, align 1
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store i8 98, ptr %t8, align 1
  store ptr %t7, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 2, ptr %v33, align 4
  %t9 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 3, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 4, ptr %v34, align 4
  %t10 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 5, ptr %t10, align 4
  %t11 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t11, ptr align 4 %v33, i64 8, i1 false)
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t12, ptr align 4 %v34, i64 8, i1 false)
  store ptr %t11, ptr %v35, align 8
  %t13 = load ptr, ptr %v27, align 8
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = load ptr, ptr %v27, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v27, align 8
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 100
  %t31 = add nsw i32 %t24, %t30
  %t32 = load ptr, ptr %v28, align 8
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 1000
  %t38 = add nsw i32 %t31, %t37
  %t39 = load ptr, ptr %v29, align 8
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = load ptr, ptr %v29, align 8
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = add nsw i32 %t43, %t49
  %t51 = load ptr, ptr %v29, align 8
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 3
  %t57 = add nsw i32 %t50, %t56
  %t58 = mul nsw i32 %t57, 10000
  %t59 = add nsw i32 %t38, %t58
  %t60 = load ptr, ptr %v30, align 8
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = mul nsw i32 %t64, 1000000
  %t66 = add nsw i32 %t59, %t65
  %t67 = load ptr, ptr %v32, align 8
  %t68 = sext i32 1 to i64
  %t69 = getelementptr inbounds i8, ptr %t67, i64 %t68
  %t70 = load i8, ptr %t69, align 1
  %t71 = load ptr, ptr %v32, align 8
  %t72 = sext i32 0 to i64
  %t73 = getelementptr inbounds i8, ptr %t71, i64 %t72
  %t74 = load i8, ptr %t73, align 1
  %t75 = sext i8 %t70 to i32
  %t76 = sext i8 %t74 to i32
  %t77 = sub nsw i32 %t75, %t76
  %t78 = add nsw i32 %t66, %t77
  %t79 = load ptr, ptr %v35, align 8
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 8
  %t82 = getelementptr inbounds i8, ptr %t79, i64 %t81
  %t83 = getelementptr inbounds i8, ptr %t82, i64 4
  %t84 = load i32, ptr %t83, align 4
  %t85 = mul nsw i32 %t84, 10000000
  %t86 = add nsw i32 %t78, %t85
  %t87 = call i32 @"??$total@HH@@YAHHH@Z"(i32 1, i32 2)
  %t88 = add nsw i32 %t86, %t87
  %t89 = call i32 @"??$total@$$V@@YAHXZ"()
  %t90 = add nsw i32 %t88, %t89
  store i32 %t90, ptr %v36, align 4
  %t91 = load ptr, ptr %v27, align 8
  %t92 = icmp ne ptr %t91, null
  br i1 %t92, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t91)
  br label %L2
L2:
  %t93 = load ptr, ptr %v28, align 8
  %t94 = icmp ne ptr %t93, null
  br i1 %t94, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t93)
  br label %L4
L4:
  %t95 = load ptr, ptr %v29, align 8
  %t96 = icmp ne ptr %t95, null
  br i1 %t96, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t95)
  br label %L6
L6:
  %t97 = load ptr, ptr %v30, align 8
  %t98 = icmp ne ptr %t97, null
  br i1 %t98, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t97)
  br label %L8
L8:
  %t99 = load ptr, ptr %v31, align 8
  %t100 = icmp ne ptr %t99, null
  br i1 %t100, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t99)
  br label %L10
L10:
  %t101 = load ptr, ptr %v32, align 8
  %t102 = icmp ne ptr %t101, null
  br i1 %t102, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t101)
  br label %L12
L12:
  %t103 = load ptr, ptr %v35, align 8
  %t104 = icmp ne ptr %t103, null
  br i1 %t104, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t103)
  br label %L14
L14:
  %t105 = load i32, ptr %v36, align 4
  ret i32 %t105
}

define linkonce_odr dso_local ptr @"??$make@HHH@@YAPEAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i32 %a2, ptr %v40, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = load i32, ptr %v38, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load i32, ptr %v39, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = load i32, ptr %v40, align 4
  store i32 %t5, ptr %t4, align 4
  ret ptr %t0
}

$"??$make@HHH@@YAPEAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make@H@@YAPEAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v38, align 4
  store i32 %t1, ptr %t0, align 4
  ret ptr %t0
}

$"??$make@H@@YAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make@$$V@@YAPEAHXZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 0)
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 0, i1 false)
  ret ptr %t0
}

$"??$make@$$V@@YAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$total@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = sext i32 1 to i64
  %t1 = add i64 2, %t0
  %t2 = mul i64 %t1, 4
  %t3 = icmp ugt i64 %t1, 4611686018427387903
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = icmp ult i64 %t1, 2
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  %t8 = load i32, ptr %v38, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  %t10 = load i32, ptr %v39, align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = sub i64 %t2, 8
  %t12 = getelementptr inbounds i8, ptr %t7, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t12, i8 0, i64 %t11, i1 false)
  store ptr %t7, ptr %v23, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t13 = load i32, ptr %v25, align 4
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ule i64 %t14, 2
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load i32, ptr %v24, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v23, align 8
  %t19 = load i32, ptr %v25, align 4
  %t20 = zext i32 %t19 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t17, %t23
  store i32 %t24, ptr %v24, align 4
  br label %L3
L3:
  %t25 = load i32, ptr %v25, align 4
  %t26 = add i32 %t25, 1
  store i32 %t26, ptr %v25, align 4
  br label %L1
L4:
  %t27 = load ptr, ptr %v23, align 8
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t27)
  br label %L6
L6:
  %t29 = load i32, ptr %v24, align 4
  ret i32 %t29
}

$"??$total@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$total@$$V@@YAHXZ"() comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  %t1 = add i64 0, %t0
  %t2 = mul i64 %t1, 4
  %t3 = icmp ugt i64 %t1, 4611686018427387903
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 %t2, i1 false)
  store ptr %t5, ptr %v23, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t6 = load i32, ptr %v25, align 4
  %t7 = zext i32 %t6 to i64
  %t8 = icmp ule i64 %t7, 0
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load i32, ptr %v24, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load ptr, ptr %v23, align 8
  %t12 = load i32, ptr %v25, align 4
  %t13 = zext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t10, %t16
  store i32 %t17, ptr %v24, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v25, align 4
  %t19 = add i32 %t18, 1
  store i32 %t19, ptr %v25, align 4
  br label %L1
L4:
  %t20 = load ptr, ptr %v23, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t20)
  br label %L6
L6:
  %t22 = load i32, ptr %v24, align 4
  ret i32 %t22
}

$"??$total@$$V@@YAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

