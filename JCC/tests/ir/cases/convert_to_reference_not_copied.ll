target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?b1@@3_NA" = dso_local global i8 1, align 1

@"?b2@@3_NA" = dso_local global i8 1, align 1

@"?b3@@3_NA" = dso_local global i8 1, align 1

@"?b4@@3_NA" = dso_local global i8 1, align 1

@"?b5@@3_NA" = dso_local global i8 1, align 1

@"?c1@@3_NA" = dso_local global i8 1, align 1

@"?c2@@3_NA" = dso_local global i8 1, align 1

@"?c3@@3_NA" = dso_local global i8 1, align 1

@"?d1@@3_NA" = dso_local global i8 1, align 1

@"?d2@@3_NA" = dso_local global i8 0, align 1

@"?d3@@3_NA" = dso_local global i8 0, align 1

@"?d4@@3_NA" = dso_local global i8 0, align 1

@"?d5@@3_NA" = dso_local global i8 1, align 1

@"?d6@@3_NA" = dso_local global i8 0, align 1

@"?d7@@3_NA" = dso_local global i8 0, align 1

@"?d8@@3_NA" = dso_local global i8 0, align 1

@"?d9@@3_NA" = dso_local global i8 1, align 1

@"?d10@@3_NA" = dso_local global i8 1, align 1

define dso_local i8 @"?load@S@@SA?AUfn@@AEAUserial@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v122, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v122, align 8
  store ptr %t0, ptr %m2, align 8
  %t1 = call i8 @"??$make_shared_@US@@U?$exact_t@AEAUserial@@@@@@YA?AU?$sp@US@@@@$$QEAU?$exact_t@AEAUserial@@@@@Z"(ptr %m2)
  store i8 %t1, ptr %m1, align 1
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i8 @"??$load_func@US@@@@YA?AUfn@@U?$sp@US@@@@@Z"(i8 %t2)
  store i8 %t3, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  ret i8 %t4
}

