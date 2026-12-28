target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca [12 x i8], align 4
  %v37 = alloca [12 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v35, i64 8
  store float 0x4008000000000000, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  store i32 1, ptr %v36, align 4
  %t2 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v36, i64 8
  store float 0x4008000000000000, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 12, i1 false)
  store i32 1, ptr %v37, align 4
  %t4 = getelementptr inbounds i8, ptr %v37, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 4, i1 false)
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v37, i64 8
  store float 0x4008000000000000, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 1, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 2, ptr %v39, align 4
  %t6 = call zeroext i1 @"??9S@@QEBA_NAEBU0@@Z"(ptr %v35, ptr %v36)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 1
  %t9 = call zeroext i1 @"??9S@@QEBA_NAEBU0@@Z"(ptr %v35, ptr %v37)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = call zeroext i1 @"??8S@@QEBA_NAEBU0@@Z"(ptr %v35, ptr %v36)
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = call zeroext i1 @"??9@YA_NAEBUF@@0@Z"(ptr %v38, ptr %v39)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t16, %t19
  %t21 = call zeroext i1 @"??9@YA_NAEBUF@@0@Z"(ptr %v38, ptr %v38)
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local zeroext i1 @"??9S@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = call zeroext i1 @"??8In@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t7, label %L3, label %L1
L3:
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load float, ptr %t8, align 4
  %t11 = load float, ptr %t9, align 4
  %t12 = fcmp oeq float %t10, %t11
  br i1 %t12, label %L4, label %L1
L4:
  ret i1 false
L1:
  ret i1 true
}

$"??9S@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8S@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = call zeroext i1 @"??8In@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t7, label %L3, label %L1
L3:
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load float, ptr %t8, align 4
  %t11 = load float, ptr %t9, align 4
  %t12 = fcmp oeq float %t10, %t11
  br i1 %t12, label %L4, label %L1
L4:
  ret i1 true
L1:
  ret i1 false
}

$"??8S@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NAEBUF@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  ret i1 false
L1:
  ret i1 true
}

$"??9@YA_NAEBUF@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8In@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8In@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

