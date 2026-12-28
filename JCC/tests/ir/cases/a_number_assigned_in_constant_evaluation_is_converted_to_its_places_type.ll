target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kInts@@3QBHB" = dso_local constant [12 x i32] [i32 255, i32 1582944044, i32 100070919, i32 1806, i32 4294787714, i32 1310, i32 6050, i32 10651, i32 4282212266, i32 4294941766, i32 44894, i32 5088], align 16

@"?kDoubles@@3QBNB" = dso_local constant [16 x i8] c"\00\00\00\00\00\00\18@\00\00\00\A0\99\99\B9?", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  store ptr @"?kInts@@3QBHB", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?kInts@@3QBHB", i64 48
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v85, align 4
  %t6 = load i32, ptr %v84, align 4
  %t7 = mul i32 %t6, 31
  %t8 = load i32, ptr %v85, align 4
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v84, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v84, align 4
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr @"?kDoubles@@3QBNB", i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = sitofp i32 100 to double
  %t18 = fmul double %t16, %t17
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr @"?kDoubles@@3QBNB", i64 %t20
  %t22 = load double, ptr %t21, align 8
  %t23 = sitofp i32 1000 to double
  %t24 = fmul double %t22, %t23
  %t25 = fadd double %t18, %t24
  %t26 = fptosi double %t25 to i32
  %t27 = xor i32 %t12, %t26
  ret i32 %t27
}

