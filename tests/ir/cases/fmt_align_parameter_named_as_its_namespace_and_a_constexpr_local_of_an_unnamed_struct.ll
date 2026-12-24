target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 25, ptr %v36, align 4
  %t0 = call i32 @"??$write_padded@$00V<lambda_1>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 64, i32 1, ptr %m0)
  store i32 %t0, ptr %v37, align 4
  %t1 = call i32 @"??$write_padded@$01V<lambda_2>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 64, i32 2, ptr %m1)
  store i32 %t1, ptr %v38, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = load i32, ptr %v38, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = call zeroext i1 @"??$divisible@$00@@YA_NAEAI@Z"(ptr %v36)
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t4, %t6
  %t8 = call zeroext i1 @"??$divisible@$01@@YA_NAEAI@Z"(ptr %v36)
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 2000, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$write_padded@$00V<lambda_1>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  store ptr %a2, ptr %v21, align 8
  %t0 = icmp eq i32 1, 1
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ @.str.0, %L1 ], [ @.str.1, %L2 ]
  store ptr %t1, ptr %v24, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %v20, align 4
  %t5 = zext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = ashr i32 %t2, %t8
  store i32 %t9, ptr %v25, align 4
  %t10 = load i32, ptr %v25, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v21, align 8
  %t13 = call i32 @"lambda.0"(ptr %t12)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$write_padded@$00V<lambda_1>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$write_padded@$01V<lambda_2>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  store ptr %a2, ptr %v21, align 8
  %t0 = icmp eq i32 2, 1
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ @.str.0, %L1 ], [ @.str.1, %L2 ]
  store ptr %t1, ptr %v24, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %v20, align 4
  %t5 = zext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = ashr i32 %t2, %t8
  store i32 %t9, ptr %v25, align 4
  %t10 = load i32, ptr %v25, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v21, align 8
  %t13 = call i32 @"lambda.1"(ptr %t12)
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$write_padded@$01V<lambda_2>@?1??run@@YAHXZ@@@YAHHI$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$divisible@$00@@YA_NAEAI@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v27, align 8
  %t0 = sub nsw i32 1, 1
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?infos@?1???$divisible@$00@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$00@@YA_N0@Z@B", i64 %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %t3, i64 8, i1 false)
  %t4 = load i32, ptr %v34, align 4
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %v27, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v34, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = lshr i32 %t9, %t11
  %t13 = icmp ne i32 %t12, 0
  ret i1 %t13
}

$"??$divisible@$00@@YA_NAEAI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$divisible@$01@@YA_NAEAI@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v27, align 8
  %t0 = sub nsw i32 2, 1
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?infos@?1???$divisible@$01@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$01@@YA_N0@Z@B", i64 %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %t3, i64 8, i1 false)
  %t4 = load i32, ptr %v34, align 4
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %v27, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v34, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = lshr i32 %t9, %t11
  %t13 = icmp ne i32 %t12, 0
  ret i1 %t13
}

$"??$divisible@$01@@YA_NAEAI@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"\1F\1F\00\01\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"\00\1F\00\01\00", align 1

$"?infos@?1???$divisible@$00@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$00@@YA_N0@Z@B" = comdat any

@"?infos@?1???$divisible@$00@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$00@@YA_N0@Z@B" = linkonce_odr dso_local constant [16 x i8] c"\CD\CC\00\00\10\00\00\00)\A4\00\00\08\00\00\00", comdat, align 4

$"?infos@?1???$divisible@$01@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$01@@YA_N0@Z@B" = comdat any

@"?infos@?1???$divisible@$01@@YA_NAEAI@Z@4QBU<unnamed-type-infos>@?1???$divisible@$01@@YA_N0@Z@B" = linkonce_odr dso_local constant [16 x i8] c"\CD\CC\00\00\10\00\00\00)\A4\00\00\08\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

