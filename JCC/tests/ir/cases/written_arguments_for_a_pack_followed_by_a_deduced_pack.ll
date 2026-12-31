target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  store i32 1, ptr %v35, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m0, align 1
  call void @"??$make@AEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v35, ptr %m0)
  %t1 = load i32, ptr %m1, align 4
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %m2, align 1
  %t3 = call i32 @"??$counts@H_ND$$ZAEAH_N@@YAHAEAH$$QEA_N@Z"(ptr %v35, ptr %m2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$make@AEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v37, align 8
  call void @"??$impl@AEAH_N$$ZAEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t1, ptr %t0)
  ret void
}

$"??$make@AEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$counts@H_ND$$ZAEAH_N@@YAHAEAH$$QEA_N@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$counts@H_ND$$ZAEAH_N@@YAHAEAH$$QEA_N@Z" = comdat any

define linkonce_odr dso_local void @"??$impl@AEAH_N$$ZAEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call ptr @"??$?0AEAH_N@?$Tup@AEAH_N@@QEAA@AEAH$$QEA_N@Z"(ptr %ret, ptr %t1, ptr %t0)
  ret void
}

$"??$impl@AEAH_N$$ZAEAH_N@@YA?AU?$Tup@AEAH_N@@AEAH$$QEA_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAH_N@?$Tup@AEAH_N@@QEAA@AEAH$$QEA_N@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAH_N@?$Tup@AEAH_N@@QEAA@AEAH$$QEA_N@Z" = comdat any

