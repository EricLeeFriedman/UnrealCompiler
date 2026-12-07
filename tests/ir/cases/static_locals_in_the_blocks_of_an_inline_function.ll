target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?counter@@YAHH@Z"(i32 0)
  %t1 = call i32 @"?counter@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?counter@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?counter@@YAHH@Z"(i32 0)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?counter@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v11 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v26 = alloca [2 x i32], align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v11, align 4
  %t3 = load i32, ptr @"?b@?4??counter@@YAHH@Z@4HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?b@?4??counter@@YAHH@Z@4HA", align 4
  %t5 = load i32, ptr @"?b@?4??counter@@YAHH@Z@4HA", align 4
  %t6 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L2
L2:
  %t8 = load i32, ptr %v11, align 4
  %t9 = icmp sgt i32 %t8, 1
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t11 = add nsw i32 %t10, 1
  ret i32 %t11
L4:
  store i32 0, ptr %v15, align 4
  br label %L5
L5:
  %t12 = load i32, ptr %v15, align 4
  %t13 = load i32, ptr %v11, align 4
  %t14 = icmp slt i32 %t12, %t13
  br i1 %t14, label %L6, label %L8
L6:
  %t15 = load i32, ptr %v15, align 4
  %t16 = load i32, ptr @"?c@?8??counter@@YAHH@Z@4HA", align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr @"?c@?8??counter@@YAHH@Z@4HA", align 4
  %t18 = load i32, ptr @"?c@?8??counter@@YAHH@Z@4HA", align 4
  %t19 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L7
L7:
  %t21 = load i32, ptr %v15, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v15, align 4
  br label %L5
L8:
  store i32 0, ptr %v17, align 4
  br label %L9
L9:
  %t23 = load i32, ptr %v17, align 4
  %t24 = icmp slt i32 %t23, 1
  br i1 %t24, label %L10, label %L12
L10:
  %t25 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L11
L11:
  %t27 = load i32, ptr %v17, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v17, align 4
  br label %L9
L12:
  %t29 = load i32, ptr @"?d@?M@??counter@@YAHH@Z@4HA", align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr @"?d@?M@??counter@@YAHH@Z@4HA", align 4
  %t31 = load i32, ptr @"?d@?M@??counter@@YAHH@Z@4HA", align 4
  %t32 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L13
L13:
  %t34 = load i32, ptr %v11, align 4
  %t35 = icmp slt i32 %t34, 0
  br i1 %t35, label %L14, label %L15
L14:
  %t36 = load i32, ptr @"?e@?P@??counter@@YAHH@Z@4HA", align 4
  %t37 = load i32, ptr %v11, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v11, align 4
  br label %L13
L15:
  br label %L16
L16:
  %t39 = load i32, ptr @"?f@?BB@??counter@@YAHH@Z@4HA", align 4
  %t40 = add nsw i32 %t39, 1
  store i32 %t40, ptr @"?f@?BB@??counter@@YAHH@Z@4HA", align 4
  %t41 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t42 = add nsw i32 %t41, %t39
  store i32 %t42, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L17
L17:
  br i1 false, label %L16, label %L18
L18:
  %t43 = load i32, ptr %v11, align 4
  switch i32 %t43, label %L21 [
    i32 0, label %L20
  ]
L20:
  %t44 = load i32, ptr @"?g@?BE@??counter@@YAHH@Z@4HA", align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr @"?g@?BE@??counter@@YAHH@Z@4HA", align 4
  %t46 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t47 = add nsw i32 %t46, %t44
  store i32 %t47, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L19
L21:
  br label %L19
L19:
  %t48 = load i32, ptr %v11, align 4
  %t49 = icmp eq i32 %t48, 0
  br i1 %t49, label %L22, label %L23
L22:
  %t50 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L24
L23:
  %t52 = load i32, ptr @"?h@?BI@??counter@@YAHH@Z@4HA", align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr @"?h@?BI@??counter@@YAHH@Z@4HA", align 4
  %t54 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t55 = add nsw i32 %t54, %t52
  store i32 %t55, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L24
