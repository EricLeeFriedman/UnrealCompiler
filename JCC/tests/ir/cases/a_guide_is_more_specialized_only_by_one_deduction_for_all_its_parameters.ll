target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v51 = alloca [6 x i16], align 2
  %v52 = alloca ptr, align 8
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v51, ptr align 2 @.str.0, i64 12, i1 false)
  %t0 = sext i32 5 to i64
  %t1 = mul i64 %t0, 2
  %t2 = getelementptr inbounds i8, ptr %v51, i64 %t1
  store ptr %t2, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t3 = load ptr, ptr %v52, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %v51, i64 %t5
  %t7 = call ptr @"??$?0PEB_W@?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_W0AEBU?$Alloc@_W@@@Z"(ptr %v53, ptr %t6, ptr %t3, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 2
  %t10 = getelementptr inbounds i8, ptr %v51, i64 %t9
  %t11 = call ptr @"??0?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_WAEBU?$Alloc@_W@@@Z"(ptr %v54, ptr %t10, ptr %m1)
  %t12 = load i32, ptr %v53, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v54, align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0PEB_W@?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_W0AEBU?$Alloc@_W@@@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  store ptr %a2, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load ptr, ptr %v38, align 8
  %t4 = ptrtoint ptr %t2 to i64
  %t5 = ptrtoint ptr %t3 to i64
  %t6 = sub i64 %t4, %t5
  %t7 = sdiv exact i64 %t6, 2
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0PEB_W@?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_W0AEBU?$Alloc@_W@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_WAEBU?$Alloc@_W@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Text@_WU?$Alloc@_W@@@@QEAA@PEB_WAEBU?$Alloc@_W@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i16] [i16 104, i16 101, i16 108, i16 108, i16 111, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

