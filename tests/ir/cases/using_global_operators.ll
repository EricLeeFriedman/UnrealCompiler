target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?make@N@@YA?AUVer@1@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %v54, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v54, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local zeroext i1 @"?versions@M@N@@YA_NH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = call i32 @"?make@N@@YA?AUVer@1@H@Z"(i32 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = call zeroext i1 @"??PVer@N@@QEBA_NH@Z"(ptr %m0, i32 3)
  ret i1 %t2
}

define dso_local zeroext i1 @"?with_ge@M@N@@YA_NAEBUG@2@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = call zeroext i1 @"??$?PUG@N@@U01@@@YA_NAEBUG@N@@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

define dso_local zeroext i1 @"?owns@M@N@@YA_NAEBUOwn@2@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = call zeroext i1 @"??PN@@YA_NAEBUOwn@0@0@Z"(ptr %t0, ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v61, align 8
  %t4 = load ptr, ptr %v62, align 8
  %t5 = call zeroext i1 @"??8N@@YA_NAEBUOwn@0@0@Z"(ptr %t3, ptr %t4)
  %t6 = xor i1 %t5, true
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

define dso_local zeroext i1 @"?plains@M@N@@YA_NAEBUPlain@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load ptr, ptr %v65, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUPlain@@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 1, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 2, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 4, i1 false)
  store i32 5, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 4, i1 false)
  store i32 4, ptr %v71, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 7, ptr %v72, align 4
  %t0 = call zeroext i1 @"?versions@M@N@@YA_NH@Z"(i32 3)
  %t1 = call zeroext i1 @"?versions@M@N@@YA_NH@Z"(i32 2)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?with_ge@M@N@@YA_NAEBUG@2@0@Z"(ptr %v68, ptr %v69)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"?with_ge@M@N@@YA_NAEBUG@2@0@Z"(ptr %v69, ptr %v68)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = call zeroext i1 @"?owns@M@N@@YA_NAEBUOwn@2@0@Z"(ptr %v70, ptr %v71)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  %t18 = call zeroext i1 @"?owns@M@N@@YA_NAEBUOwn@2@0@Z"(ptr %v71, ptr %v70)
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 32
  %t21 = add nsw i32 %t17, %t20
  %t22 = call zeroext i1 @"?plains@M@N@@YA_NAEBUPlain@@0@Z"(ptr %v72, ptr %v72)
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 64
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

define linkonce_odr dso_local zeroext i1 @"??PVer@N@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = icmp sge i32 %t1, %t2
  ret i1 %t3
}

$"??PVer@N@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?PUG@N@@U01@@@YA_NAEBUG@N@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = call zeroext i1 @"?ge@G@N@@QEBA_NAEBU12@@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"??$?PUG@N@@U01@@@YA_NAEBUG@N@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??PN@@YA_NAEBUOwn@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sge i32 %t1, %t3
  ret i1 %t4
}

$"??PN@@YA_NAEBUOwn@0@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8N@@YA_NAEBUOwn@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8N@@YA_NAEBUOwn@0@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUPlain@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBUPlain@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ge@G@N@@QEBA_NAEBU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sge i32 %t1, %t3
  ret i1 %t4
}

$"?ge@G@N@@QEBA_NAEBU12@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