define dso_local ptr @"??0S@@QEAA@AEAUserial@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v124 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v127 = alloca [18 x i8], align 1
  %v128 = alloca i32, align 4
  %v129 = alloca i8, align 1
  %v130 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v127, i8 0, i64 18, i1 false)
  %t0 = load i8, ptr @"?b1@@3_NA", align 1
  %t1 = trunc i8 %t0 to i1
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v127, align 1
  %t3 = getelementptr inbounds i8, ptr %v127, i64 1
  %t4 = load i8, ptr @"?b2@@3_NA", align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %t3, align 1
  %t7 = getelementptr inbounds i8, ptr %v127, i64 2
  %t8 = load i8, ptr @"?b3@@3_NA", align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i8
  store i8 %t10, ptr %t7, align 1
  %t11 = getelementptr inbounds i8, ptr %v127, i64 3
  %t12 = load i8, ptr @"?b4@@3_NA", align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i8
  store i8 %t14, ptr %t11, align 1
  %t15 = getelementptr inbounds i8, ptr %v127, i64 4
  %t16 = load i8, ptr @"?b5@@3_NA", align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i8
  store i8 %t18, ptr %t15, align 1
  %t19 = getelementptr inbounds i8, ptr %v127, i64 5
  %t20 = load i8, ptr @"?c1@@3_NA", align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i8
  store i8 %t22, ptr %t19, align 1
  %t23 = getelementptr inbounds i8, ptr %v127, i64 6
  %t24 = load i8, ptr @"?c2@@3_NA", align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i8
  store i8 %t26, ptr %t23, align 1
  %t27 = getelementptr inbounds i8, ptr %v127, i64 7
  %t28 = load i8, ptr @"?c3@@3_NA", align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i8
  store i8 %t30, ptr %t27, align 1
  %t31 = getelementptr inbounds i8, ptr %v127, i64 8
  %t32 = load i8, ptr @"?d1@@3_NA", align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i8
  store i8 %t34, ptr %t31, align 1
  %t35 = getelementptr inbounds i8, ptr %v127, i64 9
  %t36 = load i8, ptr @"?d2@@3_NA", align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i8
  store i8 %t38, ptr %t35, align 1
  %t39 = getelementptr inbounds i8, ptr %v127, i64 10
  %t40 = load i8, ptr @"?d3@@3_NA", align 1
  %t41 = trunc i8 %t40 to i1
  %t42 = zext i1 %t41 to i8
  store i8 %t42, ptr %t39, align 1
  %t43 = getelementptr inbounds i8, ptr %v127, i64 11
  %t44 = load i8, ptr @"?d4@@3_NA", align 1
  %t45 = trunc i8 %t44 to i1
  %t46 = zext i1 %t45 to i8
  store i8 %t46, ptr %t43, align 1
  %t47 = getelementptr inbounds i8, ptr %v127, i64 12
  %t48 = load i8, ptr @"?d5@@3_NA", align 1
  %t49 = trunc i8 %t48 to i1
  %t50 = zext i1 %t49 to i8
  store i8 %t50, ptr %t47, align 1
  %t51 = getelementptr inbounds i8, ptr %v127, i64 13
  %t52 = load i8, ptr @"?d6@@3_NA", align 1
  %t53 = trunc i8 %t52 to i1
  %t54 = zext i1 %t53 to i8
  store i8 %t54, ptr %t51, align 1
  %t55 = getelementptr inbounds i8, ptr %v127, i64 14
  %t56 = load i8, ptr @"?d7@@3_NA", align 1
  %t57 = trunc i8 %t56 to i1
  %t58 = zext i1 %t57 to i8
  store i8 %t58, ptr %t55, align 1
  %t59 = getelementptr inbounds i8, ptr %v127, i64 15
  %t60 = load i8, ptr @"?d8@@3_NA", align 1
  %t61 = trunc i8 %t60 to i1
  %t62 = zext i1 %t61 to i8
  store i8 %t62, ptr %t59, align 1
  %t63 = getelementptr inbounds i8, ptr %v127, i64 16
  %t64 = load i8, ptr @"?d9@@3_NA", align 1
  %t65 = trunc i8 %t64 to i1
  %t66 = zext i1 %t65 to i8
  store i8 %t66, ptr %t63, align 1
  %t67 = getelementptr inbounds i8, ptr %v127, i64 17
  %t68 = load i8, ptr @"?d10@@3_NA", align 1
  %t69 = trunc i8 %t68 to i1
  %t70 = zext i1 %t69 to i8
  store i8 %t70, ptr %t67, align 1
  store i32 0, ptr %v128, align 4
  store ptr %v127, ptr %m0, align 8
  %t71 = getelementptr inbounds i8, ptr %v127, i64 18
  store ptr %t71, ptr %m1, align 8
  br label %L1
L1:
  %t72 = load ptr, ptr %m0, align 8
  %t73 = load ptr, ptr %m1, align 8
  %t74 = icmp ne ptr %t72, %t73
  br i1 %t74, label %L2, label %L4
L2:
  %t75 = load ptr, ptr %m0, align 8
  %t76 = load i8, ptr %t75, align 1
  %t77 = trunc i8 %t76 to i1
  %t78 = zext i1 %t77 to i8
  store i8 %t78, ptr %v129, align 1
  %t79 = load i32, ptr %v128, align 4
  %t80 = mul nsw i32 %t79, 2
  %t81 = load i8, ptr %v129, align 1
  %t82 = trunc i8 %t81 to i1
  %t83 = zext i1 %t82 to i32
  %t84 = add nsw i32 %t80, %t83
  store i32 %t84, ptr %v128, align 4
  br label %L3
L3:
  %t85 = load ptr, ptr %m0, align 8
  %t86 = getelementptr inbounds i8, ptr %t85, i64 1
  store ptr %t86, ptr %m0, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 1 %v130, i8 0, i64 1, i1 false)
  %t87 = call i8 @"?load@S@@SA?AUfn@@AEAUserial@@@Z"(ptr %v130)
  store i8 %t87, ptr %m2, align 1
  %t88 = load i32, ptr %v128, align 4
  ret i32 %t88
}

define internal i8 @"??$make_shared_@US@@U?$exact_t@AEAUserial@@@@@@YA?AU?$sp@US@@@@$$QEAU?$exact_t@AEAUserial@@@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v132 = alloca ptr, align 8
  store ptr %a0, ptr %v132, align 8
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define linkonce_odr dso_local i8 @"??$load_func@US@@@@YA?AUfn@@U?$sp@US@@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v119 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v119, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$load_func@US@@@@YA?AUfn@@U?$sp@US@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

