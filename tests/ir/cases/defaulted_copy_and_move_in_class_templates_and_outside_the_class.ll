target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?moves@@3HA" = dso_local global i32 0, align 4

@"?copy_assigns@@3HA" = dso_local global i32 0, align 4

@"?move_assigns@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??0Out@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0?$Holder@H@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0Out@@QEAA@$$QEAU0@@Z" = comdat any

define dso_local ptr @"??4Out@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = call ptr @"??4?$Holder@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t3, ptr %t4)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v83 = alloca i32, align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [24 x i8], align 8
  %v88 = alloca [24 x i8], align 8
  %v89 = alloca [24 x i8], align 8
  %v90 = alloca [24 x i8], align 8
  %v91 = alloca [24 x i8], align 8
  %v92 = alloca [24 x i8], align 8
  %v93 = alloca [24 x i8], align 8
  store i32 0, ptr %v83, align 4
  %t0 = call ptr @"??0?$Box@UC@@@@QEAA@H@Z"(ptr %v84, i32 1)
  %t1 = call ptr @"??0?$Box@UC@@@@QEAA@H@Z"(ptr %v85, i32 2)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t2 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t2, ptr @"?copy_assigns@@3HA", align 4
  %t3 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t3, ptr @"?moves@@3HA", align 4
  %t4 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t4, ptr @"?copies@@3HA", align 4
  %t5 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v85, ptr %v84)
  %t6 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v86, ptr %v85)
  %t7 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t8 = icmp eq i32 %t7, 1
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i32, ptr @"?moves@@3HA", align 4
  %t10 = icmp eq i32 %t9, 1
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load i32, ptr @"?copies@@3HA", align 4
  %t13 = icmp eq i32 %t12, 0
  br label %L4
