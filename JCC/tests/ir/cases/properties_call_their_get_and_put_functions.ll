target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

@"?s@S@@2HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load i32, ptr %v16, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_@@3HA", align 4
  ret void
}

define dso_local i32 @"?cbump@P@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?GetC@P@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?GetC@P@@QEBAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?taken@@YAHAEBUStr@@@Z"(ptr %a0) {
L0:
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?review_points@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v151 = alloca [8 x i8], align 4
  %v152 = alloca i32, align 4
  %v153 = alloca [4 x i8], align 4
  %v154 = alloca [4 x i8], align 4
  %v155 = alloca [4 x i8], align 4
  %v156 = alloca [16 x i8], align 8
  %v157 = alloca ptr, align 8
  %v158 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v151, i8 0, i64 8, i1 false)
  store i32 4, ptr %v151, align 4
  %t0 = getelementptr inbounds i8, ptr %v151, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?G@<unnamed-type-f>@Nest@@QEAAHXZ"(ptr %v151)
  %t2 = getelementptr inbounds i8, ptr %v151, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v152, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v153, i8 0, i64 4, i1 false)
  store i32 4, ptr %v153, align 4
  %t5 = call ptr @"??0Str@@QEAA@H@Z"(ptr %m0, i32 6)
  call void @"?S@Holds@@QEAAXAEBUStr@@@Z"(ptr %v153, ptr %m0)
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  %t6 = call ptr @"??0Str@@QEAA@H@Z"(ptr %m1, i32 7)
  call void @"?S@Holds@@QEAAXAEBUStr@@@Z"(ptr %v153, ptr %m1)
  call void @"??1Str@@QEAA@XZ"(ptr %m1)
  call void @"?G@Holds@@QEBA?AUStr@@XZ"(ptr %v153, ptr sret([4 x i8]) align 4 %m2)
  %t7 = call i32 @"?len@Str@@QEBAHXZ"(ptr %m2)
  call void @"?G@Holds@@QEBA?AUStr@@XZ"(ptr %v153, ptr sret([4 x i8]) align 4 %m3)
  %t8 = call i32 @"?taken@@YAHAEBUStr@@@Z"(ptr %m3)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v152, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v152, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %m3)
  call void @"??1Str@@QEAA@XZ"(ptr %m2)
  call void @"?G@Holds@@QEBA?AUStr@@XZ"(ptr %v153, ptr sret([4 x i8]) align 4 %v154)
  %t13 = load i32, ptr %v154, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = load i32, ptr %v152, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v152, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v155, i8 0, i64 4, i1 false)
  store i32 2, ptr %v155, align 4
  store i32 5, ptr %m4, align 4
  call void @"?pt@?$Ref@J@@QEAAXAEBJ@Z"(ptr %v155, ptr %m4)
  %t17 = call i32 @"?gt@?$Ref@J@@QEBAJXZ"(ptr %v155)
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %m5, align 4
  call void @"?pt@?$Ref@J@@QEAAXAEBJ@Z"(ptr %v155, ptr %m5)
  %t19 = call i32 @"?gt@?$Ref@J@@QEBAJXZ"(ptr %v155)
  %t20 = sub nsw i32 %t19, 1
  store i32 %t20, ptr %m6, align 4
  call void @"?pt@?$Ref@J@@QEAAXAEBJ@Z"(ptr %v155, ptr %m6)
  %t21 = call i32 @"?gt@?$Ref@J@@QEBAJXZ"(ptr %v155)
  %t22 = mul nsw i32 %t21, 3
  store i32 %t22, ptr %m7, align 4
  call void @"?pt@?$Ref@J@@QEAAXAEBJ@Z"(ptr %v155, ptr %m7)
  %t23 = call i32 @"?gt@?$Ref@J@@QEBAJXZ"(ptr %v155)
  %t24 = mul nsw i32 %t23, 10000
  %t25 = load i32, ptr %v152, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v152, align 4
  store ptr @"??_7Base@@6B@", ptr %v156, align 8
  store ptr @"??_7Over2@@6B@", ptr %v156, align 8
  %t27 = getelementptr inbounds i8, ptr %v156, i64 8
  store i32 1, ptr %t27, align 4
  store ptr %v156, ptr %v157, align 8
  %t28 = load ptr, ptr %v157, align 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds ptr, ptr %t29, i64 1
  %t31 = load ptr, ptr %t30, align 8
  call void %t31(ptr %t28, i32 6)
  %t32 = load ptr, ptr %v157, align 8
  %t33 = load ptr, ptr %t32, align 8
  %t34 = getelementptr inbounds ptr, ptr %t33, i64 0
  %t35 = load ptr, ptr %t34, align 8
  %t36 = call i32 %t35(ptr %t32)
  %t37 = mul nsw i32 %t36, 100000
  %t38 = call i32 @"?in@Over2@@QEAAHXZ"(ptr %v156)
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr %v152, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v152, align 4
  store i32 1, ptr %v158, align 4
  %t42 = trunc i64 4 to i32
  %t43 = load i32, ptr %v152, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v152, align 4
  %t45 = load i32, ptr %v152, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %v154)
  ret i32 %t45
}

