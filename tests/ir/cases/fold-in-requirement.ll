target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v48, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v46 = alloca i32, align 4
  %v47 = alloca [1 x i8], align 1
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = call zeroext i1 @"??$in_function@HH@@YA_NXZ"()
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = call zeroext i1 @"??$in_function@HUS@@@@YA_NXZ"()
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 8
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v46, align 4
  %t12 = load i32, ptr %v46, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = call i32 @"??$g@HJ@?$K@HD@X@@SAHXZ"()
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$g@H@?$K@HUS@@@X@@SAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v46, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %m0, i64 1, i1 false)
  %t19 = load i32, ptr %v46, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = load i8, ptr %m1, align 1
  %t22 = call i32 @"lambda.1"(ptr %v47, i8 %t21)
  store i32 %t22, ptr %m2, align 4
  %t23 = load i32, ptr %m2, align 4
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local zeroext i1 @"??$in_function@HH@@YA_NXZ"() comdat {
L0:
  ret i1 true
}

$"??$in_function@HH@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$in_function@HUS@@@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$in_function@HUS@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@HJ@?$K@HD@X@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 0, %t0
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t2 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$g@HJ@?$K@HD@X@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$K@HUS@@@X@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = add nsw i32 0, %t0
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t2 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$g@H@?$K@HUS@@@X@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

