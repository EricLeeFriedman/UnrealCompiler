target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = call ptr @"??0Path@@QEAA@AEBUText@@@Z"(ptr @"?Basic@Path@@2U1@A", ptr %m0)
  ret void
}

@"?Basic@Path@@2U1@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = call ptr @"??0Plain@@QEAA@AEBUText@@@Z"(ptr @"?Basic@Plain@@2U1@A", ptr %m0)
  ret void
}

@"?Basic@Plain@@2U1@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0Path@@QEAA@AEBU0@@Z"(ptr %v65, ptr @"?Basic@Path@@2U1@A")
  %t1 = call ptr @"??0Path@@QEAA@AEBU0@@Z"(ptr %v66, ptr @"?Basic@Path@@2U1@A")
  %t2 = call ptr @"??0Kid@@QEAA@XZ"(ptr %v67)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?Basic@Plain@@2U1@A", i64 12, i1 false)
  call void @"?add@List@@QEAAX$$QEAUPlain@@@Z"(ptr %v68, ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v69, ptr align 4 @"?Basic@Plain@@2U1@A", i64 12, i1 false)
  %t3 = load i32, ptr %v65, align 4
  %t4 = mul nsw i32 %t3, 1000000
  %t5 = load i32, ptr %v66, align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v68, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v69, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr %v68, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0Path@@QEAA@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Path@@QEAA@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Plain@@QEAA@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Path@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Path@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Kid@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = call ptr @"??0Path@@QEAA@AEBUText@@@Z"(ptr %t0, ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Kid@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?add@List@@QEAAX$$QEAUPlain@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  ret void
}

$"?add@List@@QEAAX$$QEAUPlain@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

