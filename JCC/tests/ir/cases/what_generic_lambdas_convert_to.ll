target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?by_reference@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?forwarding@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?constant@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?second@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v32 = alloca i32, align 4
  %v33 = alloca [10 x i8], align 1
  %v44 = alloca i8, align 1
  store i32 0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v33, i8 0, i64 10, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v33, align 1
  %t1 = getelementptr inbounds i8, ptr %v33, i64 1
  %t2 = xor i1 false, true
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %t1, align 1
  %t4 = getelementptr inbounds i8, ptr %v33, i64 2
  %t5 = xor i1 false, true
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %t4, align 1
  %t7 = getelementptr inbounds i8, ptr %v33, i64 3
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v33, i64 4
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v33, i64 5
  %t12 = xor i1 false, true
  %t13 = zext i1 %t12 to i8
  store i8 %t13, ptr %t11, align 1
  %t14 = getelementptr inbounds i8, ptr %v33, i64 6
  %t15 = zext i1 true to i8
  store i8 %t15, ptr %t14, align 1
  %t16 = getelementptr inbounds i8, ptr %v33, i64 7
  %t17 = xor i1 false, true
  %t18 = zext i1 %t17 to i8
  store i8 %t18, ptr %t16, align 1
  %t19 = getelementptr inbounds i8, ptr %v33, i64 8
  %t20 = xor i1 false, true
  %t21 = zext i1 %t20 to i8
  store i8 %t21, ptr %t19, align 1
  %t22 = getelementptr inbounds i8, ptr %v33, i64 9
  %t23 = zext i1 true to i8
  store i8 %t23, ptr %t22, align 1
  store ptr %v33, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %v33, i64 10
  store ptr %t24, ptr %m1, align 8
  br label %L1
L1:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = load ptr, ptr %m1, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L2, label %L4
L2:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load i8, ptr %t28, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i8
  store i8 %t31, ptr %v44, align 1
  %t32 = load i32, ptr %v32, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = load i8, ptr %v44, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i32
  %t37 = add nsw i32 %t33, %t36
  store i32 %t37, ptr %v32, align 4
  br label %L3
L3:
  %t38 = load ptr, ptr %m0, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 1
  store ptr %t39, ptr %m0, align 8
  br label %L1
L4:
  %t40 = load i32, ptr %v32, align 4
  ret i32 %t40
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

