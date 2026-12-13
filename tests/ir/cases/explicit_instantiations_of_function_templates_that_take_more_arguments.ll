target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v35, align 8
  %t0 = getelementptr inbounds i8, ptr %v35, i64 8
  store i32 1, ptr %t0, align 4
  call void (ptr, ptr, ...) @"??$BasicLog@$04D@@YAXAEBU?$Rec@D@@PEBXZZ"(ptr %v35, ptr null, i32 3)
  ret i32 1
}

define weak_odr dso_local dllexport void @"??$BasicLog@$04D@@YAXAEBU?$Rec@D@@PEBXZZ"(ptr %a0, ptr %a1, ...) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret void
}

$"??$BasicLog@$04D@@YAXAEBU?$Rec@D@@PEBXZZ" = comdat any

define weak_odr dso_local dllexport void @"??$BasicLog@$01_W@@YAXAEBU?$Rec@_W@@PEBXZZ"(ptr %a0, ptr %a1, ...) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret void
}

$"??$BasicLog@$01_W@@YAXAEBU?$Rec@_W@@PEBXZZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

