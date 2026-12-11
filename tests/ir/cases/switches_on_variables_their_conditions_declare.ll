target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?switches@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %v30, align 4
  %t2 = call i32 @"?get@M@@QEBA?AW4Op@@H@Z"(ptr %t0, i32 %t1)
  store i32 %t2, ptr %v31, align 4
  %t3 = load i32, ptr %v31, align 4
  switch i32 %t3, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  ret i32 1
L3:
  %t4 = load i32, ptr %v31, align 4
  %t5 = mul nsw i32 %t4, 10
  ret i32 %t5
L4:
  %t6 = load ptr, ptr %v29, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  ret i32 %t8
L1:
  unreachable
}

define linkonce_odr dso_local i32 @"?switches@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  store ptr %v28, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$each@V<lambda_1>@?0??switches@@YAHXZ@@@YAHV<lambda_1>@?0??switches@@YAHXZ@@Z"(i64 %t0)
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v28, align 4
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v32, align 4
  %t5 = icmp slt i32 %t4, 4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v32, align 4
  %t7 = mul nsw i32 %t6, 2
  store i32 %t7, ptr %v33, align 4
  %t8 = load i32, ptr %v33, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v34, align 4
  %t10 = load i32, ptr %v34, align 4
  switch i32 %t10, label %L8 [
    i32 1, label %L6
    i32 3, label %L7
  ]
L6:
  %t11 = load i32, ptr %v28, align 4
  %t12 = add nsw i32 %t11, 1000
  store i32 %t12, ptr %v28, align 4
  br label %L5
L7:
  %t13 = load i32, ptr %v34, align 4
  %t14 = add nsw i32 2000, %t13
  %t15 = load i32, ptr %v28, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v28, align 4
  br label %L5
L8:
  %t17 = load i32, ptr %v34, align 4
  %t18 = mul nsw i32 %t17, 10000
  %t19 = load i32, ptr %v28, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v28, align 4
  br label %L5
L5:
  br label %L3
L3:
  %t21 = load i32, ptr %v32, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v32, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v28, align 4
  ret i32 %t23
}

$"?switches@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@M@@QEBA?AW4Op@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v18, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  br label %L3
L3:
  %t5 = phi i32 [ 0, %L1 ], [ %t4, %L6 ]
  ret i32 %t5
}

$"?get@M@@QEBA?AW4Op@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$each@V<lambda_1>@?0??switches@@YAHXZ@@@YAHV<lambda_1>@?0??switches@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v21 = alloca [8 x i8], align 8
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i64 %a0, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 3, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v26, align 4
  %t3 = call i32 @"lambda.0"(ptr %v21, ptr %v24, i32 %t2)
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v25, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v26, align 4
  br label %L1
L4:
  %t8 = load i32, ptr %v25, align 4
  ret i32 %t8
}

$"??$each@V<lambda_1>@?0??switches@@YAHXZ@@@YAHV<lambda_1>@?0??switches@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

