target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?trace@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?take@@YAHH@Z"(i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  ret i32 %t0
}

define dso_local i32 @"?number@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  store i32 %a1, ptr %v81, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  store i8 0, ptr %m10, align 1
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [16 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %v84 = alloca i32, align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca ptr, align 8
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [16 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca ptr, align 8
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  store i32 0, ptr %v84, align 4
  %t0 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %v85, i32 3)
  %t1 = call ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v85)
  %t2 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m0)
  %t3 = call i32 @"?take@@YAHH@Z"(i32 %t2)
  %t4 = load i32, ptr %v84, align 4
  %t5 = call i32 @"?number@@YAHHH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v84, align 4
  %t6 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m1, i32 4)
  %t7 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m1)
  %t8 = call i32 @"?take@@YAHH@Z"(i32 %t7)
  %t9 = load i32, ptr %v84, align 4
  %t10 = call i32 @"?number@@YAHHH@Z"(i32 %t9, i32 %t8)
  store i32 %t10, ptr %v84, align 4
  %t11 = call ptr @"??0Held@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %v85)
  %t12 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m2)
  %t13 = call i32 @"?take@@YAHH@Z"(i32 %t12)
  %t14 = load i32, ptr %v84, align 4
  %t15 = call i32 @"?number@@YAHHH@Z"(i32 %t14, i32 %t13)
  store i32 %t15, ptr %v84, align 4
  %t16 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m3, i32 5)
  %t17 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m3)
  %t18 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m4, i32 6)
  %t19 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m4)
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v84, align 4
  %t22 = call i32 @"?number@@YAHHH@Z"(i32 %t21, i32 %t20)
  store i32 %t22, ptr %v84, align 4
  %t23 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m5, i32 7)
  %t24 = call ptr @"??BByValue@@SAPEAH_VU0@@Z"(ptr %m5)
  %t25 = load i32, ptr %t24, align 4
  %t26 = load i32, ptr %v84, align 4
  %t27 = call i32 @"?number@@YAHHH@Z"(i32 %t26, i32 %t25)
  store i32 %t27, ptr %v84, align 4
  %t28 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m6, i32 1)
  %t29 = call zeroext i1 @"??BByValue@@SA_N_VU0@@Z"(ptr %m6)
  br i1 %t29, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t30 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t31 = load i32, ptr %v84, align 4
  %t32 = call i32 @"?number@@YAHHH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v84, align 4
  %t33 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m7, i32 2)
  %t34 = call zeroext i1 @"??BByValue@@SA_N_VU0@@Z"(ptr %m7)
  br i1 %t34, label %L4, label %L5
L4:
  %t35 = load i32, ptr %v84, align 4
  %t36 = add nsw i32 %t35, 3
  store i32 %t36, ptr %v84, align 4
  br label %L5
L5:
  %t37 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m8, i32 0)
  %t38 = call zeroext i1 @"??BByValue@@SA_N_VU0@@Z"(ptr %m8)
  br i1 %t38, label %L7, label %L6
L6:
  %t39 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m9, i32 3)
  store i8 1, ptr %m10, align 1
  store i8 0, ptr %m10, align 1
  %t40 = call zeroext i1 @"??BByValue@@SA_N_VU0@@Z"(ptr %m9)
  br label %L7
L7:
  %t41 = phi i1 [ true, %L5 ], [ %t40, %L6 ]
  %t42 = zext i1 %t41 to i32
  %t43 = load i32, ptr %v84, align 4
  %t44 = call i32 @"?number@@YAHHH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v84, align 4
  %t45 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t46 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m11, i32 8)
  %t47 = call i32 @"??BByValue@@SAH_VU0@@Z"(ptr %m11)
  store i32 %t47, ptr %t45, align 4
  store ptr %t45, ptr %v86, align 8
  %t48 = load ptr, ptr %v86, align 8
  %t49 = load i32, ptr %t48, align 4
  %t50 = load i32, ptr %v84, align 4
  %t51 = call i32 @"?number@@YAHHH@Z"(i32 %t50, i32 %t49)
  store i32 %t51, ptr %v84, align 4
  %t52 = load ptr, ptr %v86, align 8
  %t53 = icmp ne ptr %t52, null
  br i1 %t53, label %L8, label %L9
L8:
  call void @"??3@YAXPEAX_K@Z"(ptr %t52, i64 4)
  br label %L9
