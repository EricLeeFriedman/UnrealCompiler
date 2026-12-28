target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Paint@@YA?AU?$UPtr@UScope@@@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  call void @"??$MakeU@UDerived@@H@@YA?AU?$UPtr@UDerived@@@@H@Z"(ptr sret([8 x i8]) align 8 %v52, i32 %t0)
  %t1 = call ptr @"??C?$UPtr@UDerived@@@@QEBAPEAUDerived@@XZ"(ptr %v52)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = call ptr @"??$?0UDerived@@@?$UPtr@UScope@@@@QEAA@$$QEAU?$UPtr@UDerived@@@@@Z"(ptr %ret, ptr %v52)
  call void @"??1?$UPtr@UDerived@@@@QEAA@XZ"(ptr %v52)
  ret void
}

define dso_local void @"?PaintAuto@@YA?AU?$UPtr@UScope@@@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v53 = alloca i32, align 4
  %v55 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  call void @"??$MakeU@UDerived@@H@@YA?AU?$UPtr@UDerived@@@@H@Z"(ptr sret([8 x i8]) align 8 %v55, i32 %t0)
  %t1 = call ptr @"??$?0UDerived@@@?$UPtr@UScope@@@@QEAA@$$QEAU?$UPtr@UDerived@@@@@Z"(ptr %ret, ptr %v55)
  call void @"??1?$UPtr@UDerived@@@@QEAA@XZ"(ptr %v55)
  ret void
}

define dso_local void @"?id@@YA?AUC@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  store ptr %t0, ptr %v66, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v68 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca [4 x i8], align 4
  call void @"?Paint@@YA?AU?$UPtr@UScope@@@@H@Z"(ptr sret([8 x i8]) align 8 %v68, i32 4)
  call void @"?PaintAuto@@YA?AU?$UPtr@UScope@@@@H@Z"(ptr sret([8 x i8]) align 8 %v69, i32 7)
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %v70)
  %t1 = call ptr @"??C?$UPtr@UScope@@@@QEBAPEAUScope@@XZ"(ptr %v68)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??C?$UPtr@UScope@@@@QEBAPEAUScope@@XZ"(ptr %v69)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  call void @"?id@@YA?AUC@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v70)
  %t9 = load i32, ptr %m0, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  call void @"??1?$UPtr@UScope@@@@QEAA@XZ"(ptr %v69)
  call void @"??1?$UPtr@UScope@@@@QEAA@XZ"(ptr %v68)
  ret i32 %t11
}

define linkonce_odr dso_local void @"??$MakeU@UDerived@@H@@YA?AU?$UPtr@UDerived@@@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t1 = load i32, ptr %v72, align 4
  %t2 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = call ptr @"??0?$UPtr@UDerived@@@@QEAA@PEAUDerived@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$MakeU@UDerived@@H@@YA?AU?$UPtr@UDerived@@@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??C?$UPtr@UDerived@@@@QEBAPEAUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$UPtr@UDerived@@@@QEBAPEAUDerived@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDerived@@@?$UPtr@UScope@@@@QEAA@$$QEAU?$UPtr@UDerived@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v30, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UDerived@@@?$UPtr@UScope@@@@QEAA@$$QEAU?$UPtr@UDerived@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$UPtr@UDerived@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$UPtr@UDerived@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$UPtr@UScope@@@@QEBAPEAUScope@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$UPtr@UScope@@@@QEBAPEAUScope@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$UPtr@UScope@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$UPtr@UScope@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Scope@@6B@", ptr %t0, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$UPtr@UDerived@@@@QEAA@PEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$UPtr@UDerived@@@@QEAA@PEAUDerived@@@Z" = comdat any

@"??_7Scope@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GScope@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Scope@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GScope@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Scope@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GScope@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Scope@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1Scope@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Scope@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Scope@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

