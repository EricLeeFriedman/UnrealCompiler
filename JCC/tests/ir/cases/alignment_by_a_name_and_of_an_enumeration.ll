target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?held@@3UHolds@@A" = dso_local global [32 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\00\05\00\00\00\00\00\00\00\00\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v85 = alloca [32 x i8], align 16
  %v86 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v85, ptr align 16 @"?held@@3UHolds@@A", i64 32, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = mul i64 128, %t0
  %t2 = add i64 64, %t1
  %t3 = sext i32 5 to i64
  %t4 = mul i64 64, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 7 to i64
  %t7 = mul i64 8, %t6
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 11 to i64
  %t10 = mul i64 16, %t9
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  store i32 %t12, ptr %v86, align 4
  %t13 = sext i32 13 to i64
  %t14 = mul i64 4, %t13
  %t15 = sext i32 17 to i64
  %t16 = mul i64 32, %t15
  %t17 = add i64 %t14, %t16
  %t18 = sext i32 19 to i64
  %t19 = mul i64 16, %t18
  %t20 = add i64 %t17, %t19
  %t21 = sext i32 23 to i64
  %t22 = mul i64 64, %t21
  %t23 = add i64 %t20, %t22
  %t24 = sext i32 29 to i64
  %t25 = mul i64 16, %t24
  %t26 = add i64 %t23, %t25
  %t27 = load i32, ptr %v86, align 4
  %t28 = sext i32 %t27 to i64
  %t29 = add i64 %t28, %t26
  %t30 = trunc i64 %t29 to i32
  store i32 %t30, ptr %v86, align 4
  %t31 = sext i32 31 to i64
  %t32 = mul i64 4, %t31
  %t33 = sext i32 37 to i64
  %t34 = mul i64 16, %t33
  %t35 = add i64 %t32, %t34
  %t36 = sext i32 41 to i64
  %t37 = mul i64 8, %t36
  %t38 = add i64 %t35, %t37
  %t39 = sext i32 43 to i64
  %t40 = mul i64 1, %t39
  %t41 = add i64 %t38, %t40
  %t42 = sext i32 47 to i64
  %t43 = mul i64 8, %t42
  %t44 = add i64 %t41, %t43
  %t45 = load i32, ptr %v86, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = add i64 %t46, %t44
  %t48 = trunc i64 %t47 to i32
  store i32 %t48, ptr %v86, align 4
  %t49 = sext i32 53 to i64
  %t50 = mul i64 32, %t49
  %t51 = sext i32 59 to i64
  %t52 = mul i64 32, %t51
  %t53 = add i64 %t50, %t52
  %t54 = sext i32 61 to i64
  %t55 = mul i64 16, %t54
  %t56 = add i64 %t53, %t55
  %t57 = getelementptr inbounds i8, ptr %v85, i64 20
  %t58 = load i32, ptr %t57, align 4
  %t59 = sext i32 %t58 to i64
  %t60 = add i64 %t56, %t59
  %t61 = getelementptr inbounds i8, ptr %v85, i64 16
  %t62 = load i32, ptr %t61, align 4
  %t63 = sext i32 %t62 to i64
  %t64 = add i64 %t60, %t63
  %t65 = call i32 @"??$local@$0EA@@@YAHXZ"()
  %t66 = sext i32 %t65 to i64
  %t67 = add i64 %t64, %t66
  %t68 = call i32 @"??$local@$0IA@@@YAHXZ"()
  %t69 = sext i32 %t68 to i64
  %t70 = add i64 %t67, %t69
  %t71 = load i32, ptr %v86, align 4
  %t72 = sext i32 %t71 to i64
  %t73 = add i64 %t72, %t70
  %t74 = trunc i64 %t73 to i32
  store i32 %t74, ptr %v86, align 4
  %t75 = load i32, ptr %v86, align 4
  %t76 = mul nsw i32 %t75, 4
  %t77 = zext i1 false to i32
  %t78 = mul nsw i32 %t77, 2
  %t79 = add nsw i32 %t76, %t78
  %t80 = zext i1 true to i32
  %t81 = add nsw i32 %t79, %t80
  ret i32 %t81
}

define linkonce_odr dso_local i32 @"??$local@$0EA@@@YAHXZ"() comdat {
L0:
  %v62 = alloca [64 x i8], align 64
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v62, i64 %t0
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = ptrtoint ptr %v62 to i64
  %t4 = sext i32 64 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  %t7 = trunc i64 64 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %v62, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"??$local@$0EA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$local@$0IA@@@YAHXZ"() comdat {
L0:
  %v62 = alloca [128 x i8], align 128
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v62, i64 %t0
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = ptrtoint ptr %v62 to i64
  %t4 = sext i32 128 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  %t7 = trunc i64 128 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %v62, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"??$local@$0IA@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

