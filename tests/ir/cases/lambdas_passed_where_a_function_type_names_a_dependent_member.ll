target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v55, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v52, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 3, ptr %v51, align 4
  store i32 0, ptr %v52, align 4
  store ptr %v52, ptr %m1, align 8
  %t0 = call ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@?$Fn@$$A6AXAEBHH@Z@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m0, ptr %m1)
  %t1 = call i32 @"??$Visit@UM@@@@YAHAEBUM@@$$QEAV?$Fn@$$A6AXAEBHH@Z@@@Z"(ptr %v51, ptr %m0)
  store i32 %t1, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store ptr null, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t2, align 8
  %t3 = call i32 @"??$Visit@UM@@@@YAHAEBUM@@$$QEAV?$Fn@$$A6AXAEBHH@Z@@@Z"(ptr %v51, ptr %m2)
  store i32 %t3, ptr %v56, align 4
  %t4 = call ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %m3, ptr %m4)
  %t5 = call i32 @"??$Peek@UM@@@@YAHAEBUM@@AEBV?$Fn@$$A6AHH@Z@@@Z"(ptr %v51, ptr %m3)
  store i32 %t5, ptr %v57, align 4
  %t6 = load i32, ptr %v53, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = load i32, ptr %v56, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v52, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v57, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal void @"lambda.3"(ptr %closure, ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v31 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v60, align 8
  store i32 %a2, ptr %v61, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v60, align 8
  %t2 = load i32, ptr %v61, align 4
  call void @"lambda.0"(ptr %t0, ptr %t1, i32 %t2)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@?$Fn@$$A6AXAEBHH@Z@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.3.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0??run@@YAHXZ@@?$Fn@$$A6AXAEBHH@Z@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Visit@UM@@@@YAHAEBUM@@$$QEAV?$Fn@$$A6AXAEBHH@Z@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call zeroext i1 @"??B?$Fn@$$A6AXAEBHH@Z@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load ptr, ptr %v38, align 8
  call void @"??R?$Fn@$$A6AXAEBHH@Z@@QEBAXAEBHH@Z"(ptr %t2, ptr %t3, i32 10)
  br label %L2
L2:
  %t4 = load ptr, ptr %v38, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = call zeroext i1 @"??B?$Fn@$$A6AXAEBHH@Z@@QEBA_NXZ"(ptr %t6)
  br i1 %t7, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t8 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

$"??$Visit@UM@@@@YAHAEBUM@@$$QEAV?$Fn@$$A6AXAEBHH@Z@@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v60, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %v60, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.5.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_2>@?0??run@@YAHXZ@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Peek@UM@@@@YAHAEBUM@@AEBV?$Fn@$$A6AHH@Z@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$Peek@UM@@@@YAHAEBUM@@AEBV?$Fn@$$A6AHH@Z@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Fn@$$A6AXAEBHH@Z@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$Fn@$$A6AXAEBHH@Z@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??R?$Fn@$$A6AXAEBHH@Z@@QEBAXAEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  store i32 %a1, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %v60, align 8
  %t6 = load i32, ptr %v61, align 4
  call void %t2(ptr %t4, ptr %t5, i32 %t6)
  ret void
}

$"??R?$Fn@$$A6AXAEBHH@Z@@QEBAXAEBHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %v60, align 4
  %t6 = call i32 %t2(ptr %t4, i32 %t5)
  ret i32 %t6
}

$"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z" = comdat any

define internal void @"lambda.3.invoke"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  call void @"lambda.3"(ptr null, ptr %a0, ptr %a1, i32 %a2)
  ret void
}

define internal i32 @"lambda.5.invoke"(ptr %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.5"(ptr null, ptr %a0, i32 %a1)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

