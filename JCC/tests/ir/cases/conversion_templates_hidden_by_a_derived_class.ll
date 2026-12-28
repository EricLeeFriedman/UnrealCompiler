target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ran@@3HA" = internal global i32 0, align 4

@"?cells@@3PAHA" = internal global [2 x i32] [i32 40, i32 50], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca [1 x i8], align 1
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca i8, align 1
  %v88 = alloca i32, align 4
  %v89 = alloca double, align 8
  %v90 = alloca i32, align 4
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca i32, align 4
  %v95 = alloca [1 x i8], align 1
  %v96 = alloca i32, align 4
  %v97 = alloca ptr, align 8
  %v98 = alloca i32, align 4
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca i32, align 4
  %v101 = alloca [1 x i8], align 1
  %v102 = alloca [1 x i8], align 1
  %v103 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v108 = alloca ptr, align 8
  %v109 = alloca double, align 8
  store i32 0, ptr @"?ran@@3HA", align 4
  %t0 = call ptr @"??0C1@@QEAA@XZ"(ptr %v84)
  %t1 = call ptr @"??0C1@@QEAA@XZ"(ptr %v85)
  %t2 = call ptr @"??0C1@@QEAA@XZ"(ptr %v86)
  %t3 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v84)
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %v87, align 1
  %t5 = call i32 @"??$?BH@C1@@QEBAHXZ"(ptr %v86)
  store i32 %t5, ptr %v88, align 4
  %t6 = call double @"??$?BN@C1@@QEBANXZ"(ptr %v85)
  store double %t6, ptr %v89, align 8
  %t7 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v84)
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  store i32 %t8, ptr %v90, align 4
  br i1 false, label %L4, label %L5
L4:
  %t9 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v84)
  br label %L6
L5:
  br label %L6
L6:
  %t10 = phi i1 [ %t9, %L4 ], [ true, %L5 ]
  %t11 = zext i1 %t10 to i32
  store i32 %t11, ptr %v91, align 4
  br i1 false, label %L7, label %L8
L7:
  %t12 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v86)
  br label %L9
L8:
  br label %L9
