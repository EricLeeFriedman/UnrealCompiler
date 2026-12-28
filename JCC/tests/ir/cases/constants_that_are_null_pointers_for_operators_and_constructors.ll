target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??D@YAHAEBUX@@PEAD@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  ret i32 476
}

define dso_local i32 @"??D@YAHPEAHAEBUX@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  ret i32 308
}

define dso_local i32 @"?g@@YAHAEBUX@@ZZ"(ptr %a0, ...) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 141
}

define dso_local i32 @"?g@@YAHAEBUX@@PEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  ret i32 990
}

define dso_local i32 @"?h@@YAHZZ"(...) {
L0:
  ret i32 879
}

define dso_local i32 @"?h@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 102
}

define dso_local i32 @"?plain@@YAHAEAUX@@@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t0, ptr null)
  %t2 = load ptr, ptr %v61, align 8
  %t3 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t2, ptr null)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v61, align 8
  %t6 = call i32 @"??MX@@QEBAHPEQ0@H@Z"(ptr %t5, i32 -1)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v61, align 8
  %t9 = call i32 @"??D@YAHAEBUX@@PEAD@Z"(ptr %t8, ptr null)
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v61, align 8
  %t12 = call i32 @"??D@YAHPEAHAEBUX@@@Z"(ptr null, ptr %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v61, align 8
  %t15 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t14, ptr null)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %v61, align 8
  %t18 = mul nsw i32 0, 3
  %t19 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t17, ptr null)
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v61, align 8
  %t22 = call i32 @"??8X@@QEBAHPEAH@Z"(ptr %t21, ptr null)
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v61, align 8
  %t25 = call i32 @"??8X@@QEBAHPEAH@Z"(ptr %t24, ptr null)
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v61, align 8
  %t28 = call i32 @"??8X@@QEBAHPEAH@Z"(ptr %t27, ptr null)
  %t29 = icmp ne i32 %t28, 0
  %t30 = xor i1 %t29, true
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %t0 = call i32 @"?plain@@YAHAEAUX@@@Z"(ptr %v78)
  %t1 = call i32 @"??$templated@UX@@UY@@$0A@@@YAHAEAUX@@0H@Z"(ptr %v78, ptr %v78, i32 1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??HX@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 10
}

$"??HX@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??MX@@QEBAHPEQ0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  ret i32 574
}

$"??MX@@QEBAHPEQ0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??8X@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 994
}

