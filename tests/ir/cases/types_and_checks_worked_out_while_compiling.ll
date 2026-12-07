target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?formatted@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  br label %L1
L1:
  call void @"??$AssertFormatStatus@$0A@U?$TAtArgPos@$01@FormatStringSan@@@FormatStringSan@@YAXXZ"()
  br label %L2
L2:
  br i1 false, label %L1, label %L3
L3:
  store i32 4, ptr %v57, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca i32, align 4
  %v62 = alloca i64, align 8
  %v63 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v60, i8 0, i64 1, i1 false)
  store i32 0, ptr %v61, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v62, align 8
  %t1 = call i32 @"??$Realloc@$00UInst@@@@YAHIHAEAUInst@@AEAH@Z"(i32 4, i32 7, ptr %v59, ptr %v61)
  %t2 = sext i32 9 to i64
  %t3 = call i32 @"??$Realloc@$01UWide@@@@YAHI_JAEAUWide@@AEA_J@Z"(i32 4, i64 %t2, ptr %v60, ptr %v62)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v63, align 4
  %t6 = load i32, ptr %v63, align 4
  %t7 = load i32, ptr %v61, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i64, ptr %v62, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = call i32 @"?plain@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?formatted@@YAHH@Z"(i32 3)
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local void @"??$AssertFormatStatus@$0A@U?$TAtArgPos@$01@FormatStringSan@@@FormatStringSan@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$AssertFormatStatus@$0A@U?$TAtArgPos@$01@FormatStringSan@@@FormatStringSan@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Realloc@$00UInst@@@@YAHIHAEAUInst@@AEAH@Z"(i32 %a0, i32 %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  store ptr %a2, ptr %v29, align 8
  store ptr %a3, ptr %v30, align 8
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = load ptr, ptr %v30, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = trunc i64 4 to i32
  ret i32 %t3
}

$"??$Realloc@$00UInst@@@@YAHIHAEAUInst@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Realloc@$01UWide@@@@YAHI_JAEAUWide@@AEA_J@Z"(i32 %a0, i64 %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca i64, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store i32 %a0, ptr %v27, align 4
  store i64 %a1, ptr %v28, align 8
  store ptr %a2, ptr %v29, align 8
  store ptr %a3, ptr %v30, align 8
  %t0 = load i64, ptr %v28, align 8
  %t1 = zext i32 2 to i64
  %t2 = add nsw i64 %t0, %t1
  %t3 = load ptr, ptr %v30, align 8
  store i64 %t2, ptr %t3, align 8
  %t4 = trunc i64 8 to i32
  ret i32 %t4
}

$"??$Realloc@$01UWide@@@@YAHI_JAEAUWide@@AEA_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

