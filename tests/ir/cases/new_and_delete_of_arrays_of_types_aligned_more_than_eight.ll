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
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t3, i64 64)
  store i64 %t1, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 64
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [64 x i8], ptr %t5, i64 %t6
  %t9 = add i64 %t6, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v28, align 8
  %t10 = load ptr, ptr %v28, align 8
  %t11 = ptrtoint ptr %t10 to i64
  %t12 = sext i32 64 to i64
  %t13 = urem i64 %t11, %t12
  %t14 = sext i32 0 to i64
  %t15 = icmp eq i64 %t13, %t14
  br i1 %t15, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  store i32 %t16, ptr %v29, align 4
  %t17 = load ptr, ptr %v28, align 8
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 64
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  store i32 4, ptr %t20, align 4
  %t21 = load ptr, ptr %v28, align 8
  %t22 = sext i32 2 to i64
  %t23 = mul i64 %t22, 64
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = load i32, ptr %v29, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v29, align 4
  %t29 = load ptr, ptr %v28, align 8
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L7, label %L8
L7:
  %t31 = getelementptr inbounds i8, ptr %t29, i64 -64
  %t32 = load i64, ptr %t31, align 8
  store i64 %t32, ptr %m1, align 8
  br label %L9
L9:
  %t33 = load i64, ptr %m1, align 8
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %L10, label %L11
L10:
  %t35 = sub i64 %t33, 1
  store i64 %t35, ptr %m1, align 8
  %t36 = getelementptr inbounds [64 x i8], ptr %t29, i64 %t35
  call void @"??1Scratch@@QEAA@XZ"(ptr %t36)
  br label %L9
L11:
  %t37 = mul i64 %t32, 64
  %t38 = add i64 %t37, 64
  call void @"??_V@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t31, i64 %t38, i64 64)
  br label %L8
L8:
  %t39 = load i64, ptr %v27, align 8
  %t40 = mul i64 %t39, 64
  %t41 = call noundef nonnull ptr @"??_U@YAPEAX_KW4align_val_t@std@@@Z"(i64 %t40, i64 64)
  store ptr %t41, ptr %v30, align 8
  %t42 = load ptr, ptr %v30, align 8
  %t43 = ptrtoint ptr %t42 to i64
  %t44 = sext i32 64 to i64
  %t45 = urem i64 %t43, %t44
  %t46 = sext i32 0 to i64
  %t47 = icmp eq i64 %t45, %t46
  br i1 %t47, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t48 = phi i32 [ 100, %L12 ], [ 0, %L13 ]
  %t49 = load i32, ptr %v29, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v29, align 4
  %t51 = load ptr, ptr %v30, align 8
  %t52 = icmp ne ptr %t51, null
  br i1 %t52, label %L15, label %L16
L15:
  call void @"??_V@YAXPEAXW4align_val_t@std@@@Z"(ptr %t51, i64 64)
  br label %L16
L16:
  %t53 = load i64, ptr %v27, align 8
  %t54 = mul i64 %t53, 16
  %t55 = add i64 %t54, 16
  %t56 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t55)
  store i64 %t53, ptr %t56, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 16
  store i64 0, ptr %m2, align 8
  br label %L17
L17:
  %t58 = load i64, ptr %m2, align 8
  %t59 = icmp ult i64 %t58, %t53
  br i1 %t59, label %L18, label %L19
L18:
  %t60 = getelementptr inbounds [16 x i8], ptr %t57, i64 %t58
  %t61 = add i64 %t58, 1
  store i64 %t61, ptr %m2, align 8
  br label %L17
L19:
  store ptr %t57, ptr %v31, align 8
  %t62 = load ptr, ptr %v31, align 8
  %t63 = ptrtoint ptr %t62 to i64
  %t64 = sext i32 16 to i64
  %t65 = urem i64 %t63, %t64
  %t66 = sext i32 0 to i64
  %t67 = icmp eq i64 %t65, %t66
  br i1 %t67, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t68 = phi i32 [ 1000, %L20 ], [ 0, %L21 ]
  %t69 = load i32, ptr %v29, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v29, align 4
  %t71 = load ptr, ptr %v31, align 8
  %t72 = icmp ne ptr %t71, null
  br i1 %t72, label %L23, label %L24
L23:
  %t73 = getelementptr inbounds i8, ptr %t71, i64 -16
  %t74 = load i64, ptr %t73, align 8
  store i64 %t74, ptr %m3, align 8
  br label %L25
L25:
  %t75 = load i64, ptr %m3, align 8
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %L26, label %L27
L26:
  %t77 = sub i64 %t75, 1
  store i64 %t77, ptr %m3, align 8
  %t78 = getelementptr inbounds [16 x i8], ptr %t71, i64 %t77
  call void @"??1Pair@@QEAA@XZ"(ptr %t78)
  br label %L25
L27:
  %t79 = mul i64 %t74, 16
  %t80 = add i64 %t79, 16
  call void @"??_V@YAXPEAX_K@Z"(ptr %t73, i64 %t80)
  br label %L24
L24:
  %t81 = load i32, ptr %v29, align 4
  %t82 = load i32, ptr @"?ended@@3HA", align 4
  %t83 = mul nsw i32 %t82, 10000
  %t84 = add nsw i32 %t81, %t83
  ret i32 %t84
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

