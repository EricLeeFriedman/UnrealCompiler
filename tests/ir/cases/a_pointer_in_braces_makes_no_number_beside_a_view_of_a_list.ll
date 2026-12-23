target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  %v66 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 4, ptr %v64, align 4
  store ptr %v64, ptr %v65, align 8
  %t0 = call ptr @"??0Name@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load ptr, ptr %v65, align 8
  store ptr %t1, ptr %m3, align 8
  store ptr %m3, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0?$View@QEBUS@@@@QEAA@V?$initializer_list@QEBUS@@@std@@@Z"(ptr %m1, ptr %m4)
  %t4 = call i32 @"?reg@P@@QEAAHU?$View@QEBUS@@@@AEBUName@@@Z"(ptr %v66, ptr %m1, ptr %m0)
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v46, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@QEBUS@@@@QEAA@V?$initializer_list@QEBUS@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call ptr @"?begin@?$initializer_list@QEBUS@@@std@@QEBAPEBQEBUS@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v36, align 8
  %t6 = call i64 @"?size@?$initializer_list@QEBUS@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@QEBUS@@@@QEAA@V?$initializer_list@QEBUS@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?reg@P@@QEAAHU?$View@QEBUS@@@@AEBUName@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v51, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v50, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t5, %t12
  ret i32 %t13
}

$"?reg@P@@QEAAHU?$View@QEBUS@@@@AEBUName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@QEBUS@@@std@@QEBAPEBQEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@QEBUS@@@std@@QEBAPEBQEBUS@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@QEBUS@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@QEBUS@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

