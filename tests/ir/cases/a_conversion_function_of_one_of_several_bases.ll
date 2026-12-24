target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t1@n0@@YAHAEBUF@1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  call void @"??BC@n0@@QEBA?AUBig@1@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t2@n0@@YAHAEBUF@1@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v37 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  call void @"??BC@n0@@QEBA?AUBig@1@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %v37)
  %t1 = load i32, ptr %v37, align 4
  ret i32 %t1
}

define dso_local i32 @"?t3@n0@@YAHAEAUF@1@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  call void @"??BD@n0@@QEAA?AUBig@1@XZ"(ptr %t5, ptr sret([4 x i8]) align 4 %v40)
  %t6 = load i32, ptr %v40, align 4
  ret i32 %t6
}

define dso_local i32 @"?t4@n0@@YAHAEBUF@1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  call void @"??BC@n0@@QEBA?AUBig@1@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?t5@n0@@YAHAEBUH@1@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"??BG@n0@@QEBAHXZ"(ptr %t5)
  switch i32 %t6, label %L1 [
    i32 1, label %L2
    i32 8, label %L3
  ]
L2:
  ret i32 10
L3:
  ret i32 11
L1:
  ret i32 12
}

define dso_local i32 @"?t6@n0@@YAHAEBUH@1@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"??BG@n0@@QEBAHXZ"(ptr %t5)
  store i32 %t6, ptr %v54, align 4
  %t7 = load i32, ptr %v54, align 4
  ret i32 %t7
}

define dso_local i32 @"?t7@n0@@YAHAEBUH@1@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"??BG@n0@@QEBAHXZ"(ptr %t5)
  %t7 = add nsw i32 %t6, 1
  ret i32 %t7
}

define dso_local i32 @"?t8@n0@@YAHAEBUH@1@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v59 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  call void @"??BG@n0@@QEBA?AUBig@1@XZ"(ptr %t5, ptr sret([4 x i8]) align 4 %v59)
  %t6 = load i32, ptr %v59, align 4
  ret i32 %t6
}

define dso_local i32 @"?t9@n0@@YAHAEBUH@1@@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v62 = alloca [20 x i32], align 4
  store ptr %a0, ptr %v60, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 80, i1 false)
  %t0 = sext i32 8 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v62, i64 %t1
  store i32 13, ptr %t2, align 4
  %t3 = load ptr, ptr %v60, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = call i32 @"??BG@n0@@QEBAHXZ"(ptr %t8)
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v62, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %v60, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t14, i64 %t18
  %t20 = call i32 @"??BG@n0@@QEBAHXZ"(ptr %t19)
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t22 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  %t23 = add nsw i32 %t13, %t22
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca i32, align 4
  store i32 7, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

define linkonce_odr dso_local void @"??BC@n0@@QEBA?AUBig@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 4, ptr %ret, align 4
  ret void
}

$"??BC@n0@@QEBA?AUBig@1@XZ" = comdat any

define linkonce_odr dso_local void @"??BD@n0@@QEAA?AUBig@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 6, ptr %ret, align 4
  ret void
}

$"??BD@n0@@QEAA?AUBig@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BG@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"??BG@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??BG@n0@@QEBA?AUBig@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 9, ptr %ret, align 4
  ret void
}

$"??BG@n0@@QEBA?AUBig@1@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

