target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca [12 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v64, i64 4
  %t1 = getelementptr inbounds i8, ptr %v64, i64 8
  %t2 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call ptr @"??$move@V?$tuple@HJD@std@@@std@@YA$$QEAV?$tuple@HJD@0@AEAV10@@Z"(ptr %v64)
  %t4 = call ptr @"??$_Tuple_get@$0A@HJD@std@@YA$$QEA_P$$QEAV?$tuple@HJD@0@@Z"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$move@V?$tuple@HJD@std@@@std@@YA$$QEAV?$tuple@HJD@0@AEAV10@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$move@V?$tuple@HJD@std@@@std@@YA$$QEAV?$tuple@HJD@0@AEAV10@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$_Tuple_get@$0A@HJD@std@@YA$$QEA_P$$QEAV?$tuple@HJD@0@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??$_Tuple_get@$0A@HJD@std@@YA$$QEA_P$$QEAV?$tuple@HJD@0@@Z" = comdat any

