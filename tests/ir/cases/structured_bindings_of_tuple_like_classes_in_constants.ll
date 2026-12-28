target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %v153 = alloca i32, align 4
  %v154 = alloca i32, align 4
  %v155 = alloca i32, align 4
  %v156 = alloca i32, align 4
  %v157 = alloca i32, align 4
  %v158 = alloca i32, align 4
  %v159 = alloca [2 x [1 x i32]], align 4
  %v160 = alloca [1 x i32], align 4
  %v161 = alloca ptr, align 8
  %v162 = alloca [2 x [2 x [4 x i8]]], align 4
  %v163 = alloca [2 x [4 x i8]], align 4
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v167 = alloca ptr, align 8
  %v168 = alloca ptr, align 8
  store i32 91352, ptr %v153, align 4
  store i32 7241, ptr %v154, align 4
  store i32 6, ptr %v155, align 4
  store i32 39, ptr %v156, align 4
  store i32 1324, ptr %v157, align 4
  store i32 4859, ptr %v158, align 4
  %t0 = trunc i64 7241 to i32
  %t1 = load i32, ptr %v158, align 4
  %t2 = load i32, ptr %v157, align 4
  %t3 = load i32, ptr %v156, align 4
  %t4 = load i32, ptr %v155, align 4
  %t5 = load i32, ptr %v154, align 4
  %t6 = load i32, ptr %v153, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t6, i32 %t5, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  %t8 = call i32 @"?values@@YAHXZ"()
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t8)
  %t10 = call i32 @"?refs@@YAHXZ"()
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t10)
  %t12 = call i32 @"?bound@@YAHXZ"()
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t12)
  %t14 = call i32 @"?loops@@YAHXZ"()
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t14)
  call void @llvm.memset.p0.i64(ptr align 4 %v159, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v159, i8 0, i64 4, i1 false)
  store i32 7, ptr %v159, align 4
  %t16 = getelementptr inbounds i8, ptr %v159, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t16, i8 0, i64 4, i1 false)
  store i32 9, ptr %t16, align 4
  store ptr %v159, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v159, i64 8
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v160, ptr align 4 %t21, i64 4, i1 false)
  store ptr %v160, ptr %v161, align 8
  %t22 = load ptr, ptr %v161, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %t22, align 4
  %t25 = load ptr, ptr %v161, align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t26)
  br label %L3
L3:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  store ptr %t29, ptr %m0, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v162, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v162, i8 0, i64 8, i1 false)
  %t30 = call ptr @"??0S@@QEAA@H@Z"(ptr %v162, i32 1)
  %t31 = getelementptr inbounds i8, ptr %v162, i64 4
  %t32 = call ptr @"??0S@@QEAA@H@Z"(ptr %t31, i32 2)
  %t33 = getelementptr inbounds i8, ptr %v162, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t33, i8 0, i64 8, i1 false)
  %t34 = call ptr @"??0S@@QEAA@H@Z"(ptr %t33, i32 3)
  %t35 = getelementptr inbounds i8, ptr %t33, i64 4
  %t36 = call ptr @"??0S@@QEAA@H@Z"(ptr %t35, i32 4)
  store ptr %v162, ptr %m2, align 8
  %t37 = getelementptr inbounds i8, ptr %v162, i64 16
  store ptr %t37, ptr %m3, align 8
  br label %L5
L5:
  %t38 = load ptr, ptr %m2, align 8
  %t39 = load ptr, ptr %m3, align 8
  %t40 = icmp ne ptr %t38, %t39
  br i1 %t40, label %L6, label %L8
L6:
  %t41 = load ptr, ptr %m2, align 8
  %t42 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v163, ptr %t41)
  %t43 = getelementptr inbounds i8, ptr %v163, i64 4
  %t44 = getelementptr inbounds i8, ptr %t41, i64 4
  %t45 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t43, ptr %t44)
  store ptr %v163, ptr %v164, align 8
  %t46 = getelementptr inbounds i8, ptr %v163, i64 4
  store ptr %t46, ptr %v165, align 8
  %t47 = load ptr, ptr %v165, align 8
  %t48 = load i32, ptr %t47, align 4
  %t49 = load ptr, ptr %v164, align 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t50, i32 %t48)
  %t52 = getelementptr inbounds i8, ptr %v163, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t52)
  call void @"??1S@@QEAA@XZ"(ptr %v163)
  br label %L7
