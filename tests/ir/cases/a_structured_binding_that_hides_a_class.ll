target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@Triple@@2HA" = dso_local global i32 3, align 4

define dso_local i32 @"?f@@YAHUPair@@@Z"(i64 %a0) {
L0:
  %v28 = alloca [8 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %v28, i64 8, i1 false)
  store ptr %v30, ptr %v31, align 8
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store ptr %t0, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  %t1 = call i32 @"?getArch@Triple@@QEBA?AW4Arch@1@XZ"(ptr %v33)
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
L2:
  %t5 = call i32 @"?getArch@Triple@@QEBA?AW4Arch@1@XZ"(ptr %v33)
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load ptr, ptr %v32, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr @"?n@Triple@@2HA", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?get@Triple@@SAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
L4:
  ret i32 9
}

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  store i32 %t0, ptr %v47, align 4
  %t1 = load i32, ptr %v47, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v49 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  store i32 1, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i32 @"?f@@YAHUPair@@@Z"(i64 %t4)
  %t6 = mul nsw i32 %t5, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v49, i64 16, i1 false)
  %t7 = call i32 @"??$g@UQ@@@@YAHUQ@@@Z"(ptr %m1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?h@@YAHH@Z"(i32 5)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?getArch@Triple@@QEBA?AW4Arch@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?getArch@Triple@@QEBA?AW4Arch@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Triple@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?get@Triple@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UQ@@@@YAHUQ@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v35 = alloca ptr, align 8
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %t5, i64 8, i1 false)
  store ptr %v38, ptr %v39, align 8
  %t6 = getelementptr inbounds i8, ptr %v38, i64 4
  store ptr %t6, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  %t7 = call i32 @"?getArch@Triple@@QEBA?AW4Arch@1@XZ"(ptr %v41)
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = load ptr, ptr %v39, align 8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
L6:
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = trunc i64 16 to i32
  ret i32 %t13
}

$"??$g@UQ@@@@YAHUQ@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

