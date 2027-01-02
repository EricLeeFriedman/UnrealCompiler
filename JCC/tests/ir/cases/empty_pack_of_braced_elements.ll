target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %t0 = call i8 @"??$a@$$V@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i64 @"??$a@HD@@YA?A_PHD@Z"(i32 1, i8 99)
  store i64 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %t0 = call i8 @"??$b@$$V@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  call void @"??$b@HD@@YA?A_PHD@Z"(ptr sret([8 x i8]) align 4 %m1, i32 1, i8 99)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %t0 = call i8 @"??$c@$$V@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i64 @"??$c@HD@@YA?A_PHD@Z"(i32 1, i8 99)
  store i64 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %t0 = call i64 @"??$d@$$V@@YA?A_PXZ"()
  store i64 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %t1, align 4
  call void @"??$d@HD@@YA?A_PHD@Z"(ptr sret([12 x i8]) align 4 %m1, i32 1, i8 99)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %t0 = call i8 @"??$e@$$V@@YA?AU?$J@$$V@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i64 @"??$e@HD@@YA?AU?$J@HD@@HD@Z"(i32 1, i8 99)
  store i64 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$$V@@YAHXZ"()
  %t1 = call i32 @"??$f@HD@@YAHHD@Z"(i32 1, i8 99)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %t0 = call i8 @"??$g@$$V@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i64 @"??$g@HD@@YA?A_PHD@Z"(i32 1, i8 99)
  store i64 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  call void @"??$h@$$V@@YA?A_PXZ"(ptr sret([12 x i8]) align 4 %m0)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  call void @"??$h@HH@@YA?A_PHH@Z"(ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2)
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  call void @"??$i@$$V@@YA?A_PXZ"(ptr sret([12 x i8]) align 4 %m2)
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %m2, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  call void @"??$i@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %m3, i32 1, i32 2, i32 3)
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %m3, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca i32, align 4
  store i32 0, ptr %v80, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr %v80, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v80, align 4
  %t8 = load i32, ptr %v80, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v80, align 4
  %t12 = load i32, ptr %v80, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v80, align 4
  %t16 = load i32, ptr %v80, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v80, align 4
  %t20 = load i32, ptr %v80, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v80, align 4
  %t24 = load i32, ptr %v80, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v80, align 4
  %t28 = load i32, ptr %v80, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v80, align 4
  %t32 = load i32, ptr %v80, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i8 @"??$a@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$a@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i64 @"??$a@HD@@YA?A_PHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$a@HD@@YA?A_PHD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$b@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$b@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$b@HD@@YA?A_PHD@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"??$b@HD@@YA?A_PHD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$c@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$c@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i64 @"??$c@HD@@YA?A_PHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$c@HD@@YA?A_PHD@Z" = comdat any

define linkonce_odr dso_local i64 @"??$d@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

$"??$d@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$d@HD@@YA?A_PHD@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 5, ptr %t3, align 4
  ret void
}

$"??$d@HD@@YA?A_PHD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$e@$$V@@YA?AU?$J@$$V@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$e@$$V@@YA?AU?$J@$$V@@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$e@HD@@YA?AU?$J@HD@@HD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$e@HD@@YA?AU?$J@HD@@HD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$V@@YAHXZ"() comdat {
L0:
  %v55 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v55, i8 0, i64 1, i1 false)
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$f@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@HD@@YAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  %v55 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %v55, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = trunc i64 8 to i32
  ret i32 %t3
}

$"??$f@HD@@YAHHD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$g@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$g@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i64 @"??$g@HD@@YA?A_PHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v82 = alloca i32, align 4
  %v83 = alloca i8, align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %v83, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$g@HD@@YA?A_PHD@Z" = comdat any

define linkonce_odr dso_local void @"??$h@$$V@@YA?A_PXZ"(ptr sret([12 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  ret void
}

$"??$h@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$h@HH@@YA?A_PHH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v83, align 4
  store i32 %t2, ptr %t1, align 4
  ret void
}

$"??$h@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$i@$$V@@YA?A_PXZ"(ptr sret([12 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  ret void
}

$"??$i@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$i@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  store i32 %a2, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v83, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = load i32, ptr %v84, align 4
  store i32 %t4, ptr %t3, align 4
  ret void
}

$"??$i@HHH@@YA?A_PHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

