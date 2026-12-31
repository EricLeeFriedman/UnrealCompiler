target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?total@@3IA" = comdat any

@"?total@@3IA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @.const.0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t0)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 1002001)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 0)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 4004)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t1 = call i32 @"?w@@YAHH@Z"(i32 1)
  store i32 %t1, ptr %m1, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 1001)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 4294966295)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 5005)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 3003)
  %t2 = load i32, ptr @"?total@@3IA", align 4
  %t3 = and i32 %t2, 2147483647
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca double, align 8
  %v63 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?w@@YAHH@Z"(i32 5)
  store i32 %t0, ptr %m0, align 4
  store i32 1005, ptr %v61, align 4
  %t1 = load i32, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t2 = call i32 @"?w@@YAHH@Z"(i32 1)
  store i32 %t2, ptr %m1, align 4
  %t3 = add nsw i32 1001, 2
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t4 = call i32 @"?w@@YAHH@Z"(i32 1)
  store i32 %t4, ptr %m2, align 4
  call void @"??$say@HHH@@YAXPEBDHHH@Z"(ptr @.str.1, i32 1001, i32 %t3, i32 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 800, ptr %m3, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 3, ptr %m4, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.2, i32 %t6, i32 %t5)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 4, ptr %m5, align 4
  br i1 false, label %L7, label %L8
L7:
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.3, i32 1)
  br label %L8
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 4, ptr %m6, align 4
  store double 0x408F640000000000, ptr %v62, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  %t7 = call i32 @"?w@@YAHH@Z"(i32 1)
  store i32 %t7, ptr %m7, align 4
  %t8 = sitofp i32 2 to double
  %t9 = fmul double 0x409F460000000000, %t8
  %t10 = load double, ptr %v62, align 8
  call void @"??$say@NN@@YAXPEBDNN@Z"(ptr @.str.4, double %t10, double %t9)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  %t11 = call i32 @"?w@@YAHH@Z"(i32 9)
  store i32 %t11, ptr %m8, align 4
  store i32 1009, ptr %m9, align 4
  store ptr %m9, ptr %v63, align 8
  %t12 = load ptr, ptr %v63, align 8
  %t13 = load i32, ptr %t12, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t13)
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  %t14 = call i32 @"?w@@YAHH@Z"(i32 1)
  store i32 %t14, ptr %m10, align 4
  switch i32 1001, label %L11 [
    i32 1001, label %L10
  ]
L10:
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.3, i32 2)
  br label %L9
L11:
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.3, i32 3)
  br label %L9
L9:
  %t15 = load i32, ptr @"?total@@3IA", align 4
  %t16 = and i32 %t15, 2147483647
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = and i32 %t2, 2147483647
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$say@H@@YAXPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v66, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v66, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@H@@YAXPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 2000
  ret i32 %t1
}

$"?w@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@HHH@@YAXPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  store i32 %a3, ptr %v68, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v66, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v67, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?total@@3IA", align 4
  %t8 = load i32, ptr @"?total@@3IA", align 4
  %t9 = mul i32 %t8, 31
  %t10 = load i32, ptr %v68, align 4
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HHH@@YAXPEBDHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@HH@@YAXPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v66, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v67, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HH@@YAXPEBDHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@NN@@YAXPEBDNN@Z"(ptr %a0, double %a1, double %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v66 = alloca double, align 8
  %v67 = alloca double, align 8
  store ptr %a0, ptr %v13, align 8
  store double %a1, ptr %v66, align 8
  store double %a2, ptr %v67, align 8
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load double, ptr %v66, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?total@@3IA", align 4
  %t5 = load i32, ptr @"?total@@3IA", align 4
  %t6 = mul i32 %t5, 31
  %t7 = load double, ptr %v67, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = add i32 %t6, %t8
  store i32 %t9, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@NN@@YAXPEBDNN@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.3 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"%f %f\0A\00", align 1

@.const.0 = private unnamed_addr constant [4 x i8] c"\D2\07\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

