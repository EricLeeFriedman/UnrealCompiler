target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v137 = alloca [4 x i8], align 4
  %v138 = alloca [1 x ptr], align 8
  %v139 = alloca [24 x i8], align 8
  %v140 = alloca ptr, align 8
  %v141 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v137, i8 0, i64 4, i1 false)
  store i32 3, ptr %v137, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v138, i8 0, i64 8, i1 false)
  store ptr %v137, ptr %v138, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v139, i8 0, i64 24, i1 false)
  store i32 1, ptr %v139, align 4
  %t0 = getelementptr inbounds i8, ptr %v139, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  store ptr %v138, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  store ptr %v139, ptr %v140, align 8
  %t2 = call ptr @"??0?$AR@PEAUMM@@@@QEAA@XZ"(ptr %v141)
  %t3 = load ptr, ptr %v140, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v140, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @"??$?BPEAUMM@@$0A@@?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ"(ptr %t7, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v141, ptr align 8 %m0, i64 16, i1 false)
  br label %L2
L2:
  %t8 = load ptr, ptr %v141, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v141, i64 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = sext i32 10 to i64
  %t17 = mul i64 %t15, %t16
  %t18 = sext i32 %t13 to i64
  %t19 = add i64 %t18, %t17
  %t20 = trunc i64 %t19 to i32
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$AR@PEAUMM@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$AR@PEAUMM@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BPEAUMM@@$0A@@?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??B?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$?BPEAUMM@@$0A@@?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr @"??0?$AR@PEAUMM@@@@QEAA@PEBQEAUMM@@_K@Z"(ptr %ret, ptr %t5, i64 %t3)
  ret void
}

$"??B?$Tiny@PEAUMM@@@@QEBA?AU?$AR@PEAUMM@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@PEAUMM@@@@QEAA@PEBQEAUMM@@_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v82, align 8
  store i64 %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v82, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v83, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$AR@PEAUMM@@@@QEAA@PEBQEAUMM@@_K@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

