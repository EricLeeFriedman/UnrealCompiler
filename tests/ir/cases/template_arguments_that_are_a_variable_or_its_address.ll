target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3QAY02$$CBHA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?x@@3HA" = dso_local global i32 7, align 4

@"?counts@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$write@$1?x@@3HA@@YAXH@Z"(i32 9)
  %t0 = call i32 @"?last@?$Rows@$1?table@?A0x74C3D617@@3QAY02$$CBHA@@SAHXZ"()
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

define internal i32 @"?last@?$Rows@$1?table@?A0x74C3D617@@3QAY02$$CBHA@@SAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca [3 x i32], align 4
  %v26 = alloca i64, align 8
  %t0 = call i64 @"??$size@$$BY02$$CBH$01@@YA_KAEAY112$$CBH@Z"(ptr @"?table@@3QAY02$$CBHA")
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 12, i1 false)
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %v26, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %v26, align 8
  %t4 = call i64 @"??$size@H$02@@YA_KAEAY02H@Z"(ptr %v25)
  %t5 = icmp ult i64 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v24, align 4
  %t7 = sub nsw i32 %t6, 1
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr @"?table@@3QAY02$$CBHA", i64 %t9
  %t11 = load i64, ptr %v26, align 8
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i64, ptr %v26, align 8
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v25, i64 %t16
  store i32 %t14, ptr %t17, align 4
  br label %L3
L3:
  %t18 = load i64, ptr %v26, align 8
  %t19 = add i64 %t18, 1
  store i64 %t19, ptr %v26, align 8
  br label %L1
L4:
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v25, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v25, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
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

define linkonce_odr dso_local i64 @"??$size@$$BY02$$CBH$01@@YA_KAEAY112$$CBH@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i64 2
}

$"??$size@$$BY02$$CBH$01@@YA_KAEAY112$$CBH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$size@H$02@@YA_KAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i64 3
}

$"??$size@H$02@@YA_KAEAY02H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

