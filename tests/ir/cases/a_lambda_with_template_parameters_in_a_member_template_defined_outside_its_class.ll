target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Flush@State@@QEAAXXZ"(ptr %this) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 7, ptr %t2, align 4
  call void @"??$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@0@QEAAXXZ@@Z"(ptr %t0, ptr %m0)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i16 %a0) {
L0:
  %v68 = alloca i16, align 2
  store i16 %a0, ptr %v68, align 2
  %t0 = load i16, ptr %v68, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [2 x i8], align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 4, i1 false)
  store i32 0, ptr %v66, align 4
  call void @"?Flush@State@@QEAAXXZ"(ptr %v66)
  call void @llvm.memset.p0.i64(ptr align 2 %v67, i8 0, i64 2, i1 false)
  %t0 = trunc i32 5 to i16
  store i16 %t0, ptr %v67, align 2
  %t1 = load i32, ptr %v66, align 4
  %t2 = call i32 @"??$Each@V<lambda_1>@?1??run@@YAHXZ@@?$Box@F@@QEAAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v67, ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@0@QEAAXXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 3, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  %t0 = sext i32 40 to i64
  store i64 %t0, ptr %v36, align 8
  %t1 = load ptr, ptr %v32, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 %m0, i64 16, i1 false)
  call void @"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAULine@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAULine@@@Z"(ptr %v37, ptr %v35)
  call void @"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAURec@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAURec@@@Z"(ptr %v37, ptr %v36)
  ret void
}

$"??$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@0@QEAAXXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v60, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = call i32 @"lambda.0"(ptr %t2, i16 %t4)
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Each@V<lambda_1>@?1??run@@YAHXZ@@?$Box@F@@QEAAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.3"(ptr %m0, ptr %t1)
  ret i32 %t2
}

$"??$Each@V<lambda_1>@?1??run@@YAHXZ@@?$Box@F@@QEAAH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void @"??RFVisitor@?1??Flush@State@@QEAAXXZ@QEAAXAEBULine@@@Z"(ptr %t0, ptr %t1)
  ret void
}

define linkonce_odr dso_local void @"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAULine@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAULine@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %v20, align 8
  call void @"lambda.4"(ptr %t0, ptr %t1)
  ret void
}

$"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAULine@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAULine@@@Z" = comdat any

define internal void @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local void @"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAURec@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAURec@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %v20, align 8
  call void @"lambda.5"(ptr %t0, ptr %t1)
  ret void
}

$"??$Apply@AEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@2@QEAAXXZ@@Z@AEAURec@@@@YA?A_TAEAV<lambda_1>@?1???$FlushTo@UFVisitor@?1??Flush@State@@QEAAXXZ@@State@@QEAAX$$QEAUFVisitor@?1??Flush@1@QEAAXXZ@@Z@AEAURec@@@Z" = comdat any

define linkonce_odr dso_local void @"??RFVisitor@?1??Flush@State@@QEAAXXZ@QEAAXAEBULine@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t5
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"??RFVisitor@?1??Flush@State@@QEAAXXZ@QEAAXAEBULine@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