define dso_local i32 @"?pointer_points@@YAHXZ"() {
L0:
  %v172 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v172, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v172, i8 0, i64 12, i1 false)
  store i32 1, ptr %v172, align 4
  %t0 = getelementptr inbounds i8, ptr %v172, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v172, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v172, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store i32 5, ptr %t6, align 4
  %t7 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t17, 10
  store i32 %t18, ptr %t16, align 4
  %t19 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, 1
  %t22 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  store i32 %t21, ptr %t22, align 4
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v172, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v172, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t27, %t31
  %t33 = call ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %v172)
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t32, %t37
  %t39 = call i32 @"?captured@Ptr@@QEAAHXZ"(ptr %v172)
  %t40 = mul nsw i32 %t39, 1000
  %t41 = add nsw i32 %t38, %t40
  ret i32 %t41
}

define dso_local i32 @"?bounds@@YAHXZ"() {
L0:
  %v187 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v187, i8 0, i64 20, i1 false)
  call void @"?PutX@Bounds@@QEAAXHHH@Z"(ptr %v187, i32 1, i32 2, i32 5)
  call void @"?PutX@Bounds@@QEAAXHHH@Z"(ptr %v187, i32 2, i32 1, i32 9)
  %t0 = call i32 @"?GetX@Bounds@@QEAAHHH@Z"(ptr %v187, i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?GetX@Bounds@@QEAAHHH@Z"(ptr %v187, i32 2, i32 1)
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 20 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %a0) {
L0:
  %v188 = alloca ptr, align 8
  store ptr %a0, ptr %v188, align 8
  call void @"?note@@YAXH@Z"(i32 7)
  %t0 = load ptr, ptr %v188, align 8
  ret ptr %t0
}

define dso_local i32 @"?idx@@YAHH@Z"(i32 %a0) {
L0:
  %v190 = alloca i32, align 4
  store i32 %a0, ptr %v190, align 4
  %t0 = load i32, ptr %v190, align 4
  call void @"?note@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v190, align 4
  ret i32 %t1
}

define dso_local i32 @"?val@@YAHXZ"() {
L0:
  call void @"?note@@YAXH@Z"(i32 8)
  ret i32 5
}

