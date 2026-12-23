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
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 6, ptr %t3, align 4
  store ptr %t1, ptr %v27, align 8
  %t4 = mul i64 1, 4
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store i32 7, ptr %t5, align 4
  store ptr %t5, ptr %v28, align 8
  %t6 = call ptr @"??$make@HHH@@YAPEAHHHH@Z"(i32 1, i32 2, i32 3)
  store ptr %t6, ptr %v29, align 8
  %t7 = call ptr @"??$make@H@@YAPEAHH@Z"(i32 8)
  store ptr %t7, ptr %v30, align 8
  %t8 = call ptr @"??$make@$$V@@YAPEAHXZ"()
  store ptr %t8, ptr %v31, align 8
  %t9 = mul i64 2, 1
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  store i8 97, ptr %t10, align 1
  %t11 = getelementptr inbounds i8, ptr %t10, i64 1
  store i8 98, ptr %t11, align 1
  store ptr %t10, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 2, ptr %v33, align 4
  %t12 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 3, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 4, ptr %v34, align 4
  %t13 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 5, ptr %t13, align 4
  %t14 = mul i64 2, 8
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t14)
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t15, ptr align 4 %v33, i64 8, i1 false)
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t16, ptr align 4 %v34, i64 8, i1 false)
  store ptr %t15, ptr %v35, align 8
  %t17 = load ptr, ptr %v27, align 8
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load ptr, ptr %v27, align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t21, %t27
  %t29 = load ptr, ptr %v27, align 8
  %t30 = sext i32 2 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t28, %t34
  %t36 = load ptr, ptr %v28, align 8
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 1000
  %t42 = add nsw i32 %t35, %t41
  %t43 = load ptr, ptr %v29, align 8
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = load ptr, ptr %v29, align 8
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 2
  %t54 = add nsw i32 %t47, %t53
  %t55 = load ptr, ptr %v29, align 8
  %t56 = sext i32 2 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 3
  %t61 = add nsw i32 %t54, %t60
  %t62 = mul nsw i32 %t61, 10000
  %t63 = add nsw i32 %t42, %t62
  %t64 = load ptr, ptr %v30, align 8
  %t65 = sext i32 0 to i64
  %t66 = mul i64 %t65, 4
  %t67 = getelementptr inbounds i8, ptr %t64, i64 %t66
  %t68 = load i32, ptr %t67, align 4
  %t69 = mul nsw i32 %t68, 1000000
  %t70 = add nsw i32 %t63, %t69
  %t71 = load ptr, ptr %v32, align 8
  %t72 = sext i32 1 to i64
  %t73 = getelementptr inbounds i8, ptr %t71, i64 %t72
  %t74 = load i8, ptr %t73, align 1
  %t75 = load ptr, ptr %v32, align 8
  %t76 = sext i32 0 to i64
  %t77 = getelementptr inbounds i8, ptr %t75, i64 %t76
  %t78 = load i8, ptr %t77, align 1
  %t79 = sext i8 %t74 to i32
  %t80 = sext i8 %t78 to i32
  %t81 = sub nsw i32 %t79, %t80
  %t82 = add nsw i32 %t70, %t81
  %t83 = load ptr, ptr %v35, align 8
  %t84 = sext i32 1 to i64
  %t85 = mul i64 %t84, 8
  %t86 = getelementptr inbounds i8, ptr %t83, i64 %t85
  %t87 = getelementptr inbounds i8, ptr %t86, i64 4
  %t88 = load i32, ptr %t87, align 4
  %t89 = mul nsw i32 %t88, 10000000
  %t90 = add nsw i32 %t82, %t89
  %t91 = call i32 @"??$total@HH@@YAHHH@Z"(i32 1, i32 2)
  %t92 = add nsw i32 %t90, %t91
  %t93 = call i32 @"??$total@$$V@@YAHXZ"()
  %t94 = add nsw i32 %t92, %t93
  store i32 %t94, ptr %v36, align 4
  %t95 = load ptr, ptr %v27, align 8
  %t96 = icmp ne ptr %t95, null
  br i1 %t96, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t95)
  br label %L2
L2:
  %t97 = load ptr, ptr %v28, align 8
  %t98 = icmp ne ptr %t97, null
  br i1 %t98, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t97)
  br label %L4
L4:
  %t99 = load ptr, ptr %v29, align 8
  %t100 = icmp ne ptr %t99, null
  br i1 %t100, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t99)
  br label %L6
L6:
  %t101 = load ptr, ptr %v30, align 8
  %t102 = icmp ne ptr %t101, null
  br i1 %t102, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t101)
  br label %L8
L8:
  %t103 = load ptr, ptr %v31, align 8
  %t104 = icmp ne ptr %t103, null
  br i1 %t104, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t103)
  br label %L10
L10:
  %t105 = load ptr, ptr %v32, align 8
  %t106 = icmp ne ptr %t105, null
  br i1 %t106, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t105)
  br label %L12
L12:
  %t107 = load ptr, ptr %v35, align 8
  %t108 = icmp ne ptr %t107, null
  br i1 %t108, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t107)
  br label %L14
L14:
  %t109 = load i32, ptr %v36, align 4
  ret i32 %t109
}

define linkonce_odr dso_local ptr @"??$make@HHH@@YAPEAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i32 %a2, ptr %v40, align 4
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v40, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t5, ptr %t6, align 4
  ret ptr %t1
}

$"??$make@HHH@@YAPEAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make@H@@YAPEAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = mul i64 1, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  ret ptr %t1
}

$"??$make@H@@YAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make@$$V@@YAPEAHXZ"() comdat {
L0:
  %t0 = mul i64 0, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  ret ptr %t1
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
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 %t2, i1 false)
  %t4 = load i32, ptr %v38, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr %v39, align 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 %t5, ptr %t6, align 4
  store ptr %t3, ptr %v23, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v25, align 4
  %t8 = zext i32 %t7 to i64
  %t9 = icmp ule i64 %t8, 2
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load i32, ptr %v24, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v23, align 8
  %t13 = load i32, ptr %v25, align 4
  %t14 = zext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t11, %t17
  store i32 %t18, ptr %v24, align 4
  br label %L3
L3:
  %t19 = load i32, ptr %v25, align 4
  %t20 = add i32 %t19, 1
  store i32 %t20, ptr %v25, align 4
  br label %L1
L4:
  %t21 = load ptr, ptr %v23, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t21)
  br label %L6
L6:
  %t23 = load i32, ptr %v24, align 4
  ret i32 %t23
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
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 %t2, i1 false)
  store ptr %t3, ptr %v23, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v25, align 4
  %t5 = zext i32 %t4 to i64
  %t6 = icmp ule i64 %t5, 0
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v24, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v23, align 8
  %t10 = load i32, ptr %v25, align 4
  %t11 = zext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t8, %t14
  store i32 %t15, ptr %v24, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v25, align 4
  %t17 = add i32 %t16, 1
  store i32 %t17, ptr %v25, align 4
  br label %L1
L4:
  %t18 = load ptr, ptr %v23, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t18)
  br label %L6
L6:
  %t20 = load i32, ptr %v24, align 4
  ret i32 %t20
}

$"??$total@$$V@@YAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