L7:
  %t53 = load ptr, ptr %m2, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 8
  store ptr %t54, ptr %m2, align 8
  br label %L5
L8:
  %t55 = load atomic i32, ptr @"static.166.0.guard" unordered, align 4
  %t56 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t57 = load i32, ptr %t56, align 4
  %t58 = icmp sgt i32 %t55, %t57
  br i1 %t58, label %L9, label %L11
L9:
  call void @_Init_thread_header(ptr @"static.166.0.guard")
  %t59 = load atomic i32, ptr @"static.166.0.guard" unordered, align 4
  %t60 = icmp eq i32 %t59, -1
  br i1 %t60, label %L10, label %L11
L10:
  %v166 = getelementptr inbounds i8, ptr @"static.166.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 @"static.166.0.rt1", i8 0, i64 8, i1 false)
  store i32 5, ptr @"static.166.0.rt1", align 4
  %t61 = getelementptr inbounds i8, ptr @"static.166.0.rt1", i64 4
  %t62 = call ptr @"??0S@@QEAA@H@Z"(ptr %t61, i32 1)
  store ptr @"static.166.0.rt1", ptr %v166, align 8
  %t63 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.166.0.guard")
  br label %L11
L11:
  %t64 = load atomic i32, ptr @"static.166.0.guard0" unordered, align 4
  %t65 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t66 = load i32, ptr %t65, align 4
  %t67 = icmp sgt i32 %t64, %t66
  br i1 %t67, label %L12, label %L14
L12:
  call void @_Init_thread_header(ptr @"static.166.0.guard0")
  %t68 = load atomic i32, ptr @"static.166.0.guard0" unordered, align 4
  %t69 = icmp eq i32 %t68, -1
  br i1 %t69, label %L13, label %L14
L13:
  %t70 = load ptr, ptr @"static.166.0", align 8
  %t71 = load i32, ptr %t70, align 4
  store i32 %t71, ptr %m4, align 4
  %t72 = getelementptr inbounds i8, ptr %m4, i64 4
  %t73 = getelementptr inbounds i8, ptr %t70, i64 4
  %t74 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t72, ptr %t73)
  %t75 = call i32 @"??$get@$0A@@N@@YA?A_PUByValue@0@@Z"(ptr %m4)
  store i32 %t75, ptr @"static.166.0.got0", align 4
  store ptr @"static.166.0.got0", ptr @"static.166.0.ptr0", align 8
  %t76 = load ptr, ptr @"static.166.0", align 8
  %t77 = load i32, ptr %t76, align 4
  store i32 %t77, ptr %m5, align 4
  %t78 = getelementptr inbounds i8, ptr %m5, i64 4
  %t79 = getelementptr inbounds i8, ptr %t76, i64 4
  %t80 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t78, ptr %t79)
  call void @"??$get@$00@N@@YA?A_PUByValue@0@@Z"(ptr sret([4 x i8]) align 4 @"static.166.0.got1", ptr %m5)
  %t81 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"static.166.0.got1", ptr @"static.166.0.ptr1", align 8
  call void @_Init_thread_footer(ptr @"static.166.0.guard0")
  br label %L14
L14:
  %t82 = load ptr, ptr @"static.166.0.ptr0", align 8
  store ptr %t82, ptr %v167, align 8
  %t83 = load ptr, ptr @"static.166.0.ptr1", align 8
  store ptr %t83, ptr %v168, align 8
  %t84 = load ptr, ptr %v168, align 8
  %t85 = load i32, ptr %t84, align 4
  %t86 = load ptr, ptr %v167, align 8
  %t87 = load i32, ptr %t86, align 4
  %t88 = sext i32 0 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %v159, i64 %t89
  %t91 = sext i32 0 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr %t90, i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t94, i32 %t87, i32 %t85)
  %t96 = getelementptr inbounds i8, ptr %v162, i64 8
  %t97 = getelementptr inbounds i8, ptr %t96, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t97)
  call void @"??1S@@QEAA@XZ"(ptr %t96)
  %t98 = getelementptr inbounds i8, ptr %v162, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t98)
  call void @"??1S@@QEAA@XZ"(ptr %v162)
  ret i32 0
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.166.0.rt1", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1S@@QEAA@XZ"(ptr @"static.166.0.got1")
  ret void
}

