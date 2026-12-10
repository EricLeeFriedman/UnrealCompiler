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
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store i64 %t1, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  %t9 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t8)
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v44, align 8
  %t11 = load ptr, ptr %v44, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %v44, align 8
  %t17 = load i32, ptr %v42, align 4
  %t18 = sub nsw i32 %t17, 1
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t16, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t15, %t23
  store i32 %t24, ptr %v45, align 4
  %t25 = load ptr, ptr %v44, align 8
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L4, label %L5
L4:
  %t27 = getelementptr inbounds i8, ptr %t25, i64 -8
  %t28 = load i64, ptr %t27, align 8
  store i64 %t28, ptr %m1, align 8
  br label %L6
L6:
  %t29 = load i64, ptr %m1, align 8
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %L7, label %L8
L7:
  %t31 = sub i64 %t29, 1
  store i64 %t31, ptr %m1, align 8
  %t32 = getelementptr inbounds [4 x i8], ptr %t25, i64 %t31
  call void @"??1Counted@@QEAA@XZ"(ptr %t32)
  br label %L6
L8:
  %t33 = mul i64 %t28, 4
  %t34 = add i64 %t33, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t27, i64 %t34)
  br label %L5
L5:
  %t35 = sext i32 3 to i64
  %t36 = mul i64 %t35, 8
  %t37 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t36)
  store i64 0, ptr %m2, align 8
  br label %L9
L9:
  %t38 = load i64, ptr %m2, align 8
  %t39 = icmp ult i64 %t38, %t35
  br i1 %t39, label %L10, label %L11
L10:
  %t40 = getelementptr inbounds [8 x i8], ptr %t37, i64 %t38
  store i32 7, ptr %t40, align 4
  %t41 = add i64 %t38, 1
  store i64 %t41, ptr %m2, align 8
  br label %L9
L11:
  store ptr %t37, ptr %v46, align 8
  %t42 = load ptr, ptr %v46, align 8
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  store i32 %t46, ptr %v47, align 4
  %t47 = load ptr, ptr %v46, align 8
  %t48 = icmp ne ptr %t47, null
  br i1 %t48, label %L12, label %L13
L12:
  call void @"??_V@YAXPEAX@Z"(ptr %t47)
  br label %L13
L13:
  %t49 = sext i32 4 to i64
  %t50 = mul i64 %t49, 8
  %t51 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t50)
  call void @llvm.memset.p0.i64(ptr align 1 %t51, i8 0, i64 %t50, i1 false)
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
  %t61 = mul i64 %t60, 8
  %t62 = add i64 %t61, 8
  %t63 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t62)
  store i64 %t60, ptr %t63, align 8
  %t64 = getelementptr inbounds i8, ptr %t63, i64 8
  store i64 0, ptr %m3, align 8
  br label %L16
L16:
  %t65 = load i64, ptr %m3, align 8
  %t66 = icmp ult i64 %t65, %t60
  br i1 %t66, label %L17, label %L18
L17:
  %t67 = getelementptr inbounds [8 x i8], ptr %t64, i64 %t65
  %t68 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t67)
  %t69 = add i64 %t65, 1
  store i64 %t69, ptr %m3, align 8
  br label %L16
L18:
  store ptr %t64, ptr %v50, align 8
  %t70 = load ptr, ptr %v50, align 8
  %t71 = sext i32 1 to i64
  %t72 = mul i64 %t71, 8
  %t73 = getelementptr inbounds i8, ptr %t70, i64 %t72
  %t74 = load i32, ptr %t73, align 4
  store i32 %t74, ptr %v51, align 4
  %t75 = load ptr, ptr %v50, align 8
  %t76 = icmp ne ptr %t75, null
  br i1 %t76, label %L19, label %L20
L19:
  %t77 = getelementptr inbounds i8, ptr %t75, i64 -8
  %t78 = load i64, ptr %t77, align 8
  store i64 %t78, ptr %m4, align 8
  br label %L21
L21:
  %t79 = load i64, ptr %m4, align 8
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %L22, label %L23
L22:
  %t81 = sub i64 %t79, 1
  store i64 %t81, ptr %m4, align 8
  %t82 = getelementptr inbounds [8 x i8], ptr %t75, i64 %t81
  call void @"??1Counted@@QEAA@XZ"(ptr %t82)
  br label %L21
L23:
  %t83 = mul i64 %t78, 8
  %t84 = add i64 %t83, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t77, i64 %t84)
  br label %L20
L20:
  store ptr null, ptr %v52, align 8
  %t85 = load ptr, ptr %v52, align 8
  %t86 = icmp ne ptr %t85, null
  br i1 %t86, label %L24, label %L25
L24:
  %t87 = getelementptr inbounds i8, ptr %t85, i64 -8
  %t88 = load i64, ptr %t87, align 8
  store i64 %t88, ptr %m5, align 8
  br label %L26
L26:
  %t89 = load i64, ptr %m5, align 8
  %t90 = icmp ne i64 %t89, 0
  br i1 %t90, label %L27, label %L28
L27:
  %t91 = sub i64 %t89, 1
  store i64 %t91, ptr %m5, align 8
  %t92 = getelementptr inbounds [4 x i8], ptr %t85, i64 %t91
  call void @"??1Counted@@QEAA@XZ"(ptr %t92)
  br label %L26
L28:
  %t93 = mul i64 %t88, 4
  %t94 = add i64 %t93, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t87, i64 %t94)
  br label %L25
L25:
  store i32 0, ptr %v53, align 4
  %t95 = call ptr @"??0Box@@QEAA@XZ"(ptr %v54)
  %t96 = sext i32 1 to i64
  %t97 = mul i64 %t96, 8
  %t98 = getelementptr inbounds i8, ptr %v54, i64 %t97
  %t99 = load i32, ptr %t98, align 4
  store i32 %t99, ptr %v53, align 4
  %t100 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @"??1Counted@@QEAA@XZ"(ptr %t100)
  call void @"??1Counted@@QEAA@XZ"(ptr %v54)
  %t101 = load i32, ptr %v45, align 4
  %t102 = load i32, ptr %v47, align 4
  %t103 = mul nsw i32 %t102, 100
  %t104 = add nsw i32 %t101, %t103
  %t105 = load i32, ptr %v49, align 4
  %t106 = add nsw i32 %t104, %t105
  %t107 = load i32, ptr %v51, align 4
  %t108 = mul nsw i32 %t107, 1000
  %t109 = add nsw i32 %t106, %t108
  %t110 = load i32, ptr @"?g_ended@@3HA", align 4
  %t111 = mul nsw i32 %t110, 10000
  %t112 = add nsw i32 %t109, %t111
  %t113 = load i32, ptr %v53, align 4
  %t114 = mul nsw i32 %t113, 1000000
  %t115 = add nsw i32 %t112, %t114
  ret i32 %t115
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

