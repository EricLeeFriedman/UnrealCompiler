target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v89, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v92 = alloca [8 x i8], align 4
  %v93 = alloca [8 x i8], align 4
  %v94 = alloca [8 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [8 x i8], align 4
  %v97 = alloca [8 x i8], align 4
  %v98 = alloca [8 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  %v100 = alloca [8 x i8], align 4
  store i32 5, ptr %v92, align 4
  %t0 = getelementptr inbounds i8, ptr %v92, i64 4
  store i32 9, ptr %t0, align 4
  store i32 5, ptr %v93, align 4
  %t1 = getelementptr inbounds i8, ptr %v93, i64 4
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v93, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??$?4UDA@@@Any@@QEAAAEAU0@AEBUDA@@@Z"(ptr %v92, ptr %v93)
  %t4 = load i32, ptr %v92, align 4
  call void @"?add@@YAXH@Z"(i32 %t4)
  %t5 = getelementptr inbounds i8, ptr %v92, i64 4
  %t6 = load i32, ptr %t5, align 4
  call void @"?add@@YAXH@Z"(i32 %t6)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 9, ptr %t7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v92, ptr align 4 %m0, i64 8, i1 false)
  %t8 = load i32, ptr %v92, align 4
  call void @"?add@@YAXH@Z"(i32 %t8)
  store i32 1, ptr %v94, align 4
  %t9 = getelementptr inbounds i8, ptr %v94, i64 4
  store i32 9, ptr %t9, align 4
  store i32 1, ptr %v95, align 4
  store i32 11, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v94, ptr align 4 %v95, i64 4, i1 false)
  %t10 = load i32, ptr %v94, align 4
  call void @"?add@@YAXH@Z"(i32 %t10)
  %t11 = getelementptr inbounds i8, ptr %v94, i64 4
  %t12 = load i32, ptr %t11, align 4
  call void @"?add@@YAXH@Z"(i32 %t12)
  call void @"??BMakesB@@QEBA?AUB@@XZ"(ptr %m2, ptr sret([8 x i8]) align 4 %m1)
  %t13 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v94, ptr %m1)
  %t14 = getelementptr inbounds i8, ptr %v94, i64 4
  %t15 = load i32, ptr %t14, align 4
  call void @"?add@@YAXH@Z"(i32 %t15)
  call void @"??BMakesP@@QEBA?AUP@@XZ"(ptr %m4, ptr sret([4 x i8]) align 4 %m3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v94, ptr align 4 %m3, i64 4, i1 false)
  %t16 = load i32, ptr %v94, align 4
  call void @"?add@@YAXH@Z"(i32 %t16)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v94, ptr align 4 %v95, i64 4, i1 false)
  %t17 = load i32, ptr %v94, align 4
  call void @"?add@@YAXH@Z"(i32 %t17)
  store i32 3, ptr %v96, align 4
  %t18 = getelementptr inbounds i8, ptr %v96, i64 4
  store i32 9, ptr %t18, align 4
  store i32 3, ptr %v97, align 4
  %t19 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 9, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 8, ptr %t20, align 4
  %t21 = call ptr @"??4Own@@QEAAAEAU0@AEBU0@@Z"(ptr %v96, ptr %v97)
  %t22 = getelementptr inbounds i8, ptr %v96, i64 4
  %t23 = getelementptr inbounds i8, ptr %v97, i64 4
  %t24 = load i32, ptr %t23, align 4
  store i32 %t24, ptr %t22, align 4
  %t25 = load i32, ptr %v96, align 4
  call void @"?add@@YAXH@Z"(i32 %t25)
  %t26 = getelementptr inbounds i8, ptr %v96, i64 4
  %t27 = load i32, ptr %t26, align 4
  call void @"?add@@YAXH@Z"(i32 %t27)
  call void @"??BMakesDC@@QEBA?AUDC@@XZ"(ptr %m5, ptr sret([8 x i8]) align 4 %m6)
  %t28 = call ptr @"??4Own@@QEAAAEAU0@AEBU0@@Z"(ptr %v96, ptr %m6)
  %t29 = getelementptr inbounds i8, ptr %v96, i64 4
  %t30 = getelementptr inbounds i8, ptr %m6, i64 4
  %t31 = load i32, ptr %t30, align 4
  store i32 %t31, ptr %t29, align 4
  %t32 = load i32, ptr %v96, align 4
  call void @"?add@@YAXH@Z"(i32 %t32)
  %t33 = call ptr @"??4Own@@QEAAAEAU0@AEBU0@@Z"(ptr %v96, ptr %v97)
  %t34 = getelementptr inbounds i8, ptr %v96, i64 4
  %t35 = getelementptr inbounds i8, ptr %v97, i64 4
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %t34, align 4
  %t37 = load i32, ptr %v96, align 4
  call void @"?add@@YAXH@Z"(i32 %t37)
  store i32 1, ptr %v98, align 4
  %t38 = getelementptr inbounds i8, ptr %v98, i64 4
  store i32 9, ptr %t38, align 4
  %t39 = call ptr @"??4D@@QEAAAEAU0@AEBUP@@@Z"(ptr %v98, ptr %v95)
  %t40 = getelementptr inbounds i8, ptr %v98, i64 4
  %t41 = load i32, ptr %t40, align 4
  call void @"?add@@YAXH@Z"(i32 %t41)
  %t42 = call ptr @"??4D@@QEAAAEAU0@AEBUP@@@Z"(ptr %v98, ptr %v95)
  %t43 = load i32, ptr %v98, align 4
  call void @"?add@@YAXH@Z"(i32 %t43)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 1, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v98, ptr align 4 %m7, i64 4, i1 false)
  %t44 = getelementptr inbounds i8, ptr %v98, i64 4
  %t45 = load i32, ptr %t44, align 4
  call void @"?add@@YAXH@Z"(i32 %t45)
  %t46 = load i32, ptr %v98, align 4
  call void @"?add@@YAXH@Z"(i32 %t46)
  %t47 = call ptr @"??0E@@QEAA@H@Z"(ptr %v99, i32 12)
  call void @"?to@E@@QEBAXAEAUB@@@Z"(ptr %v99, ptr %v94)
  %t48 = load i32, ptr %v94, align 4
  call void @"?add@@YAXH@Z"(i32 %t48)
  store i32 1, ptr %v100, align 4
  %t49 = getelementptr inbounds i8, ptr %v100, i64 4
  store i32 6, ptr %t49, align 4
  call void @"?go@DF@@QEAAXAEBUP@@@Z"(ptr %v100, ptr %v95)
  %t50 = load i32, ptr %v100, align 4
  call void @"?add@@YAXH@Z"(i32 %t50)
  %t51 = getelementptr inbounds i8, ptr %v100, i64 4
  %t52 = load i32, ptr %t51, align 4
  call void @"?add@@YAXH@Z"(i32 %t52)
  %t53 = load i32, ptr @"?h@@3HA", align 4
  %t54 = and i32 %t53, 2147483647
  ret i32 %t54
}

define linkonce_odr dso_local ptr @"??$?4UDA@@@Any@@QEAAAEAU0@AEBUDA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4UDA@@@Any@@QEAAAEAU0@AEBUDA@@@Z" = comdat any

define linkonce_odr dso_local void @"??BMakesB@@QEBA?AUB@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 44, ptr %t1, align 4
  ret void
}

$"??BMakesB@@QEBA?AUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4B@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BMakesP@@QEBA?AUP@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr %v53, align 4
  store i32 45, ptr %v53, align 4
  ret void
}

$"??BMakesP@@QEBA?AUP@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Own@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 31
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Own@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BMakesDC@@QEBA?AUDC@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 3, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 9, ptr %t0, align 4
  ret void
}

$"??BMakesDC@@QEBA?AUDC@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4D@@QEAAAEAU0@AEBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 80
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4D@@QEAAAEAU0@AEBUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v74, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?to@E@@QEBAXAEAUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v76, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?to@E@@QEBAXAEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?go@DF@@QEAAXAEBUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v86, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  ret void
}

$"?go@DF@@QEAAXAEBUP@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

