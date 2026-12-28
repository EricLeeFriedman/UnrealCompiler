target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?g@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local void @"?f1@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?f2@@YAJXZ"() {
L0:
  ret i32 40
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 1, ptr %v38, align 4
  call void @"??$f@H@@YAXAEAH@Z"(ptr %v38)
  call void @"??$k@H@@YAXAEAH@Z"(ptr %v38)
  %t0 = call i32 @"??$h@H@@YAHAEAH@Z"(ptr %v38)
  store i32 %t0, ptr %v39, align 4
  call void @"?f1@@YAXAEAH@Z"(ptr %v38)
  %t1 = load i32, ptr %v38, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?f2@@YAJXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i8 @"??$pick@H@@YADH@Z"(i32 0)
  %t9 = sext i8 %t8 to i32
  %t10 = sext i8 121 to i32
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t13 = add nsw i32 %t7, %t12
  %t14 = call i8 (...) @"??$pick@UNoG@@@@YADZZ"(i32 0)
  %t15 = sext i8 %t14 to i32
  %t16 = sext i8 110 to i32
  %t17 = icmp eq i32 %t15, %t16
  br i1 %t17, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t18 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define linkonce_odr dso_local void @"??$f@H@@YAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  call void @"?g@@YAXAEAH@Z"(ptr %t0)
  ret void
}

$"??$f@H@@YAXAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$k@H@@YAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  call void @"?g@@YAXAEAH@Z"(ptr %t0)
  %t1 = load ptr, ptr %v22, align 8
  call void @"?g@@YAXAEAH@Z"(ptr %t1)
  ret void
}

$"??$k@H@@YAXAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  call void @"?g@@YAXAEAH@Z"(ptr %t0)
  ret i32 2
}

$"??$h@H@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$pick@H@@YADH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i8 121
}

$"??$pick@H@@YADH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$pick@UNoG@@@@YADZZ"(...) comdat {
L0:
  ret i8 110
}

$"??$pick@UNoG@@@@YADZZ" = comdat any

