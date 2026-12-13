target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?take@@YAPEAPEAUO@@$$QEAU?$Arr@PEAUO@@@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

define dso_local ptr @"?take@@YAPEAPEAUO@@AEBU?$Arr@PEAUO@@@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Arr@U?$Ptr@UO@@@@@@QEAA@XZ"(ptr %v53)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = call ptr @"??$?0U?$Arr@U?$Ptr@UO@@@@@@@?$View@PEAUO@@@@QEAA@AEAU?$Arr@U?$Ptr@UO@@@@@@@Z"(ptr %m0, ptr %v53)
  %t3 = call ptr @"??0?$Set@PEAUO@@@@QEAA@U?$View@PEAUO@@@@@Z"(ptr %v54, ptr %m0)
  %t4 = call ptr @"??B?$Arr@U?$Ptr@UO@@@@@@QEAAAEAU?$Arr@PEAUO@@@@XZ"(ptr %v53)
  store ptr %t4, ptr %v55, align 8
  %t5 = load i32, ptr %v54, align 4
  %t6 = load ptr, ptr %v55, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = call ptr @"??B?$Arr@U?$Ptr@UO@@@@@@QEAAAEAU?$Arr@PEAUO@@@@XZ"(ptr %v53)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t11, i64 16, i1 false)
  %t12 = call ptr @"?take@@YAPEAPEAUO@@AEBU?$Arr@PEAUO@@@@@Z"(ptr %m1)
  %t13 = icmp eq ptr %t12, null
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0?$Arr@U?$Ptr@UO@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Arr@U?$Ptr@UO@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Arr@U?$Ptr@UO@@@@@@@?$View@PEAUO@@@@QEAA@AEAU?$Arr@U?$Ptr@UO@@@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0U?$Arr@U?$Ptr@UO@@@@@@@?$View@PEAUO@@@@QEAA@AEAU?$Arr@U?$Ptr@UO@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Set@PEAUO@@@@QEAA@U?$View@PEAUO@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v44, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Set@PEAUO@@@@QEAA@U?$View@PEAUO@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Arr@U?$Ptr@UO@@@@@@QEAAAEAU?$Arr@PEAUO@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Arr@U?$Ptr@UO@@@@@@QEAAAEAU?$Arr@PEAUO@@@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

