target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v64 = alloca i32, align 4
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [16 x i8], align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca i32, align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca i32, align 4
  store i32 5, ptr %v64, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v65, align 8
  %t0 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v65, i64 16
  store ptr %v64, ptr %t1, align 8
  call void @"??CIt@@QEBA?AU?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@XZ"(ptr %v65, ptr sret([24 x i8]) align 8 %m0)
  %t2 = call ptr @"??C?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAAPEAU?$Pair@UView@@AEAH@@XZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v66, ptr align 8 %t2, i64 16, i1 false)
  call void @"??CIt@@QEBA?AU?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@XZ"(ptr %v65, ptr sret([24 x i8]) align 8 %m1)
  %t3 = call ptr @"??C?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAAPEAU?$Pair@UView@@AEAH@@XZ"(ptr %m1)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v67, align 8
  %t6 = load ptr, ptr %v67, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  store i32 7, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v69, i8 0, i64 8, i1 false)
  store ptr %v68, ptr %v69, align 8
  store i32 0, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  store i32 2, ptr %v71, align 4
  %t9 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 3, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 16, i1 false)
  store ptr %v71, ptr %v72, align 8
  %t10 = getelementptr inbounds i8, ptr %v72, i64 8
  store ptr %v70, ptr %t10, align 8
  call void @"??CBoxHolder@@QEBA?AUBoxPtr@@XZ"(ptr %v72, ptr sret([16 x i8]) align 8 %m2)
  %t11 = call ptr @"??CBoxPtr@@QEAAPEAUBox@@XZ"(ptr %m2)
  %t12 = load i32, ptr %t11, align 4
  call void @"??CBoxHolder@@QEBA?AUBoxPtr@@XZ"(ptr %v72, ptr sret([16 x i8]) align 8 %m3)
  %t13 = call ptr @"??CBoxPtr@@QEAAPEAUBox@@XZ"(ptr %m3)
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v73, align 4
  call void @"??1BoxPtr@@QEAA@XZ"(ptr %m3)
  call void @"??1BoxPtr@@QEAA@XZ"(ptr %m2)
  %t17 = getelementptr inbounds i8, ptr %v66, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = load i32, ptr %v64, align 4
  %t20 = add nsw i32 %t18, %t19
  call void @"??COuter@@QEBA?AUSmall@@XZ"(ptr %v69, ptr sret([8 x i8]) align 8 %m4)
  %t21 = call ptr @"??CSmall@@QEAAPEAHXZ"(ptr %m4)
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr %v73, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v70, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local void @"??CIt@@QEBA?AU?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??DIt@@QEBA?AU?$Pair@UView@@AEAH@@XZ"(ptr %t0, ptr sret([24 x i8]) align 8 %m0)
  %t1 = call ptr @"??0?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAA@AEBU?$Pair@UView@@AEAH@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"??CIt@@QEBA?AU?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAAPEAU?$Pair@UView@@AEAH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??C?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAAPEAU?$Pair@UView@@AEAH@@XZ" = comdat any

define linkonce_odr dso_local void @"??CBoxHolder@@QEBA?AUBoxPtr@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t2, align 8
  ret void
}

$"??CBoxHolder@@QEBA?AUBoxPtr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CBoxPtr@@QEAAPEAUBox@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CBoxPtr@@QEAAPEAUBox@@XZ" = comdat any

define linkonce_odr dso_local void @"??1BoxPtr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1BoxPtr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??COuter@@QEBA?AUSmall@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v47, i64 8, i1 false)
  ret void
}

$"??COuter@@QEBA?AUSmall@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CSmall@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CSmall@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"??DIt@@QEBA?AU?$Pair@UView@@AEAH@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t0, i64 16, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr @"??0?$Pair@UView@@AEAH@@QEAA@UView@@AEAH@Z"(ptr %ret, ptr %m0, ptr %t3)
  ret void
}

$"??DIt@@QEBA?AU?$Pair@UView@@AEAH@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAA@AEBU?$Pair@UView@@AEAH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 24, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ArrowWrapper@U?$Pair@UView@@AEAH@@@@QEAA@AEBU?$Pair@UView@@AEAH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UView@@AEAH@@QEAA@UView@@AEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load ptr, ptr %v23, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@UView@@AEAH@@QEAA@UView@@AEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

