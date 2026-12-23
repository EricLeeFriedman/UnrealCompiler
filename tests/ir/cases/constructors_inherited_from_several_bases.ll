target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?trace@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?trace@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = srem i32 %t3, 1000003
  store i32 %t4, ptr @"?trace@@3HA", align 4
  ret void
}

define dso_local void @"?show@@YAXH@Z"(i32 %a0) {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  call void @"?note@@YAXH@Z"(i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca [32 x i8], align 8
  %v83 = alloca [32 x i8], align 8
  %v84 = alloca [32 x i8], align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca [56 x i8], align 8
  %v87 = alloca [8 x i8], align 4
  %v88 = alloca [8 x i8], align 4
  %v89 = alloca [8 x i8], align 4
  %v90 = alloca [8 x i8], align 4
  %v91 = alloca [24 x i8], align 8
  %v92 = alloca [24 x i8], align 8
  %v93 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v82, i64 16
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %t0, i32 4)
  %t2 = getelementptr inbounds i8, ptr %v82, i64 16
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %v82)
  %t4 = getelementptr inbounds i8, ptr %v82, i64 20
  %t5 = call ptr @"??0C@@QEAA@XZ"(ptr %t4)
  store ptr @"??_7D@@6B@", ptr %v82, align 8
  %t6 = getelementptr inbounds i8, ptr %v82, i64 24
  store i32 9, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v83, i64 16
  %t8 = call ptr @"??0A@@QEAA@XZ"(ptr %t7)
  %t9 = call ptr @"??0B@@QEAA@PEBDH@Z"(ptr %v83, ptr @.str.0, i32 7)
  %t10 = getelementptr inbounds i8, ptr %v83, i64 20
  %t11 = call ptr @"??0C@@QEAA@XZ"(ptr %t10)
  store ptr @"??_7D@@6B@", ptr %v83, align 8
  %t12 = getelementptr inbounds i8, ptr %v83, i64 24
  store i32 9, ptr %t12, align 4
  %t13 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m0, i32 6)
  %t14 = call i32 @"??BArg@@QEBAHXZ"(ptr %m0)
  %t15 = getelementptr inbounds i8, ptr %v84, i64 16
  %t16 = call ptr @"??0A@@QEAA@XZ"(ptr %t15)
  %t17 = call ptr @"??0B@@QEAA@PEBDH@Z"(ptr %v84, ptr @.str.1, i32 %t14)
  %t18 = getelementptr inbounds i8, ptr %v84, i64 20
  %t19 = call ptr @"??0C@@QEAA@XZ"(ptr %t18)
  store ptr @"??_7D@@6B@", ptr %v84, align 8
  %t20 = getelementptr inbounds i8, ptr %v84, i64 24
  store i32 9, ptr %t20, align 4
  call void @"??1Arg@@QEAA@XZ"(ptr %m0)
  store ptr %v83, ptr %v85, align 8
  %t21 = getelementptr inbounds i8, ptr %v82, i64 16
  %t22 = load i32, ptr %t21, align 4
  call void @"?show@@YAXH@Z"(i32 %t22)
  %t23 = getelementptr inbounds i8, ptr %v82, i64 8
  %t24 = load i32, ptr %t23, align 4
  call void @"?show@@YAXH@Z"(i32 %t24)
  %t25 = getelementptr inbounds i8, ptr %v82, i64 20
  %t26 = load i32, ptr %t25, align 4
  call void @"?show@@YAXH@Z"(i32 %t26)
  %t27 = getelementptr inbounds i8, ptr %v82, i64 24
  %t28 = load i32, ptr %t27, align 4
  call void @"?show@@YAXH@Z"(i32 %t28)
  %t29 = getelementptr inbounds i8, ptr %v83, i64 16
  %t30 = load i32, ptr %t29, align 4
  call void @"?show@@YAXH@Z"(i32 %t30)
  %t31 = getelementptr inbounds i8, ptr %v83, i64 8
  %t32 = load i32, ptr %t31, align 4
  call void @"?show@@YAXH@Z"(i32 %t32)
  %t33 = getelementptr inbounds i8, ptr %v83, i64 20
  %t34 = load i32, ptr %t33, align 4
  call void @"?show@@YAXH@Z"(i32 %t34)
  %t35 = getelementptr inbounds i8, ptr %v84, i64 8
  %t36 = load i32, ptr %t35, align 4
  call void @"?show@@YAXH@Z"(i32 %t36)
  %t37 = load ptr, ptr %v85, align 8
  %t38 = load ptr, ptr %t37, align 8
  %t39 = getelementptr inbounds ptr, ptr %t38, i64 0
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call i32 %t40(ptr %t37)
  call void @"?show@@YAXH@Z"(i32 %t41)
  %t42 = getelementptr inbounds i8, ptr %v86, i64 40
  %t43 = getelementptr inbounds i8, ptr %v86, i64 32
  %t44 = call ptr @"??0C@@QEAA@XZ"(ptr %t43)
  %t45 = getelementptr inbounds i8, ptr %v86, i64 36
  %t46 = call ptr @"??0C@@QEAA@XZ"(ptr %t45)
  %t47 = call ptr @"??0A@@QEAA@H@Z"(ptr %t42, i32 8)
  %t48 = getelementptr inbounds i8, ptr %v86, i64 40
  %t49 = getelementptr inbounds i8, ptr %v86, i64 36
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  store i32 4, ptr %t50, align 4
  %t51 = getelementptr inbounds i8, ptr %v86, i64 16
  %t52 = call ptr @"??0A@@QEAA@XZ"(ptr %t51)
  %t53 = call ptr @"??0B@@QEAA@XZ"(ptr %v86)
  %t54 = getelementptr inbounds i8, ptr %v86, i64 20
  %t55 = call ptr @"??0C@@QEAA@XZ"(ptr %t54)
  store ptr @"??_7D@@6B@", ptr %v86, align 8
  %t56 = getelementptr inbounds i8, ptr %v86, i64 24
  store i32 9, ptr %t56, align 4
  store ptr @"??_7N@@6B@", ptr %v86, align 8
  %t57 = getelementptr inbounds i8, ptr %v86, i64 48
  store i32 5, ptr %t57, align 4
  %t58 = getelementptr inbounds i8, ptr %v86, i64 36
  %t59 = getelementptr inbounds i8, ptr %t58, i64 4
  %t60 = load i32, ptr %t59, align 4
  call void @"?show@@YAXH@Z"(i32 %t60)
  %t61 = getelementptr inbounds i8, ptr %v86, i64 44
  %t62 = load i32, ptr %t61, align 4
  call void @"?show@@YAXH@Z"(i32 %t62)
  %t63 = getelementptr inbounds i8, ptr %v86, i64 48
  %t64 = load i32, ptr %t63, align 4
  call void @"?show@@YAXH@Z"(i32 %t64)
  %t65 = getelementptr inbounds i8, ptr %v86, i64 16
  %t66 = load i32, ptr %t65, align 4
  call void @"?show@@YAXH@Z"(i32 %t66)
  %t67 = getelementptr inbounds i8, ptr %v86, i64 24
  %t68 = load i32, ptr %t67, align 4
  call void @"?show@@YAXH@Z"(i32 %t68)
  %t69 = getelementptr inbounds i8, ptr %v87, i64 4
  %t70 = call ptr @"??0?$H@H@@QEAA@XZ"(ptr %v87)
  %t71 = call ptr @"??0?$H@D@@QEAA@DHH@Z"(ptr %t69, i8 99, i32 1, i32 2)
  %t72 = getelementptr inbounds i8, ptr %v87, i64 4
  %t73 = call ptr @"??0?$H@H@@QEAA@HHH@Z"(ptr %v88, i32 65, i32 1, i32 2)
  %t74 = getelementptr inbounds i8, ptr %v88, i64 4
  %t75 = call ptr @"??0?$H@D@@QEAA@XZ"(ptr %t74)
  %t76 = call ptr @"??$?0UD@@@?$H@H@@QEAA@PEAUD@@H@Z"(ptr %v89, ptr %v82, i32 5)
  %t77 = getelementptr inbounds i8, ptr %v89, i64 4
  %t78 = call ptr @"??0?$H@D@@QEAA@XZ"(ptr %t77)
  %t79 = getelementptr inbounds i8, ptr %v90, i64 4
  %t80 = call ptr @"??0?$H@H@@QEAA@XZ"(ptr %v90)
  %t81 = call ptr @"??$?0UD@@@?$H@D@@QEAA@PEAUD@@D@Z"(ptr %t79, ptr %v82, i8 101)
  %t82 = getelementptr inbounds i8, ptr %v90, i64 4
  %t83 = getelementptr inbounds i8, ptr %v87, i64 4
  %t84 = load i8, ptr %t83, align 1
  %t85 = sext i8 %t84 to i32
  call void @"?show@@YAXH@Z"(i32 %t85)
  %t86 = load i32, ptr %v88, align 4
  call void @"?show@@YAXH@Z"(i32 %t86)
  %t87 = load i32, ptr %v89, align 4
  call void @"?show@@YAXH@Z"(i32 %t87)
  %t88 = getelementptr inbounds i8, ptr %v90, i64 4
  %t89 = load i8, ptr %t88, align 1
  %t90 = sext i8 %t89 to i32
  call void @"?show@@YAXH@Z"(i32 %t90)
  %t91 = getelementptr inbounds i8, ptr %v91, i64 16
  %t92 = call ptr @"??0A@@QEAA@XZ"(ptr %t91)
  %t93 = call ptr @"??0B@@QEAA@PEBDH@Z"(ptr %v91, ptr @.str.2, i32 7)
  store ptr @"??_7?$Q@UA@@UB@@@@6B@", ptr %v91, align 8
  %t94 = getelementptr inbounds i8, ptr %v92, i64 16
  %t95 = call ptr @"??0B@@QEAA@XZ"(ptr %v92)
  %t96 = call ptr @"??0A@@QEAA@H@Z"(ptr %t94, i32 3)
  %t97 = getelementptr inbounds i8, ptr %v92, i64 16
  store ptr @"??_7?$Q@UB@@UA@@@@6B@", ptr %v92, align 8
  %t98 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t99 = getelementptr inbounds i8, ptr %t98, i64 16
  %t100 = call ptr @"??0A@@QEAA@XZ"(ptr %t99)
  %t101 = call ptr @"??0B@@QEAA@PEBDH@Z"(ptr %t98, ptr @.str.3, i32 1)
  store ptr @"??_7?$Q@UA@@UB@@@@6B@", ptr %t98, align 8
  store ptr %t98, ptr %v93, align 8
  %t102 = getelementptr inbounds i8, ptr %v91, i64 8
  %t103 = load i32, ptr %t102, align 4
  call void @"?show@@YAXH@Z"(i32 %t103)
  %t104 = getelementptr inbounds i8, ptr %v92, i64 16
  %t105 = load i32, ptr %t104, align 4
  call void @"?show@@YAXH@Z"(i32 %t105)
  %t106 = load ptr, ptr %v93, align 8
  %t107 = getelementptr inbounds i8, ptr %t106, i64 8
  %t108 = load i32, ptr %t107, align 4
  call void @"?show@@YAXH@Z"(i32 %t108)
  %t109 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t109
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 4)
  %t3 = load i32, ptr %v25, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 5)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 7)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v32, align 4
  store i32 %t3, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 6)
  %t4 = load ptr, ptr %v31, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v32, align 4
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0B@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  %t3 = load i32, ptr %v17, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??BArg@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BArg@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Arg@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Arg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@D@@QEAA@DHH@Z"(ptr %this, i8 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i8, align 1
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v59, align 1
  store i32 %a1, ptr %v60, align 4
  store i32 %a2, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v59, align 1
  store i8 %t2, ptr %t1, align 1
  call void @"?note@@YAXH@Z"(i32 9)
  %t3 = load i8, ptr %v59, align 1
  %t4 = sext i8 %t3 to i32
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$H@D@@QEAA@DHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 8)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@H@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i32 %a2, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v59, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 9)
  %t3 = load i32, ptr %v59, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$H@H@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t1, align 1
  call void @"?note@@YAXH@Z"(i32 8)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UD@@@?$H@H@@QEAA@PEAUD@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store i32 %a1, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v65, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 10)
  %t3 = load i32, ptr %v65, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UD@@@?$H@H@@QEAA@PEAUD@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UD@@@?$H@D@@QEAA@PEAUD@@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store i8 %a1, ptr %v65, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v65, align 1
  store i8 %t2, ptr %t1, align 1
  call void @"?note@@YAXH@Z"(i32 10)
  %t3 = load i8, ptr %v65, align 1
  %t4 = sext i8 %t3 to i32
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UD@@@?$H@D@@QEAA@PEAUD@@D@Z" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@D@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7N@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@D@@UEAAHXZ"], comdat, align 8

$"??_7N@@6B@" = comdat any

@"??_7?$Q@UA@@UB@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7?$Q@UA@@UB@@@@6B@" = comdat any

@"??_7?$Q@UB@@UA@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7?$Q@UB@@UA@@@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@D@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@B@@UEAAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"t\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"n\00", align 1