L4:
  %t14 = phi i1 [ false, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t16 = icmp eq i32 %t15, 0
  br label %L6
L6:
  %t17 = phi i1 [ false, %L4 ], [ %t16, %L5 ]
  br i1 %t17, label %L7, label %L8
L7:
  %t18 = load i32, ptr %v84, align 4
  %t19 = sub nsw i32 0, 1
  %t20 = icmp eq i32 %t18, %t19
  br label %L8
L8:
  %t21 = phi i1 [ false, %L6 ], [ %t20, %L7 ]
  br i1 %t21, label %L9, label %L10
L9:
  %t22 = load i32, ptr %v86, align 4
  %t23 = icmp eq i32 %t22, 1
  br label %L10
L10:
  %t24 = phi i1 [ false, %L8 ], [ %t23, %L9 ]
  br i1 %t24, label %L11, label %L12
L11:
  %t25 = load i32, ptr %v83, align 4
  %t26 = or i32 %t25, 1
  store i32 %t26, ptr %v83, align 4
  br label %L12
L12:
  %t27 = call ptr @"??0Out@@QEAA@H@Z"(ptr %v87, i32 3)
  %t28 = call ptr @"??0Out@@QEAA@H@Z"(ptr %v88, i32 4)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t29 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t29, ptr @"?copy_assigns@@3HA", align 4
  %t30 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t30, ptr @"?moves@@3HA", align 4
  %t31 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t31, ptr @"?copies@@3HA", align 4
  %t32 = call ptr @"??4Out@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v88, ptr %v87)
  %t33 = call ptr @"??0Out@@QEAA@$$QEAU0@@Z"(ptr %v89, ptr %v88)
  %t34 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t35 = icmp eq i32 %t34, 2
  br i1 %t35, label %L13, label %L14
L13:
  %t36 = load i32, ptr @"?moves@@3HA", align 4
  %t37 = icmp eq i32 %t36, 2
  br label %L14
L14:
  %t38 = phi i1 [ false, %L12 ], [ %t37, %L13 ]
  br i1 %t38, label %L15, label %L16
L15:
  %t39 = load i32, ptr @"?copies@@3HA", align 4
  %t40 = icmp eq i32 %t39, 0
  br label %L16
L16:
  %t41 = phi i1 [ false, %L14 ], [ %t40, %L15 ]
  br i1 %t41, label %L17, label %L18
L17:
  %t42 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t43 = icmp eq i32 %t42, 0
  br label %L18
L18:
  %t44 = phi i1 [ false, %L16 ], [ %t43, %L17 ]
  br i1 %t44, label %L19, label %L20
L19:
  %t45 = load i32, ptr %v89, align 4
  %t46 = icmp eq i32 %t45, 3
  br label %L20
L20:
  %t47 = phi i1 [ false, %L18 ], [ %t46, %L19 ]
  br i1 %t47, label %L21, label %L22
L21:
  %t48 = getelementptr inbounds i8, ptr %v89, i64 8
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = icmp eq i32 %t50, 3
  br label %L22
L22:
  %t52 = phi i1 [ false, %L20 ], [ %t51, %L21 ]
  br i1 %t52, label %L23, label %L24
L23:
  %t53 = getelementptr inbounds i8, ptr %v88, i64 8
  %t54 = load ptr, ptr %t53, align 8
  %t55 = icmp eq ptr %t54, null
  br label %L24
L24:
  %t56 = phi i1 [ false, %L22 ], [ %t55, %L23 ]
  br i1 %t56, label %L25, label %L26
L25:
  %t57 = load i32, ptr %v83, align 4
  %t58 = or i32 %t57, 2
  store i32 %t58, ptr %v83, align 4
  br label %L26
L26:
  %t59 = call ptr @"??0Implicit@@QEAA@H@Z"(ptr %v90, i32 5)
  %t60 = call ptr @"??0Implicit@@QEAA@H@Z"(ptr %v91, i32 6)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t61 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t61, ptr @"?copy_assigns@@3HA", align 4
  %t62 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t62, ptr @"?moves@@3HA", align 4
  %t63 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t63, ptr @"?copies@@3HA", align 4
  %t64 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v91, ptr %v90)
  %t65 = getelementptr inbounds i8, ptr %v91, i64 8
  %t66 = getelementptr inbounds i8, ptr %v90, i64 8
  %t67 = call ptr @"??4?$Holder@UC@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t65, ptr %t66)
  %t68 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v92, ptr %v91)
  %t69 = getelementptr inbounds i8, ptr %v92, i64 8
  %t70 = getelementptr inbounds i8, ptr %v91, i64 8
  %t71 = call ptr @"??0?$Holder@UC@@@@QEAA@$$QEAU0@@Z"(ptr %t69, ptr %t70)
  %t72 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v93, ptr %v92)
  %t73 = getelementptr inbounds i8, ptr %v93, i64 8
  %t74 = getelementptr inbounds i8, ptr %v92, i64 8
  %t75 = call ptr @"??0?$Holder@UC@@@@QEAA@AEBU0@@Z"(ptr %t73, ptr %t74)
  %t76 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t77 = icmp eq i32 %t76, 2
  br i1 %t77, label %L27, label %L28
L27:
  %t78 = load i32, ptr @"?moves@@3HA", align 4
  %t79 = icmp eq i32 %t78, 2
  br label %L28
L28:
  %t80 = phi i1 [ false, %L26 ], [ %t79, %L27 ]
  br i1 %t80, label %L29, label %L30
L29:
  %t81 = load i32, ptr @"?copies@@3HA", align 4
  %t82 = icmp eq i32 %t81, 3
  br label %L30
L30:
  %t83 = phi i1 [ false, %L28 ], [ %t82, %L29 ]
  br i1 %t83, label %L31, label %L32
L31:
  %t84 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t85 = icmp eq i32 %t84, 0
  br label %L32
L32:
  %t86 = phi i1 [ false, %L30 ], [ %t85, %L31 ]
  br i1 %t86, label %L33, label %L34
L33:
  %t87 = load i32, ptr %v92, align 4
  %t88 = icmp eq i32 %t87, 5
  br label %L34
L34:
  %t89 = phi i1 [ false, %L32 ], [ %t88, %L33 ]
  br i1 %t89, label %L35, label %L36
L35:
  %t90 = getelementptr inbounds i8, ptr %v93, i64 8
  %t91 = load ptr, ptr %t90, align 8
  %t92 = load i32, ptr %t91, align 4
  %t93 = icmp eq i32 %t92, 5
  br label %L36
