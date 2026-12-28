target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca [12 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z"(ptr %v70)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??$get@$0A@HJD@@YAAEAHAEAU?$tuple@HJD@@@Z" = comdat any

