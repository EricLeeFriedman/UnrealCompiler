target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_ended@@3HA" = dso_local global i32 0, align 4

@"?g_made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [20 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = icmp ugt i64 %t1, 4611686018427387901
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i64 %t1, ptr %t6, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t8 = load i64, ptr %m0, align 8
  %t9 = icmp ult i64 %t8, %t1
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = getelementptr inbounds [4 x i8], ptr %t7, i64 %t8
  %t11 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t10)
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t7, ptr %v44, align 8
  %t13 = load ptr, ptr %v44, align 8
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = load ptr, ptr %v44, align 8
  %t19 = load i32, ptr %v42, align 4
  %t20 = sub nsw i32 %t19, 1
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t18, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t17, %t25
  store i32 %t26, ptr %v45, align 4
  %t27 = load ptr, ptr %v44, align 8
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = getelementptr inbounds i8, ptr %t27, i64 -8
  %t30 = load i64, ptr %t29, align 8
  store i64 %t30, ptr %m1, align 8
  br label %L6
L6:
  %t31 = load i64, ptr %m1, align 8
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %L7, label %L8
L7:
  %t33 = sub i64 %t31, 1
  store i64 %t33, ptr %m1, align 8
  %t34 = getelementptr inbounds [4 x i8], ptr %t27, i64 %t33
  call void @"??1Counted@@QEAA@XZ"(ptr %t34)
  br label %L6
L8:
  %t35 = mul i64 %t30, 4
  %t36 = add i64 %t35, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t29, i64 %t36)
  br label %L5
L5:
  %t37 = sext i32 3 to i64
  %t38 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  store i64 0, ptr %m2, align 8
  br label %L9
L9:
  %t39 = load i64, ptr %m2, align 8
  %t40 = icmp ult i64 %t39, 3
  br i1 %t40, label %L10, label %L11
L10:
  %t41 = getelementptr inbounds [8 x i8], ptr %t38, i64 %t39
  store i32 7, ptr %t41, align 4
  %t42 = add i64 %t39, 1
  store i64 %t42, ptr %m2, align 8
  br label %L9
L11:
  store ptr %t38, ptr %v46, align 8
  %t43 = load ptr, ptr %v46, align 8
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  store i32 %t47, ptr %v47, align 4
  %t48 = load ptr, ptr %v46, align 8
  %t49 = icmp ne ptr %t48, null
  br i1 %t49, label %L12, label %L13
L12:
  call void @"??_V@YAXPEAX@Z"(ptr %t48)
  br label %L13
L13:
  %t50 = sext i32 4 to i64
  %t51 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 1 %t51, i8 0, i64 32, i1 false)
  store ptr %t51, ptr %v48, align 8
  %t52 = load ptr, ptr %v48, align 8
  %t53 = sext i32 3 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = getelementptr inbounds i8, ptr %t55, i64 4
  %t57 = load i32, ptr %t56, align 4
  store i32 %t57, ptr %v49, align 4
  %t58 = load ptr, ptr %v48, align 8
  %t59 = icmp ne ptr %t58, null
  br i1 %t59, label %L14, label %L15
L14:
  call void @"??_V@YAXPEAX@Z"(ptr %t58)
  br label %L15
L15:
  %t60 = sext i32 2 to i64
  %t61 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  %t62 = getelementptr inbounds i8, ptr %t61, i64 8
  store i64 2, ptr %t61, align 8
  store i64 0, ptr %m3, align 8
  br label %L16
L16:
  %t63 = load i64, ptr %m3, align 8
  %t64 = icmp ult i64 %t63, 2
  br i1 %t64, label %L17, label %L18
L17:
  %t65 = getelementptr inbounds [8 x i8], ptr %t62, i64 %t63
  %t66 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t65)
  %t67 = add i64 %t63, 1
  store i64 %t67, ptr %m3, align 8
  br label %L16
L18:
  store ptr %t62, ptr %v50, align 8
  %t68 = load ptr, ptr %v50, align 8
  %t69 = sext i32 1 to i64
  %t70 = mul i64 %t69, 8
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  store i32 %t72, ptr %v51, align 4
  %t73 = load ptr, ptr %v50, align 8
  %t74 = icmp ne ptr %t73, null
  br i1 %t74, label %L19, label %L20
L19:
  %t75 = getelementptr inbounds i8, ptr %t73, i64 -8
  %t76 = load i64, ptr %t75, align 8
  store i64 %t76, ptr %m4, align 8
  br label %L21
L21:
  %t77 = load i64, ptr %m4, align 8
  %t78 = icmp ne i64 %t77, 0
  br i1 %t78, label %L22, label %L23
L22:
  %t79 = sub i64 %t77, 1
  store i64 %t79, ptr %m4, align 8
  %t80 = getelementptr inbounds [8 x i8], ptr %t73, i64 %t79
  call void @"??1Counted@@QEAA@XZ"(ptr %t80)
  br label %L21
L23:
  %t81 = mul i64 %t76, 8
  %t82 = add i64 %t81, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t75, i64 %t82)
  br label %L20
L20:
  store ptr null, ptr %v52, align 8
  %t83 = load ptr, ptr %v52, align 8
  %t84 = icmp ne ptr %t83, null
  br i1 %t84, label %L24, label %L25
L24:
  %t85 = getelementptr inbounds i8, ptr %t83, i64 -8
  %t86 = load i64, ptr %t85, align 8
  store i64 %t86, ptr %m5, align 8
  br label %L26
L26:
  %t87 = load i64, ptr %m5, align 8
  %t88 = icmp ne i64 %t87, 0
  br i1 %t88, label %L27, label %L28
L27:
  %t89 = sub i64 %t87, 1
  store i64 %t89, ptr %m5, align 8
  %t90 = getelementptr inbounds [4 x i8], ptr %t83, i64 %t89
  call void @"??1Counted@@QEAA@XZ"(ptr %t90)
  br label %L26
L28:
  %t91 = mul i64 %t86, 4
  %t92 = add i64 %t91, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t85, i64 %t92)
  br label %L25
L25:
  store i32 0, ptr %v53, align 4
  %t93 = call ptr @"??0Box@@QEAA@XZ"(ptr %v54)
  %t94 = sext i32 1 to i64
  %t95 = mul i64 %t94, 8
  %t96 = getelementptr inbounds i8, ptr %v54, i64 %t95
  %t97 = load i32, ptr %t96, align 4
  store i32 %t97, ptr %v53, align 4
  %t98 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @"??1Counted@@QEAA@XZ"(ptr %t98)
  call void @"??1Counted@@QEAA@XZ"(ptr %v54)
  %t99 = load i32, ptr %v45, align 4
  %t100 = load i32, ptr %v47, align 4
  %t101 = mul nsw i32 %t100, 100
  %t102 = add nsw i32 %t99, %t101
  %t103 = load i32, ptr %v49, align 4
  %t104 = add nsw i32 %t102, %t103
  %t105 = load i32, ptr %v51, align 4
  %t106 = mul nsw i32 %t105, 1000
  %t107 = add nsw i32 %t104, %t106
  %t108 = load i32, ptr @"?g_ended@@3HA", align 4
  %t109 = mul nsw i32 %t108, 10000
  %t110 = add nsw i32 %t107, %t109
  %t111 = load i32, ptr %v53, align 4
  %t112 = mul nsw i32 %t111, 1000000
  %t113 = add nsw i32 %t110, %t112
  ret i32 %t113
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?g_made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?g_made@@3HA", align 4
  %t4 = load i32, ptr @"?g_made@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?g_ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?g_ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Box@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Box@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

