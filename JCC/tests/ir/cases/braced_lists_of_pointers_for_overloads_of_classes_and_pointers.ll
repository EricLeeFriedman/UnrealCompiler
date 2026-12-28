target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 4, i1 false)
  store i32 1, ptr %v71, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 2, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 3, ptr %v73, align 4
  store ptr %v71, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v72, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0?$View@PEBUU@@@@QEAA@V?$initializer_list@PEBUU@@@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"?All@Q@@QEAAHU?$View@PEBUU@@@@@Z"(ptr %v74, ptr %m0)
  %t4 = call i32 @"?All@Q@@QEAAHPEBUU@@@Z"(ptr %v74, ptr %v73)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$pack@UU@@U1@U1@@@YAHAEAUQ@@PEAUU@@11@Z"(ptr %v74, ptr %v71, ptr %v72, ptr %v73)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$View@PEBUU@@@@QEAA@V?$initializer_list@PEBUU@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEBUU@@@std@@QEBAPEBQEBUU@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v51, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEBUU@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@PEBUU@@@@QEAA@V?$initializer_list@PEBUU@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?All@Q@@QEAAHU?$View@PEBUU@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 10, %t2
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t3, %t10
  ret i32 %t11
}

$"?All@Q@@QEAAHU?$View@PEBUU@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?All@Q@@QEAAHPEBUU@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?All@Q@@QEAAHPEBUU@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pack@UU@@U1@U1@@@YAHAEAUQ@@PEAUU@@11@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v66 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v76, align 8
  store ptr %a2, ptr %v77, align 8
  store ptr %a3, ptr %v78, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load ptr, ptr %v76, align 8
  store ptr %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = load ptr, ptr %v77, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 16
  %t5 = load ptr, ptr %v78, align 8
  store ptr %t5, ptr %t4, align 8
  store ptr %m2, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t7 = call ptr @"??0?$View@PEBUU@@@@QEAA@V?$initializer_list@PEBUU@@@std@@@Z"(ptr %m0, ptr %m3)
  %t8 = call i32 @"?All@Q@@QEAAHU?$View@PEBUU@@@@@Z"(ptr %t0, ptr %m0)
  ret i32 %t8
}

$"??$pack@UU@@U1@U1@@@YAHAEAUQ@@PEAUU@@11@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBUU@@@std@@QEBAPEBQEBUU@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBUU@@@std@@QEBAPEBQEBUU@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBUU@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@PEBUU@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