define dso_local i32 @"?take@@YAHH@Z"(i32 %a0) {
L0:
  %v193 = alloca i32, align 4
  store i32 %a0, ptr %v193, align 4
  %t0 = load i32, ptr %v193, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v196 = alloca [48 x i8], align 4
  %v197 = alloca i32, align 4
  %v198 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca [8 x i8], align 4
  %v201 = alloca [8 x i8], align 4
  %v202 = alloca [8 x i8], align 4
  %v203 = alloca ptr, align 8
  %v204 = alloca ptr, align 8
  %v205 = alloca [48 x i8], align 4
  %v206 = alloca [1 x i8], align 1
  %v207 = alloca [8 x i8], align 8
  %v208 = alloca ptr, align 8
  %v209 = alloca [4 x i8], align 4
  %v210 = alloca [4 x i8], align 4
  %v211 = alloca [4 x i8], align 2
  %v212 = alloca [4 x i8], align 4
  %v213 = alloca [2 x i8], align 2
  %v214 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v196, i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v196, i64 40
  store i32 0, ptr %v197, align 4
  %t1 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t2 = call i32 @"?val@@YAHXZ"()
  %t3 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t1, i32 %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v197, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t8 = call i32 @"?val@@YAHXZ"()
  %t9 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t7)
  %t10 = add nsw i32 %t9, %t8
  %t11 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t7, i32 %t10)
  %t12 = load i32, ptr @"?log_@@3HA", align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = load i32, ptr %v197, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t16 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t17 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t16)
  %t18 = add nsw i32 %t17, 1
  %t19 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t16, i32 %t18)
  %t20 = mul nsw i32 %t17, 11
  %t21 = load i32, ptr %v196, align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = load i32, ptr %v197, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v197, align 4
  %t25 = load i32, ptr @"?log_@@3HA", align 4
  %t26 = load i32, ptr %v197, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t28 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t29 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t28)
  %t30 = add nsw i32 %t29, 1
  %t31 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t28, i32 %t30)
  %t32 = mul nsw i32 %t31, 13
  %t33 = load i32, ptr %v197, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v197, align 4
  %t35 = load i32, ptr @"?log_@@3HA", align 4
  %t36 = load i32, ptr %v197, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t38 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %v196)
  %t39 = sub nsw i32 %t38, 1
  %t40 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %v196, i32 %t39)
  %t41 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %v196)
  %t42 = sub nsw i32 %t41, 1
  %t43 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %v196, i32 %t42)
  %t44 = add nsw i32 %t40, %t41
  %t45 = load i32, ptr %v197, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t47 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t48 = call i32 @"?val@@YAHXZ"()
  %t49 = call i32 @"?idx@@YAHH@Z"(i32 2)
  %t50 = call i32 @"?idx@@YAHH@Z"(i32 1)
  %t51 = call i32 @"?PutAt@P@@QEAAHHHH@Z"(ptr %t47, i32 %t50, i32 %t49, i32 %t48)
  %t52 = load i32, ptr @"?log_@@3HA", align 4
  %t53 = load i32, ptr %v197, align 4
  %t54 = add nsw i32 %t53, %t52
  store i32 %t54, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t55 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t56 = call i32 @"?idx@@YAHH@Z"(i32 1)
  %t57 = call i32 @"?idx@@YAHH@Z"(i32 2)
  %t58 = call i32 @"?val@@YAHXZ"()
  %t59 = call i32 @"?GetAt@P@@QEAAHHH@Z"(ptr %t55, i32 %t56, i32 %t57)
  %t60 = add nsw i32 %t59, %t58
  %t61 = call i32 @"?PutAt@P@@QEAAHHHH@Z"(ptr %t55, i32 %t56, i32 %t57, i32 %t60)
  %t62 = load i32, ptr @"?log_@@3HA", align 4
  %t63 = load i32, ptr %v197, align 4
  %t64 = add nsw i32 %t63, %t62
  store i32 %t64, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t65 = call ptr @"?pick@@YAAEAUP@@AEAU1@@Z"(ptr %v196)
  %t66 = call i32 @"?idx@@YAHH@Z"(i32 2)
  %t67 = call i32 @"?idx@@YAHH@Z"(i32 1)
  %t68 = call i32 @"?GetAt@P@@QEAAHHH@Z"(ptr %t65, i32 %t67, i32 %t66)
  %t69 = load i32, ptr %v197, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v197, align 4
  %t71 = load i32, ptr @"?log_@@3HA", align 4
  %t72 = load i32, ptr %v197, align 4
  %t73 = add nsw i32 %t72, %t71
  store i32 %t73, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t74 = call i32 @"?PutAt@P@@QEAAHHHH@Z"(ptr %v196, i32 0, i32 0, i32 3)
  %t75 = load i32, ptr %v197, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v197, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  store ptr %v196, ptr %v198, align 8
  %t77 = load ptr, ptr %v198, align 8
  %t78 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t77, i32 9)
  %t79 = load ptr, ptr %v198, align 8
  %t80 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t79)
  %t81 = mul nsw i32 %t80, 17
  %t82 = load ptr, ptr %v198, align 8
  %t83 = call i32 @"?GetAt@P@@QEAAHHH@Z"(ptr %t82, i32 0, i32 0)
  %t84 = add nsw i32 %t81, %t83
  %t85 = load i32, ptr %v197, align 4
  %t86 = add nsw i32 %t85, %t84
  store i32 %t86, ptr %v197, align 4
  %t87 = call i32 @"?bump@P@@QEAAHXZ"(ptr %v196)
  %t88 = call i32 @"?cbump@P@@QEBAHXZ"(ptr %v196)
  %t89 = add nsw i32 %t87, %t88
  %t90 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %v196)
  %t91 = call i32 @"?take@@YAHH@Z"(i32 %t90)
  %t92 = add nsw i32 %t89, %t91
  %t93 = load i32, ptr %v197, align 4
  %t94 = add nsw i32 %t93, %t92
  store i32 %t94, ptr %v197, align 4
  %t95 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %v196)
  %t96 = icmp ne i32 %t95, 0
  br i1 %t96, label %L1, label %L2
