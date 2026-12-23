target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  store i32 1, ptr %v29, align 4
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %v30, i32 2)
  %t1 = load i32, ptr %v29, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %m0, i64 4, i1 false)
  %t2 = invoke ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v32, ptr %v30)
          to label %L3 unwind label %L1
L3:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m1, i64 1, i1 false)
  %t3 = invoke i32 @"??$bits@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEBV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v31)
          to label %L4 unwind label %L2
L4:
  %t4 = invoke i32 @"??$bits@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEBV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v32)
          to label %L5 unwind label %L2
L5:
  %t5 = mul nsw i32 32, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = invoke i32 @"??$bits@V<lambda_3>@?1??run@@YAHXZ@@@YAHAEBV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %v33)
          to label %L6 unwind label %L2
L6:
  %t8 = icmp eq i32 %t7, 31
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 1024, %t9
  %t11 = add nsw i32 %t6, %t10
  call void @"??1S@@QEAA@XZ"(ptr %v32)
  call void @"??1S@@QEAA@XZ"(ptr %v30)
  ret i32 %t11
L1:
  %cl1 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %v30) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  call void @"??1S@@QEAA@XZ"(ptr %v32) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind label %L1
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bits@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEBV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$bits@V<lambda_1>@?1??run@@YAHXZ@@@YAHAEBV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bits@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEBV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$bits@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEBV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bits@V<lambda_3>@?1??run@@YAHXZ@@@YAHAEBV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$bits@V<lambda_3>@?1??run@@YAHXZ@@@YAHAEBV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L2
L2:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