L9:
  %t54 = call ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %m12, ptr %v85)
  call void @"??BByValue@@SA?AUOther@@_VU0@@Z"(ptr sret([4 x i8]) align 4 %v87, ptr %m12)
  %t55 = call ptr @"??0ByValue@@QEAA@H@Z"(ptr %m13, i32 9)
  call void @"??BByValue@@SA?AUOther@@_VU0@@Z"(ptr sret([4 x i8]) align 4 %v88, ptr %m13)
  %t56 = load i32, ptr %v87, align 4
  %t57 = load i32, ptr %v88, align 4
  %t58 = add nsw i32 %t56, %t57
  %t59 = load i32, ptr %v84, align 4
  %t60 = call i32 @"?number@@YAHHH@Z"(i32 %t59, i32 %t58)
  store i32 %t60, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 4, i1 false)
  store i32 1, ptr %v89, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store i32 2, ptr %v90, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  store i32 3, ptr %v91, align 4
  %t61 = getelementptr inbounds i8, ptr %v91, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t61, i8 0, i64 12, i1 false)
  %t62 = call i32 @"??$?BAEAUDeduced@@@Deduced@@SAH_VAEAU0@@Z"(ptr %v89)
  %t63 = call i32 @"?take@@YAHH@Z"(i32 %t62)
  %t64 = call i32 @"??$?BAEBUDeduced@@@Deduced@@SAH_VAEBU0@@Z"(ptr %v90)
  %t65 = call i32 @"?take@@YAHH@Z"(i32 %t64)
  %t66 = add nsw i32 %t63, %t65
  %t67 = call i32 @"??$?BAEAUWider@@@Deduced@@SAH_VAEAUWider@@@Z"(ptr %v91)
  %t68 = call i32 @"?take@@YAHH@Z"(i32 %t67)
  %t69 = add nsw i32 %t66, %t68
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 4, ptr %m14, align 4
  %t70 = getelementptr inbounds i8, ptr %m14, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t70, i8 0, i64 12, i1 false)
  %t71 = call i32 @"??$?BUWider@@@Deduced@@SAH_V$$QEAUWider@@@Z"(ptr %m14)
  %t72 = call i32 @"?take@@YAHH@Z"(i32 %t71)
  %t73 = add nsw i32 %t69, %t72
  %t74 = load i32, ptr %v84, align 4
  %t75 = call i32 @"?number@@YAHHH@Z"(i32 %t74, i32 %t73)
  store i32 %t75, ptr %v84, align 4
  call void @"??$?BAEAUWider@@@Deduced@@SA?AUOther@@_VAEAUWider@@@Z"(ptr sret([4 x i8]) align 4 %v92, ptr %v91)
  call void @"??$?BAEAUDeduced@@@Deduced@@SA?AUOther@@_VAEAU0@@Z"(ptr sret([4 x i8]) align 4 %v93, ptr %v89)
  %t76 = load i32, ptr %v92, align 4
  %t77 = mul nsw i32 %t76, 3
  %t78 = load i32, ptr %v93, align 4
  %t79 = add nsw i32 %t77, %t78
  %t80 = load i32, ptr %v84, align 4
  %t81 = call i32 @"?number@@YAHHH@Z"(i32 %t80, i32 %t79)
  store i32 %t81, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  store i32 5, ptr %v94, align 4
  %t82 = call ptr @"??$?BN@Same@@SAPEAN_VAEBU0@@Z"(ptr %v94)
  store ptr %t82, ptr %v95, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m15, ptr align 4 %v94, i64 4, i1 false)
  %t83 = load i32, ptr %m15, align 4
  %t84 = call i32 @"??$?BUSame@@@Same@@SAH_VU0@@Z"(i32 %t83)
  %t85 = load ptr, ptr %v95, align 8
  %t86 = load double, ptr %t85, align 8
  %t87 = fptosi double %t86 to i32
  %t88 = add nsw i32 %t84, %t87
  %t89 = load i32, ptr %v84, align 4
  %t90 = call i32 @"?number@@YAHHH@Z"(i32 %t89, i32 %t88)
  store i32 %t90, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 1, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 2, ptr %v97, align 4
  %t91 = call i32 @"??BWhich@@SAH_VAEAU0@@Z"(ptr %v96)
  %t92 = call i32 @"?take@@YAHH@Z"(i32 %t91)
  %t93 = call i32 @"??BWhich@@SAH_VAEBU0@@Z"(ptr %v97)
  %t94 = call i32 @"?take@@YAHH@Z"(i32 %t93)
  %t95 = mul nsw i32 %t94, 2
  %t96 = add nsw i32 %t92, %t95
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  store i32 3, ptr %m16, align 4
  %t97 = call i32 @"??BWhich@@SAH_V$$QEAU0@@Z"(ptr %m16)
  %t98 = call i32 @"?take@@YAHH@Z"(i32 %t97)
  %t99 = mul nsw i32 %t98, 3
  %t100 = add nsw i32 %t96, %t99
  %t101 = load i32, ptr %v84, align 4
  %t102 = call i32 @"?number@@YAHHH@Z"(i32 %t101, i32 %t100)
  store i32 %t102, ptr %v84, align 4
  %t103 = load i32, ptr %v84, align 4
  %t104 = mul nsw i32 %t103, 31
  %t105 = load i32, ptr @"?trace@@3HA", align 4
  %t106 = add nsw i32 %t104, %t105
  call void @"??1Held@@QEAA@XZ"(ptr %v85)
  ret i32 %t106
}

