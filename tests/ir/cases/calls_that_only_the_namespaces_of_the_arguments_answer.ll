target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3UA@a@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?f1@a@@YAHUA@1@UP@1@@Z"(i32 %a0, i64 %a1) {
L0:
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v19, align 4
  store i64 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v20, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?f1@a@@YAHUA@1@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  ret i32 1
}

define dso_local i32 @"?f4@a@@YAHUA@1@P6AHH@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v36 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  store i32 %a0, ptr %v36, align 4
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 %t0(i32 4)
  ret i32 %t1
}

define dso_local i32 @"?f4@a@@YAHUA@1@P6AHJ@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v40 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  store i32 %a0, ptr %v40, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call i32 %t0(i32 5)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?f6@a@@YAHUA@1@P6AHD@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v50 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  store i32 %a0, ptr %v50, align 4
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = trunc i32 7 to i8
  %t2 = call i32 %t0(i8 %t1)
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

define dso_local i32 @"?f7@a@@YAHUA@1@UQ@1@@Z"(i32 %a0, i32 %a1) {
L0:
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  ret i32 %t0
}

define dso_local i32 @"?f8@a@@YAHUA@1@PEBD@Z"(i32 %a0, ptr %a1) {
L0:
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  store i32 %a0, ptr %v64, align 4
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = add nsw i32 %t0, 1000
  ret i32 %t1
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  %t1 = add nsw i32 %t0, 2000
  ret i32 %t1
}

define dso_local double @"?two@@YANN@Z"(double %a0) {
L0:
  %v76 = alloca double, align 8
  store double %a0, ptr %v76, align 8
  %t0 = load double, ptr %v76, align 8
  ret double %t0
}

define dso_local i32 @"?k@u2@@YAHH@Z"(i32 %a0) {
L0:
  %v115 = alloca i32, align 4
  store i32 %a0, ptr %v115, align 4
  ret i32 1
}

define dso_local i32 @"?m@u2@@YAHH@Z"(i32 %a0) {
L0:
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  ret i32 2
}