L1:
  %t97 = load i32, ptr %v197, align 4
  %t98 = add nsw i32 %t97, 1
  store i32 %t98, ptr %v197, align 4
  br label %L2
L2:
  %t99 = call ptr @"?GetR@P@@QEAAAEAHXZ"(ptr %v196)
  store ptr %t99, ptr %v199, align 8
  %t100 = load ptr, ptr %v199, align 8
  %t101 = load i32, ptr %t100, align 4
  %t102 = add nsw i32 %t101, 100
  store i32 %t102, ptr %t100, align 4
  %t103 = load i32, ptr %v196, align 4
  %t104 = load i32, ptr %v197, align 4
  %t105 = add nsw i32 %t104, %t103
  store i32 %t105, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v200, i8 0, i64 8, i1 false)
  store i32 3, ptr %v200, align 4
  %t106 = getelementptr inbounds i8, ptr %v200, i64 4
  store i32 4, ptr %t106, align 4
  call void @"?PutV@P@@QEAAXAEBUV@@@Z"(ptr %v196, ptr %v200)
  call void @"?GetV@P@@QEAA?AUV@@XZ"(ptr %v196, ptr sret([8 x i8]) align 4 %v201)
  %t107 = load i32, ptr %v201, align 4
  %t108 = mul nsw i32 %t107, 10
  %t109 = getelementptr inbounds i8, ptr %v201, i64 4
  %t110 = load i32, ptr %t109, align 4
  %t111 = add nsw i32 %t108, %t110
  %t112 = load i32, ptr %v197, align 4
  %t113 = add nsw i32 %t112, %t111
  store i32 %t113, ptr %v197, align 4
  call void @"?GetV@P@@QEAA?AUV@@XZ"(ptr %v196, ptr sret([8 x i8]) align 4 %v202)
  store ptr %v202, ptr %v203, align 8
  %t114 = getelementptr inbounds i8, ptr %v202, i64 4
  store ptr %t114, ptr %v204, align 8
  %t115 = load ptr, ptr %v203, align 8
  %t116 = load i32, ptr %t115, align 4
  %t117 = load ptr, ptr %v204, align 8
  %t118 = load i32, ptr %t117, align 4
  %t119 = add nsw i32 %t116, %t118
  %t120 = load i32, ptr %v197, align 4
  %t121 = add nsw i32 %t120, %t119
  store i32 %t121, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v205, i8 0, i64 48, i1 false)
  %t122 = getelementptr inbounds i8, ptr %v205, i64 40
  %t123 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %v205, i32 6)
  %t124 = call i32 @"?twice@D@@QEAAHXZ"(ptr %v205)
  %t125 = load i32, ptr %v197, align 4
  %t126 = add nsw i32 %t125, %t124
  store i32 %t126, ptr %v197, align 4
  call void @"?PutS@S@@SAXH@Z"(i32 30)
  %t127 = call i32 @"?GetS@S@@SAHXZ"()
  %t128 = add nsw i32 %t127, 1
  call void @"?PutS@S@@SAXH@Z"(i32 %t128)
  %t129 = call i32 @"?GetS@S@@SAHXZ"()
  %t130 = load i32, ptr @"?s@S@@2HA", align 4
  %t131 = add nsw i32 %t129, %t130
  %t132 = trunc i64 1 to i32
  %t133 = add nsw i32 %t131, %t132
  %t134 = load i32, ptr %v197, align 4
  %t135 = add nsw i32 %t134, %t133
  store i32 %t135, ptr %v197, align 4
  store ptr @"??_7Virt@@6B@", ptr %v207, align 8
  store ptr @"??_7Derived@@6B@", ptr %v207, align 8
  store ptr %v207, ptr %v208, align 8
  %t136 = load ptr, ptr %v208, align 8
  %t137 = load ptr, ptr %t136, align 8
  %t138 = getelementptr inbounds ptr, ptr %t137, i64 0
  %t139 = load ptr, ptr %t138, align 8
  %t140 = call i32 %t139(ptr %t136)
  %t141 = mul nsw i32 %t140, 19
  %t142 = load ptr, ptr %v207, align 8
  %t143 = getelementptr inbounds ptr, ptr %t142, i64 0
  %t144 = load ptr, ptr %t143, align 8
  %t145 = call i32 %t144(ptr %v207)
  %t146 = add nsw i32 %t141, %t145
  %t147 = load i32, ptr %v197, align 4
  %t148 = add nsw i32 %t147, %t146
  store i32 %t148, ptr %v197, align 4
  store i32 0, ptr %v209, align 4
  %t149 = call i32 @"?use@Priv@@QEAAHXZ"(ptr %v209)
  %t150 = load i32, ptr %v197, align 4
  %t151 = add nsw i32 %t150, %t149
  store i32 %t151, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v210, i8 0, i64 4, i1 false)
  call void @"?Put@Over@@QEAAXN@Z"(ptr %v210, double 0x4004000000000000)
  %t152 = call i32 @"?Get@Over@@QEAAHXZ"(ptr %v210)
  %t153 = load i32, ptr %v197, align 4
  %t154 = add nsw i32 %t153, %t152
  store i32 %t154, ptr %v197, align 4
  call void @"?Put@Over@@QEAAXH@Z"(ptr %v210, i32 7)
  %t155 = call i32 @"?Get@Over@@QEAAHXZ"(ptr %v210)
  %t156 = load i32, ptr %v197, align 4
  %t157 = add nsw i32 %t156, %t155
  store i32 %t157, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v211, i8 0, i64 4, i1 false)
  %t158 = trunc i32 300 to i8
  call void @"?PutC@Sub@@QEAAXD@Z"(ptr %v211, i8 %t158)
  %t159 = call i8 @"?GetC@Sub@@QEAADXZ"(ptr %v211)
  %t160 = sext i8 %t159 to i32
  %t161 = add nsw i32 %t160, 1
  %t162 = trunc i32 %t161 to i8
  call void @"?PutC@Sub@@QEAAXD@Z"(ptr %v211, i8 %t162)
  %t163 = call i8 @"?GetC@Sub@@QEAADXZ"(ptr %v211)
  %t164 = trunc i64 4 to i32
  %t165 = sext i8 %t163 to i32
  %t166 = add nsw i32 %t165, %t164
  %t167 = load i32, ptr %v197, align 4
  %t168 = add nsw i32 %t167, %t166
  store i32 %t168, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v212, i8 0, i64 4, i1 false)
  %t169 = call i32 @"??$use_dependent@U?$Box@H@@@@YAHAEAU?$Box@H@@@Z"(ptr %v212)
  %t170 = load i32, ptr %v197, align 4
  %t171 = add nsw i32 %t170, %t169
  store i32 %t171, ptr %v197, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v213, i8 0, i64 2, i1 false)
  %t172 = call i32 @"??$use_dependent@U?$Box@F@@@@YAHAEAU?$Box@F@@@Z"(ptr %v213)
  %t173 = load i32, ptr %v197, align 4
  %t174 = add nsw i32 %t173, %t172
  store i32 %t174, ptr %v197, align 4
  %t175 = trunc i64 48 to i32
  %t176 = trunc i64 4 to i32
  %t177 = add nsw i32 %t175, %t176
  %t178 = getelementptr inbounds i8, ptr null, i64 40
  %t179 = ptrtoint ptr %t178 to i64
  %t180 = trunc i64 %t179 to i32
  %t181 = add nsw i32 %t177, %t180
  %t182 = load i32, ptr %v197, align 4
  %t183 = add nsw i32 %t182, %t181
  store i32 %t183, ptr %v197, align 4
  %t184 = call i32 @"?PutAt@P@@QEAAHHHH@Z"(ptr %v196, i32 1, i32 1, i32 4)
  store i32 %t184, ptr %v214, align 4
  %t185 = load i32, ptr %v214, align 4
  %t186 = load i32, ptr %v197, align 4
  %t187 = add nsw i32 %t186, %t185
  store i32 %t187, ptr %v197, align 4
  %t188 = call i32 @"?review_points@@YAHXZ"()
  %t189 = load i32, ptr %v197, align 4
  %t190 = add nsw i32 %t189, %t188
  store i32 %t190, ptr %v197, align 4
  %t191 = call i32 @"?pointer_points@@YAHXZ"()
  %t192 = load i32, ptr %v197, align 4
  %t193 = add nsw i32 %t192, %t191
  store i32 %t193, ptr %v197, align 4
  %t194 = call i32 @"?bounds@@YAHXZ"()
  %t195 = load i32, ptr %v197, align 4
  %t196 = add nsw i32 %t195, %t194
  store i32 %t196, ptr %v197, align 4
  %t197 = load i32, ptr %v197, align 4
  ret i32 %t197
}

