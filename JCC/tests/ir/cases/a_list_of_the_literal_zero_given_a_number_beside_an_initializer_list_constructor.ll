target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  store i32 0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Al@@QEAA@XZ"(ptr %m3)
  %t3 = call ptr @"??0Bag@@QEAA@V?$initializer_list@H@std@@AEBUAl@@@Z"(ptr %v43, ptr %m2, ptr %m3)
  %t4 = call ptr @"??0Al@@QEAA@XZ"(ptr %m4)
  store i32 0, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t5 = getelementptr inbounds i8, ptr %m5, i64 8
  %t6 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t6, ptr %t5, align 8
  %t7 = call ptr @"??0Bag@@QEAA@V?$initializer_list@H@std@@AEBUAl@@@Z"(ptr %v44, ptr %m5, ptr %m4)
  %t8 = load i32, ptr %v43, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v44, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0Al@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Al@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Bag@@QEAA@V?$initializer_list@H@std@@AEBUAl@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Bag@@QEAA@V?$initializer_list@H@std@@AEBUAl@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

