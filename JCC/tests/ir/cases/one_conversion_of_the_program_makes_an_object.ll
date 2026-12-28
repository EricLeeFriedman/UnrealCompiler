target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?given@@YAHUAny@@@Z"(i32 %a0) {
L0:
  %v33 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  ret i32 %t0
}

define dso_local i32 @"?referred@@YAHAEBUKnown@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"?returned@@YA?AUAny@@D@Z"(ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %v37 = alloca i8, align 1
  store i8 %a0, ptr %v37, align 1
  %t0 = load i8, ptr %v37, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %ret, i32 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v44 = alloca i8, align 1
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [8 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  store i8 99, ptr %v44, align 1
  %t0 = load i8, ptr %v44, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v45, i32 %t1)
  %t3 = load i8, ptr %v44, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = call ptr (ptr, ...) @"??0Known@@QEAA@ZZ"(ptr %v46, i32 %t4)
  %t6 = load i32, ptr %v45, align 4
  %t7 = icmp ne i32 %t6, 1
  %t8 = zext i1 %t7 to i32
  store i32 %t8, ptr %v47, align 4
  %t9 = load i32, ptr %v47, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = load i32, ptr %v46, align 4
  %t12 = icmp ne i32 %t11, 4
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v47, align 4
  %t15 = load i32, ptr %v47, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = load i8, ptr %v44, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %m0, i32 %t18)
  %t20 = load i32, ptr %m0, align 4
  %t21 = call i32 @"?given@@YAHUAny@@@Z"(i32 %t20)
  %t22 = icmp ne i32 %t21, 1
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t16, %t23
  store i32 %t24, ptr %v47, align 4
  %t25 = load i32, ptr %v47, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = load i8, ptr %v44, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = call ptr (ptr, ...) @"??0Known@@QEAA@ZZ"(ptr %m1, i32 %t28)
  %t30 = call i32 @"?referred@@YAHAEBUKnown@@@Z"(ptr %m1)
  %t31 = icmp ne i32 %t30, 4
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t26, %t32
  store i32 %t33, ptr %v47, align 4
  %t34 = load i32, ptr %v47, align 4
  %t35 = mul nsw i32 %t34, 2
  %t36 = call ptr @"??$?0D@Known@@QEAA@PEAD@Z"(ptr %m2, ptr %v44)
  %t37 = call i32 @"?referred@@YAHAEBUKnown@@@Z"(ptr %m2)
  %t38 = icmp ne i32 %t37, 3
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t35, %t39
  store i32 %t40, ptr %v47, align 4
  %t41 = load i32, ptr %v47, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = load i8, ptr %v44, align 1
  call void @"?returned@@YA?AUAny@@D@Z"(ptr sret([4 x i8]) align 4 %m3, i8 %t43)
  %t44 = load i32, ptr %m3, align 4
  %t45 = icmp ne i32 %t44, 1
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t42, %t46
  store i32 %t47, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  %t48 = load i8, ptr %v44, align 1
  %t49 = sext i8 %t48 to i32
  %t50 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v48, i32 %t49)
  %t51 = getelementptr inbounds i8, ptr %v48, i64 4
  %t52 = load i8, ptr %v44, align 1
  %t53 = sext i8 %t52 to i32
  %t54 = call ptr (ptr, ...) @"??0Known@@QEAA@ZZ"(ptr %t51, i32 %t53)
  %t55 = load i32, ptr %v47, align 4
  %t56 = mul nsw i32 %t55, 2
  %t57 = load i32, ptr %v48, align 4
  %t58 = mul nsw i32 %t57, 10
  %t59 = getelementptr inbounds i8, ptr %v48, i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t58, %t60
  %t62 = icmp ne i32 %t61, 14
  %t63 = zext i1 %t62 to i32
  %t64 = add nsw i32 %t56, %t63
  store i32 %t64, ptr %v47, align 4
  %t65 = load i8, ptr %v44, align 1
  %t66 = sext i8 %t65 to i32
  %t67 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %m4, i32 %t66)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v45, ptr align 4 %m4, i64 4, i1 false)
  %t68 = load i32, ptr %v47, align 4
  %t69 = mul nsw i32 %t68, 2
  %t70 = load i32, ptr %v45, align 4
  %t71 = icmp ne i32 %t70, 1
  %t72 = zext i1 %t71 to i32
  %t73 = add nsw i32 %t69, %t72
  store i32 %t73, ptr %v47, align 4
  %t74 = sitofp i32 1 to double
  %t75 = call ptr @"??0Number@@QEAA@NH@Z"(ptr %m5, double %t74, i32 0)
  %t76 = call ptr @"??0Any@@QEAA@$$QEAUNumber@@@Z"(ptr %v49, ptr %m5)
  %t77 = sitofp i32 2 to double
  %t78 = call ptr @"??0Number@@QEAA@NH@Z"(ptr %m6, double %t77, i32 0)
  %t79 = load i32, ptr %m6, align 4
  %t80 = call ptr @"??0Known@@QEAA@UNumber@@@Z"(ptr %v50, i32 %t79)
  %t81 = load i32, ptr %v47, align 4
  %t82 = mul nsw i32 %t81, 2
  %t83 = load i32, ptr %v49, align 4
  %t84 = mul nsw i32 %t83, 10
  %t85 = load i32, ptr %v50, align 4
  %t86 = add nsw i32 %t84, %t85
  %t87 = icmp ne i32 %t86, 25
  %t88 = zext i1 %t87 to i32
  %t89 = add nsw i32 %t82, %t88
  store i32 %t89, ptr %v47, align 4
  %t90 = load i32, ptr %v47, align 4
  ret i32 %t90
}

define linkonce_odr dso_local ptr @"??0Any@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Known@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Known@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@Known@@QEAA@PEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0D@Known@@QEAA@PEAD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Number@@QEAA@NH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca double, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v14, align 8
  %t3 = fptosi double %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Number@@QEAA@NH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@$$QEAUNumber@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@$$QEAUNumber@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Known@@QEAA@UNumber@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Known@@QEAA@UNumber@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