define linkonce_odr dso_local i32 @"?values@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [8 x i8], align 4
  %v95 = alloca [8 x i8], align 4
  %v96 = alloca [8 x i8], align 4
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 8, i1 false)
  store i32 5, ptr %v95, align 4
  %t0 = getelementptr inbounds i8, ptr %v95, i64 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %v96, align 4
  %t3 = getelementptr inbounds i8, ptr %v96, i64 4
  %t4 = getelementptr inbounds i8, ptr %v95, i64 4
  %t5 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = load i32, ptr %v96, align 4
  store i32 %t6, ptr %m1, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 4
  %t8 = getelementptr inbounds i8, ptr %v96, i64 4
  %t9 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = call i32 @"??$get@$0A@@N@@YA?A_PUByValue@0@@Z"(ptr %m1)
  store i32 %t10, ptr %m0, align 4
  store ptr %m0, ptr %v97, align 8
  %t11 = load i32, ptr %v96, align 4
  store i32 %t11, ptr %m3, align 4
  %t12 = getelementptr inbounds i8, ptr %m3, i64 4
  %t13 = getelementptr inbounds i8, ptr %v96, i64 4
  %t14 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t12, ptr %t13)
  call void @"??$get@$00@N@@YA?A_PUByValue@0@@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %m3)
  store ptr %m2, ptr %v98, align 8
  store ptr %v95, ptr %v99, align 8
  %t15 = load ptr, ptr %v99, align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %m5, align 4
  %t17 = getelementptr inbounds i8, ptr %m5, i64 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 4
  %t19 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t17, ptr %t18)
  %t20 = call i32 @"??$get@$0A@@N@@YA?A_PUByValue@0@@Z"(ptr %m5)
  store i32 %t20, ptr %m4, align 4
  store ptr %m4, ptr %v100, align 8
  %t21 = load ptr, ptr %v99, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %m7, align 4
  %t23 = getelementptr inbounds i8, ptr %m7, i64 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t23, ptr %t24)
  call void @"??$get@$00@N@@YA?A_PUByValue@0@@Z"(ptr sret([4 x i8]) align 4 %m6, ptr %m7)
  store ptr %m6, ptr %v101, align 8
  store ptr %v95, ptr %v102, align 8
  %t26 = load ptr, ptr %v102, align 8
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %m9, align 4
  %t28 = getelementptr inbounds i8, ptr %m9, i64 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 4
  %t30 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t28, ptr %t29)
  %t31 = call i32 @"??$get@$0A@@N@@YA?A_PUByValue@0@@Z"(ptr %m9)
  store i32 %t31, ptr %m8, align 4
  store ptr %m8, ptr %v103, align 8
  %t32 = load ptr, ptr %v102, align 8
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr %m11, align 4
  %t34 = getelementptr inbounds i8, ptr %m11, i64 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 4
  %t36 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t34, ptr %t35)
  call void @"??$get@$00@N@@YA?A_PUByValue@0@@Z"(ptr sret([4 x i8]) align 4 %m10, ptr %m11)
  store ptr %m10, ptr %v104, align 8
  %t37 = load ptr, ptr %v97, align 8
  store i32 9, ptr %t37, align 4
  %t38 = load ptr, ptr %v97, align 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 %t39, 10000
  %t41 = load ptr, ptr %v98, align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t40, %t43
  %t45 = load ptr, ptr %v101, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 10
  %t48 = add nsw i32 %t44, %t47
  %t49 = load ptr, ptr %v104, align 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t48, %t50
  %t52 = load ptr, ptr %v100, align 8
  %t53 = load i32, ptr %t52, align 4
  %t54 = add nsw i32 %t51, %t53
  %t55 = load ptr, ptr %v103, align 8
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t54, %t56
  call void @"??1S@@QEAA@XZ"(ptr %m10)
  call void @"??1S@@QEAA@XZ"(ptr %m6)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  %t58 = getelementptr inbounds i8, ptr %v96, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t58)
  %t59 = getelementptr inbounds i8, ptr %v95, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t59)
  ret i32 %t57
}

