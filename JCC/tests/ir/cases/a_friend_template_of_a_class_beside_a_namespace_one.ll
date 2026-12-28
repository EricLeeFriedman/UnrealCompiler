target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [2 x i8], align 2
  %v33 = alloca [2 x i8], align 2
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 2 %v33, i8 0, i64 2, i1 false)
  %t0 = trunc i32 40 to i16
  store i16 %t0, ptr %v33, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m0, ptr align 2 %v33, i64 2, i1 false)
  %t1 = load i16, ptr %m0, align 2
  %t2 = call i32 @"?value@?$Traits@U?$Wrapped@F@@H@@QEBAHU?$Wrapped@F@@@Z"(ptr %v34, i16 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?value@?$Traits@U?$Wrapped@F@@H@@QEBAHU?$Wrapped@F@@@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [2 x i8], align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v30, align 2
  %t0 = call i32 @"??$convert@H@@YAHAEBU?$Wrapped@F@@@Z"(ptr %v30)
  ret i32 %t0
}

$"?value@?$Traits@U?$Wrapped@F@@H@@QEBAHU?$Wrapped@F@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$convert@H@@YAHAEBU?$Wrapped@F@@@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$convert@H@@YAHAEBU?$Wrapped@F@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

