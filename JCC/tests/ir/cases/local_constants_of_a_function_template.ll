target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %v52 = alloca i8, align 1
  %v53 = alloca i32, align 4
  store i32 2, ptr %v53, align 4
  %t0 = call i32 @"?get@?$St@$01$00$0A@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$p1@$00@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$p2@$00@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$p3@$00@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$p4@$00@@YAHH@Z"(i32 1)
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$p5@$0A@@@YAHH@Z"(i32 1)
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$pick@$00@@YAHH@Z"(i32 1)
  %t14 = mul nsw i32 %t13, 3
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$pick@$0A@@@YAHH@Z"(i32 2)
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?plain@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 11
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?get@?$St@$01$00$0A@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 2, %t1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$01$00$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p1@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = call i32 @"?get@?$St@$01$0A@$0A@@@SAHXZ"()
  ret i32 %t0
}

$"??$p1@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p2@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  %v30 = alloca i8, align 1
  store i32 %a0, ptr %v27, align 4
  %t0 = call i32 @"?get@?$St@$00$00$0A@@@SAHXZ"()
  ret i32 %t0
}

$"??$p2@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p3@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = call i32 @"?get@?$St@$00$00$00@@SAHXZ"()
  ret i32 %t0
}

$"??$p3@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p4@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [2 x i32], align 4
  store i32 %a0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 1, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = trunc i64 8 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$p4@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p5@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  store i32 %t0, ptr %v45, align 4
  %t1 = call i32 @"?get@?$St@$02$0A@$0A@@@SAHXZ"()
  ret i32 %t1
}

$"??$p5@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  %v50 = alloca i8, align 1
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  switch i32 %t0, label %L2 [
    i32 1, label %L3
    i32 2, label %L4
  ]
L2:
  br label %L3
L3:
  %t1 = call i32 @"?get@?$St@$00$00$00@@SAHXZ"()
  ret i32 %t1
L4:
  %t2 = call i32 @"?get@?$St@$01$00$00@@SAHXZ"()
  ret i32 %t2
L1:
  unreachable
}

$"??$pick@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  %v50 = alloca i8, align 1
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  switch i32 %t0, label %L2 [
    i32 1, label %L3
    i32 2, label %L4
  ]
L2:
  br label %L3
L3:
  %t1 = call i32 @"?get@?$St@$00$00$0A@@@SAHXZ"()
  ret i32 %t1
L4:
  %t2 = call i32 @"?get@?$St@$01$00$0A@@@SAHXZ"()
  ret i32 %t2
L1:
  unreachable
}

$"??$pick@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$St@$01$0A@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 0 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 2, %t1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$01$0A@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$St@$00$00$0A@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 1, %t1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$00$00$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$St@$00$00$00@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 1, %t1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$00$00$00@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$St@$02$0A@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 0 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 3, %t1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$02$0A@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$St@$01$00$00@@SAHXZ"() comdat {
L0:
  %t0 = zext i8 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 2, %t1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$St@$01$00$00@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

