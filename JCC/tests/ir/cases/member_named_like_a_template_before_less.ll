target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?covers@@YA_NAEAUInterval@@AEAUSegment@@N@Z"(ptr %a0, ptr %a1, double %a2) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca double, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  store double %a2, ptr %v26, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = load double, ptr %v26, align 8
  %t6 = fadd double %t4, %t5
  %t7 = fcmp olt double %t2, %t6
  br i1 %t7, label %L2, label %L1
L1:
  %t8 = load ptr, ptr %v24, align 8
  %t9 = load double, ptr %t8, align 8
  %t10 = load ptr, ptr %v25, align 8
  %t11 = load double, ptr %t10, align 8
  %t12 = fneg double %t11
  %t13 = load double, ptr %v26, align 8
  %t14 = fsub double %t12, %t13
  %t15 = fcmp ogt double %t9, %t14
  br label %L2
L2:
  %t16 = phi i1 [ true, %L0 ], [ %t15, %L1 ]
  ret i1 %t16
}

define dso_local zeroext i1 @"?both@@YA_NAEAUInterval@@N@Z"(ptr %a0, double %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca double, align 8
  store ptr %a0, ptr %v28, align 8
  store double %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = load double, ptr %v29, align 8
  %t4 = fcmp olt double %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v28, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = load double, ptr %t6, align 8
  %t8 = load double, ptr %v29, align 8
  %t9 = fcmp ogt double %t7, %t8
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  ret i1 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [24 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 24, i1 false)
  %t0 = fneg double 0x3FF0000000000000
  store double %t0, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  store double 0x4010000000000000, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v32, i64 16
  store double 0x4000000000000000, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store double 0x4000000000000000, ptr %v33, align 8
  %t3 = call zeroext i1 @"?covers@@YA_NAEAUInterval@@AEAUSegment@@N@Z"(ptr %v32, ptr %v33, double 0x3FF0000000000000)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = call zeroext i1 @"?both@@YA_NAEAUInterval@@N@Z"(ptr %v32, double 0x4008000000000000)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t4, %t6
  %t8 = call zeroext i1 @"?both@@YA_NAEAUInterval@@N@Z"(ptr %v32, double 0x3FF0000000000000)
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$Max@H@@YAHHH@Z"(i32 3, i32 5)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$Max@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  store i32 %a1, ptr %v13, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v13, %L1 ], [ %v12, %L2 ]
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$Max@H@@YAHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

