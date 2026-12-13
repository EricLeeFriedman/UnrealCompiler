target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHU?$View@PEBUS@@@@AEBUName@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?g@@YAH_KAEBUName@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v44 = alloca i64, align 8
  %v45 = alloca ptr, align 8
  store i64 %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 30, ptr %v48, align 4
  store ptr %v48, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0?$View@PEBUS@@@@QEAA@V?$initializer_list@PEBUS@@@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m4, i32 1)
  %t4 = call i32 @"?g@@YAHU?$View@PEBUS@@@@AEBUName@@@Z"(ptr %m0, ptr %m4)
  %t5 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m5, i32 2)
  %t6 = call i32 @"?g@@YAH_KAEBUName@@@Z"(i64 9, ptr %m5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$View@PEBUS@@@@QEAA@V?$initializer_list@PEBUS@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"?begin@?$initializer_list@PEBUS@@@std@@QEBAPEBQEBUS@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v34, align 8
  %t6 = call i64 @"?size@?$initializer_list@PEBUS@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@PEBUS@@@@QEAA@V?$initializer_list@PEBUS@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v39, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBUS@@@std@@QEBAPEBQEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBUS@@@std@@QEBAPEBQEBUS@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBUS@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@PEBUS@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

