target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?inst@S@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v148 = alloca i32, align 4
  %v149 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 5, ptr %t1, align 4
  store i32 0, ptr %v148, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??0RAII@S@@QEAA@AEAU1@@Z"(ptr %v149, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v148, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 2, ptr %t8, align 4
  call void @"??1RAII@S@@QEAA@XZ"(ptr %v149)
  %t9 = load i32, ptr %v148, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v151 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0?$SV@H$01@@QEAA@XZ"(ptr %v151)
  %t1 = call i32 @"?inst@S@@QEAAHXZ"(ptr %v151)
  call void @"??1?$SV@H$01@@QEAA@XZ"(ptr %v151)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0RAII@S@@QEAA@AEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v141, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v141, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0?$SV@H$01@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?sw@RAII@S@@AEAAXXZ"(ptr %t5)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0RAII@S@@QEAA@AEAU1@@Z" = comdat any

define linkonce_odr dso_local void @"??1RAII@S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?sw@RAII@S@@AEAAXXZ"(ptr %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @"??1?$SV@H$01@@QEAA@XZ"(ptr %t2)
  ret void
}

$"??1RAII@S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$SV@H$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$SV@H$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$SV@H$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$SV@H$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?sw@RAII@S@@AEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  call void @"?swap@?$SV@H$01@@QEAAXAEAU1@@Z"(ptr %t1, ptr %t3)
  ret void
}

$"?sw@RAII@S@@AEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?swap@?$SV@H$01@@QEAAXAEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v134 = alloca [12 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v125, align 8
  %t0 = load ptr, ptr %v125, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v134, ptr align 4 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v134, i64 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %v125, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t4, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %v134, i64 8, i1 false)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = getelementptr inbounds i8, ptr %v134, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  call void @"??1?$SV@H$01@@QEAA@XZ"(ptr %v134)
  ret void
}

$"?swap@?$SV@H$01@@QEAAXAEAU1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