define linkonce_odr dso_local i32 @"?GetC@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 42
}

$"?GetC@P@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?G@<unnamed-type-f>@Nest@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?G@<unnamed-type-f>@Nest@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v113, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v113, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?S@Holds@@QEAAXAEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v123, align 8
  %t0 = load ptr, ptr %v123, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?S@Holds@@QEAAXAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?G@Holds@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Str@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"?G@Holds@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?len@Str@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?len@Str@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?pt@?$Ref@J@@QEAAXAEBJ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v134, align 8
  %t0 = load ptr, ptr %v134, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"?pt@?$Ref@J@@QEAAXAEBJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?gt@?$Ref@J@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?gt@?$Ref@J@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@Over2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0, i32 3)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  %t9 = add nsw i32 %t8, 2
  %t10 = load ptr, ptr %t4, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 1
  %t12 = load ptr, ptr %t11, align 8
  call void %t12(ptr %t4, i32 %t9)
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 0
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = call i32 @"?G@Base@@UEBAHXZ"(ptr %t18)
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

$"?in@Over2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?G@Ptr@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?G@Ptr@@QEAAPEAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v169 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v169, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?H@Ptr@@QEBAHXZ"(ptr %t0)
  %t2 = load i32, ptr %v169, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?H@Ptr@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?captured@Ptr@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v168 = alloca [8 x i8], align 8
  %v170 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v168, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v170, ptr align 8 %m1, i64 8, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v168, i32 10)
  %t3 = call i32 @"lambda.1"(ptr %v170)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?captured@Ptr@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?PutX@Bounds@@QEAAXHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v179 = alloca i32, align 4
  %v180 = alloca i32, align 4
  %v181 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v179, align 4
  store i32 %a1, ptr %v180, align 4
  store i32 %a2, ptr %v181, align 4
  %t0 = load i32, ptr %v180, align 4
  %t1 = load i32, ptr %v181, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v179, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  store i32 %t2, ptr %t7, align 4
  ret void
}

