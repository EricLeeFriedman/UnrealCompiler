target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i32], align 4
  %v29 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  store i32 1, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v29, i8 0, i64 4, i1 false)
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v28, i64 %t4
  %t6 = call i32 @"??$deduced@H@@YAHPEAH@Z"(ptr %t5)
  %t7 = call i32 @"??$deduced_ref@D@@YAHAEAY03D@Z"(ptr %v29)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$sized@H@@YAHAEAY03H@Z"(ptr %v28)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$aligned@H@@YAHAEAY03H@Z"(ptr %v28)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$deduced@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$deduced@H@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced_ref@D@@YAHAEAY03D@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$deduced_ref@D@@YAHAEAY03D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@H@@YAHAEAY03H@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 1
}

$"??$sized@H@@YAHAEAY03H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$aligned@H@@YAHAEAY03H@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 2
}

$"??$aligned@H@@YAHAEAY03H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

