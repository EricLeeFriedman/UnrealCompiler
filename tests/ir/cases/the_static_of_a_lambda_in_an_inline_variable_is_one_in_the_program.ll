target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?next_one@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?next_one@@3V<lambda_1>@0@A" = comdat any

@"?own@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@next_one@@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_1>@next_one@@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_1>@next_one@@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@next@C@@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_1>@next@C@@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_1>@next@C@@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@?$next_of@H@@QEBA@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_1>@?$next_of@H@@QEBA@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_1>@?$next_of@H@@QEBA@XZ@4HA", align 4
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr @"static.23.3", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.23.3", align 4
  %t2 = load i32, ptr @"static.23.3", align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?next_one@@3V<lambda_1>@0@A")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"lambda.0"(ptr @"?next_one@@3V<lambda_1>@0@A")
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.1"(ptr @"?next@C@@2V<lambda_1>@01@A")
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.2"(ptr @"??$next_of@H@@3V<lambda_1>@?$next_of@H@@A")
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"lambda.3"(ptr @"?own@@3V<lambda_1>@0?A0x74C3D617@@A", i32 0)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"lambda.3"(ptr @"?own@@3V<lambda_1>@0?A0x74C3D617@@A", i32 2)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?n@?1???R<lambda_1>@next_one@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@next_one@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"?next@C@@2V<lambda_1>@01@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?next@C@@2V<lambda_1>@01@A" = comdat any

$"?n@?1???R<lambda_1>@next@C@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@next@C@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"??$next_of@H@@3V<lambda_1>@?$next_of@H@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$next_of@H@@3V<lambda_1>@?$next_of@H@@A" = comdat any

$"?n@?1???R<lambda_1>@?$next_of@H@@QEBA@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@?$next_of@H@@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"static.23.3" = internal global i32 0, align 4