$"?PutX@Bounds@@QEAAXHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetX@Bounds@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v176 = alloca i32, align 4
  %v177 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v176, align 4
  store i32 %a1, ptr %v177, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v176, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v177, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?GetX@Bounds@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?PutX@P@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t2, 1000
  ret i32 %t3
}

$"?PutX@P@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetX@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?GetX@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?PutAt@P@@QEAAHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  store i32 %a2, ptr %v32, align 4
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v30, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 12
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %v31, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  store i32 %t0, ptr %t10, align 4
  %t11 = load i32, ptr %v32, align 4
  %t12 = add nsw i32 %t11, 100
  ret i32 %t12
}

$"?PutAt@P@@QEAAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetAt@P@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  call void @"?note@@YAXH@Z"(i32 3)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load i32, ptr %v28, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

$"?GetAt@P@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?bump@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 %t2, 1
  %t4 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t5)
  %t7 = add nsw i32 %t6, 2
  %t8 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t5, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t9)
  %t11 = add nsw i32 %t10, 1
  %t12 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t9, i32 %t11)
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t13)
  %t15 = add nsw i32 %t14, 1
  %t16 = call i32 @"?PutX@P@@QEAAHH@Z"(ptr %t13, i32 %t15)
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t17)
  ret i32 %t18
}

$"?bump@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?GetR@P@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?GetR@P@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"?PutV@P@@QEAAXAEBUV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t0, i64 8, i1 false)
  ret void
}

$"?PutV@P@@QEAAXAEBUV@@@Z" = comdat any

define linkonce_odr dso_local void @"?GetV@P@@QEAA?AUV@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t1, i64 8, i1 false)
  ret void
}

$"?GetV@P@@QEAA?AUV@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?GetX@P@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?PutS@S@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  store i32 %t0, ptr @"?s@S@@2HA", align 4
  ret void
}

$"?PutS@S@@SAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetS@S@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?s@S@@2HA", align 4
  ret i32 %t0
}

