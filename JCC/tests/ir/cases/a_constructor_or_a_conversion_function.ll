target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0ByConst@n0@@QEAA@AEBUFrom@1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local ptr @"??0ByMove@n0@@QEAA@$$QEAUFrom@1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %t0, i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local ptr @"??0Made@n0@@QEAA@AEBURef@1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local ptr @"??0Got@n0@@QEAA@AEBUExpl@1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %t0, i32 4)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local void @"??BSrc@n0@@QEGAA?BUOut@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %ret, i32 40)
  ret void
}

define dso_local void @"?back@n0@@YA?AUOut@1@USrc@1@@Z"(ptr sret([4 x i8]) align 4 %ret, i8 %a0) {
L0:
  %v100 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v100, align 1
  call void @"??BSrc@n0@@QEGAA?BUOut@1@XZ"(ptr %v100, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v170 = alloca i32, align 4
  store i32 7, ptr %v170, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v170, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v170, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v170, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v170, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v170, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v170, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v170, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v170, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v170, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v170, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v170, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v170, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v170, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v170, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v170, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v170, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v170, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v170, align 4
  %t27 = call i32 @"?t10@n0@@YAHXZ"()
  %t28 = load i32, ptr %v170, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v170, align 4
  %t30 = call i32 @"?t11@n0@@YAHXZ"()
  %t31 = load i32, ptr %v170, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v170, align 4
  %t33 = call i32 @"?t12@n0@@YAHXZ"()
  %t34 = load i32, ptr %v170, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v170, align 4
  %t36 = call i32 @"?t13@n0@@YAHXZ"()
  %t37 = load i32, ptr %v170, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v170, align 4
  %t39 = call i32 @"?t14@n0@@YAHXZ"()
  %t40 = load i32, ptr %v170, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v170, align 4
  %t42 = call i32 @"?t15@n0@@YAHXZ"()
  %t43 = load i32, ptr %v170, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v170, align 4
  %t45 = load i32, ptr %v170, align 4
  %t46 = and i32 %t45, 2147483647
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??0Num@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Num@n0@@QEAA@H@Z" = comdat any

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [4 x i8], align 4
  call void @"??BFrom@n0@@QEAA?AUByConst@1@XZ"(ptr %v37, ptr sret([4 x i8]) align 4 %v38)
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v166 = alloca i32, align 4
  %v167 = alloca i32, align 4
  store i32 %a0, ptr %v166, align 4
  store i32 %a1, ptr %v167, align 4
  %t0 = load i32, ptr %v166, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v167, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0ByConst@n0@@QEAA@AEBUFrom@1@@Z"(ptr %v41, ptr %v40)
  %t1 = load i32, ptr %v41, align 4
  ret i32 %t1
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [4 x i8], align 4
  call void @"??BFrom@n0@@QEGAA?AUByMove@1@XZ"(ptr %v43, ptr sret([4 x i8]) align 4 %v44)
  %t0 = load i32, ptr %v44, align 4
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0ByMove@n0@@QEAA@$$QEAUFrom@1@@Z"(ptr %v46, ptr %m0)
  %t1 = call ptr @"??0ByMove@n0@@QEAA@$$QEAUFrom@1@@Z"(ptr %v47, ptr %m1)
  %t2 = load i32, ptr %v46, align 4
  ret i32 %t2
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  %t0 = call ptr @"??0ByMove@n0@@QEAA@$$QEAUFrom@1@@Z"(ptr %m0, ptr %m1)
  store ptr %m0, ptr %v49, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0ByMove@n0@@QEAA@$$QEAUFrom@1@@Z"(ptr %m0, ptr %m1)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [8 x i8], align 8
  %v66 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %v64, i32 20)
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 8, i1 false)
  store ptr %v64, ptr %v65, align 8
  %t1 = call ptr @"??0Made@n0@@QEAA@AEBURef@1@@Z"(ptr %v66, ptr %v65)
  %t2 = load i32, ptr %v66, align 4
  ret i32 %t2
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %v68, i32 20)
  call void @llvm.memset.p0.i64(ptr align 8 %v69, i8 0, i64 8, i1 false)
  store ptr %v68, ptr %v69, align 8
  %t1 = call ptr @"??BRef@n0@@QEAAAEAUMade@1@XZ"(ptr %v69)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v70, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr %v70, align 4
  ret i32 %t2
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v85 = alloca [8 x i8], align 8
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 8, i1 false)
  store ptr null, ptr %v85, align 8
  call void @"??BExpl@n0@@QEAA?AUGot@1@XZ"(ptr %v85, ptr sret([4 x i8]) align 4 %v86)
  %t0 = call ptr @"??0Got@n0@@QEAA@AEBUExpl@1@@Z"(ptr %v87, ptr %v85)
  %t1 = load i32, ptr %v86, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v87, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [8 x i8], align 8
  %v91 = alloca ptr, align 8
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %v89, i32 31)
  call void @llvm.memset.p0.i64(ptr align 8 %v90, i8 0, i64 8, i1 false)
  store ptr %v89, ptr %v90, align 8
  %t1 = call ptr @"??BExpl@n0@@QEBAAEBUGot@1@XZ"(ptr %v90)
  store ptr %t1, ptr %v91, align 8
  %t2 = load ptr, ptr %v91, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  call void @"?back@n0@@YA?AUOut@1@USrc@1@@Z"(ptr sret([4 x i8]) align 4 %m1, i8 %t0)
  %t1 = load i32, ptr %m1, align 4
  ret i32 %t1
}

