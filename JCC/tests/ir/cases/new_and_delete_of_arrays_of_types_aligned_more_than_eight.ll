target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v27 = alloca i64, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v27, align 8
  %t1 = load i64, ptr %v27, align 8
  %t2 = mul i64 %t1, 64
  %t3 = add i64 %t2, 64
  %t4 = icmp ugt i64 %t1, 288230376151711742
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t5, i64 64)
  %t7 = getelementptr inbounds i8, ptr %t6, i64 64
  store i64 %t1, ptr %t6, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t8 = load i64, ptr %m0, align 8
  %t9 = icmp ult i64 %t8, %t1
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = getelementptr inbounds [64 x i8], ptr %t7, i64 %t8
  %t11 = add i64 %t8, 1
  store i64 %t11, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t7, ptr %v28, align 8
  %t12 = load ptr, ptr %v28, align 8
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = sext i32 64 to i64
  %t15 = urem i64 %t13, %t14
  %t16 = sext i32 0 to i64
  %t17 = icmp eq i64 %t15, %t16
  br i1 %t17, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t18 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  store i32 %t18, ptr %v29, align 4
  %t19 = load ptr, ptr %v28, align 8
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 64
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  store i32 4, ptr %t22, align 4
  %t23 = load ptr, ptr %v28, align 8
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 64
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = load i32, ptr %v29, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v29, align 4
  %t31 = load ptr, ptr %v28, align 8
  %t32 = icmp ne ptr %t31, null
  br i1 %t32, label %L7, label %L8
L7:
  %t33 = getelementptr inbounds i8, ptr %t31, i64 -64
  %t34 = load i64, ptr %t33, align 8
  store i64 %t34, ptr %m1, align 8
  br label %L9
L9:
  %t35 = load i64, ptr %m1, align 8
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %L10, label %L11
L10:
  %t37 = sub i64 %t35, 1
  store i64 %t37, ptr %m1, align 8
  %t38 = getelementptr inbounds [64 x i8], ptr %t31, i64 %t37
  call void @"??1Scratch@@QEAA@XZ"(ptr %t38)
  br label %L9
L11:
  %t39 = mul i64 %t34, 64
  %t40 = add i64 %t39, 64
  call void @"??_V@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t33, i64 %t40, i64 64)
  br label %L8
L8:
  %t41 = load i64, ptr %v27, align 8
  %t42 = mul i64 %t41, 64
  %t43 = icmp ugt i64 %t41, 288230376151711743
  %t44 = select i1 %t43, i64 -1, i64 %t42
  %t45 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t44, i64 64)
  store ptr %t45, ptr %v30, align 8
  %t46 = load ptr, ptr %v30, align 8
  %t47 = ptrtoint ptr %t46 to i64
  %t48 = sext i32 64 to i64
  %t49 = urem i64 %t47, %t48
  %t50 = sext i32 0 to i64
  %t51 = icmp eq i64 %t49, %t50
  br i1 %t51, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t52 = phi i32 [ 100, %L12 ], [ 0, %L13 ]
  %t53 = load i32, ptr %v29, align 4
  %t54 = add nsw i32 %t53, %t52
  store i32 %t54, ptr %v29, align 4
  %t55 = load ptr, ptr %v30, align 8
  %t56 = icmp ne ptr %t55, null
  br i1 %t56, label %L15, label %L16
L15:
  call void @"??_V@YAXPEAXW4align_val_t@std@@@Z"(ptr %t55, i64 64)
  br label %L16
L16:
  %t57 = load i64, ptr %v27, align 8
  %t58 = mul i64 %t57, 16
  %t59 = add i64 %t58, 16
  %t60 = icmp ugt i64 %t57, 1152921504606846974
  %t61 = select i1 %t60, i64 -1, i64 %t59
  %t62 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t61)
  %t63 = getelementptr inbounds i8, ptr %t62, i64 16
  store i64 %t57, ptr %t62, align 8
  store i64 0, ptr %m2, align 8
  br label %L17
L17:
  %t64 = load i64, ptr %m2, align 8
  %t65 = icmp ult i64 %t64, %t57
  br i1 %t65, label %L18, label %L19
L18:
  %t66 = getelementptr inbounds [16 x i8], ptr %t63, i64 %t64
  %t67 = add i64 %t64, 1
  store i64 %t67, ptr %m2, align 8
  br label %L17
L19:
  store ptr %t63, ptr %v31, align 8
  %t68 = load ptr, ptr %v31, align 8
  %t69 = ptrtoint ptr %t68 to i64
  %t70 = sext i32 16 to i64
  %t71 = urem i64 %t69, %t70
  %t72 = sext i32 0 to i64
  %t73 = icmp eq i64 %t71, %t72
  br i1 %t73, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t74 = phi i32 [ 1000, %L20 ], [ 0, %L21 ]
  %t75 = load i32, ptr %v29, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v29, align 4
  %t77 = load ptr, ptr %v31, align 8
  %t78 = icmp ne ptr %t77, null
  br i1 %t78, label %L23, label %L24
L23:
  %t79 = getelementptr inbounds i8, ptr %t77, i64 -16
  %t80 = load i64, ptr %t79, align 8
  store i64 %t80, ptr %m3, align 8
  br label %L25
L25:
  %t81 = load i64, ptr %m3, align 8
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %L26, label %L27
L26:
  %t83 = sub i64 %t81, 1
  store i64 %t83, ptr %m3, align 8
  %t84 = getelementptr inbounds [16 x i8], ptr %t77, i64 %t83
  call void @"??1Pair@@QEAA@XZ"(ptr %t84)
  br label %L25
L27:
  %t85 = mul i64 %t80, 16
  %t86 = add i64 %t85, 16
  call void @"??_V@YAXPEAX_K@Z"(ptr %t79, i64 %t86)
  br label %L24
L24:
  %t87 = load i32, ptr %v29, align 4
  %t88 = load i32, ptr @"?ended@@3HA", align 4
  %t89 = mul nsw i32 %t88, 10000
  %t90 = add nsw i32 %t87, %t89
  ret i32 %t90
}

define linkonce_odr dso_local void @"??1Scratch@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Scratch@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Pair@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Pair@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local void @"??_V@YAXPEAXW4align_val_t@std@@@Z"(ptr, i64)

declare dso_local void @"??_V@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)

