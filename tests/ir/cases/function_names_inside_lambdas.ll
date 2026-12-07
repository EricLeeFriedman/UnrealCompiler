target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?count@A23@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v25, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v25, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v25, align 4
  ret i32 %t9
}

define dso_local i32 @"?wide@A23@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load i32, ptr %v28, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v28, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v28, align 4
  ret i32 %t10
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"?count@A23@@YAHPEBD@Z"(ptr @.str.0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 113 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@A23@@YAHPEAUO@B@1@AEBU?$TT@H@31@W4E@31@P6AHD@Z_K_N@Z"(ptr %a0, ptr %a1, i32 %a2, ptr %a3, i64 %a4, i1 zeroext %a5) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca i64, align 8
  %v35 = alloca i8, align 1
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  store i32 %a2, ptr %v31, align 4
  store ptr %a3, ptr %v33, align 8
  store i64 %a4, ptr %v34, align 8
  %t0 = zext i1 %a5 to i8
  store i8 %t0, ptr %v35, align 1
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = call i32 @"?count@A23@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?wide@A23@@YAHPEB_W@Z"(ptr @.str.1)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?count@A23@@YAHPEBD@Z"(ptr @.str.2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.2"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?h@A23@@YAHHM@Z"(i32 %a0, float %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  %v43 = alloca float, align 4
  store i32 %a0, ptr %v42, align 4
  store float %a1, ptr %v43, align 4
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@A23@@QEAA@H@Z"(ptr %v46, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = sext i32 0 to i64
  %t2 = call i32 @"?f@A23@@YAHPEAUO@B@1@AEBU?$TT@H@31@W4E@31@P6AHD@Z_K_N@Z"(ptr null, ptr %m0, i32 0, ptr null, i64 %t1, i1 zeroext false)
  %t3 = load i32, ptr %v46, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?h@A23@@YAHHM@Z"(i32 1, float 0x4000000000000000)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = call i32 @"?count@A23@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0K@A23@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.3"(ptr %m0)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K@A23@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [113 x i8] c"A23::f(B::O *, const B::TT<int> &, B::E, int (*)(char), unsigned long long, bool)::(anonymous class)::operator()\00", align 1

@.str.1 = private unnamed_addr constant [11 x i16] [i16 111, i16 112, i16 101, i16 114, i16 97, i16 116, i16 111, i16 114, i16 40, i16 41, i16 0], align 2

@.str.2 = private unnamed_addr constant [50 x i8] c"A23::h(int, float)::(anonymous class)::operator()\00", align 1

@.str.3 = private unnamed_addr constant [83 x i8] c"A23::h(int, float)::(anonymous class)::operator()()::(anonymous class)::operator()\00", align 1

@.str.4 = private unnamed_addr constant [46 x i8] c"A23::K::K(int)::(anonymous class)::operator()\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

