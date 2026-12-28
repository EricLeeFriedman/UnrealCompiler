target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0?$Seq@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v34, ptr %m2)
  store i32 0, ptr %m4, align 4
  %t3 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 1, ptr %t3, align 4
  store ptr %m4, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  %t5 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr %t5, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t6 = call ptr @"??0?$Seq@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v35, ptr %m5)
  %t7 = load i32, ptr %v34, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i32, ptr %v35, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Seq@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Seq@H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

