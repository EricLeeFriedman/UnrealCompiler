target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v80 = alloca [2 x float], align 4
  %v81 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call i32 @"??R?$pack@MN$07$00$00@@QEBAHPEAM@Z"(ptr %m0, ptr %v80)
  store i32 %t0, ptr %v81, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v80, i64 %t2
  %t4 = call i32 @"??R?$pack@MH$02$0A@$0A@@@QEBAHPEAM@Z"(ptr %m1, ptr %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v81, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v81, align 4
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v80, i64 %t9
  %t11 = load float, ptr %t10, align 4
  %t12 = fptosi float %t11 to i32
  %t13 = mul nsw i32 %t12, 1000
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v80, i64 %t15
  %t17 = load float, ptr %t16, align 4
  %t18 = fptosi float %t17 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t13, %t19
  %t21 = load i32, ptr %v81, align 4
  %t22 = add nsw i32 %t20, %t21
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 1, i1 false)
  %t23 = call i32 @"?get@?$defined@N$00@@QEBAHXZ"(ptr %m2)
  %t24 = mul nsw i32 %t23, 100000
  %t25 = add nsw i32 %t22, %t24
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 1, i1 false)
  %t26 = call i32 @"?get@?$defined@H$0A@@@QEBAHXZ"(ptr %m3)
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"??R?$pack@MN$07$00$00@@QEBAHPEAM@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  store i32 4, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 8, %t0
  %t2 = add nsw i32 %t1, 2
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v59, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = sitofp i32 %t4 to float
  store float %t9, ptr %t8, align 4
  ret i32 2
}

$"??R?$pack@MN$07$00$00@@QEBAHPEAM@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$pack@MH$02$0A@$0A@@@QEBAHPEAM@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = add nsw i32 3, 1
  %t1 = load ptr, ptr %v51, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = sitofp i32 %t0 to float
  store float %t5, ptr %t4, align 4
  ret i32 1
}

$"??R?$pack@MH$02$0A@$0A@@@QEBAHPEAM@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$defined@N$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 12
}

$"?get@?$defined@N$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$defined@H$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"?get@?$defined@H$0A@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

