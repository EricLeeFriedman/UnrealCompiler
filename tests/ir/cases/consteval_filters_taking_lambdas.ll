target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Direct@@3U?$Arr@W4Layout@@$03@@B" = internal constant [16 x i8] c"\00\00\00\00\01\00\00\00\02\00\00\00\04\00\00\00", align 4

@"?Compute@@3U?$Arr@W4Layout@@$02@@B" = internal constant [12 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?Both@@3U?$Arr@W4Layout@@$01@@B" = internal constant [8 x i8] c"\01\00\00\00\04\00\00\00", align 4

@"?DirectOnly@@3U?$Arr@W4Layout@@$01@@B" = internal constant [8 x i8] c"\00\00\00\00\02\00\00\00", align 4

define dso_local i32 @"?kept_count@@YAHXZ"() {
L0:
  %v89 = alloca [20 x i8], align 4
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v92 = alloca i32, align 4
  %t0 = call i32 @"?Num@?$Arr@W4Layout@@$01@@SAIXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?Num@?$Arr@W4Layout@@$01@@SAIXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?kept_count@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v92, align 4
  store i32 4, ptr %m0, align 4
  %t8 = call zeroext i1 @"??$contains@U?$Arr@W4Layout@@$01@@W4Layout@@@@YA_NAEBU?$Arr@W4Layout@@$01@@AEBW4Layout@@@Z"(ptr @"?Both@@3U?$Arr@W4Layout@@$01@@B", ptr %m0)
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = load i32, ptr %v92, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v92, align 4
  store i32 0, ptr %m1, align 4
  %t12 = call zeroext i1 @"??$contains@U?$Arr@W4Layout@@$01@@W4Layout@@@@YA_NAEBU?$Arr@W4Layout@@$01@@AEBW4Layout@@@Z"(ptr @"?Both@@3U?$Arr@W4Layout@@$01@@B", ptr %m1)
  br i1 %t12, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t14 = load i32, ptr %v92, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v92, align 4
  store i32 2, ptr %m2, align 4
  %t16 = call zeroext i1 @"??$contains@U?$Arr@W4Layout@@$01@@W4Layout@@@@YA_NAEBU?$Arr@W4Layout@@$01@@AEBW4Layout@@@Z"(ptr @"?DirectOnly@@3U?$Arr@W4Layout@@$01@@B", ptr %m2)
  br i1 %t16, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t17 = phi i32 [ 20000, %L7 ], [ 0, %L8 ]
  %t18 = load i32, ptr %v92, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v92, align 4
  %t20 = load i32, ptr %v92, align 4
  %t21 = call ptr @"??A?$Arr@W4Layout@@$01@@QEBAAEBW4Layout@@I@Z"(ptr @"?Both@@3U?$Arr@W4Layout@@$01@@B", i32 0)
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"?Num@?$Arr@W4Layout@@$01@@SAIXZ"() comdat {
L0:
  ret i32 2
}

$"?Num@?$Arr@W4Layout@@$01@@SAIXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$contains@U?$Arr@W4Layout@@$01@@W4Layout@@@@YA_NAEBU?$Arr@W4Layout@@$01@@AEBW4Layout@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  store i32 0, ptr %v36, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v32, align 8
  %t2 = call i32 @"?Num@?$Arr@W4Layout@@$01@@SAIXZ"()
  %t3 = icmp ult i32 %t0, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i32, ptr %v36, align 4
  %t6 = call ptr @"??A?$Arr@W4Layout@@$01@@QEBAAEBW4Layout@@I@Z"(ptr %t4, i32 %t5)
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v33, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp eq i32 %t7, %t9
  br i1 %t10, label %L5, label %L6
L5:
  ret i1 true
L6:
  br label %L3
L3:
  %t11 = load i32, ptr %v36, align 4
  %t12 = add i32 %t11, 1
  store i32 %t12, ptr %v36, align 4
  br label %L1
L4:
  ret i1 false
}

$"??$contains@U?$Arr@W4Layout@@$01@@W4Layout@@@@YA_NAEBU?$Arr@W4Layout@@$01@@AEBW4Layout@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@W4Layout@@$01@@QEBAAEBW4Layout@@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v20, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@W4Layout@@$01@@QEBAAEBW4Layout@@I@Z" = comdat any

