target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 8, i1 false)
  store double 0x4004000000000000, ptr %v55, align 8
  call void @"?make@?$Rot@H@@SA?AU1@H@Z"(ptr sret([16 x i8]) align 8 %v56, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 6, ptr %v57, align 4
  %t0 = call double @"?twice@?$Vec@N@@QEBANXZ"(ptr %v55)
  %t1 = fptosi double %t0 to i32
  %t2 = load double, ptr @"?zero@?$Vec@N@@2NA", align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 3
  %t6 = call i32 @"?inverse@?$Rot@H@@QEBAHXZ"(ptr %v56)
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v56, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 0
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(ptr %v56)
  %t12 = add nsw i32 %t7, %t11
  %t13 = call i32 @"?get@Part@?$Rot@H@@QEBAHXZ"(ptr %v57)
  %t14 = add nsw i32 %t12, %t13
  %t15 = load i32, ptr @"?count@?$Rot@H@@2HA", align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$as@H@?$Vec@N@@QEBAHXZ"(ptr %v55)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define weak_odr dso_local dllexport ptr @"??4?$Vec@N@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4?$Vec@N@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Vec@N@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4?$Vec@N@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local void @"?make@?$Rot@H@@SA?AU1@H@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0?$Rot@H@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

$"?make@?$Rot@H@@SA?AU1@H@Z" = comdat any

define weak_odr dso_local dllexport double @"?twice@?$Vec@N@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 2 to double
  %t3 = fmul double %t1, %t2
  ret double %t3
}

$"?twice@?$Vec@N@@QEBANXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?inverse@?$Rot@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 0, %t2
  ret i32 %t3
}

$"?inverse@?$Rot@H@@QEBAHXZ" = comdat any

define weak_odr dso_local i32 @"?get@Part@?$Rot@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?get@Part@?$Rot@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$as@H@?$Vec@N@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

$"??$as@H@?$Vec@N@@QEBAHXZ" = comdat any

define weak_odr dso_local dllexport double @"?get@?$Vec@N@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

$"?get@?$Vec@N@@QEBANXZ" = comdat any

define weak_odr dso_local dllexport void @"??H?$Vec@N@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fadd double %t1, %t3
  store double %t4, ptr %ret, align 8
  ret void
}

$"??H?$Vec@N@@QEBA?AU0@AEBU0@@Z" = comdat any

define weak_odr dso_local i32 @"?plain@?$Rot@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?plain@?$Rot@H@@QEBAHXZ" = comdat any

define weak_odr dso_local ptr @"??0?$Rot@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Rot@H@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v37, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Rot@H@@QEAA@H@Z" = comdat any

define weak_odr dso_local i32 @"?spin@?$Rot@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"?spin@?$Rot@H@@UEAAHXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?inverse@?$Rot@J@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 0, %t2
  ret i32 %t3
}

$"?inverse@?$Rot@J@@QEBAJXZ" = comdat any

define weak_odr dso_local i32 @"?plain@?$Rot@J@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?plain@?$Rot@J@@QEBAJXZ" = comdat any

define weak_odr dso_local ptr @"??0?$Rot@J@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Rot@J@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v37, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Rot@J@@QEAA@J@Z" = comdat any

define weak_odr dso_local void @"?make@?$Rot@J@@SA?AU1@J@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0?$Rot@J@@QEAA@J@Z"(ptr %ret, i32 %t0)
  ret void
}

$"?make@?$Rot@J@@SA?AU1@J@Z" = comdat any

define weak_odr dso_local i32 @"?get@Part@?$Rot@J@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?get@Part@?$Rot@J@@QEBAJXZ" = comdat any

define weak_odr dso_local i32 @"?spin@?$Rot@J@@UEAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"?spin@?$Rot@J@@UEAAJXZ" = comdat any

@"??_7?$Rot@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?spin@?$Rot@H@@UEAAHXZ"], comdat, align 8

$"??_7?$Rot@H@@6B@" = comdat any

@"??_7?$Rot@J@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?spin@?$Rot@J@@UEAAJXZ"], comdat, align 8

$"??_7?$Rot@J@@6B@" = comdat any

$"?zero@?$Vec@N@@2NA" = comdat any

@"?zero@?$Vec@N@@2NA" = weak_odr dso_local dllexport global [8 x i8] c"\00\00\00\00\00\00\1C@", comdat, align 8

$"?count@?$Rot@H@@2HA" = comdat any

@"?count@?$Rot@H@@2HA" = weak_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

$"?k@?$Vec@N@@2HB" = comdat any

@"?k@?$Vec@N@@2HB" = weak_odr dso_local dllexport constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?count@?$Rot@J@@2HA" = comdat any

@"?count@?$Rot@J@@2HA" = weak_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