L36:
  %t94 = phi i1 [ false, %L34 ], [ %t93, %L35 ]
  br i1 %t94, label %L37, label %L38
L37:
  %t95 = load i32, ptr %v83, align 4
  %t96 = or i32 %t95, 4
  store i32 %t96, ptr %v83, align 4
  br label %L38
L38:
  %t97 = load i32, ptr %v83, align 4
  %t98 = getelementptr inbounds i8, ptr %v93, i64 8
  call void @"??1?$Holder@UC@@@@QEAA@XZ"(ptr %t98)
  %t99 = getelementptr inbounds i8, ptr %v92, i64 8
  call void @"??1?$Holder@UC@@@@QEAA@XZ"(ptr %t99)
  %t100 = getelementptr inbounds i8, ptr %v91, i64 8
  call void @"??1?$Holder@UC@@@@QEAA@XZ"(ptr %t100)
  %t101 = getelementptr inbounds i8, ptr %v90, i64 8
  call void @"??1?$Holder@UC@@@@QEAA@XZ"(ptr %t101)
  %t102 = getelementptr inbounds i8, ptr %v89, i64 8
  call void @"??1?$Holder@H@@QEAA@XZ"(ptr %t102)
  %t103 = getelementptr inbounds i8, ptr %v88, i64 8
  call void @"??1?$Holder@H@@QEAA@XZ"(ptr %t103)
  %t104 = getelementptr inbounds i8, ptr %v87, i64 8
  call void @"??1?$Holder@H@@QEAA@XZ"(ptr %t104)
  ret i32 %t97
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load i32, ptr @"?moves@@3HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?moves@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@H@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v51, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %v51, align 8
  store ptr null, ptr %t8, align 8
  %t9 = load ptr, ptr %v51, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = load i32, ptr @"?moves@@3HA", align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr @"?moves@@3HA", align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0?$Holder@H@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = sub nsw i32 0, 1
  %t4 = load ptr, ptr %v26, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?move_assigns@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4C@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Holder@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v60, align 8
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %t4, align 8
  %t5 = load ptr, ptr %v53, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 %t7, ptr %t9, align 4
  %t10 = load ptr, ptr %v60, align 8
  %t11 = load ptr, ptr %v53, align 8
  store ptr %t10, ptr %t11, align 8
  %t12 = load ptr, ptr %v53, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i32 0, ptr %t13, align 4
  %t14 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr @"?move_assigns@@3HA", align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??4?$Holder@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@UC@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Box@UC@@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Out@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v65, align 4
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v65, align 4
  %t6 = call ptr @"??0?$Holder@H@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Out@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Implicit@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v80, align 4
  %t3 = call ptr @"??0?$Box@UC@@@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v80, align 4
  %t6 = call ptr @"??0?$Holder@UC@@@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Implicit@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Holder@UC@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v60, align 8
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %t4, align 8
  %t5 = load ptr, ptr %v53, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 %t7, ptr %t9, align 4
  %t10 = load ptr, ptr %v60, align 8
  %t11 = load ptr, ptr %v53, align 8
  store ptr %t10, ptr %t11, align 8
  %t12 = load ptr, ptr %v53, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i32 0, ptr %t13, align 4
  %t14 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr @"?move_assigns@@3HA", align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??4?$Holder@UC@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@UC@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v51, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %v51, align 8
  store ptr null, ptr %t8, align 8
  %t9 = load ptr, ptr %v51, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = load i32, ptr @"?moves@@3HA", align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr @"?moves@@3HA", align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0?$Holder@UC@@@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@UC@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t4)
  store ptr %t2, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load ptr, ptr %v55, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t6, align 4
  %t10 = load i32, ptr @"?copies@@3HA", align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr @"?copies@@3HA", align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$Holder@UC@@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Holder@UC@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Holder@UC@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Holder@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Holder@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load i32, ptr %v49, align 4
  store i32 %t3, ptr %t2, align 4
  store ptr %t2, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Holder@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@UC@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load i32, ptr %v49, align 4
  %t4 = call ptr @"??0C@@QEAA@H@Z"(ptr %t2, i32 %t3)
  store ptr %t2, ptr %t1, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Holder@UC@@@@QEAA@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

