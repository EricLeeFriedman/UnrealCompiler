target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?q@@3UQ@@B" = internal constant [8 x i8] c"\19\00\00\00\03\00\00\00", align 4

@"?r@@3UR@@B" = internal constant [4 x i8] c"\06\00\00\00", align 4

@"?r2@@3UR@@B" = internal constant [4 x i8] c"\08\00\00\00", align 4

@"?s@@3US@@B" = internal constant [4 x i8] c"\0B\00\00\00", align 4

@"?t@@3UT@@B" = internal constant [12 x i8] c"\1D\00\00\00\03\00\00\00\1D\00\00\00", align 4

@"?t2@@3UT@@B" = internal constant [12 x i8] c"\1E\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?d@@3UD@@B" = internal constant [12 x i8] c"\82\0C\00\00 \00\00\00\0F\00\00\00", align 4

@"?place@@3UPlace@@B" = internal constant [8 x i8] c"!\00\00\00\19\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca [16 x i32], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %t0 = call i64 @"?current@Place@@SA?AU1@HH@Z"(i32 48, i32 28)
  store i64 %t0, ptr %v73, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 64, i1 false)
  %t1 = load i32, ptr @"?q@@3UQ@@B", align 4
  store i32 %t1, ptr %v74, align 4
  %t2 = getelementptr inbounds i8, ptr %v74, i64 4
  %t3 = load i32, ptr @"?r@@3UR@@B", align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v74, i64 8
  %t5 = load i32, ptr @"?r2@@3UR@@B", align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v74, i64 12
  %t7 = load i32, ptr @"?s@@3US@@B", align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v74, i64 16
  %t9 = load i32, ptr @"?t@@3UT@@B", align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v74, i64 20
  %t11 = getelementptr inbounds i8, ptr @"?t@@3UT@@B", i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = getelementptr inbounds i8, ptr %v74, i64 24
  %t14 = load i32, ptr @"?t2@@3UT@@B", align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v74, i64 28
  %t16 = load i32, ptr @"?d@@3UD@@B", align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v74, i64 32
  %t18 = getelementptr inbounds i8, ptr @"?d@@3UD@@B", i64 4
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  %t20 = getelementptr inbounds i8, ptr %v74, i64 36
  %t21 = load i32, ptr @"?place@@3UPlace@@B", align 4
  store i32 %t21, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %v74, i64 40
  %t23 = getelementptr inbounds i8, ptr @"?place@@3UPlace@@B", i64 4
  %t24 = load i32, ptr %t23, align 4
  store i32 %t24, ptr %t22, align 4
  %t25 = getelementptr inbounds i8, ptr %v74, i64 44
  store i32 344, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v74, i64 48
  store i32 34044, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v74, i64 52
  store i32 35045, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v74, i64 56
  %t29 = load i32, ptr %v73, align 4
  store i32 %t29, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v74, i64 60
  %t31 = getelementptr inbounds i8, ptr %v73, i64 4
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %t30, align 4
  store i32 0, ptr %v75, align 4
  store ptr %v74, ptr %m0, align 8
  %t33 = getelementptr inbounds i8, ptr %v74, i64 64
  store ptr %t33, ptr %m1, align 8
  br label %L1
L1:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = load ptr, ptr %m1, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L2, label %L4
L2:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = load i32, ptr %t37, align 4
  store i32 %t38, ptr %v76, align 4
  %t39 = load i32, ptr %v75, align 4
  %t40 = mul i32 %t39, 31
  %t41 = load i32, ptr %v76, align 4
  %t42 = add i32 %t40, %t41
  store i32 %t42, ptr %v75, align 4
  br label %L3
L3:
  %t43 = load ptr, ptr %m0, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  store ptr %t44, ptr %m0, align 8
  br label %L1
L4:
  store i32 41282330, ptr %v77, align 4
  %t45 = load i32, ptr %v75, align 4
  %t46 = mul i32 %t45, 31
  %t47 = load i32, ptr %v77, align 4
  %t48 = add i32 %t46, %t47
  store i32 %t48, ptr %v75, align 4
  %t49 = load i32, ptr %v75, align 4
  %t50 = mul i32 %t49, 31
  %t51 = call i32 @"?inside@@YAHXZ"()
  %t52 = add i32 %t50, %t51
  store i32 %t52, ptr %v75, align 4
  %t53 = load i32, ptr %v75, align 4
  %t54 = mul i32 %t53, 31
  %t55 = call i32 @"??$given@$0BFHN@@@YAHXZ"()
  %t56 = add i32 %t54, %t55
  %t57 = call i32 @"??$given@$0BFOC@@@YAHXZ"()
  %t58 = add i32 %t56, %t57
  store i32 %t58, ptr %v75, align 4
  %t59 = load i32, ptr %v75, align 4
  %t60 = urem i32 %t59, 1000000
  ret i32 %t60
}

define linkonce_odr dso_local i64 @"?current@Place@@SA?AU1@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v37 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  store i32 0, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = load i32, ptr %v34, align 4
  store i32 %t1, ptr %v37, align 4
  %t2 = load i32, ptr %v35, align 4
  %t3 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 %t2, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v37, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

$"?current@Place@@SA?AU1@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?inside@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  store i32 37, ptr %v66, align 4
  %t0 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 3, ptr %t0, align 4
  store i32 3, ptr %v67, align 4
  %t1 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??0R@@QEAA@XZ"(ptr %v68)
  store i32 11, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  store i32 3, ptr %v70, align 4
  %t3 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = call i32 @"?k@@YAHHH@Z"(i32 1, i32 41)
  %t5 = call i64 @"?current@Place@@SA?AU1@HH@Z"(i32 41, i32 20)
  store i64 %t5, ptr %m0, align 4
  %t6 = load i64, ptr %m0, align 4
  %t7 = call i32 @"?outer@@YAHHUPlace@@@Z"(i32 2, i64 %t6)
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v71, align 4
  %t9 = load i32, ptr %v66, align 4
  %t10 = load i32, ptr %v67, align 4
  %t11 = load i32, ptr %v68, align 4
  %t12 = load i32, ptr %v69, align 4
  %t13 = load i32, ptr %v70, align 4
  %t14 = srem i32 %t13, 7
  %t15 = mul nsw i32 60, %t14
  %t16 = add nsw i32 %t12, %t15
  %t17 = mul nsw i32 60, %t16
  %t18 = add nsw i32 %t11, %t17
  %t19 = mul nsw i32 60, %t18
  %t20 = add nsw i32 %t10, %t19
  %t21 = mul nsw i32 60, %t20
  %t22 = add nsw i32 %t9, %t21
  %t23 = load i32, ptr %v71, align 4
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

$"?inside@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$0BFHN@@@YAHXZ"() comdat {
L0:
  ret i32 5501
}

$"??$given@$0BFHN@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$0BFOC@@@YAHXZ"() comdat {
L0:
  ret i32 5602
}

$"??$given@$0BFOC@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?k@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?k@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?outer@@YAHHUPlace@@@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  store i64 %a1, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?outer@@YAHHUPlace@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

