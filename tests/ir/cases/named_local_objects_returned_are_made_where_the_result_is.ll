target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  %v76 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v76, i32 %t0)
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
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [1 x i8], align 1
  %v77 = alloca [16 x i8], align 8
  call void @"??$build@UT@@@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %v72, i32 4)
  %t0 = load i32, ptr %v72, align 4
  call void @"?put@@YAXH@Z"(i32 %t0)
  call void @"??1T@@QEAA@XZ"(ptr %v72)
  call void @"?pick@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m0, i1 zeroext true)
  %t1 = load i32, ptr %m0, align 4
  call void @"?put@@YAXH@Z"(i32 %t1)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?pick@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m1, i1 zeroext false)
  %t2 = load i32, ptr %m1, align 4
  call void @"?put@@YAXH@Z"(i32 %t2)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  call void @"?either@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m2, i1 zeroext true)
  %t3 = load i32, ptr %m2, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  call void @"?either@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m3, i1 zeroext false)
  %t4 = load i32, ptr %m3, align 4
  call void @"?put@@YAXH@Z"(i32 %t4)
  call void @"??1T@@QEAA@XZ"(ptr %m3)
  call void @"?nested@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m4, i1 zeroext true)
  %t5 = load i32, ptr %m4, align 4
  call void @"?put@@YAXH@Z"(i32 %t5)
  call void @"??1T@@QEAA@XZ"(ptr %m4)
  call void @"?nested@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %m5, i1 zeroext false)
  %t6 = load i32, ptr %m5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  call void @"??1T@@QEAA@XZ"(ptr %m5)
  call void @"?loop@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m6, i32 2)
  %t7 = load i32, ptr %m6, align 4
  call void @"?put@@YAXH@Z"(i32 %t7)
  call void @"??1T@@QEAA@XZ"(ptr %m6)
  %t8 = call ptr @"??0T@@QEAA@H@Z"(ptr %v73, i32 3)
  call void @"?get@R@@QEBA?AUT@@XZ"(ptr %v73, ptr sret([4 x i8]) align 4 %m7)
  %t9 = load i32, ptr %m7, align 4
  call void @"?put@@YAXH@Z"(i32 %t9)
  call void @"??1T@@QEAA@XZ"(ptr %m7)
  call void @"??1T@@QEAA@XZ"(ptr %v73)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 %m8, i64 1, i1 false)
  call void @"lambda.0"(ptr %v74, ptr sret([4 x i8]) align 4 %m9, i32 4)
  %t10 = load i32, ptr %m9, align 4
  call void @"?put@@YAXH@Z"(i32 %t10)
  call void @"??1T@@QEAA@XZ"(ptr %m9)
  call void @"?keeps@@YA?AUSelf@@H@Z"(ptr sret([16 x i8]) align 8 %v77, i32 6)
  %t11 = load ptr, ptr %v77, align 8
  %t12 = icmp eq ptr %t11, %v77
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 61, %L1 ], [ 62, %L2 ]
  call void @"?put@@YAXH@Z"(i32 %t13)
  call void @"?put@@YAXH@Z"(i32 999)
  %t14 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t14
}

define linkonce_odr dso_local void @"??$build@UT@@@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v44 = alloca i32, align 4
  %v47 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v47, i32 %t0)
  call void @"?put@@YAXH@Z"(i32 1)
  ret void
}

$"??$build@UT@@@@YA?AUT@@H@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"?put@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define internal void @"?pick@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %v48 = alloca i8, align 1
  %v50 = getelementptr inbounds i8, ptr %ret, i64 0
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v48, align 1
  %t1 = load i8, ptr %v48, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 5)
  ret void
L2:
  %t4 = call ptr @"??0T@@QEAA@H@Z"(ptr %v50, i32 1)
  %t5 = load i32, ptr %v50, align 4
  call void @"?put@@YAXH@Z"(i32 %t5)
  ret void
}

define internal void @"?either@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %v51 = alloca i8, align 1
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v51, align 1
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v53, i32 1)
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v54, i32 2)
  %t3 = load i8, ptr %v51, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %v53)
  call void @"??1T@@QEAA@XZ"(ptr %v54)
  call void @"??1T@@QEAA@XZ"(ptr %v53)
  ret void
L2:
  %t6 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %v54)
  call void @"??1T@@QEAA@XZ"(ptr %v54)
  call void @"??1T@@QEAA@XZ"(ptr %v53)
  ret void
}

define internal void @"?nested@@YA?AUT@@_N@Z"(ptr sret([4 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %v55 = alloca i8, align 1
  %v57 = getelementptr inbounds i8, ptr %ret, i64 0
  %v58 = getelementptr inbounds i8, ptr %ret, i64 0
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v55, align 1
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v57, i32 1)
  %t2 = load i8, ptr %v55, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  ret void
L2:
  call void @"??1T@@QEAA@XZ"(ptr %v57)
  %t4 = call ptr @"??0T@@QEAA@H@Z"(ptr %v58, i32 2)
  ret void
}

define internal void @"?loop@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v59, align 4
  store i32 0, ptr %v61, align 4
  br label %L1
L1:
  br label %L2
L2:
  %t0 = load i32, ptr %v61, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v62, i32 %t0)
  %t2 = load i32, ptr %v61, align 4
  %t3 = load i32, ptr %v59, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L5, label %L6
L5:
  ret void
L6:
  call void @"??1T@@QEAA@XZ"(ptr %v62)
  br label %L3
L3:
  %t5 = load i32, ptr %v61, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v61, align 4
  br label %L1
L4:
  unreachable
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?get@R@@QEBA?AUT@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0T@@QEAA@H@Z"(ptr %v70, i32 %t2)
  ret void
}

$"?get@R@@QEBA?AUT@@XZ" = comdat any

define internal void @"?keeps@@YA?AUSelf@@H@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  %v65 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = call ptr @"??0Self@@QEAA@H@Z"(ptr %v65, i32 %t0)
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Self@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v39, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Self@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