define internal i32 @"?t12@n0@@YAHXZ"() {
L0:
  %v115 = alloca [4 x i8], align 4
  %v116 = alloca [8 x i8], align 8
  %v117 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %v115, i32 5)
  call void @llvm.memset.p0.i64(ptr align 8 %v116, i8 0, i64 8, i1 false)
  store ptr %v115, ptr %v116, align 8
  %t1 = call ptr @"??BGiver@n0@@QEBA$$QEAUMv@1@XZ"(ptr %v116)
  %t2 = call ptr @"??0Mv@n0@@QEAA@$$QEAU01@@Z"(ptr %v117, ptr %t1)
  %t3 = load i32, ptr %v117, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v115, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t13@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v141 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$V@M@n0@@QEAA@XZ"(ptr %v141)
  %t1 = call ptr @"??0Dep@n0@@QEAA@AEBU?$V@M@1@@Z"(ptr %m1, ptr %v141)
  call void @"??BDep@n0@@QEBA?AU?$V@N@1@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m0)
  %t2 = call i32 @"?take@n0@@YAHU?$V@N@1@@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v143 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Dep@n0@@QEAA@XZ"(ptr %v143)
  call void @"??BDep@n0@@QEBA?AU?$V@N@1@XZ"(ptr %v143, ptr sret([16 x i8]) align 8 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v161 = alloca [1 x i8], align 1
  %v162 = alloca [4 x i8], align 4
  %v163 = alloca [4 x i8], align 4
  %v164 = alloca [4 x i8], align 4
  %v165 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0AEAUIm@n0@@@Any@n0@@QEAA@AEAUIm@1@@Z"(ptr %v162, ptr %v161)
  %t1 = call ptr @"??$?0AEAUIm@n0@@@Any@n0@@QEAA@AEAUIm@1@@Z"(ptr %v163, ptr %v161)
  call void @"??BIm@n0@@QEAA?AUAny@1@XZ"(ptr %v161, ptr sret([4 x i8]) align 4 %v164)
  %t2 = call ptr @"??$?0UEx@n0@@@Any@n0@@QEAA@$$QEAUEx@1@@Z"(ptr %v165, ptr %m0)
  %t3 = load i32, ptr %v162, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr %v163, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v164, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v165, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"??BFrom@n0@@QEAA?AUByConst@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %ret, i32 10)
  ret void
}

$"??BFrom@n0@@QEAA?AUByConst@1@XZ" = comdat any

define linkonce_odr dso_local void @"??BFrom@n0@@QEGAA?AUByMove@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %ret, i32 11)
  ret void
}

$"??BFrom@n0@@QEGAA?AUByMove@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BRef@n0@@QEAAAEAUMade@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BRef@n0@@QEAAAEAUMade@1@XZ" = comdat any

define linkonce_odr dso_local void @"??BExpl@n0@@QEAA?AUGot@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %ret, i32 30)
  ret void
}

$"??BExpl@n0@@QEAA?AUGot@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BExpl@n0@@QEBAAEBUGot@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BExpl@n0@@QEBAAEBUGot@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BGiver@n0@@QEBA$$QEAUMv@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BGiver@n0@@QEBA$$QEAUMv@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mv@n0@@QEAA@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v106, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = call ptr @"??0Num@n0@@QEAA@H@Z"(ptr %t0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %v106, align 8
  store i32 0, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Mv@n0@@QEAA@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@M@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store float 0.0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$V@M@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Dep@n0@@QEAA@AEBU?$V@M@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v135, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Dep@n0@@QEAA@AEBU?$V@M@1@@Z" = comdat any

define linkonce_odr dso_local void @"??BDep@n0@@QEBA?AU?$V@N@1@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$V@N@n0@@QEAA@NH@Z"(ptr %ret, double 0x4000000000000000, i32 8)
  ret void
}

$"??BDep@n0@@QEBA?AU?$V@N@1@XZ" = comdat any

define internal i32 @"?take@n0@@YAHU?$V@N@1@@Z"(ptr %a0) {
L0:
  %v138 = alloca ptr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %v138, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Dep@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$V@M@n0@@QEAA@MH@Z"(ptr %t0, float 0x3FF0000000000000, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Dep@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUIm@n0@@@Any@n0@@QEAA@AEAUIm@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v151, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0AEAUIm@n0@@@Any@n0@@QEAA@AEAUIm@1@@Z" = comdat any

define linkonce_odr dso_local void @"??BIm@n0@@QEAA?AUAny@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Any@n0@@QEAA@HH@Z"(ptr %ret, i32 5, i32 0)
  ret void
}

$"??BIm@n0@@QEAA?AUAny@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UEx@n0@@@Any@n0@@QEAA@$$QEAUEx@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v151, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UEx@n0@@@Any@n0@@QEAA@$$QEAUEx@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@N@n0@@QEAA@NH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca double, align 8
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v125, align 8
  store i32 %a1, ptr %v126, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v125, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v126, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@N@n0@@QEAA@NH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@M@n0@@QEAA@MH@Z"(ptr %this, float %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca float, align 4
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v125, align 4
  store i32 %a1, ptr %v126, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v125, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v126, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@M@n0@@QEAA@MH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@n0@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca i32, align 4
  %v148 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v147, align 4
  store i32 %a1, ptr %v148, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v147, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Any@n0@@QEAA@HH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

