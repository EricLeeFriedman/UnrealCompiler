target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 1, ptr %v72, align 4
  %t0 = call i32 @"??$Check@U?$Map@H@@@@YAHAEAU?$Map@H@@@Z"(ptr %v71)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$Check@UVal@@@@YAHAEAUVal@@@Z"(ptr %v72)
  %t3 = add nsw i32 %t1, %t2
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Check@U?$Map@H@@@@YAHAEAU?$Map@H@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 3
}

$"??$Check@U?$Map@H@@@@YAHAEAU?$Map@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Check@UVal@@@@YAHAEAUVal@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %v67, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUVal@@0@Z"(ptr %t0, ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t3
}

$"??$Check@UVal@@@@YAHAEAUVal@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUVal@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v61, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBUVal@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

