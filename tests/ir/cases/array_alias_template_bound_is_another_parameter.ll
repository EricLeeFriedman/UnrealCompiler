target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 12, i1 false)
  store i32 1, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"??$g@H$02$01H@@YAHAEAY02$$CBDAEAY01$$CBDH@Z"(ptr @.str.1, ptr @.str.0, i32 1)
  %t3 = call i32 @"??$sum@$02@@YAHAEAY02H@Z"(ptr %v31)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$g@H$02$01H@@YAHAEAY02$$CBDAEAY01$$CBDH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  store i32 %a2, ptr %v20, align 4
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$g@H$02$01H@@YAHAEAY02$$CBDAEAY01$$CBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$02@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 3
  ret i32 %t5
}

$"??$sum@$02@@YAHAEAY02H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

