target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v61 = alloca [8 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0?$Weak@UExt@@@@QEAA@$$T@Z"(ptr %v62, ptr null)
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 8, i1 false)
  store ptr %v62, ptr %v63, align 8
  store ptr null, ptr %m0, align 8
  %t1 = call zeroext i1 @"??$?8U?$Sp@$$CBU?$Weak@UExt@@@@@@$$T@@YA_NAEBU?$Sp@$$CBU?$Weak@UExt@@@@@@AEB$$T@Z"(ptr %v63, ptr %m0)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 7, %L1 ], [ 3, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0?$Weak@UExt@@@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Weak@UExt@@@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8U?$Sp@$$CBU?$Weak@UExt@@@@@@$$T@@YA_NAEBU?$Sp@$$CBU?$Weak@UExt@@@@@@AEB$$T@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call zeroext i1 @"?Eq@?$Sp@$$CBU?$Weak@UExt@@@@@@QEBA_N$$T@Z"(ptr %t0, ptr %t2)
  ret i1 %t3
}

$"??$?8U?$Sp@$$CBU?$Weak@UExt@@@@@@$$T@@YA_NAEBU?$Sp@$$CBU?$Weak@UExt@@@@@@AEB$$T@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@?$Sp@$$CBU?$Weak@UExt@@@@@@QEBA_N$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"?Eq@?$Sp@$$CBU?$Weak@UExt@@@@@@QEBA_N$$T@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