L9:
  %t13 = phi i1 [ %t12, %L7 ], [ false, %L8 ]
  %t14 = zext i1 %t13 to i32
  store i32 %t14, ptr %v92, align 4
  store ptr %v84, ptr %v93, align 8
  %t15 = load ptr, ptr %v93, align 8
  %t16 = call i32 @"??$?BJ@C0@@QEBAJXZ"(ptr %t15)
  store i32 %t16, ptr %v94, align 4
  %t17 = call i32 @"??$?BH@P0@@QEBAHXZ"(ptr %v95)
  store i32 %t17, ptr %v96, align 4
  %t18 = call ptr @"??$?BH@P1@@QEBAPEAHXZ"(ptr %v95)
  store ptr %t18, ptr %v97, align 8
  %t19 = load i8, ptr %v87, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = load i32, ptr %v88, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 %t20 to i32
  %t24 = add nsw i32 %t23, %t22
  %t25 = load double, ptr %v89, align 8
  %t26 = fptosi double %t25 to i32
  %t27 = mul nsw i32 %t26, 4
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v90, align 4
  %t30 = mul nsw i32 %t29, 8
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v91, align 4
  %t33 = mul nsw i32 %t32, 16
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v92, align 4
  %t36 = mul nsw i32 %t35, 32
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v94, align 4
  %t39 = mul nsw i32 %t38, 64
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr %v96, align 4
  %t42 = mul nsw i32 %t41, 128
  %t43 = add nsw i32 %t40, %t42
  %t44 = load ptr, ptr %v97, align 8
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 1024
  %t50 = add nsw i32 %t43, %t49
  store i32 %t50, ptr %v98, align 4
  %t51 = call i32 @"??$?BH@N1@@QEBAHXZ"(ptr %v99)
  store i32 %t51, ptr %v100, align 4
  %t52 = call ptr @"??$?BH@S@@QEBAPEAHXZ"(ptr %v101)
  store ptr %t52, ptr %v105, align 8
  %t53 = call ptr @"??$?BH@U@@QEBAPEAHXZ"(ptr %v102)
  store ptr %t53, ptr %v106, align 8
  %t54 = call ptr @"??$?BH@V@@QEBAPEBHXZ"(ptr %v103)
  store ptr %t54, ptr %v107, align 8
  %t55 = call ptr @"??$?BH@V@@QEBAPEAHXZ"(ptr %v103)
  store ptr %t55, ptr %v108, align 8
  %t56 = call double @"??$?BN@W0@@QEBANXZ"(ptr %v104)
  store double %t56, ptr %v109, align 8
  %t57 = load i32, ptr %v98, align 4
  %t58 = mul nsw i32 %t57, 7
  %t59 = load i32, ptr %v100, align 4
  %t60 = add nsw i32 %t58, %t59
  %t61 = load ptr, ptr %v105, align 8
  %t62 = icmp eq ptr %t61, null
  %t63 = zext i1 %t62 to i32
  %t64 = mul nsw i32 %t63, 2
  %t65 = add nsw i32 %t60, %t64
  %t66 = load ptr, ptr %v106, align 8
  %t67 = icmp eq ptr %t66, @"?cells@@3PAHA"
  %t68 = zext i1 %t67 to i32
  %t69 = mul nsw i32 %t68, 4
  %t70 = add nsw i32 %t65, %t69
  %t71 = load ptr, ptr %v107, align 8
  %t72 = ptrtoint ptr %t71 to i64
  %t73 = ptrtoint ptr @"?cells@@3PAHA" to i64
  %t74 = sub i64 %t72, %t73
  %t75 = sdiv exact i64 %t74, 4
  %t76 = trunc i64 %t75 to i32
  %t77 = mul nsw i32 %t76, 8
  %t78 = add nsw i32 %t70, %t77
  %t79 = load ptr, ptr %v108, align 8
  %t80 = ptrtoint ptr %t79 to i64
  %t81 = ptrtoint ptr @"?cells@@3PAHA" to i64
  %t82 = sub i64 %t80, %t81
  %t83 = sdiv exact i64 %t82, 4
  %t84 = trunc i64 %t83 to i32
  %t85 = mul nsw i32 %t84, 16
  %t86 = add nsw i32 %t78, %t85
  %t87 = load double, ptr %v109, align 8
  %t88 = fptosi double %t87 to i32
  %t89 = mul nsw i32 %t88, 32
  %t90 = add nsw i32 %t86, %t89
  store i32 %t90, ptr %v98, align 4
  %t91 = load i32, ptr %v98, align 4
  %t92 = mul nsw i32 %t91, 7
  %t93 = load i32, ptr @"?ran@@3HA", align 4
  %t94 = srem i32 %t93, 100000
  %t95 = add nsw i32 %t92, %t94
  ret i32 %t95
}

define linkonce_odr dso_local ptr @"??0C1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  %t3 = icmp ne i32 1, 0
  ret i1 %t3
}

$"??$?B_N@C1@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@C1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  ret i32 1
}

$"??$?BH@C1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local double @"??$?BN@C1@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  %t3 = sitofp i32 1 to double
  ret double %t3
}

$"??$?BN@C1@@QEBANXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BJ@C0@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ran@@3HA", align 4
  ret i32 0
}

$"??$?BJ@C0@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@P0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??$?BH@P0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@P1@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?cells@@3PAHA"
}

$"??$?BH@P1@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@N1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??$?BH@N1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@S@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@S@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@U@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?cells@@3PAHA"
}

$"??$?BH@U@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@V@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?cells@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??$?BH@V@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@V@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?cells@@3PAHA"
}

$"??$?BH@V@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local double @"??$?BN@W0@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 8 to double
  ret double %t0
}

$"??$?BN@W0@@QEBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@@QEAA@XZ" = comdat any