$"?values@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?refs@@YAHXZ"() comdat {
L0:
  %v106 = alloca [8 x i8], align 4
  %v107 = alloca ptr, align 8
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 4
  %v114 = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 8, i1 false)
  store i32 5, ptr %v106, align 4
  %t0 = getelementptr inbounds i8, ptr %v106, i64 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %t0, i32 1)
  store ptr %v106, ptr %v107, align 8
  %t2 = load ptr, ptr %v107, align 8
  %t3 = call ptr @"??$get@$0A@@Refs@N@@QEAAAEA_PXZ"(ptr %t2)
  store ptr %t3, ptr %v108, align 8
  %t4 = load ptr, ptr %v107, align 8
  %t5 = call ptr @"??$get@$00@Refs@N@@QEAAAEA_PXZ"(ptr %t4)
  store ptr %t5, ptr %v109, align 8
  %t6 = load ptr, ptr %v108, align 8
  store i32 7, ptr %t6, align 4
  %t7 = load ptr, ptr %v109, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 20
  store i32 %t9, ptr %t7, align 4
  store ptr %v106, ptr %v110, align 8
  %t10 = load ptr, ptr %v110, align 8
  %t11 = call ptr @"??$get@$0A@@Refs@N@@QEBAAEB_PXZ"(ptr %t10)
  store ptr %t11, ptr %v111, align 8
  %t12 = load ptr, ptr %v110, align 8
  %t13 = call ptr @"??$get@$00@Refs@N@@QEBAAEB_PXZ"(ptr %t12)
  store ptr %t13, ptr %v112, align 8
  %t14 = load i32, ptr %v106, align 4
  store i32 %t14, ptr %v113, align 4
  %t15 = getelementptr inbounds i8, ptr %v113, i64 4
  %t16 = getelementptr inbounds i8, ptr %v106, i64 4
  %t17 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t15, ptr %t16)
  %t18 = call ptr @"??$get@$0A@@Refs@N@@QEAAAEA_PXZ"(ptr %v113)
  store ptr %t18, ptr %v114, align 8
  %t19 = call ptr @"??$get@$00@Refs@N@@QEAAAEA_PXZ"(ptr %v113)
  store ptr %t19, ptr %v115, align 8
  %t20 = load ptr, ptr %v114, align 8
  store i32 1, ptr %t20, align 4
  %t21 = load ptr, ptr %v115, align 8
  store i32 2, ptr %t21, align 4
  %t22 = load i32, ptr %v106, align 4
  %t23 = mul nsw i32 %t22, 1000
  %t24 = getelementptr inbounds i8, ptr %v106, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v111, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  %t31 = load ptr, ptr %v112, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = load ptr, ptr %v114, align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = load ptr, ptr %v115, align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = getelementptr inbounds i8, ptr %v113, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t40)
  %t41 = getelementptr inbounds i8, ptr %v106, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t41)
  ret i32 %t39
}

$"?refs@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca [4 x i8], align 4
  %v119 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v117, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %v117, i32 4)
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v118, ptr %v117)
  call void @"??$get@$0A@@N@@YA?AUS@@AEBUBound@0@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v118)
  store ptr %m0, ptr %v119, align 8
  %t2 = load ptr, ptr %v119, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  call void @"??1S@@QEAA@XZ"(ptr %v118)
  call void @"??1S@@QEAA@XZ"(ptr %v117)
  ret i32 %t3
}

$"?bound@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?loops@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v139 = alloca [2 x [8 x i8]], align 4
  %v140 = alloca i32, align 4
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca [8 x i8], align 4
  %v145 = alloca ptr, align 8
  %v146 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v139, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v139, i8 0, i64 8, i1 false)
  store i32 1, ptr %v139, align 4
  %t0 = getelementptr inbounds i8, ptr %v139, i64 4
  %t1 = call ptr @"??0S@@QEAA@H@Z"(ptr %t0, i32 2)
  %t2 = getelementptr inbounds i8, ptr %v139, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %t3, i32 4)
  store i32 0, ptr %v140, align 4
  store ptr %v139, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v139, i64 16
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v141, align 8
  %t10 = load ptr, ptr %v141, align 8
  %t11 = call ptr @"??$get@$0A@@Refs@N@@QEAAAEA_PXZ"(ptr %t10)
  store ptr %t11, ptr %v142, align 8
  %t12 = load ptr, ptr %v141, align 8
  %t13 = call ptr @"??$get@$00@Refs@N@@QEAAAEA_PXZ"(ptr %t12)
  store ptr %t13, ptr %v143, align 8
  %t14 = load ptr, ptr %v142, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = load i32, ptr %v140, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load ptr, ptr %v142, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = load ptr, ptr %v143, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %v140, align 4
  br label %L3
