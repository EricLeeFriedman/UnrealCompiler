target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  %v68 = alloca double, align 8
  %v69 = alloca i8, align 1
  %v70 = alloca i32, align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca i32, align 4
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store i32 5, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %v67, align 4
  %t2 = load i32, ptr %v67, align 4
  %t3 = shl i32 %t2, 2
  store i32 %t3, ptr %v67, align 4
  store double 0x3FF8000000000000, ptr %v68, align 8
  %t4 = load double, ptr %v68, align 8
  %t5 = fadd double %t4, 0.0
  store double %t5, ptr %v68, align 8
  %t6 = load double, ptr %v68, align 8
  %t7 = sitofp i32 2 to double
  %t8 = fsub double %t6, %t7
  store double %t8, ptr %v68, align 8
  %t9 = trunc i32 250 to i8
  store i8 %t9, ptr %v69, align 1
  %t10 = load i8, ptr %v69, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = add nsw i32 %t11, 10
  %t13 = trunc i32 %t12 to i8
  store i8 %t13, ptr %v69, align 1
  store i32 0, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t14 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = load i64, ptr %m0, align 4
  %t16 = call ptr @"??Y@YAAEAW4E@@AEAW40@UP@@@Z"(ptr %v70, i64 %t15)
  store i32 0, ptr %v71, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t17 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t17, align 4
  %t18 = load i64, ptr %m1, align 4
  %t19 = call ptr @"??YQ@@QEAAAEAU0@UP@@@Z"(ptr %v71, i64 %t18)
  %t20 = load i32, ptr %v71, align 4
  store i32 %t20, ptr %v72, align 4
  %t21 = call ptr @"??YQ@@QEAAAEAU0@H@Z"(ptr %v71, i32 5)
  store ptr %v67, ptr %v73, align 8
  %t22 = call i32 @"?folded@@YAHH@Z"(i32 4)
  store i32 %t22, ptr %v74, align 4
  %t23 = load i32, ptr %v72, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = load i32, ptr %v71, align 4
  %t26 = add nsw i32 %t24, %t25
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 5, ptr %m2, align 4
  %t27 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 6, ptr %t27, align 4
  %t28 = load i64, ptr %m2, align 4
  %t29 = call i32 @"??AQ@@QEBAHUP@@@Z"(ptr %v71, i64 %t28)
  %t30 = mul nsw i32 %t29, 7
  %t31 = add nsw i32 %t26, %t30
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 7, ptr %m3, align 4
  %t32 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 8, ptr %t32, align 4
  %t33 = load i64, ptr %m3, align 4
  %t34 = call i32 @"??RQ@@QEBAHUP@@H@Z"(ptr %v71, i64 %t33, i32 1)
  %t35 = add nsw i32 %t31, %t34
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 7, ptr %m4, align 4
  %t36 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 9, ptr %t36, align 4
  %t37 = load i64, ptr %m4, align 4
  %t38 = call i32 @"??RQ@@QEBAHUP@@H@Z"(ptr %v71, i64 %t37, i32 2)
  %t39 = add nsw i32 %t35, %t38
  %t40 = load i32, ptr %v67, align 4
  %t41 = add nsw i32 %t39, %t40
  %t42 = load double, ptr %v68, align 8
  %t43 = sitofp i32 10 to double
  %t44 = fmul double %t42, %t43
  %t45 = fptosi double %t44 to i32
  %t46 = add nsw i32 %t41, %t45
  %t47 = load i8, ptr %v69, align 1
  %t48 = zext i8 %t47 to i32
  %t49 = add nsw i32 %t46, %t48
  %t50 = load i32, ptr %v70, align 4
  %t51 = mul nsw i32 %t50, 11
  %t52 = add nsw i32 %t49, %t51
  %t53 = load i32, ptr %v74, align 4
  %t54 = add nsw i32 %t52, %t53
  store i32 %t54, ptr %v72, align 4
  %t55 = load i32, ptr %v72, align 4
  %t56 = load i32, ptr %v67, align 4
  %t57 = call i32 @"??$added@H@@YAHH@Z"(i32 %t56)
  %t58 = add nsw i32 %t55, %t57
  %t59 = load ptr, ptr %v73, align 8
  %t60 = call i32 @"??$added@PEAH@@YAHPEAH@Z"(ptr %t59)
  %t61 = mul nsw i32 %t60, 2
  %t62 = add nsw i32 %t58, %t61
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v71, i64 4, i1 false)
  %t63 = load i32, ptr %m5, align 4
  %t64 = call i32 @"??$added@UQ@@@@YAHUQ@@@Z"(i32 %t63)
  %t65 = mul nsw i32 %t64, 4
  %t66 = add nsw i32 %t62, %t65
  %t67 = load ptr, ptr %v73, align 8
  %t68 = call i32 @"??$indexed@PEAH@@YAHPEAH@Z"(ptr %t67)
  %t69 = mul nsw i32 %t68, 8
  %t70 = add nsw i32 %t66, %t69
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v71, i64 4, i1 false)
  %t71 = load i32, ptr %m6, align 4
  %t72 = call i32 @"??$indexed@UQ@@@@YAHUQ@@@Z"(i32 %t71)
  %t73 = mul nsw i32 %t72, 16
  %t74 = add nsw i32 %t70, %t73
  %t75 = load i8, ptr %m7, align 1
  %t76 = call i32 @"??$made@UFrom@@@@YAHUFrom@@@Z"(i8 %t75)
  %t77 = mul nsw i32 %t76, 32
  %t78 = add nsw i32 %t74, %t77
  %t79 = load i8, ptr %m8, align 1
  %t80 = call i32 @"??$made@URefused@@@@YAHURefused@@@Z"(i8 %t79)
  %t81 = mul nsw i32 %t80, 64
  %t82 = add nsw i32 %t78, %t81
  %t83 = load i8, ptr %m9, align 1
  %t84 = call i32 @"??$taken@URefused@@@@YAHURefused@@@Z"(i8 %t83)
  %t85 = mul nsw i32 %t84, 128
  %t86 = add nsw i32 %t82, %t85
  ret i32 %t86
}