define dso_local i32 @"?in@u3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$k@$$BY08D@u1@@YAHUA@0@@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?in2@u3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$m@$03@u1@@YAHUA@0@@Z"(i32 %t0)
  %t2 = call i32 @"?m@u2@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?with_arguments@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v137 = alloca [4 x i8], align 4
  %v138 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v137, i8 0, i64 4, i1 false)
  store i32 3, ptr %v138, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v137, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$h@UA@u1@@@u1@@YAHUA@0@@Z"(i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v137, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$m@$06@u1@@YAHUA@0@@Z"(i32 %t2)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?m@u2@@YAHH@Z"(i32 3)
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?in@u3@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?in2@u3@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 11
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?z@U4@@SAHXZ"()
  %t16 = mul nsw i32 %t15, 13
  %t17 = add nsw i32 %t14, %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v137, i64 4, i1 false)
  %t18 = load i32, ptr %m2, align 4
  %t19 = call i32 @"??$u5@UA@u1@@@@YAHUA@u1@@@Z"(i32 %t18)
  %t20 = mul nsw i32 %t19, 17
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v138, align 4
  %t23 = icmp slt i32 %t22, 4
  %t24 = zext i1 %t23 to i32
  %t25 = icmp sgt i32 %t24, 0
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t21, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %v140 = alloca i32, align 4
  store i32 0, ptr %v140, align 4
  %t0 = load i32, ptr %v140, align 4
  %t1 = mul i32 %t0, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load i64, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"?f1@a@@YAHUA@1@UP@1@@Z"(i32 %t4, i64 %t3)
  %t6 = add i32 %t1, %t5
  store i32 %t6, ptr %v140, align 4
  %t7 = load i32, ptr %v140, align 4
  %t8 = mul i32 %t7, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t9 = load i32, ptr %m2, align 4
  %t10 = call i32 @"?f1@a@@YAHUA@1@H@Z"(i32 %t9, i32 3)
  %t11 = add i32 %t8, %t10
  store i32 %t11, ptr %v140, align 4
  %t12 = load i32, ptr %v140, align 4
  %t13 = mul i32 %t12, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 4, ptr %m3, align 4
  %t14 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 5, ptr %t14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t15 = load i32, ptr %m4, align 4
  %t16 = call i32 @"??$f2@H$01@a@@YAHUA@0@AEAY01$$CBH@Z"(i32 %t15, ptr %m3)
  %t17 = add i32 %t13, %t16
  store i32 %t17, ptr %v140, align 4
  %t18 = load i32, ptr %v140, align 4
  %t19 = mul i32 %t18, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m6, i64 1, i1 false)
  %t20 = load i8, ptr %m5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t21 = load i32, ptr %m7, align 4
  %t22 = call i32 @"??$f3@V<lambda_1>@?1??run@@YAHXZ@@a@@YAHUA@0@V<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %t21, i8 %t20)
  %t23 = add i32 %t19, %t22
  store i32 %t23, ptr %v140, align 4
  %t24 = load i32, ptr %v140, align 4
  %t25 = mul i32 %t24, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t26 = load i32, ptr %m8, align 4
  %t27 = call i32 @"?f4@a@@YAHUA@1@P6AHH@Z@Z"(i32 %t26, ptr @"?one@@YAHH@Z")
  %t28 = add i32 %t25, %t27
  store i32 %t28, ptr %v140, align 4
  %t29 = load i32, ptr %v140, align 4
  %t30 = mul i32 %t29, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t31 = load i32, ptr %m9, align 4
  %t32 = call i32 @"??$f5@H@a@@YAHUA@0@P6AHH@Z@Z"(i32 %t31, ptr @"?one@@YAHH@Z")
  %t33 = add i32 %t30, %t32
  store i32 %t33, ptr %v140, align 4
  %t34 = load i32, ptr %v140, align 4
  %t35 = mul i32 %t34, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t36 = load i32, ptr %m10, align 4
  %t37 = call i32 @"?f6@a@@YAHUA@1@P6AHD@Z@Z"(i32 %t36, ptr @"??$tm@D@@YAHD@Z")
  %t38 = add i32 %t35, %t37
  store i32 %t38, ptr %v140, align 4
  %t39 = load i32, ptr %v140, align 4
  %t40 = mul i32 %t39, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t41 = load i32, ptr %m11, align 4
  %t42 = call i32 @"?f6@a@@YAHUA@1@P6AHD@Z@Z"(i32 %t41, ptr @"??$tm@D@@YAHD@Z")
  %t43 = add i32 %t40, %t42
  store i32 %t43, ptr %v140, align 4
  %t44 = load i32, ptr %v140, align 4
  %t45 = mul i32 %t44, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t46 = load i32, ptr %m12, align 4
  %t47 = call i32 @"?f6@a@@YAHUA@1@P6AHD@Z@Z"(i32 %t46, ptr @"??$tm@D@@YAHD@Z")
  %t48 = add i32 %t45, %t47
  store i32 %t48, ptr %v140, align 4
  %t49 = load i32, ptr %v140, align 4
  %t50 = mul i32 %t49, 3
  %t51 = call ptr @"??$?0N@Q@a@@QEAA@N@Z"(ptr %m13, double 0x3FF0000000000000)
  %t52 = load i32, ptr %m13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t53 = load i32, ptr %m14, align 4
  %t54 = call i32 @"?f7@a@@YAHUA@1@UQ@1@@Z"(i32 %t53, i32 %t52)
  %t55 = add i32 %t50, %t54
  store i32 %t55, ptr %v140, align 4
  %t56 = load i32, ptr %v140, align 4
  %t57 = mul i32 %t56, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m15, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t58 = load i32, ptr %m15, align 4
  %t59 = call i32 @"?f8@a@@YAHUA@1@PEBD@Z"(i32 %t58, ptr @.str.0)
  %t60 = add i32 %t57, %t59
  store i32 %t60, ptr %v140, align 4
  %t61 = load i32, ptr %v140, align 4
  %t62 = mul i32 %t61, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m16, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t63 = load i32, ptr %m16, align 4
  %t64 = call i32 @"??$f9@HH@a@@YAHUA@0@HH@Z"(i32 %t63, i32 1, i32 2)
  %t65 = add i32 %t62, %t64
  store i32 %t65, ptr %v140, align 4
  %t66 = load i32, ptr %v140, align 4
  %t67 = mul i32 %t66, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m17, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t68 = load i32, ptr %m17, align 4
  %t69 = call i32 @"??$f9@$$V@a@@YAHUA@0@@Z"(i32 %t68)
  %t70 = add i32 %t67, %t69
  store i32 %t70, ptr %v140, align 4
  %t71 = load i32, ptr %v140, align 4
  %t72 = mul i32 %t71, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t73 = load i32, ptr %m18, align 4
  %t74 = call i32 @"??$in@UA@a@@@@YAHUA@a@@@Z"(i32 %t73)
  %t75 = add i32 %t72, %t74
  store i32 %t75, ptr %v140, align 4
  %t76 = load i32, ptr %v140, align 4
  %t77 = mul i32 %t76, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t78 = load i32, ptr %m19, align 4
  %t79 = call i32 @"??$pk@UA@a@@HH@@YAHUA@a@@HH@Z"(i32 %t78, i32 4, i32 5)
  %t80 = add i32 %t77, %t79
  store i32 %t80, ptr %v140, align 4
  %t81 = load i32, ptr %v140, align 4
  %t82 = mul i32 %t81, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 @"?x@@3UA@a@@A", i64 4, i1 false)
  %t83 = load i32, ptr %m20, align 4
  %t84 = call i32 @"??$f3@P6AHH@Z@a@@YAHUA@0@P6AHH@Z@Z"(i32 %t83, ptr @"??$tm@H@@YAHH@Z")
  %t85 = add i32 %t82, %t84
  store i32 %t85, ptr %v140, align 4
  %t86 = load i32, ptr %v140, align 4
  %t87 = mul i32 %t86, 3
  %t88 = call i32 @"?with_arguments@@YAHXZ"()
  %t89 = add i32 %t87, %t88
  store i32 %t89, ptr %v140, align 4
  %t90 = load i32, ptr %v140, align 4
  ret i32 %t90
}