$"??8X@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$templated@UX@@UY@@$0A@@@YAHAEAUX@@0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  store i32 %a2, ptr %v68, align 4
  store i32 0, ptr %v71, align 4
  store i32 0, ptr %v72, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = call ptr @"??0C@@QEAA@HPEAH@Z"(ptr %v73, i32 %t0, ptr null)
  %t2 = load i32, ptr %v71, align 4
  %t3 = mul nsw i32 %t2, 0
  %t4 = call ptr @"??0C@@QEAA@HPEAH@Z"(ptr %v74, i32 1, ptr null)
  %t5 = load i32, ptr %v68, align 4
  %t6 = call ptr @"??0C@@QEAA@HPEAH@Z"(ptr %v75, i32 %t5, ptr null)
  %t7 = call ptr (ptr, i32, ...) @"??0C@@QEAA@HZZ"(ptr %v76, i32 0)
  %t8 = load ptr, ptr %v66, align 8
  %t9 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t8, ptr null)
  %t10 = load ptr, ptr %v66, align 8
  %t11 = load i32, ptr %v71, align 4
  %t12 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t10, ptr null)
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v66, align 8
  %t15 = load i32, ptr %v72, align 4
  %t16 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t14, ptr null)
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i32, ptr %v71, align 4
  %t19 = load ptr, ptr %v66, align 8
  %t20 = call i32 @"??D@YAHAEBUX@@PEAD@Z"(ptr %t19, ptr null)
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr %v66, align 8
  %t23 = sub nsw i32 1, 1
  %t24 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t22, ptr null)
  %t25 = add nsw i32 %t21, %t24
  %t26 = load ptr, ptr %v66, align 8
  %t27 = call i32 @"??HX@@QEBAHPEAH@Z"(ptr %t26, ptr null)
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr %v66, align 8
  %t30 = load i32, ptr %v71, align 4
  %t31 = call i32 @"??MX@@QEBAHPEQ0@H@Z"(ptr %t29, i32 -1)
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v66, align 8
  %t34 = call i32 @"?g@@YAHAEBUX@@PEAH@Z"(ptr %t33, ptr null)
  %t35 = add nsw i32 %t32, %t34
  %t36 = load ptr, ptr %v67, align 8
  %t37 = call i32 (ptr, ...) @"?g@@YAHAEBUX@@ZZ"(ptr %t36, i32 0)
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v71, align 4
  %t40 = load ptr, ptr %v67, align 8
  %t41 = call i32 @"?g@@YAHAEBUX@@PEAH@Z"(ptr %t40, ptr null)
  %t42 = add nsw i32 %t38, %t41
  %t43 = load ptr, ptr %v66, align 8
  %t44 = call i32 @"?m@X@@QEAAHPEAH@Z"(ptr %t43, ptr null)
  %t45 = add nsw i32 %t42, %t44
  %t46 = load ptr, ptr %v67, align 8
  %t47 = call i32 (ptr, ...) @"?m@X@@QEAAHZZ"(ptr %t46, i32 0)
  %t48 = add nsw i32 %t45, %t47
  %t49 = load ptr, ptr %v67, align 8
  %t50 = load i32, ptr %v71, align 4
  %t51 = call i32 @"?m@X@@QEAAHPEAH@Z"(ptr %t49, ptr null)
  %t52 = add nsw i32 %t48, %t51
  %t53 = call i32 @"?s@X@@SAHPEAH@Z"(ptr null)
  %t54 = add nsw i32 %t52, %t53
  %t55 = call i32 (...) @"?s@X@@SAHZZ"(i32 0)
  %t56 = add nsw i32 %t54, %t55
  %t57 = load i32, ptr %v73, align 4
  %t58 = mul nsw i32 %t57, 3
  %t59 = add nsw i32 %t56, %t58
  %t60 = load i32, ptr %v74, align 4
  %t61 = mul nsw i32 %t60, 5
  %t62 = add nsw i32 %t59, %t61
  %t63 = load i32, ptr %v75, align 4
  %t64 = mul nsw i32 %t63, 7
  %t65 = add nsw i32 %t62, %t64
  %t66 = load i32, ptr %v76, align 4
  %t67 = mul nsw i32 %t66, 11
  %t68 = add nsw i32 %t65, %t67
  %t69 = load ptr, ptr %v66, align 8
  %t70 = call i32 @"?m@X@@QEAAHPEAH@Z"(ptr %t69, ptr null)
  %t71 = add nsw i32 %t68, %t70
  %t72 = call i32 (...) @"?h@@YAHZZ"(i32 0)
  %t73 = add nsw i32 %t71, %t72
  %t74 = mul nsw i32 0, 0
  %t75 = call i32 (...) @"?h@@YAHZZ"(i32 %t74)
  %t76 = add nsw i32 %t73, %t75
  %t77 = call i32 @"?h@@YAHPEAH@Z"(ptr null)
  %t78 = add nsw i32 %t76, %t77
  %t79 = call i32 (...) @"?h@@YAHZZ"(i32 0)
  %t80 = add nsw i32 %t78, %t79
  ret i32 %t80
}

$"??$templated@UX@@UY@@$0A@@@YAHAEAUX@@0H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 851, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HZZ"(ptr %this, i32 %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 915, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@HZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@X@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 298
}

$"?m@X@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@X@@QEAAHZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 907
}

$"?m@X@@QEAAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?s@X@@SAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 500
}

$"?s@X@@SAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@X@@SAHZZ"(...) comdat {
L0:
  ret i32 71
}

$"?s@X@@SAHZZ" = comdat any