L24:
  %t56 = load i32, ptr %v11, align 4
  store i32 %t56, ptr %v23, align 4
  %t57 = load i32, ptr %v23, align 4
  %t58 = icmp ne i32 %t57, 0
  br i1 %t58, label %L25, label %L26
L25:
  %t59 = load i32, ptr @"?w@?BL@??counter@@YAHH@Z@4HA", align 4
  %t60 = load i32, ptr %v23, align 4
  %t61 = add nsw i32 %t59, %t60
  %t62 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t63 = add nsw i32 %t62, %t61
  store i32 %t63, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L27
L26:
  %t64 = load i32, ptr %v11, align 4
  %t65 = sub nsw i32 0, 5
  %t66 = icmp eq i32 %t64, %t65
  br i1 %t66, label %L28, label %L29
L28:
  %t67 = load i32, ptr @"?y@?BP@??counter@@YAHH@Z@4HA", align 4
  %t68 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t69 = add nsw i32 %t68, %t67
  store i32 %t69, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L29
L29:
  br label %L27
L27:
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 8, i1 false)
  store i32 1, ptr %v26, align 4
  %t70 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t70, align 4
  store ptr %v26, ptr %m0, align 8
  %t71 = getelementptr inbounds i8, ptr %v26, i64 8
  store ptr %t71, ptr %m1, align 8
  br label %L30
L30:
  %t72 = load ptr, ptr %m0, align 8
  %t73 = load ptr, ptr %m1, align 8
  %t74 = icmp ne ptr %t72, %t73
  br i1 %t74, label %L31, label %L33
L31:
  %t75 = load ptr, ptr %m0, align 8
  %t76 = load i32, ptr %t75, align 4
  store i32 %t76, ptr %v27, align 4
  %t77 = load i32, ptr @"?r@?CB@??counter@@YAHH@Z@4HA", align 4
  %t78 = load i32, ptr %v27, align 4
  %t79 = add nsw i32 %t77, %t78
  %t80 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t81 = add nsw i32 %t80, %t79
  store i32 %t81, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  br label %L32
L32:
  %t82 = load ptr, ptr %m0, align 8
  %t83 = getelementptr inbounds i8, ptr %t82, i64 4
  store ptr %t83, ptr %m0, align 8
  br label %L30
L33:
  %t84 = load i32, ptr @"?a@?1??counter@@YAHH@Z@4HA", align 4
  %t85 = load i32, ptr @"?last@?1??counter@@YAHH@Z@4HA", align 4
  %t86 = add nsw i32 %t85, 1
  store i32 %t86, ptr @"?last@?1??counter@@YAHH@Z@4HA", align 4
  %t87 = add nsw i32 %t84, %t85
  ret i32 %t87
}

$"?counter@@YAHH@Z" = comdat any

$"?a@?1??counter@@YAHH@Z@4HA" = comdat any

@"?a@?1??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?b@?4??counter@@YAHH@Z@4HA" = comdat any

@"?b@?4??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 10, comdat, align 4

$"?c@?8??counter@@YAHH@Z@4HA" = comdat any

@"?c@?8??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 100, comdat, align 4

$"?d@?M@??counter@@YAHH@Z@4HA" = comdat any

@"?d@?M@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 1000, comdat, align 4

$"?e@?P@??counter@@YAHH@Z@4HA" = comdat any

@"?e@?P@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

$"?f@?BB@??counter@@YAHH@Z@4HA" = comdat any

@"?f@?BB@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 2, comdat, align 4

$"?g@?BE@??counter@@YAHH@Z@4HA" = comdat any

@"?g@?BE@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?h@?BI@??counter@@YAHH@Z@4HA" = comdat any

@"?h@?BI@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?w@?BL@??counter@@YAHH@Z@4HA" = comdat any

@"?w@?BL@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 7, comdat, align 4

$"?y@?BP@??counter@@YAHH@Z@4HA" = comdat any

@"?y@?BP@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

$"?r@?CB@??counter@@YAHH@Z@4HA" = comdat any

@"?r@?CB@??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 9, comdat, align 4

$"?last@?1??counter@@YAHH@Z@4HA" = comdat any

@"?last@?1??counter@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

