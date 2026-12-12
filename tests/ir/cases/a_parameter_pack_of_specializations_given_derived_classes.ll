target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [16 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 0, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 4, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v44, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v45, i64 16, i1 false)
  %t2 = call i32 @"??$Go@HHM@@YAHAEAU?$Tracker@H@@U?$TRead@H@@U?$TRead@M@@@Z"(ptr %v43, ptr %m0, ptr %m1)
  %t3 = call i32 @"??$V@HM@@YAHHAEBU?$Ptr@$$CBH@@AEBU?$Ptr@$$CBM@@@Z"(i32 2, ptr %v44, ptr %v45)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Go@HHM@@YAHAEAU?$Tracker@H@@U?$TRead@H@@U?$TRead@M@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v33 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v47, align 8
  store ptr %a2, ptr %v48, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t2, i64 16, i1 false)
  call void @"??$Visit@HM@?$Tracker@H@@QEAAXHU?$Ptr@$$CBH@@U?$Ptr@$$CBM@@@Z"(ptr %t0, i32 1, ptr %m0, ptr %m1)
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$Go@HHM@@YAHAEAU?$Tracker@H@@U?$TRead@H@@U?$TRead@M@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$V@HM@@YAHHAEBU?$Ptr@$$CBH@@AEBU?$Ptr@$$CBM@@@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v38 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v47, align 8
  store ptr %a2, ptr %v48, align 8
  %t0 = load i32, ptr %v38, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v47, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 0, %t5
  %t7 = load ptr, ptr %v48, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

$"??$V@HM@@YAHHAEBU?$Ptr@$$CBH@@AEBU?$Ptr@$$CBM@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Visit@HM@?$Tracker@H@@QEAAXHU?$Ptr@$$CBH@@U?$Ptr@$$CBM@@@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v47, align 8
  store ptr %a2, ptr %v48, align 8
  %t0 = load i32, ptr %v27, align 4
  %t1 = trunc i64 2 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v47, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 0, %t6
  %t8 = load ptr, ptr %v48, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t3, %t12
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  ret void
}

$"??$Visit@HM@?$Tracker@H@@QEAAXHU?$Ptr@$$CBH@@U?$Ptr@$$CBM@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