$"?GetS@S@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?use@Priv@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?PutM@Priv@@AEAAXH@Z"(ptr %t0, i32 8)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?GetM@Priv@@AEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 %t2, 1
  call void @"?PutM@Priv@@AEAAXH@Z"(ptr %t1, i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call i32 @"?GetM@Priv@@AEAAHXZ"(ptr %t4)
  ret i32 %t5
}

$"?use@Priv@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Put@Over@@QEAAXN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v78, align 8
  %t0 = load double, ptr %v78, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 1000, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?Put@Over@@QEAAXN@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@Over@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@Over@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Put@Over@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?Put@Over@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?PutC@Sub@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v86, align 1
  %t0 = load i8, ptr %v86, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 2
  store i8 %t0, ptr %t2, align 1
  ret void
}

$"?PutC@Sub@@QEAAXD@Z" = comdat any

define linkonce_odr dso_local i8 @"?GetC@Sub@@QEAADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 2
  %t2 = load i8, ptr %t1, align 1
  ret i8 %t2
}

$"?GetC@Sub@@QEAADXZ" = comdat any

define linkonce_odr dso_local i32 @"??$use_dependent@U?$Box@H@@@@YAHAEAU?$Box@H@@@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  call void @"?Put@?$Box@H@@QEAAXH@Z"(ptr %t0, i32 3)
  %t1 = load ptr, ptr %v99, align 8
  %t2 = call i32 @"?Get@?$Box@H@@QEBAHXZ"(ptr %t1)
  %t3 = add nsw i32 %t2, 4
  call void @"?Put@?$Box@H@@QEAAXH@Z"(ptr %t1, i32 %t3)
  %t4 = load ptr, ptr %v99, align 8
  %t5 = call i32 @"?Get@?$Box@H@@QEBAHXZ"(ptr %t4)
  ret i32 %t5
}

$"??$use_dependent@U?$Box@H@@@@YAHAEAU?$Box@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use_dependent@U?$Box@F@@@@YAHAEAU?$Box@F@@@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = trunc i32 3 to i16
  call void @"?Put@?$Box@F@@QEAAXF@Z"(ptr %t0, i16 %t1)
  %t2 = load ptr, ptr %v99, align 8
  %t3 = call i16 @"?Get@?$Box@F@@QEBAFXZ"(ptr %t2)
  %t4 = sext i16 %t3 to i32
  %t5 = add nsw i32 %t4, 4
  %t6 = trunc i32 %t5 to i16
  call void @"?Put@?$Box@F@@QEAAXF@Z"(ptr %t2, i16 %t6)
  %t7 = load ptr, ptr %v99, align 8
  %t8 = call i16 @"?Get@?$Box@F@@QEBAFXZ"(ptr %t7)
  %t9 = sext i16 %t8 to i32
  ret i32 %t9
}

$"??$use_dependent@U?$Box@F@@@@YAHAEAU?$Box@F@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?G@Base@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?G@Base@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?H@Ptr@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?H@Ptr@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?PutM@Priv@@AEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?PutM@Priv@@AEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetM@Priv@@AEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?GetM@Priv@@AEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Put@?$Box@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?Put@?$Box@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Box@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@?$Box@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?Put@?$Box@F@@QEAAXF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v95, align 2
  %t0 = load i16, ptr %v95, align 2
  %t1 = load ptr, ptr %this.addr, align 8
  store i16 %t0, ptr %t1, align 2
  ret void
}

$"?Put@?$Box@F@@QEAAXF@Z" = comdat any

define linkonce_odr dso_local i16 @"?Get@?$Box@F@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

$"?Get@?$Box@F@@QEBAFXZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?G@Base@@UEBAHXZ", ptr @"?S@Base@@UEAAXH@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Over2@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?G@Over2@@UEBAHXZ", ptr @"?S@Over2@@UEAAXH@Z"], comdat, align 8

$"??_7Over2@@6B@" = comdat any

@"??_7Virt@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?GetX@Virt@@UEAAHXZ"], comdat, align 8

$"??_7Virt@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?GetX@Derived@@UEAAHXZ"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local void @"?S@Base@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v141 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v141, align 4
  %t0 = load i32, ptr %v141, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"?S@Base@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?G@Over2@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"?G@Over2@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?S@Over2@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?S@Over2@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetX@Virt@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?GetX@Virt@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?GetX@Derived@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?GetX@Derived@@UEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

