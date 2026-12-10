target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v124, i8 0, i64 4, i1 false)
  store i32 3, ptr %v124, align 4
  %t0 = call ptr @"??0Two@@QEAA@HH@Z"(ptr %m0, i32 4, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v125, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"??$pick@UEntry@@@@YAHAEBUEntry@@I@Z"(ptr %v124, i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v125, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Two@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v115 = alloca i32, align 4
  %v116 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v115, align 4
  store i32 %a1, ptr %v116, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v115, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v116, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Two@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UEntry@@@@YAHAEBUEntry@@I@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v107 = alloca ptr, align 8
  %v108 = alloca i32, align 4
  %v111 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v107, align 8
  store i32 %a1, ptr %v108, align 4
  %t0 = call ptr @"??0?$Base@UEntry@@I@@QEAA@XZ"(ptr %v111)
  %t1 = load ptr, ptr %v107, align 8
  %t2 = call ptr @"??$?0AEBUEntry@@AEAI@?$TTuple@UEntry@@I@@QEAA@AEBUEntry@@AEAI@Z"(ptr %m0, ptr %t1, ptr %v108)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v111, ptr align 4 %m0, i64 8, i1 false)
  %t3 = load i32, ptr %v111, align 4
  %t4 = getelementptr inbounds i8, ptr %v111, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$pick@UEntry@@@@YAHAEBUEntry@@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@UEntry@@I@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@UEntry@@I@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBUEntry@@AEAI@?$TTuple@UEntry@@I@@QEAA@AEBUEntry@@AEAI@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  %v128 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v127, align 8
  store ptr %a1, ptr %v128, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v127, align 8
  %t2 = load ptr, ptr %v128, align 8
  %t3 = call ptr @"??$?0AEBUEntry@@AEAI@?$Base@UEntry@@I@@QEAA@HAEBUEntry@@AEAI@Z"(ptr %t0, i32 0, ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEBUEntry@@AEAI@?$TTuple@UEntry@@I@@QEAA@AEBUEntry@@AEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBUEntry@@AEAI@?$Base@UEntry@@I@@QEAA@HAEBUEntry@@AEAI@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  store ptr %a1, ptr %v74, align 8
  store ptr %a2, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v75, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0AEBUEntry@@AEAI@?$Base@UEntry@@I@@QEAA@HAEBUEntry@@AEAI@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

