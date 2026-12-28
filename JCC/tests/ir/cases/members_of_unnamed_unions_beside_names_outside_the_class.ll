target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Error@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v35, i64 8
  %t1 = sext i32 3 to i64
  store i64 %t1, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  call void @"?set@?$B@H@@QEAAXH@Z"(ptr %v36, i32 4)
  %t2 = call ptr @"?f@A@@QEAAPEAXXZ"(ptr %v35)
  %t3 = icmp ne ptr %t2, null
  %t4 = call i64 @"?g@A@@QEBA_KXZ"(ptr %v35)
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = zext i1 %t3 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call i64 @"?g@?$B@H@@QEBA_KXZ"(ptr %v36)
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr @"?Error@@3HA", align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v36, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local void @"?set@?$B@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = load i32, ptr %v32, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  ret void
}

$"?set@?$B@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"?f@A@@QEAAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?f@A@@QEAAPEAXXZ" = comdat any

define linkonce_odr dso_local i64 @"?g@A@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?g@A@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?g@?$B@H@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t2, %t6
  ret i64 %t7
}

$"?g@?$B@H@@QEBA_KXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