define linkonce_odr dso_local i32 @"??$k@$$BY08D@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v104 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = trunc i64 9 to i32
  ret i32 %t0
}

$"??$k@$$BY08D@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$03@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v108, align 4
  ret i32 4
}

$"??$m@$03@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@UA@u1@@@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v143 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v143, align 4
  ret i32 5
}

$"??$h@UA@u1@@@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$06@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v108, align 4
  ret i32 7
}

$"??$m@$06@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?z@U4@@SAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$m@$07@u1@@YAHUA@0@@Z"(i32 %t0)
  %t2 = call i32 @"?m@u2@@YAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?z@U4@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$u5@UA@u1@@@@YAHUA@u1@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v129 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v129, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v129, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$k@$$BY02UA@u1@@@u1@@YAHUA@0@@Z"(i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v129, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$h@UA@u1@@@u1@@YAHUA@0@@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v129, i64 4, i1 false)
  %t5 = load i32, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v129, i64 4, i1 false)
  %t6 = load i32, ptr %m3, align 4
  %t7 = call i32 @"??$h@UA@u1@@U12@@u1@@YAHUA@0@0@Z"(i32 %t6, i32 %t5)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"??$u5@UA@u1@@@@YAHUA@u1@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@H$01@a@@YAHUA@0@AEAY01$$CBH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  %t0 = mul nsw i32 2, 100
  %t1 = load ptr, ptr %v28, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

$"??$f2@H$01@a@@YAHUA@0@AEAY01$$CBH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  %t0 = load i32, ptr %v141, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$f3@V<lambda_1>@?1??run@@YAHXZ@@a@@YAHUA@0@V<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v32, align 4
  store i8 %a1, ptr %v33, align 1
  %t0 = call i32 @"lambda.1"(ptr %v33, i32 2)
  ret i32 %t0
}

$"??$f3@V<lambda_1>@?1??run@@YAHXZ@@a@@YAHUA@0@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f5@H@a@@YAHUA@0@P6AHH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v45 = alloca [4 x i8], align 4
  %v47 = alloca ptr, align 8
  store i32 %a0, ptr %v45, align 4
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = call i32 %t0(i32 6)
  ret i32 %t1
}

$"??$f5@H@a@@YAHUA@0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tm@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v79 = alloca i8, align 1
  store i8 %a0, ptr %v79, align 1
  %t0 = load i8, ptr %v79, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 %t1, 3000
  ret i32 %t2
}

$"??$tm@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@Q@a@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0N@Q@a@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f9@HH@a@@YAHUA@0@HH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v68 = alloca [4 x i8], align 4
  %v143 = alloca i32, align 4
  %v144 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v143, align 4
  store i32 %a2, ptr %v144, align 4
  %t0 = load i32, ptr %v143, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v144, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$f9@HH@a@@YAHUA@0@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f9@$$V@a@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v68, align 4
  ret i32 0
}

