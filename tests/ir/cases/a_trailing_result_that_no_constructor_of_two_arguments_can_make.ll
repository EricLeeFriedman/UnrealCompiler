target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 5, ptr %v45, align 4
  call void @"??$make@UPlain@@@@YA?AUPlain@@AEAUContext@@AEAUEnv@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v44, ptr %v45)
  %t0 = load i32, ptr %m0, align 4
  %t1 = mul nsw i32 %t0, 10
  call void @"??$make@UWhole@@@@YA?AUWhole@@AEAUContext@@AEAUEnv@@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v44, ptr %v45)
  %t2 = load i32, ptr %m1, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$make@UPlain@@@@YA?AUPlain@@AEAUContext@@AEAUEnv@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??0Plain@@QEAA@AEAUContext@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$make@UPlain@@@@YA?AUPlain@@AEAUContext@@AEAUEnv@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@UWhole@@@@YA?AUWhole@@AEAUContext@@AEAUEnv@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = call ptr @"??0Whole@@QEAA@AEAUContext@@AEAUEnv@@@Z"(ptr %ret, ptr %t1, ptr %t0)
  ret void
}

$"??$make@UWhole@@@@YA?AUWhole@@AEAUContext@@AEAUEnv@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEAUContext@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@AEAUContext@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Whole@@QEAA@AEAUContext@@AEAUEnv@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Whole@@QEAA@AEAUContext@@AEAUEnv@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

