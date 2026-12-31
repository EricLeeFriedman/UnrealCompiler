target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local i8 @"?mkw@@YA?AUW@@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?look@@YAHAEBUP@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  call void @"?log@@YAXH@Z"(i32 50)
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?later@@YAH$$QEAUP@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  call void @"?log@@YAXH@Z"(i32 51)
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [8 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [8 x i8], align 4
  %v52 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca ptr, align 8
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca ptr, align 8
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca ptr, align 8
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca ptr, align 8
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca ptr, align 8
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  %v70 = alloca ptr, align 8
  %v71 = alloca [1 x i8], align 1
  %v72 = alloca [4 x i8], align 4
  store i32 0, ptr %v52, align 4
  %t0 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.53.0.guard")
  %t4 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v53 = getelementptr inbounds i8, ptr @"static.53.0", i64 0
  %t6 = call i8 @"?mkw@@YA?AUW@@XZ"()
  store i8 %t6, ptr %m0, align 1
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %m0, ptr sret([8 x i8]) align 4 @"static.53.0.rt1")
  %t7 = getelementptr inbounds i8, ptr @"static.53.0.rt1", i64 4
  store ptr %t7, ptr %v53, align 8
  %t8 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  %t9 = load i32, ptr %v52, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = load ptr, ptr @"static.53.0", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v52, align 4
  %t14 = call i8 @"?mkw@@YA?AUW@@XZ"()
  store i8 %t14, ptr %m2, align 1
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %m2, ptr sret([8 x i8]) align 4 %m1)
  %t15 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t15, ptr %v54, align 8
  call void @"?log@@YAXH@Z"(i32 60)
  %t16 = load i32, ptr %v52, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = load ptr, ptr %v54, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m1)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v55, ptr sret([8 x i8]) align 4 %m3)
  %t21 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr %t21, ptr %v56, align 8
  call void @"?log@@YAXH@Z"(i32 61)
  %t22 = load i32, ptr %v52, align 4
  %t23 = mul nsw i32 %t22, 3
  %t24 = load ptr, ptr %v56, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m3)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v57, ptr sret([8 x i8]) align 4 %m4)
  %t27 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t27, ptr %v58, align 8
  call void @"?log@@YAXH@Z"(i32 62)
  %t28 = load i32, ptr %v52, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = load ptr, ptr %v58, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  store i32 %t32, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m4)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v59, ptr sret([8 x i8]) align 4 %m5)
  %t33 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t33, ptr %v60, align 8
  call void @"?log@@YAXH@Z"(i32 63)
  %t34 = load i32, ptr %v52, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = load ptr, ptr %v60, align 8
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t35, %t37
  store i32 %t38, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m5)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v61, ptr sret([8 x i8]) align 4 %m7)
  %t39 = getelementptr inbounds i8, ptr %m7, i64 4
  %t40 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %m6, ptr %t39)
  store ptr %m6, ptr %v62, align 8
  call void @"??1Q@@QEAA@XZ"(ptr %m7)
  call void @"?log@@YAXH@Z"(i32 64)
  %t41 = load i32, ptr %v52, align 4
  %t42 = mul nsw i32 %t41, 3
  %t43 = load ptr, ptr %v62, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v52, align 4
  call void @"??1P@@QEAA@XZ"(ptr %m6)
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v63, ptr sret([8 x i8]) align 4 %m8)
  %t46 = getelementptr inbounds i8, ptr %m8, i64 4
  store ptr %t46, ptr %v64, align 8
  %t47 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 1, ptr %t47, align 4
  call void @"?log@@YAXH@Z"(i32 65)
  %t48 = load i32, ptr %v52, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = load ptr, ptr %v64, align 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t49, %t51
  store i32 %t52, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m8)
  %t53 = load i32, ptr %v52, align 4
  %t54 = mul nsw i32 %t53, 3
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m9)
  %t55 = getelementptr inbounds i8, ptr %m9, i64 4
  %t56 = call i32 @"?look@@YAHAEBUP@@@Z"(ptr %t55)
  %t57 = add nsw i32 %t54, %t56
  %t58 = call i8 @"?mkw@@YA?AUW@@XZ"()
  store i8 %t58, ptr %m10, align 1
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %m10, ptr sret([8 x i8]) align 4 %m11)
  %t59 = getelementptr inbounds i8, ptr %m11, i64 4
  %t60 = call i32 @"?later@@YAH$$QEAUP@@@Z"(ptr %t59)
  %t61 = add nsw i32 %t57, %t60
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m12)
  %t62 = getelementptr inbounds i8, ptr %m12, i64 4
  %t63 = call i32 @"?look@@YAHAEBUP@@@Z"(ptr %t62)
  %t64 = add nsw i32 %t61, %t63
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m13)
  %t65 = getelementptr inbounds i8, ptr %m13, i64 4
  %t66 = call i32 @"?look@@YAHAEBUP@@@Z"(ptr %t65)
  %t67 = add nsw i32 %t64, %t66
  store i32 %t67, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m13)
  call void @"??1Q@@QEAA@XZ"(ptr %m12)
  call void @"??1Q@@QEAA@XZ"(ptr %m11)
  call void @"??1Q@@QEAA@XZ"(ptr %m9)
  call void @"?log@@YAXH@Z"(i32 66)
  call void @"??BX@@QEAA?AUB@@XZ"(ptr %v66, ptr sret([16 x i8]) align 8 %m14)
  %t68 = load ptr, ptr %m14, align 8
  %t69 = getelementptr inbounds i8, ptr %t68, i64 4
  %t70 = load i32, ptr %t69, align 4
  %t71 = sext i32 %t70 to i64
  %t72 = getelementptr inbounds i8, ptr %m14, i64 %t71
  store ptr %t72, ptr %v67, align 8
  call void @"?log@@YAXH@Z"(i32 67)
  %t73 = load i32, ptr %v52, align 4
  %t74 = mul nsw i32 %t73, 3
  %t75 = load ptr, ptr %v67, align 8
  %t76 = load i32, ptr %t75, align 4
  %t77 = add nsw i32 %t74, %t76
  store i32 %t77, ptr %v52, align 4
  call void @"??1B@@QEAA@XZ"(ptr %m14)
  %t78 = getelementptr inbounds i8, ptr %m14, i64 8
  call void @"??1P@@QEAA@XZ"(ptr %t78)
  %t79 = load i32, ptr %v52, align 4
  %t80 = mul nsw i32 %t79, 3
  call void @"??BX@@QEAA?AUB@@XZ"(ptr %v68, ptr sret([16 x i8]) align 8 %m15)
  %t81 = load ptr, ptr %m15, align 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 4
  %t83 = load i32, ptr %t82, align 4
  %t84 = sext i32 %t83 to i64
  %t85 = getelementptr inbounds i8, ptr %m15, i64 %t84
  %t86 = call i32 @"?look@@YAHAEBUP@@@Z"(ptr %t85)
  %t87 = add nsw i32 %t80, %t86
  store i32 %t87, ptr %v52, align 4
  call void @"??1B@@QEAA@XZ"(ptr %m15)
  %t88 = getelementptr inbounds i8, ptr %m15, i64 8
  call void @"??1P@@QEAA@XZ"(ptr %t88)
  call void @"?log@@YAXH@Z"(i32 68)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v69, ptr sret([8 x i8]) align 4 %m16)
  store ptr %m16, ptr %v70, align 8
  call void @"?log@@YAXH@Z"(i32 69)
  %t89 = load i32, ptr %v52, align 4
  %t90 = mul nsw i32 %t89, 3
  %t91 = load ptr, ptr %v70, align 8
  %t92 = load i32, ptr %t91, align 4
  %t93 = add nsw i32 %t90, %t92
  store i32 %t93, ptr %v52, align 4
  call void @"??1Q@@QEAA@XZ"(ptr %m16)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v71, ptr sret([8 x i8]) align 4 %m17)
  %t94 = getelementptr inbounds i8, ptr %m17, i64 4
  %t95 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %v72, ptr %t94)
  call void @"??1Q@@QEAA@XZ"(ptr %m17)
  call void @"?log@@YAXH@Z"(i32 70)
  %t96 = load i32, ptr %v52, align 4
  %t97 = mul nsw i32 %t96, 3
  %t98 = load i32, ptr %v72, align 4
  %t99 = add nsw i32 %t97, %t98
  store i32 %t99, ptr %v52, align 4
  call void @"??1P@@QEAA@XZ"(ptr %v72)
  %t100 = load i32, ptr @"?h@@3HA", align 4
  %t101 = load i32, ptr %v52, align 4
  %t102 = add nsw i32 %t100, %t101
  ret i32 %t102
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Q@@QEAA@XZ"(ptr @"static.53.0.rt1")
  ret void
}

define linkonce_odr dso_local void @"??BW@@QEAA?AUQ@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr %ret, i32 6)
  ret void
}

$"??BW@@QEAA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?log@@YAXH@Z"(i32 40)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1P@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??1Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 20)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0P@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 30, %t1
  call void @"?log@@YAXH@Z"(i32 %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??BX@@QEAA?AUB@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %ret, i32 7, i32 1)
  ret void
}

$"??BX@@QEAA?AUB@@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?log@@YAXH@Z"(i32 41)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load i32, ptr %v28, align 4
  %t4 = call ptr @"??0P@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Q@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = load i32, ptr %v33, align 4
  %t4 = call ptr @"??0P@@QEAA@H@Z"(ptr %t2, i32 %t3)
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?log@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.53.0" = internal global ptr null, align 8

@"static.53.0.guard" = internal global i32 0, align 4

@"static.53.0.rt1" = internal global [8 x i8] zeroinitializer, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

