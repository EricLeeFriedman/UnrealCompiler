target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAH_J@Z"(i64 %a0) {
L0:
  %v33 = alloca i64, align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?check@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?sink@@YAHUX@@@Z"(i32 %a0) {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define dso_local void @"?back@@YA?AUX@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %ret, ptr @"??$tf@H@@YAHH@Z")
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
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [2 x [4 x i8]], align 4
  %v53 = alloca [8 x i8], align 4
  store i32 0, ptr %v47, align 4
  %t0 = call ptr @"??0X@@QEAA@XZ"(ptr %v48)
  %t1 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 4, i1 false)
  %t2 = load i32, ptr %v48, align 4
  %t3 = call i32 @"?check@@YAHHH@Z"(i32 %t2, i32 6)
  %t4 = load i32, ptr %v47, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v47, align 4
  %t6 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"?fo@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m1, i64 4, i1 false)
  %t7 = load i32, ptr %v48, align 4
  %t8 = call i32 @"?check@@YAHHH@Z"(i32 %t7, i32 6)
  %t9 = load i32, ptr %v47, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v47, align 4
  %t11 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m2, ptr @"??$tf@H@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m2, i64 4, i1 false)
  %t12 = load i32, ptr %v48, align 4
  %t13 = call i32 @"?check@@YAHHH@Z"(i32 %t12, i32 8)
  %t14 = load i32, ptr %v47, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v47, align 4
  %t16 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m3, ptr @"??$tf@H@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m3, i64 4, i1 false)
  %t17 = load i32, ptr %v48, align 4
  %t18 = call i32 @"?check@@YAHHH@Z"(i32 %t17, i32 8)
  %t19 = load i32, ptr %v47, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v47, align 4
  %t21 = call ptr @"??0Y@@QEAA@XZ"(ptr %v49)
  %t22 = call ptr @"??0Y@@QEAA@P6AHH@Z@Z"(ptr %m4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %m4, i64 4, i1 false)
  %t23 = load i32, ptr %v49, align 4
  %t24 = call i32 @"?check@@YAHHH@Z"(i32 %t23, i32 6)
  %t25 = load i32, ptr %v47, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v47, align 4
  %t27 = call ptr @"??0Y@@QEAA@P6AHH@Z@Z"(ptr %m5, ptr @"??$tf@H@@YAHH@Z")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %m5, i64 4, i1 false)
  %t28 = load i32, ptr %v49, align 4
  %t29 = call i32 @"?check@@YAHHH@Z"(i32 %t28, i32 8)
  %t30 = load i32, ptr %v47, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v47, align 4
  %t32 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %v50, ptr @"??$tf@H@@YAHH@Z")
  %t33 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %v51, ptr @"??$tf@H@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  %t34 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %v52, ptr @"??$tf@H@@YAHH@Z")
  %t35 = getelementptr inbounds i8, ptr %v52, i64 4
  %t36 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %t35, ptr @"?fo@@YAHH@Z")
  %t37 = call ptr @"??0M@@QEAA@XZ"(ptr %v53)
  %t38 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m6, ptr @"??$tf@H@@YAHH@Z")
  %t39 = load i32, ptr %m6, align 4
  %t40 = call i32 @"?sink@@YAHUX@@@Z"(i32 %t39)
  %t41 = call i32 @"?check@@YAHHH@Z"(i32 %t40, i32 8)
  %t42 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m7, ptr @"?fo@@YAHH@Z")
  %t43 = load i32, ptr %m7, align 4
  %t44 = call i32 @"?sink@@YAHUX@@@Z"(i32 %t43)
  %t45 = call i32 @"?check@@YAHHH@Z"(i32 %t44, i32 6)
  %t46 = add nsw i32 %t41, %t45
  %t47 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m8, ptr @"??$tf@H@@YAHH@Z")
  %t48 = load i32, ptr %m8, align 4
  %t49 = call i32 @"?sink@@YAHUX@@@Z"(i32 %t48)
  %t50 = call i32 @"?check@@YAHHH@Z"(i32 %t49, i32 8)
  %t51 = add nsw i32 %t46, %t50
  call void @"?back@@YA?AUX@@XZ"(ptr sret([4 x i8]) align 4 %m9)
  %t52 = load i32, ptr %m9, align 4
  %t53 = call i32 @"?check@@YAHHH@Z"(i32 %t52, i32 8)
  %t54 = add nsw i32 %t51, %t53
  %t55 = load i32, ptr %v53, align 4
  %t56 = getelementptr inbounds i8, ptr %v53, i64 4
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t55, %t57
  %t59 = call i32 @"?check@@YAHHH@Z"(i32 %t58, i32 16)
  %t60 = add nsw i32 %t54, %t59
  %t61 = load i32, ptr %v50, align 4
  %t62 = load i32, ptr %v51, align 4
  %t63 = add nsw i32 %t61, %t62
  %t64 = sext i32 0 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %v52, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t63, %t67
  %t69 = sext i32 1 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %v52, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = add nsw i32 %t68, %t72
  %t74 = call i32 @"?check@@YAHHH@Z"(i32 %t73, i32 30)
  %t75 = add nsw i32 %t60, %t74
  %t76 = load i32, ptr %v47, align 4
  %t77 = add nsw i32 %t76, %t75
  store i32 %t77, ptr %v47, align 4
  %t78 = icmp ne i32 1, 0
  br i1 %t78, label %L1, label %L2
L1:
  %t79 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m10, ptr @"??$tf@H@@YAHH@Z")
  br label %L3
L2:
  %t80 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m10, ptr @"?fo@@YAHH@Z")
  br label %L3
L3:
  %t81 = load i32, ptr %m10, align 4
  %t82 = call i32 @"?check@@YAHHH@Z"(i32 %t81, i32 8)
  %t83 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m11, ptr @"??$tf@H@@YAHH@Z")
  %t84 = load i32, ptr %m11, align 4
  %t85 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m12, ptr @"??$tf@H@@YAHH@Z")
  %t86 = load i32, ptr %m12, align 4
  %t87 = add nsw i32 %t84, %t86
  %t88 = call i32 @"?check@@YAHHH@Z"(i32 %t87, i32 16)
  %t89 = add nsw i32 %t82, %t88
  %t90 = load i32, ptr %v47, align 4
  %t91 = add nsw i32 %t90, %t89
  store i32 %t91, ptr %v47, align 4
  %t92 = load i32, ptr %v47, align 4
  ret i32 %t92
}

define linkonce_odr dso_local i32 @"??$tf@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$tf@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = call i32 %t2(i32 3)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Y@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Y@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Y@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call i32 %t2(i32 3)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Y@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %t1, ptr @"??$tf@H@@YAHH@Z")
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %t3, ptr @"??$tf@H@@YAHH@Z")
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