L3:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  store ptr %t26, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v139, ptr %m2, align 8
  %t27 = getelementptr inbounds i8, ptr %v139, i64 16
  store ptr %t27, ptr %m3, align 8
  br label %L5
L5:
  %t28 = load ptr, ptr %m2, align 8
  %t29 = load ptr, ptr %m3, align 8
  %t30 = icmp ne ptr %t28, %t29
  br i1 %t30, label %L6, label %L8
L6:
  %t31 = load ptr, ptr %m2, align 8
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %v144, align 4
  %t33 = getelementptr inbounds i8, ptr %v144, i64 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 4
  %t35 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t33, ptr %t34)
  %t36 = call ptr @"??$get@$0A@@Refs@N@@QEAAAEA_PXZ"(ptr %v144)
  store ptr %t36, ptr %v145, align 8
  %t37 = call ptr @"??$get@$00@Refs@N@@QEAAAEA_PXZ"(ptr %v144)
  store ptr %t37, ptr %v146, align 8
  %t38 = load i32, ptr %v140, align 4
  %t39 = mul nsw i32 %t38, 10
  %t40 = load ptr, ptr %v145, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t39, %t41
  %t43 = load ptr, ptr %v146, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v140, align 4
  %t46 = getelementptr inbounds i8, ptr %v144, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t46)
  br label %L7
L7:
  %t47 = load ptr, ptr %m2, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 8
  store ptr %t48, ptr %m2, align 8
  br label %L5
L8:
  %t49 = load i32, ptr %v140, align 4
  %t50 = getelementptr inbounds i8, ptr %v139, i64 8
  %t51 = getelementptr inbounds i8, ptr %t50, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t51)
  %t52 = getelementptr inbounds i8, ptr %v139, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t52)
  ret i32 %t49
}

$"?loops@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 100, %t6
  call void @"?said@@YAXH@Z"(i32 %t7)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 300, %t1
  call void @"?said@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %v32, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 200, %t6
  call void @"?said@@YAXH@Z"(i32 %t7)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0S@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@$0A@@N@@YA?A_PUByValue@0@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %a0, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t2)
  ret i32 %t1
}

$"??$get@$0A@@N@@YA?A_PUByValue@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$get@$00@N@@YA?A_PUByValue@0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %a0, i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??$get@$00@N@@YA?A_PUByValue@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@Refs@N@@QEAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$get@$0A@@Refs@N@@QEAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@Refs@N@@QEAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??$get@$00@Refs@N@@QEAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@Refs@N@@QEBAAEB_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$get@$0A@@Refs@N@@QEBAAEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@Refs@N@@QEBAAEB_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??$get@$00@Refs@N@@QEBAAEB_PXZ" = comdat any

define linkonce_odr dso_local void @"??$get@$0A@@N@@YA?AUS@@AEBUBound@0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$get@$0A@@N@@YA?AUS@@AEBUBound@0@@Z" = comdat any

define linkonce_odr dso_local void @"?said@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = call zeroext i1 @"?ce@@YA_NXZ"()
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v23, align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t2)
  br label %L2
L2:
  ret void
}

$"?said@@YAXH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ce@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?ce@@YA_NXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [22 x i8] c"%d %d %d %d %d %d %d|\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d|\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d|\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d|\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d|\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.6 = private unnamed_addr constant [7 x i8] c"%d %d \00", align 1

@.str.7 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.8 = private unnamed_addr constant [4 x i8] c"%d.\00", align 1

@"static.166.0" = internal global ptr null, align 8

@"static.166.0.guard" = internal global i32 0, align 4

@"static.166.0.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.166.0.guard0" = internal global i32 0, align 4

@"static.166.0.ptr0" = internal global ptr null, align 8

@"static.166.0.got0" = internal global [4 x i8] zeroinitializer, align 4

@"static.166.0.ptr1" = internal global ptr null, align 8

@"static.166.0.got1" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

