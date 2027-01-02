target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@N@@3V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?order@N@@3V<lambda_1>@01@B" = comdat any

@"?same@N@@3V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?same@N@@3V<lambda_1>@01@B" = comdat any

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %v13, align 8
  %t2 = call i32 @"??$compare@H@N@@YAHAEBU?$Held@H@0@0@Z"(ptr %t1, ptr %t0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v14, align 8
  %t5 = load ptr, ptr %v13, align 8
  %t6 = call zeroext i1 @"??$?MH@N@@YA_NAEBU?$Held@H@0@0@Z"(ptr %t5, ptr %t4)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t3, %t8
  %t10 = load ptr, ptr %v14, align 8
  %t11 = load ptr, ptr %v13, align 8
  %t12 = call i32 @"??$?HH@N@@YAHAEBU?$Held@H@0@0@Z"(ptr %t11, ptr %t10)
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = call zeroext i1 @"??$?8H@N@@YA_NAEBU?$Held@H@0@0@Z"(ptr %t1, ptr %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 1, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 5, ptr %v45, align 4
  %t0 = call i32 @"lambda.1"(ptr @"?order@N@@3V<lambda_1>@01@B", ptr %v44, ptr %v45)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.1"(ptr @"?order@N@@3V<lambda_1>@01@B", ptr %v45, ptr %v44)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.3"(ptr @"?same@N@@3V<lambda_1>@01@B", ptr %v44, ptr %v44)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"lambda.3"(ptr @"?same@N@@3V<lambda_1>@01@B", ptr %v44, ptr %v45)
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$compare@H@N@@YAHAEBU?$Held@H@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$compare@H@N@@YAHAEBU?$Held@H@0@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?MH@N@@YA_NAEBU?$Held@H@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??$?MH@N@@YA_NAEBU?$Held@H@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@N@@YAHAEBU?$Held@H@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$?HH@N@@YAHAEBU?$Held@H@0@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8H@N@@YA_NAEBU?$Held@H@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8H@N@@YA_NAEBU?$Held@H@0@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

