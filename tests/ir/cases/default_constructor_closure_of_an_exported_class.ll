target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define weak_odr dso_local dllexport ptr @"??0AThing@@QEAA@AEBUFInit@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0AThing@@QEAA@AEBUFInit@@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0BPlain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0BPlain@@QEAA@XZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %t0 = call ptr @"?Get@FInit@@SAAEAU1@XZ"()
  %t1 = call ptr @"??0AThing@@QEAA@AEBUFInit@@@Z"(ptr %v26, ptr %t0)
  %t2 = call ptr @"??0BPlain@@QEAA@XZ"(ptr %v27)
  %t3 = load i32, ptr %v26, align 4
  %t4 = load i32, ptr %v27, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??_FAThing@@QEAAXXZ" = comdat any

define weak_odr dso_local dllexport void @"??_FAThing@@QEAAXXZ"(ptr %this) comdat {
L0:
  %t0 = call ptr @"?Get@FInit@@SAAEAU1@XZ"()
  %t1 = call ptr @"??0AThing@@QEAA@AEBUFInit@@@Z"(ptr %this, ptr %t0)
  ret void
}

define weak_odr dso_local dllexport ptr @"??4AThing@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4AThing@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4AThing@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4AThing@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4BPlain@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4BPlain@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4BPlain@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4BPlain@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@FInit@@SAAEAU1@XZ"() comdat {
L0:
  ret ptr @"?one@?1??Get@FInit@@SAAEAU2@XZ@4U2@A"
}

$"?Get@FInit@@SAAEAU1@XZ" = comdat any

$"?one@?1??Get@FInit@@SAAEAU2@XZ@4U2@A" = comdat any

@"?one@?1??Get@FInit@@SAAEAU2@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

