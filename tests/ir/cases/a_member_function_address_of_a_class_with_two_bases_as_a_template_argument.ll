target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [12 x i8], align 4
  store i32 1, ptr %v59, align 4
  %t0 = getelementptr inbounds i8, ptr %v59, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v59, i64 8
  store i32 0, ptr %t1, align 4
  call void @"??$CallIt@UYes@@$H?Reset@1@QEAAXAEBUP@@@ZA@@@YAXAEAUYes@@H@Z"(ptr %v59, i32 40)
  %t2 = call i32 @"?Get@?$Adapter@UYes@@@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"?Get@?$Adapter@UNo@@@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = getelementptr inbounds i8, ptr %v59, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$CallIt@UYes@@$H?Reset@1@QEAAXAEBUP@@@ZA@@@YAXAEAUYes@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v39, align 8
  store i32 %a1, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %v43, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = extractvalue { ptr, i32 } { ptr @"?Reset@Yes@@QEAAXAEBUP@@@Z", i32 0 }, 0
  %t3 = extractvalue { ptr, i32 } { ptr @"?Reset@Yes@@QEAAXAEBUP@@@Z", i32 0 }, 1
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  call void %t2(ptr %t5, ptr %v43)
  ret void
}

$"??$CallIt@UYes@@$H?Reset@1@QEAAXAEBUP@@@ZA@@@YAXAEAUYes@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Adapter@UYes@@@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
L3:
  unreachable
}

$"?Get@?$Adapter@UYes@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Adapter@UNo@@@@SAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
L3:
  unreachable
}

$"?Get@?$Adapter@UNo@@@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"?Reset@Yes@@QEAAXAEBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 %t5, ptr %t7, align 4
  ret void
}

$"?Reset@Yes@@QEAAXAEBUP@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

