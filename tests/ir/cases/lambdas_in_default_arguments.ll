target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v30 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v32, align 4
  store i32 %a2, ptr %v34, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v34, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0V<lambda_2_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2_1>@?0??Go@S@@SAHHU0@0@Z@@Z"(ptr %m0, ptr %m1)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??$?0V<lambda_1_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1_1>@?0??Go@S@@SAHHU0@0@Z@@Z"(ptr %m2, ptr %m3)
  %t3 = load i32, ptr %m2, align 4
  %t4 = call i32 @"?Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z"(i32 3, i32 %t1, i32 %t3)
  %t5 = call ptr @"??$?0V<lambda_0>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_0>@?0???$Islands@H@@YAHHU0@0@Z@@Z"(ptr %m4, ptr %m5)
  %t6 = load i32, ptr %m4, align 4
  %t7 = call ptr @"??$?0V<lambda_1>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0???$Islands@H@@YAHHU0@0@Z@@Z"(ptr %m6, ptr %m7)
  %t8 = load i32, ptr %m6, align 4
  %t9 = call i32 @"??$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z"(i32 1, i32 %t6, i32 %t8)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_2_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2_1>@?0??Go@S@@SAHHU0@0@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call i32 @"lambda.0"(ptr %t2, i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_2_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_2_1>@?0??Go@S@@SAHHU0@0@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1_1>@?0??Go@S@@SAHHU0@0@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call i32 @"lambda.1"(ptr %t2, i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1_1>@?0??Go@S@@SAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1_1>@?0??Go@S@@SAHHU0@0@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_0>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_0>@?0???$Islands@H@@YAHHU0@0@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call i32 @"lambda.2"(ptr %t2, i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_0>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_0>@?0???$Islands@H@@YAHHU0@0@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0???$Islands@H@@YAHHU0@0@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call i32 @"lambda.3"(ptr %t2, i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0???$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z@@?$Ref@$$A6AHH@Z@@QEAA@$$QEAV<lambda_1>@?0???$Islands@H@@YAHHU0@0@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v37 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v39, align 4
  store i32 %a2, ptr %v42, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v42, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$Islands@H@@YAHHU?$Ref@$$A6AHH@Z@@0@Z" = comdat any

