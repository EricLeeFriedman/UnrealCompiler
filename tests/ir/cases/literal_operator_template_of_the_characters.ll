target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i64 @"??$?__K_dec@$0DB@$0DC@$0DD@@@YA_KXZ"()
  %t1 = call i64 @"??$?__K_dec@$0DE@$0CH@$0DF@$0DG@@@YA_KXZ"()
  %t2 = add i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  %t4 = srem i32 %t3, 251
  %t5 = call i32 @"??$?__K_len@$0DA@$0HI@$0DB@$0CH@$0EG@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$?__K_len@$0DH@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i64 @"??$?__K_dec@$0DB@$0DC@$0DD@@@YA_KXZ"() comdat {
L0:
  %v14 = alloca i64, align 8
  %v15 = alloca [4 x i8], align 1
  %v16 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v14, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v15, i8 0, i64 4, i1 false)
  store i8 49, ptr %v15, align 1
  %t1 = getelementptr inbounds i8, ptr %v15, i64 1
  store i8 50, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v15, i64 2
  store i8 51, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %v15, i64 3
  store i8 0, ptr %t3, align 1
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v16, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v15, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load i32, ptr %v16, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %v15, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = sext i8 39 to i32
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load i64, ptr %v14, align 8
  %t18 = sext i32 10 to i64
  %t19 = mul i64 %t17, %t18
  %t20 = load i32, ptr %v16, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %v15, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t23 to i32
  %t25 = sext i8 48 to i32
  %t26 = sub nsw i32 %t24, %t25
  %t27 = sext i32 %t26 to i64
  %t28 = add i64 %t19, %t27
  store i64 %t28, ptr %v14, align 8
  br label %L6
L6:
  br label %L3
L3:
  %t29 = load i32, ptr %v16, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %v16, align 4
  br label %L1
L4:
  %t31 = load i64, ptr %v14, align 8
  ret i64 %t31
}

$"??$?__K_dec@$0DB@$0DC@$0DD@@@YA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"??$?__K_dec@$0DE@$0CH@$0DF@$0DG@@@YA_KXZ"() comdat {
L0:
  %v14 = alloca i64, align 8
  %v15 = alloca [5 x i8], align 1
  %v16 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v14, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v15, i8 0, i64 5, i1 false)
  store i8 52, ptr %v15, align 1
  %t1 = getelementptr inbounds i8, ptr %v15, i64 1
  store i8 39, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v15, i64 2
  store i8 53, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %v15, i64 3
  store i8 54, ptr %t3, align 1
  %t4 = getelementptr inbounds i8, ptr %v15, i64 4
  store i8 0, ptr %t4, align 1
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v16, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v15, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = icmp ne i32 %t9, 0
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load i32, ptr %v16, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v15, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = sext i8 39 to i32
  %t17 = icmp ne i32 %t15, %t16
  br i1 %t17, label %L5, label %L6
L5:
  %t18 = load i64, ptr %v14, align 8
  %t19 = sext i32 10 to i64
  %t20 = mul i64 %t18, %t19
  %t21 = load i32, ptr %v16, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = getelementptr inbounds i8, ptr %v15, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = sext i8 %t24 to i32
  %t26 = sext i8 48 to i32
  %t27 = sub nsw i32 %t25, %t26
  %t28 = sext i32 %t27 to i64
  %t29 = add i64 %t20, %t28
  store i64 %t29, ptr %v14, align 8
  br label %L6
L6:
  br label %L3
L3:
  %t30 = load i32, ptr %v16, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v16, align 4
  br label %L1
L4:
  %t32 = load i64, ptr %v14, align 8
  ret i64 %t32
}

$"??$?__K_dec@$0DE@$0CH@$0DF@$0DG@@@YA_KXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_len@$0DA@$0HI@$0DB@$0CH@$0EG@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 5 to i32
  ret i32 %t0
}

$"??$?__K_len@$0DA@$0HI@$0DB@$0CH@$0EG@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_len@$0DH@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$?__K_len@$0DH@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

