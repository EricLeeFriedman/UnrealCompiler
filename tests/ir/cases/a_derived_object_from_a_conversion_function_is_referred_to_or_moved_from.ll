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

define dso_local void @"?by_value@@YA?AUP@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?given_back@@YA?AUP@@UW@@@Z"(ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v60, align 1
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v60, ptr sret([4 x i8]) align 4 %m0)
  %t0 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %m0)
  ret void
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
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca [2 x [4 x i8]], align 4
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr %v70, i32 3)
  %t1 = call ptr @"??0Q@@QEAA@H@Z"(ptr %v71, i32 4)
  %t2 = call ptr @"??0Q@@QEAA@H@Z"(ptr %v72, i32 5)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v68, ptr sret([4 x i8]) align 4 %m0)
  %t3 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v73, ptr %m0)
  %t4 = load i32, ptr %v73, align 4
  call void @"?log@@YAXH@Z"(i32 %t4)
  call void @"??BK@@QEAA?BUQ@@XZ"(ptr %v69, ptr sret([4 x i8]) align 4 %m1)
  %t5 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %v74, ptr %m1)
  %t6 = load i32, ptr %v74, align 4
  call void @"?log@@YAXH@Z"(i32 %t6)
  %t7 = call ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %v70)
  %t8 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v75, ptr %t7)
  %t9 = load i32, ptr %v75, align 4
  call void @"?log@@YAXH@Z"(i32 %t9)
  %t10 = call ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %v71)
  %t11 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %v76, ptr %t10)
  %t12 = load i32, ptr %v76, align 4
  call void @"?log@@YAXH@Z"(i32 %t12)
  %t13 = call ptr @"??BC@@QEBAAEBUQ@@XZ"(ptr %v72)
  %t14 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %v77, ptr %t13)
  %t15 = load i32, ptr %v77, align 4
  call void @"?log@@YAXH@Z"(i32 %t15)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v68, ptr sret([4 x i8]) align 4 %m2)
  %t16 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v78, ptr %m2)
  %t17 = load i32, ptr %v78, align 4
  call void @"?log@@YAXH@Z"(i32 %t17)
  %t18 = call ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %v70)
  %t19 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v79, ptr %t18)
  %t20 = load i32, ptr %v79, align 4
  call void @"?log@@YAXH@Z"(i32 %t20)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v68, ptr sret([4 x i8]) align 4 %m4)
  %t21 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %m3, ptr %m4)
  call void @"?by_value@@YA?AUP@@U1@@Z"(ptr sret([4 x i8]) align 4 %m5, ptr %m3)
  %t22 = load i32, ptr %m5, align 4
  call void @"?log@@YAXH@Z"(i32 %t22)
  %t23 = call ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %v70)
  %t24 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t23)
  call void @"?by_value@@YA?AUP@@U1@@Z"(ptr sret([4 x i8]) align 4 %m7, ptr %m6)
  %t25 = load i32, ptr %m7, align 4
  call void @"?log@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %m8, align 1
  call void @"?given_back@@YA?AUP@@UW@@@Z"(ptr sret([4 x i8]) align 4 %m9, i8 %t26)
  %t27 = load i32, ptr %m9, align 4
  call void @"?log@@YAXH@Z"(i32 %t27)
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v68, ptr sret([4 x i8]) align 4 %m10)
  %t28 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v80, ptr %m10)
  %t29 = getelementptr inbounds i8, ptr %v80, i64 4
  store i32 1, ptr %t29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %v68, ptr sret([4 x i8]) align 4 %m11)
  %t30 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v81, ptr %m11)
  %t31 = getelementptr inbounds i8, ptr %v81, i64 4
  %t32 = call ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %v70)
  %t33 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t31, ptr %t32)
  %t34 = call ptr @"??0M@@QEAA@XZ"(ptr %v82)
  %t35 = load i32, ptr %v80, align 4
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v81, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t35, %t39
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v81, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t40, %t44
  %t46 = load i32, ptr %v82, align 4
  %t47 = add nsw i32 %t45, %t46
  %t48 = getelementptr inbounds i8, ptr %v82, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  call void @"?log@@YAXH@Z"(i32 %t50)
  %t51 = call ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %v71)
  store ptr %t51, ptr %v83, align 8
  %t52 = load ptr, ptr %v83, align 8
  %t53 = icmp eq ptr %t52, %v71
  %t54 = zext i1 %t53 to i32
  call void @"?log@@YAXH@Z"(i32 %t54)
  %t55 = call ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %v71)
  store ptr %t55, ptr %v84, align 8
  %t56 = load ptr, ptr %v84, align 8
  %t57 = icmp eq ptr %t56, %v71
  %t58 = zext i1 %t57 to i32
  call void @"?log@@YAXH@Z"(i32 %t58)
  %t59 = call ptr @"??BC@@QEBAAEBUQ@@XZ"(ptr %v72)
  store ptr %t59, ptr %v85, align 8
  %t60 = load ptr, ptr %v85, align 8
  %t61 = icmp eq ptr %t60, %v72
  %t62 = zext i1 %t61 to i32
  call void @"?log@@YAXH@Z"(i32 %t62)
  %t63 = call ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %v70)
  store ptr %t63, ptr %v86, align 8
  %t64 = load ptr, ptr %v86, align 8
  %t65 = icmp eq ptr %t64, %v70
  %t66 = zext i1 %t65 to i32
  call void @"?log@@YAXH@Z"(i32 %t66)
  call void @llvm.memset.p0.i64(ptr align 8 %v87, i8 0, i64 16, i1 false)
  %t67 = call ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %v71)
  store ptr %t67, ptr %v87, align 8
  %t68 = getelementptr inbounds i8, ptr %v87, i64 8
  store i32 1, ptr %t68, align 4
  %t69 = load ptr, ptr %v87, align 8
  %t70 = icmp eq ptr %t69, %v71
  %t71 = zext i1 %t70 to i32
  call void @"?log@@YAXH@Z"(i32 %t71)
  %t72 = call i32 @"??$through@AEAUL@@@@YAHAEAUL@@@Z"(ptr %v71)
  %t73 = mul nsw i32 %t72, 100
  %t74 = call i32 @"??$through@AEBUC@@@@YAHAEBUC@@@Z"(ptr %v72)
  %t75 = add nsw i32 %t73, %t74
  call void @"?log@@YAXH@Z"(i32 %t75)
  %t76 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 200
  store i32 %t4, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 2)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BW@@QEAA?AUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr %ret, i32 1)
  ret void
}

$"??BW@@QEAA?AUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = call ptr @"??0P@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Q@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??BK@@QEAA?BUQ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr %ret, i32 2)
  ret void
}

$"??BK@@QEAA?BUQ@@XZ" = comdat any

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
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 1)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BX@@QEAA$$QEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BX@@QEAA$$QEAUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BL@@QEAAAEAUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BC@@QEBAAEBUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BC@@QEBAAEBUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  %t2 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %m1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"??BW@@QEAA?AUQ@@XZ"(ptr %m2, ptr sret([4 x i8]) align 4 %m3)
  %t4 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %m3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$through@AEAUL@@@@YAHAEAUL@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"??BL@@QEAAAEAUQ@@XZ"(ptr %t0)
  store ptr %t1, ptr %v66, align 8
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$through@AEAUL@@@@YAHAEAUL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$through@AEBUC@@@@YAHAEBUC@@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"??BC@@QEBAAEBUQ@@XZ"(ptr %t0)
  store ptr %t1, ptr %v66, align 8
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$through@AEBUC@@@@YAHAEBUC@@@Z" = comdat any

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
  ret ptr %t3
}

$"??0P@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

