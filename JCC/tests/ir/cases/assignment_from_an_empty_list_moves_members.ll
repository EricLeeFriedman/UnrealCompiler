target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0U@@QEAA@XZ"(ptr %v34)
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v34, i64 16
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  call void @"?push@<unnamed-type-prof>@Q@@QEAAXXZ"(ptr %v34)
  call void @"?reset@Q@@QEAAXXZ"(ptr %v34)
  %t4 = getelementptr inbounds i8, ptr %v34, i64 16
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = xor i1 %t6, true
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %v34, align 8
  %t9 = sext i32 8 to i64
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = icmp eq ptr %t8, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t13 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  call void @"??1U@@QEAA@XZ"(ptr %v34)
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@<unnamed-type-prof>@Q@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"?push@<unnamed-type-prof>@Q@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?reset@Q@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0U@@QEAA@XZ"(ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"??4U@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t4, ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %t7, align 8
  store ptr %t8, ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t4, i64 16
  %t10 = getelementptr inbounds i8, ptr %m0, i64 16
  %t11 = load i8, ptr %t10, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i8
  store i8 %t13, ptr %t9, align 1
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret void
}

$"?reset@Q@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4U@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sext i32 8 to i64
  %t4 = inttoptr i64 %t3 to ptr
  br label %L3
L2:
  %t5 = load ptr, ptr %v17, align 8
  %t6 = load ptr, ptr %t5, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t4, %L1 ], [ %t6, %L2 ]
  %t8 = load ptr, ptr %this.addr, align 8
  store ptr %t7, ptr %t8, align 8
  %t9 = load ptr, ptr %v17, align 8
  store ptr null, ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??4U@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

