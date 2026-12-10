target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [8 x i8], align 8
  %v79 = alloca [8 x i8], align 8
  call void @"??$mk@US@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %v78)
  call void @"??$mk@US@@UCr@@UDe@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %v79)
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v79, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"??$arity@UCr@@@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$arity@US@@@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  call void @"??1?$SP@US@@U?$De@US@@@@@@QEAA@XZ"(ptr %v79)
  call void @"??1?$SP@US@@U?$De@US@@@@@@QEAA@XZ"(ptr %v78)
  ret i32 %t11
}

define linkonce_odr dso_local void @"??$mk@US@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  call void @"??$mk@US@@U?$Cr@US@@@@U?$De@US@@@@$$VU1@@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"??$mk@US@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ" = comdat any

define linkonce_odr dso_local void @"??$mk@US@@UCr@@UDe@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  call void @"??$mk@US@@U?$Cr@US@@@@U?$De@US@@@@$$VU1@@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"??$mk@US@@UCr@@UDe@@$$V@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$arity@UCr@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$arity@UCr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$arity@US@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$arity@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$SP@US@@U?$De@US@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??R?$De@US@@@@QEBAXPEAUS@@@Z"(ptr %m0, ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$SP@US@@U?$De@US@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$mk@US@@U?$Cr@US@@@@U?$De@US@@@@$$VU1@@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ"(ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call ptr @"??R?$Cr@US@@@@QEBAPEAUS@@XZ"(ptr %m0)
  %t1 = call ptr @"??0?$SP@US@@U?$De@US@@@@@@QEAA@PEAUS@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$mk@US@@U?$Cr@US@@@@U?$De@US@@@@$$VU1@@@YA?AU?$SP@US@@U?$De@US@@@@@@XZ" = comdat any

define linkonce_odr dso_local void @"??R?$De@US@@@@QEBAXPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t0, i64 4)
  br label %L2
L2:
  ret void
}

$"??R?$De@US@@@@QEBAXPEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??R?$Cr@US@@@@QEBAPEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 5, ptr %t0, align 4
  ret ptr %t0
}

$"??R?$Cr@US@@@@QEBAPEAUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$SP@US@@U?$De@US@@@@@@QEAA@PEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$SP@US@@U?$De@US@@@@@@QEAA@PEAUS@@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

