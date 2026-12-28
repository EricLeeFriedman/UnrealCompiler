target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3QAY02$$CBHA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?x@@3HA" = dso_local global i32 7, align 4

@"?counts@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$write@$1?x@@3HA@@YAXH@Z"(i32 9)
  %t0 = call i32 @"?last@?$Rows@$1?table@@3QAY02$$CBHA@@SAHXZ"()
  %t1 = call i32 @"??$read@$1?x@@3HA@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$first@$1?counts@@3PAHA@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$read@$1?counts@@3PAHA@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$write@$1?x@@3HA@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr @"?x@@3HA", align 4
  ret void
}

$"??$write@$1?x@@3HA@@YAXH@Z" = comdat any

define internal i32 @"?last@?$Rows@$1?table@@3QAY02$$CBHA@@SAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca [3 x i32], align 4
  %v26 = alloca i64, align 8
  store i32 2, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 12, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v26, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v26, align 8
  %t2 = call i64 @"??$size@H$02@@YA_KAEAY02H@Z"(ptr %v25)
  %t3 = icmp ult i64 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v24, align 4
  %t5 = sub nsw i32 %t4, 1
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 12
  %t8 = getelementptr inbounds i8, ptr @"?table@@3QAY02$$CBHA", i64 %t7
  %t9 = load i64, ptr %v26, align 8
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i64, ptr %v26, align 8
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v25, i64 %t14
  store i32 %t12, ptr %t15, align 4
  br label %L3
L3:
  %t16 = load i64, ptr %v26, align 8
  %t17 = add i64 %t16, 1
  store i64 %t17, ptr %v26, align 8
  br label %L1
L4:
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v25, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = sext i32 2 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v25, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"??$read@$1?x@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?x@@3HA", align 4
  ret i32 %t0
}

$"??$read@$1?x@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$first@$1?counts@@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?counts@@3PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$first@$1?counts@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$1?counts@@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?counts@@3PAHA", align 4
  ret i32 %t0
}

$"??$read@$1?counts@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$size@H$02@@YA_KAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i64 3
}

$"??$size@H$02@@YA_KAEAY02H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

