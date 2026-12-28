target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 4, i1 false)
  store i32 1, ptr %v65, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  store i32 7, ptr %v66, align 4
  %t0 = getelementptr inbounds i8, ptr %v66, i64 4
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %t0, align 1
  call void @"??$Encode@H@@YAXAEAUObj@@AEBU?$Optional@H@@@Z"(ptr %v65, ptr %v66)
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  %t2 = sext i32 20 to i64
  store i64 %t2, ptr %v67, align 8
  %t3 = getelementptr inbounds i8, ptr %v67, i64 8
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  call void @"??$Encode@_J@@YAXAEAUObj@@AEBU?$Optional@_J@@@Z"(ptr %v65, ptr %v67)
  %t5 = load i32, ptr %v65, align 4
  %t6 = call i32 @"??$Size@H@@YAHH@Z"(i32 1)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"??$Size@_J@@YAH_J@Z"(i64 2)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$Encode@H@@YAXAEAUObj@@AEBU?$Optional@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v53, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v52, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  ret void
}

$"??$Encode@H@@YAXAEAUObj@@AEBU?$Optional@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Encode@_J@@YAXAEAUObj@@AEBU?$Optional@_J@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v53, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = load ptr, ptr %v52, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

$"??$Encode@_J@@YAXAEAUObj@@AEBU?$Optional@_J@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Size@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  ret i32 4
}

$"??$Size@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Size@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v61 = alloca i64, align 8
  store i64 %a0, ptr %v61, align 8
  ret i32 8
}

$"??$Size@_J@@YAH_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

