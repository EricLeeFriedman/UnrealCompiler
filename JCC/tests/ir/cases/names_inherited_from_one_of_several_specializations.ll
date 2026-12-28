target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i8 @"?g@Upper@@QEAADD@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v31, align 1
  %t0 = load i8, ptr %v31, align 1
  ret i8 %t0
}

define dso_local i16 @"?g@?$Friendly@J@@QEAAFF@Z"(ptr %this, i16 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v56, align 2
  %t0 = load i16, ptr %v56, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = add nsw i32 %t1, 2
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 2
  %t5 = trunc i64 %t4 to i16
  ret i16 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [2 x i8], align 2
  %m3 = alloca [24 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %v125 = alloca [8 x i8], align 8
  %v126 = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr @"??_7?$Kind@D@@6B@", ptr %v125, align 8
  store ptr @"??_7Upper@@6B@", ptr %v125, align 8
  store ptr %v125, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i8 %t3(ptr %t0, i8 97)
  %t5 = sext i32 10 to i64
  %t6 = mul i64 1, %t5
  %t7 = sext i8 %t4 to i64
  %t8 = add i64 %t7, %t6
  %t9 = sext i32 100 to i64
  %t10 = mul i64 1, %t9
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  store i32 %t12, ptr %v127, align 4
  %t13 = load i8, ptr %m0, align 1
  %t14 = call i32 @"?size@@YAHU?$Friendly@H@@@Z"(i8 %t13)
  %t15 = trunc i32 1 to i16
  %t16 = call i16 @"?g@?$Friendly@J@@QEAAFF@Z"(ptr %m1, i16 %t15)
  %t17 = sext i16 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  %t19 = sext i32 100 to i64
  %t20 = mul i64 2, %t19
  %t21 = sext i32 %t18 to i64
  %t22 = add i64 %t21, %t20
  call void @llvm.memset.p0.i64(ptr align 2 %m2, i8 0, i64 2, i1 false)
  %t23 = call i32 @"?h@In@?$Friendly@J@@QEAAHXZ"(ptr %m2)
  %t24 = mul nsw i32 %t23, 1000
  %t25 = sext i32 %t24 to i64
  %t26 = add i64 %t22, %t25
  %t27 = trunc i64 %t26 to i32
  store i32 %t27, ptr %v128, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 24, i1 false)
  %t28 = getelementptr inbounds i8, ptr %m3, i64 12
  store i32 5, ptr %t28, align 4
  %t29 = call i32 @"?g@Holder@@QEAAHXZ"(ptr %m3)
  %t30 = sext i32 %t29 to i64
  %t31 = add i64 %t30, 24
  %t32 = trunc i64 %t31 to i32
  store i32 %t32, ptr %v129, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 12, i1 false)
  %t33 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 6, ptr %t33, align 4
  %t34 = trunc i64 1 to i32
  %t35 = call i32 @"?f@Closed@@QEAAHH@Z"(ptr %m4, i32 %t34)
  %t36 = sext i32 10 to i64
  %t37 = mul i64 1, %t36
  %t38 = sext i32 %t35 to i64
  %t39 = add i64 %t38, %t37
  %t40 = sext i32 100 to i64
  %t41 = mul i64 2, %t40
  %t42 = add i64 %t39, %t41
  %t43 = trunc i64 %t42 to i32
  store i32 %t43, ptr %v130, align 4
  %t44 = load i32, ptr %v127, align 4
  %t45 = mul nsw i32 %t44, 7
  %t46 = load i32, ptr %v128, align 4
  %t47 = mul nsw i32 %t46, 5
  %t48 = add nsw i32 %t45, %t47
  %t49 = load i32, ptr %v129, align 4
  %t50 = mul nsw i32 %t49, 3
  %t51 = add nsw i32 %t48, %t50
  %t52 = load i32, ptr %v130, align 4
  %t53 = add nsw i32 %t51, %t52
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"?size@@YAHU?$Friendly@H@@@Z"(i8 %a0) comdat {
L0:
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v44, align 1
  %t0 = mul nsw i32 1, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?size@@YAHU?$Friendly@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@In@?$Friendly@J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?h@In@?$Friendly@J@@QEAAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@?$Held@D@@QEAAHHH@Z"(ptr %t0, i32 1, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?g@Holder@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v98 = alloca [8 x i8], align 4
  %v99 = alloca ptr, align 8
  %v100 = alloca [8 x i8], align 8
  %v101 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr %v98, align 4
  %t0 = getelementptr inbounds i8, ptr %v98, i64 4
  store i32 7, ptr %t0, align 4
  store ptr @"?sf@?$Held@D@@SAHXZ", ptr %v99, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v100, ptr align 8 %m0, i64 8, i1 false)
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %v101, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?f@?$Held@D@@QEAAHHH@Z"(ptr %t3, i32 1, i32 5)
  %t5 = call i32 @"?sf@?$Held@D@@SAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v98, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v99, align 8
  %t13 = call i32 %t12()
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"lambda.0"(ptr %v100)
  %t17 = add nsw i32 %t15, %t16
  %t18 = sext i32 %t17 to i64
  %t19 = add i64 %t18, 1
  %t20 = mul nsw i32 2, 10000
  %t21 = sext i32 %t20 to i64
  %t22 = add i64 %t19, %t21
  %t23 = mul nsw i32 2, 100000
  %t24 = sext i32 %t23 to i64
  %t25 = add i64 %t22, %t24
  %t26 = trunc i64 %t25 to i32
  ret i32 %t26
}

$"?g@Holder@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Closed@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v119 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v119, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v119, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?f@Closed@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sf@?$Held@D@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?sf@?$Held@D@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Held@D@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v81, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load i32, ptr %v82, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?f@?$Held@D@@QEAAHHH@Z" = comdat any

@"??_7?$Kind@D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?up@?$Kind@D@@UEBADD@Z"], comdat, align 8

$"??_7?$Kind@D@@6B@" = comdat any

@"??_7Upper@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?up@Upper@@UEBADD@Z"], comdat, align 8

$"??_7Upper@@6B@" = comdat any

define linkonce_odr dso_local i8 @"?up@?$Kind@D@@UEBADD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

$"?up@?$Kind@D@@UEBADD@Z" = comdat any

define linkonce_odr dso_local i8 @"?up@Upper@@UEBADD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v26, align 1
  %t0 = trunc i32 3 to i8
  ret i8 %t0
}

$"?up@Upper@@UEBADD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