define internal ptr @"??Y@YAAEAW4E@@AEAW40@UP@@@Z"(ptr %a0, i64 %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v39, align 8
  store i64 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v39, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %v39, align 8
  ret ptr %t5
}

define linkonce_odr dso_local ptr @"??YQ@@QEAAAEAU0@UP@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v30, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??YQ@@QEAAAEAU0@UP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??YQ@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??YQ@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?folded@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v62 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca double, align 8
  store i32 %a0, ptr %v62, align 4
  store i32 5, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %v64, align 4
  %t2 = load i32, ptr %v64, align 4
  %t3 = mul nsw i32 %t2, 0
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v62, align 4
  %t5 = load i32, ptr %v64, align 4
  %t6 = sub nsw i32 %t5, %t4
  store i32 %t6, ptr %v64, align 4
  %t7 = sitofp i32 1 to double
  store double %t7, ptr %v65, align 8
  %t8 = load double, ptr %v65, align 8
  %t9 = sitofp i32 4 to double
  %t10 = fdiv double %t8, %t9
  store double %t10, ptr %v65, align 8
  %t11 = load i32, ptr %v64, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = load double, ptr %v65, align 8
  %t14 = fcmp oeq double %t13, 0x3FD0000000000000
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

$"?folded@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AQ@@QEBAHUP@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = getelementptr inbounds i8, ptr %v34, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??AQ@@QEBAHUP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RQ@@QEBAHUP@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??RQ@@QEBAHUP@@H@Z" = comdat any

define internal i32 @"??$added@H@@YAHH@Z"(i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  ret i32 1
}

define internal i32 @"??$added@PEAH@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 2
}

define internal i32 @"??$added@UQ@@@@YAHUQ@@@Z"(i32 %a0) {
L0:
  %v43 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v43, align 4
  ret i32 1
}

define internal i32 @"??$indexed@PEAH@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i32 2
}

define internal i32 @"??$indexed@UQ@@@@YAHUQ@@@Z"(i32 %a0) {
L0:
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  ret i32 1
}

define internal i32 @"??$made@UFrom@@@@YAHUFrom@@@Z"(i8 %a0) {
L0:
  %v51 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v51, align 1
  %t0 = call i32 @"??BFrom@@QEBA?AW4K@@XZ"(ptr %v51)
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"??$made@URefused@@@@YAHURefused@@@Z"(i8 %a0) {
L0:
  %v51 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v51, align 1
  ret i32 5
}

define internal i32 @"??$taken@URefused@@@@YAHURefused@@@Z"(i8 %a0) {
L0:
  %v59 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v59, align 1
  ret i32 8
}

define linkonce_odr dso_local i32 @"??BFrom@@QEBA?AW4K@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BFrom@@QEBA?AW4K@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

