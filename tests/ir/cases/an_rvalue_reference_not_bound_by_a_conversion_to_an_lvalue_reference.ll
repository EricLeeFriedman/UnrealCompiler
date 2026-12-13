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
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Arr@U?$Ptr@UO@@@@@@QEAA@XZ"(ptr %v53)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = call ptr @"??$?0U?$Arr@U?$Ptr@UO@@@@@@@?$View@PEAUO@@@@QEAA@AEAU?$Arr@U?$Ptr@UO@@@@@@@Z"(ptr %m0, ptr %v53)
  %t3 = call ptr @"??0?$Set@PEAUO@@@@QEAA@U?$View@PEAUO@@@@@Z"(ptr %v54, ptr %m0)
  store ptr %v53, ptr %v55, align 8
  %t4 = load i32, ptr %v54, align 4
  %t5 = load ptr, ptr %v55, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t4, %t8
  %t10 = call ptr @"?take@@YAPEAPEAUO@@AEBU?$Arr@PEAUO@@@@@Z"(ptr %v53)
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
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

