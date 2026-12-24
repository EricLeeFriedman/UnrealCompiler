target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?call@@YAHAEBQ8V@@EAAHH@ZAEAU1@H@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v27 = alloca [4 x i32], align 4
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store i32 %a2, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 16, i1 false)
  store i32 1, ptr %v27, align 4
  %t0 = getelementptr inbounds i8, ptr %v27, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v27, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load { ptr, i32, i32 }, ptr %t4, align 8
  %t6 = extractvalue { ptr, i32, i32 } %t5, 0
  %t7 = extractvalue { ptr, i32, i32 } %t5, 1
  %t8 = extractvalue { ptr, i32, i32 } %t5, 2
  %t9 = load ptr, ptr %t3, align 8
  %t10 = ashr exact i32 %t8, 2
  %t11 = getelementptr inbounds i32, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t3, i32 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i32 %t7
  %t15 = load i32, ptr %v25, align 4
  %t16 = call i32 %t6(ptr %t14, i32 %t15)
  %t17 = sext i32 3 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v27, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define dso_local i32 @"?get@@YAHAEBQEQV@@HAEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load { i32, i32 }, ptr %t1, align 4
  %t3 = extractvalue { i32, i32 } %t2, 1
  %t4 = load ptr, ptr %t0, align 8
  %t5 = ashr exact i32 %t3, 2
  %t6 = getelementptr inbounds i32, ptr %t4, i32 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i32 %t7
  %t9 = extractvalue { i32, i32 } %t2, 0
  %t10 = getelementptr inbounds i8, ptr %t8, i32 %t9
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v32 = alloca [32 x i8], align 8
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %t0 = call ptr @"??0V@@QEAA@XZ"(ptr %v32, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 10, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v32, i64 12
  store i32 20, ptr %t2, align 4
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  store ptr %m0, ptr %v33, align 8
  store { ptr, i32, i32 } { ptr @"??_9V@@$BA@AA", i32 0, i32 4 }, ptr %m1, align 8
  store ptr %m1, ptr %v35, align 8
  store { ptr, i32, i32 } { ptr @"??_9V@@$BA@AA", i32 0, i32 4 }, ptr %m2, align 8
  %t3 = call i32 @"?call@@YAHAEBQ8V@@EAAHH@ZAEAU1@H@Z"(ptr %m2, ptr %v32, i32 5)
  store { i32, i32 } { i32 12, i32 0 }, ptr %m3, align 4
  %t4 = call i32 @"?get@@YAHAEBQEQV@@HAEAU1@@Z"(ptr %m3, ptr %v32)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v33, align 8
  %t8 = load { i32, i32 }, ptr %t7, align 4
  %t9 = extractvalue { i32, i32 } %t8, 1
  %t10 = load ptr, ptr %v32, align 8
  %t11 = ashr exact i32 %t9, 2
  %t12 = getelementptr inbounds i32, ptr %t10, i32 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v32, i32 %t13
  %t15 = extractvalue { i32, i32 } %t8, 0
  %t16 = getelementptr inbounds i8, ptr %t14, i32 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 10000, %t17
  %t19 = add nsw i32 %t6, %t18
  %t20 = load ptr, ptr %v35, align 8
  %t21 = load { ptr, i32, i32 }, ptr %t20, align 8
  %t22 = extractvalue { ptr, i32, i32 } %t21, 0
  %t23 = extractvalue { ptr, i32, i32 } %t21, 1
  %t24 = extractvalue { ptr, i32, i32 } %t21, 2
  %t25 = load ptr, ptr %v32, align 8
  %t26 = ashr exact i32 %t24, 2
  %t27 = getelementptr inbounds i32, ptr %t25, i32 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v32, i32 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i32 %t23
  %t31 = call i32 %t22(ptr %t30, i32 2)
  %t32 = mul nsw i32 1000000, %t31
  %t33 = add nsw i32 %t19, %t32
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8V@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7V@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0V@@QEAA@XZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@A@@UEAAHH@Z"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEAAHH@Z"], comdat, align 8

$"??_7V@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@A@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?f@V@@UEAAHH@Z" = comdat any

$"??_9V@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9V@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_8V@@7B@" = comdat any

@"??_8V@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