$"??$f9@$$V@a@@YAHUA@0@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$in@UA@a@@@@YAHUA@a@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v84, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"?f1@a@@YAHUA@1@UP@1@@Z"(i32 %t2, i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 12, i1 false)
  store i32 7, ptr %m2, align 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 8, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 9, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v84, i64 4, i1 false)
  %t6 = load i32, ptr %m3, align 4
  %t7 = call i32 @"??$f2@H$02@a@@YAHUA@0@AEAY02$$CBH@Z"(i32 %t6, ptr %m2)
  %t8 = add nsw i32 %t3, %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t9 = load i8, ptr %m4, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v84, i64 4, i1 false)
  %t10 = load i32, ptr %m6, align 4
  %t11 = call i32 @"??$f3@V<lambda_1>@?1???$in@UA@a@@@@YAHUA@a@@@Z@@a@@YAHUA@0@V<lambda_1>@?1???$in@UA@a@@@@YAH0@Z@@Z"(i32 %t10, i8 %t9)
  %t12 = add nsw i32 %t8, %t11
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v84, i64 4, i1 false)
  %t13 = load i32, ptr %m7, align 4
  %t14 = call i32 @"?f4@a@@YAHUA@1@P6AHH@Z@Z"(i32 %t13, ptr @"?one@@YAHH@Z")
  %t15 = add nsw i32 %t12, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v84, i64 4, i1 false)
  %t16 = load i32, ptr %m8, align 4
  %t17 = call i32 @"??$f5@H@a@@YAHUA@0@P6AHH@Z@Z"(i32 %t16, ptr @"?one@@YAHH@Z")
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$in@UA@a@@@@YAHUA@a@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pk@UA@a@@HH@@YAHUA@a@@HH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v143 = alloca [4 x i8], align 4
  %v144 = alloca i32, align 4
  %v145 = alloca i32, align 4
  store i32 %a0, ptr %v143, align 4
  store i32 %a1, ptr %v144, align 4
  store i32 %a2, ptr %v145, align 4
  %t0 = load i32, ptr %v145, align 4
  %t1 = load i32, ptr %v144, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v143, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$f9@HHH@a@@YAHUA@0@HHH@Z"(i32 %t2, i32 %t1, i32 %t0, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"??$f9@H_K@a@@YAHUA@0@H_K@Z"(i32 %t4, i32 1, i64 3)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$pk@UA@a@@HH@@YAHUA@a@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tm@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = add nsw i32 %t0, 3000
  ret i32 %t1
}

$"??$tm@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@P6AHH@Z@a@@YAHUA@0@P6AHH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(i32 2)
  ret i32 %t1
}

$"??$f3@P6AHH@Z@a@@YAHUA@0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$07@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v108, align 4
  ret i32 8
}

$"??$m@$07@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$BY02UA@u1@@@u1@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v104 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = trunc i64 12 to i32
  ret i32 %t0
}

$"??$k@$$BY02UA@u1@@@u1@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@UA@u1@@U12@@u1@@YAHUA@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v143 = alloca [4 x i8], align 4
  %v144 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v143, align 4
  store i32 %a1, ptr %v144, align 4
  ret i32 5
}

$"??$h@UA@u1@@U12@@u1@@YAHUA@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@H$02@a@@YAHUA@0@AEAY02$$CBH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  %t0 = mul nsw i32 3, 100
  %t1 = load ptr, ptr %v28, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

$"??$f2@H$02@a@@YAHUA@0@AEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@V<lambda_1>@?1???$in@UA@a@@@@YAHUA@a@@@Z@@a@@YAHUA@0@V<lambda_1>@?1???$in@UA@a@@@@YAH0@Z@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v32, align 4
  store i8 %a1, ptr %v33, align 1
  %t0 = call i32 @"lambda.2"(ptr %v33, i32 2)
  ret i32 %t0
}

$"??$f3@V<lambda_1>@?1???$in@UA@a@@@@YAHUA@a@@@Z@@a@@YAHUA@0@V<lambda_1>@?1???$in@UA@a@@@@YAH0@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f9@HHH@a@@YAHUA@0@HHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v68 = alloca [4 x i8], align 4
  %v143 = alloca i32, align 4
  %v144 = alloca i32, align 4
  %v145 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v143, align 4
  store i32 %a2, ptr %v144, align 4
  store i32 %a3, ptr %v145, align 4
  %t0 = load i32, ptr %v143, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v144, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v145, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$f9@HHH@a@@YAHUA@0@HHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f9@H_K@a@@YAHUA@0@H_K@Z"(i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %v68 = alloca [4 x i8], align 4
  %v143 = alloca i32, align 4
  %v144 = alloca i64, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v143, align 4
  store i64 %a2, ptr %v144, align 8
  %t0 = load i32, ptr %v143, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i64, ptr %v144, align 8
  %t3 = sext i32 %t1 to i64
  %t4 = add i64 %t3, %t2
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$f9@H_K@a@@YAHUA@0@H_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

