target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i64 @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z"(i64 %a0, i64 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v65 = alloca [8 x i8], align 8
  %v66 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v65, align 8
  store i64 %a1, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  ret i64 %t0
}

define dso_local void @"?two@@YAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z"(i64 %a0, i64 %a1) {
L0:
  %v68 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v68, align 8
  store i64 %a1, ptr %v69, align 8
  ret void
}

define dso_local i32 @"?both@@YAHPEAUX@@PEAUY@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  store ptr %a1, ptr %v72, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca [8 x i8], align 8
  %v80 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v79, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v80, i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$made@UZ@@UX@@UY@@@@YAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$made@UZ@@UX@@UY@@@@YAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$made@UZ@@UX@@UY@@@@YAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$taken@UX@@UY@@@@YAHP6AXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?two@@YAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$taken@UX@@UY@@@@YAHP6AXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?two@@YAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$taken@UX@@UY@@@@YAHP6AXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr @"?statics@W@@SAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$pointers@HUX@@UY@@@@YAHP6AHPEAUX@@PEAUY@@@ZH@Z"(ptr @"?both@@YAHPEAUX@@PEAUY@@@Z", i32 1)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$pointers@HUX@@UY@@@@YAHP6AHPEAUX@@PEAUY@@@ZH@Z"(ptr @"?both@@YAHPEAUX@@PEAUY@@@Z", i32 1)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$after@HUX@@UY@@@@YAHHPEAU?$Ref@UX@@@@PEAU?$Ref@UY@@@@@Z"(i32 1, ptr %v79, ptr %v80)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$after@HUX@@UY@@@@YAHHPEAU?$Ref@UX@@@@PEAU?$Ref@UY@@@@@Z"(i32 1, ptr %v79, ptr null)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$with@UZ@@UX@@UY@@@W@@QEAAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %v78, ptr @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$with@UZ@@UX@@UY@@@W@@QEAAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %v78, ptr @"?make@@YA?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$member@UX@@UY@@@W@@QEAAHP80@EAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %v78, ptr @"?of@W@@QEAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$member@UX@@UY@@@W@@QEAAHP80@EAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %v78, ptr @"?of@W@@QEAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z")
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$made@UZ@@UX@@UY@@@@YAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$made@UZ@@UX@@UY@@@@YAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v75, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$taken@UX@@UY@@@@YAHP6AXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = sext i32 10 to i64
  %t1 = add i64 %t0, 2
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$taken@UX@@UY@@@@YAHP6AXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?statics@W@@SAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v62, align 8
  store i64 %a1, ptr %v63, align 8
  ret void
}

$"?statics@W@@SAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pointers@HUX@@UY@@@@YAHP6AHPEAUX@@PEAUY@@@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = sext i32 20 to i64
  %t1 = add i64 %t0, 2
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$pointers@HUX@@UY@@@@YAHP6AHPEAUX@@PEAUY@@@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$after@HUX@@UY@@@@YAHHPEAU?$Ref@UX@@@@PEAU?$Ref@UY@@@@@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v42 = alloca i32, align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store i32 %a0, ptr %v42, align 4
  store ptr %a1, ptr %v82, align 8
  store ptr %a2, ptr %v83, align 8
  %t0 = sext i32 30 to i64
  %t1 = add i64 %t0, 2
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$after@HUX@@UY@@@@YAHHPEAU?$Ref@UX@@@@PEAU?$Ref@UY@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$with@UZ@@UX@@UY@@@W@@QEAAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = sext i32 40 to i64
  %t1 = add i64 %t0, 2
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$with@UZ@@UX@@UY@@@W@@QEAAHP6A?AU?$Ref@UZ@@@@U?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?of@W@@QEAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z"(ptr %this, i64 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca [8 x i8], align 8
  %v60 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v59, align 8
  store i64 %a1, ptr %v60, align 8
  ret void
}

$"?of@W@@QEAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UX@@UY@@@W@@QEAAHP80@EAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = sext i32 50 to i64
  %t1 = add i64 %t0, 2
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$member@UX@@UY@@@W@@QEAAHP80@EAAXU?$Ref@UX@@@@U?$Ref@UY@@@@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

