target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AVFFieldVariant@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0FFieldVariant@@QEAA@PEBVFField@@@Z"(ptr %ret, ptr @"static.61.0")
  br label %L3
L2:
  %t3 = call ptr @"??0FFieldVariant@@QEAA@XZ"(ptr %ret)
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  call void @"?get@@YA?AVFFieldVariant@@H@Z"(ptr sret([8 x i8]) align 8 %m0, i32 0)
  %t0 = call ptr @"??0FFieldVariant@@QEAA@$$T@Z"(ptr %m1, ptr null)
  %t1 = call zeroext i1 @"??8FFieldVariant@@QEBA_NAEBV0@@Z"(ptr %m0, ptr %m1)
  call void @"?get@@YA?AVFFieldVariant@@H@Z"(ptr sret([8 x i8]) align 8 %m2, i32 1)
  %t2 = call ptr @"??0FFieldVariant@@QEAA@$$T@Z"(ptr %m3, ptr null)
  %t3 = call zeroext i1 @"??8FFieldVariant@@QEBA_NAEBV0@@Z"(ptr %m2, ptr %m3)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  call void @"?get@@YA?AVFFieldVariant@@H@Z"(ptr sret([8 x i8]) align 8 %m4, i32 1)
  %t8 = call ptr @"??0FFieldVariant@@QEAA@$$T@Z"(ptr %m5, ptr null)
  %t9 = call zeroext i1 @"??9FFieldVariant@@QEBA_NAEBV0@@Z"(ptr %m4, ptr %m5)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 4
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0FFieldVariant@@QEAA@PEBVFField@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FFieldVariant@@QEAA@PEBVFField@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FFieldVariant@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FFieldVariant@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FFieldVariant@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0FFieldVariant@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FFieldVariant@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8FFieldVariant@@QEBA_NAEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v55, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??8FFieldVariant@@QEBA_NAEBV0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9FFieldVariant@@QEBA_NAEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9FFieldVariant@@QEBA_NAEBV0@@Z" = comdat any

@"static.61.0" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