define linkonce_odr dso_local ptr @"??0ByValue@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = call ptr @"??0Held@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0ByValue@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?trace@@3HA", align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?trace@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Held@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BByValue@@SAH_VU0@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"??1Held@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??BByValue@@SAH_VU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?trace@@3HA", align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"?trace@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Held@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BByValue@@SAPEAH_VU0@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?kept@?1???BByValue@@SAPEAH_VU1@@Z@4HA", align 4
  call void @"??1Held@@QEAA@XZ"(ptr %a0)
  ret ptr @"?kept@?1???BByValue@@SAPEAH_VU1@@Z@4HA"
}

$"??BByValue@@SAPEAH_VU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BByValue@@SA_N_VU0@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 1
  call void @"??1Held@@QEAA@XZ"(ptr %a0)
  ret i1 %t2
}

$"??BByValue@@SA_N_VU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BByValue@@SA?AUOther@@_VU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50
  %t3 = call ptr @"??0Other@@QEAA@H@Z"(ptr %ret, i32 %t2)
  call void @"??1Held@@QEAA@XZ"(ptr %a0)
  ret void
}

$"??BByValue@@SA?AUOther@@_VU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BAEAUDeduced@@@Deduced@@SAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 4
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$?BAEAUDeduced@@@Deduced@@SAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BAEBUDeduced@@@Deduced@@SAH_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 4
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$?BAEBUDeduced@@@Deduced@@SAH_VAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BAEAUWider@@@Deduced@@SAH_VAEAUWider@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 16
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$?BAEAUWider@@@Deduced@@SAH_VAEAUWider@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BUWider@@@Deduced@@SAH_V$$QEAUWider@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 16
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$?BUWider@@@Deduced@@SAH_V$$QEAUWider@@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BAEAUWider@@@Deduced@@SA?AUOther@@_VAEAUWider@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 16
  %t4 = trunc i64 %t3 to i32
  %t5 = call ptr @"??0Other@@QEAA@H@Z"(ptr %ret, i32 %t4)
  ret void
}

$"??$?BAEAUWider@@@Deduced@@SA?AUOther@@_VAEAUWider@@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BAEAUDeduced@@@Deduced@@SA?AUOther@@_VAEAU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  %t5 = call ptr @"??0Other@@QEAA@H@Z"(ptr %ret, i32 %t4)
  ret void
}

$"??$?BAEAUDeduced@@@Deduced@@SA?AUOther@@_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?BN@Same@@SAPEAN_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = sitofp i32 %t2 to double
  store double %t3, ptr @"?kept@?1???$?BN@Same@@SAPEAN_VAEBU1@@Z@4NA", align 8
  ret ptr @"?kept@?1???$?BN@Same@@SAPEAN_VAEBU1@@Z@4NA"
}

$"??$?BN@Same@@SAPEAN_VAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BUSame@@@Same@@SAH_VU0@@Z"(i32 %a0) comdat {
L0:
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  ret i32 %t0
}

$"??$?BUSame@@@Same@@SAH_VU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BWhich@@SAH_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 200
  ret i32 %t2
}

$"??BWhich@@SAH_VAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BWhich@@SAH_VAEBU0@@Z"(ptr %a0) comdat {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BWhich@@SAH_VAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BWhich@@SAH_V$$QEAU0@@Z"(ptr %a0) comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??BWhich@@SAH_V$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Held@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?trace@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Held@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Held@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Other@@QEAA@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"?kept@?1???BByValue@@SAPEAH_VU1@@Z@4HA" = comdat any

@"?kept@?1???BByValue@@SAPEAH_VU1@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?kept@?1???$?BN@Same@@SAPEAN_VAEBU1@@Z@4NA" = comdat any

@"?kept@?1???$?BN@Same@@SAPEAN_VAEBU1@@Z@4NA" = linkonce_odr dso_local global double 0x0000000000000000, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

