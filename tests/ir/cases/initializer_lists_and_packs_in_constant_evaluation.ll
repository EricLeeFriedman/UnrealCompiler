target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  %t0 = add i64 8, 2
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v71 = alloca i64, align 8
  %v72 = alloca i32, align 4
  %v73 = alloca [1 x i8], align 1
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = sext i32 9 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  %t4 = sext i32 5 to i64
  store i64 %t4, ptr %t3, align 8
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %t6, ptr %t5, align 8
  %t7 = call i64 @"??$least@_K@@YA_KV?$initializer_list@_K@std@@@Z"(ptr %m0)
  store i64 %t7, ptr %v71, align 8
  %t8 = load i64, ptr %v71, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = load i8, ptr %m2, align 1
  %t11 = call i32 @"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z"(i8 %t10)
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v72, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v73, ptr align 1 %m3, i64 1, i1 false)
  %t13 = load i8, ptr %m4, align 1
  %t14 = call i32 @"lambda.1"(ptr %v73, i8 %t13)
  %t15 = load i32, ptr %v72, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v72, align 4
  store i32 1, ptr %m5, align 4
  store i32 2, ptr %m6, align 4
  %t17 = call i32 @"??$counted@HH@@YA?A_P$$QEAH0@Z"(ptr %m5, ptr %m6)
  %t18 = load i32, ptr %v72, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v72, align 4
  %t20 = load i32, ptr %v72, align 4
  %t21 = srem i32 %t20, 251
  ret i32 %t21
}

define linkonce_odr dso_local i64 @"??$least@_K@@YA_KV?$initializer_list@_K@std@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %t0)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"?end@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %t2)
  %t4 = call ptr @"??$smallest@PEB_K@@YAPEB_KPEB_K0@Z"(ptr %t1, ptr %t3)
  %t5 = load i64, ptr %t4, align 8
  ret i64 %t5
}

$"??$least@_K@@YA_KV?$initializer_list@_K@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z"(i8 %a0) comdat {
L0:
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$counted@HH@@YA?A_P$$QEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v79, align 8
  ret i32 1
}

$"??$counted@HH@@YA?A_P$$QEAH0@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@_K@std@@QEBAPEB_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@_K@std@@QEBAPEB_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@_K@std@@QEBAPEB_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$smallest@PEB_K@@YAPEB_KPEB_K0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %v28, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L3:
  %t4 = load ptr, ptr %v24, align 8
  %t5 = mul i64 1, 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store ptr %t6, ptr %v24, align 8
  %t7 = load ptr, ptr %v24, align 8
  %t8 = load ptr, ptr %v25, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = load ptr, ptr %v24, align 8
  %t11 = load i64, ptr %t10, align 8
  %t12 = load ptr, ptr %v28, align 8
  %t13 = load i64, ptr %t12, align 8
  %t14 = icmp ult i64 %t11, %t13
  br i1 %t14, label %L6, label %L7
L6:
  %t15 = load ptr, ptr %v24, align 8
  store ptr %t15, ptr %v28, align 8
  br label %L7
L7:
  br label %L3
L5:
  br label %L2
L2:
  %t16 = load ptr, ptr %v28, align 8
  ret ptr %t16
}

$"??$smallest@PEB_K@@YAPEB_KPEB_K0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

