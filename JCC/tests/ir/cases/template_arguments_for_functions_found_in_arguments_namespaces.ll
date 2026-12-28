target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@user@@YAHAEBUItem@1@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?total@user@@YAHXZ"() {
L0:
  %v45 = alloca [3 x [4 x i8]], align 4
  %v46 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 16, i1 false)
  store ptr %v45, ptr %v46, align 8
  %t2 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"??$sum@UItem@user@@U?$Page@UItem@user@@@store@@@store@@YAHAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@P6AHAEBUItem@user@@@Z@Z"(ptr %v46, ptr @"?twice@user@@YAHAEBUItem@1@@Z")
  %t4 = call i32 @"??$first@JUItem@user@@U?$Page@UItem@user@@@store@@@store@@YAJAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@@Z"(ptr %v46)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?total@user@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$sum@UItem@user@@U?$Page@UItem@user@@@store@@@store@@YAHAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@P6AHAEBUItem@user@@@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v27, align 8
  store i32 0, ptr %v30, align 4
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = load ptr, ptr %v25, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load ptr, ptr %v25, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %v31, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = call i32 %t5(ptr %t11)
  %t13 = load i32, ptr %v30, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v30, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v31, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v31, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v30, align 4
  ret i32 %t17
}

$"??$sum@UItem@user@@U?$Page@UItem@user@@@store@@@store@@YAHAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@P6AHAEBUItem@user@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$first@JUItem@user@@U?$Page@UItem@user@@@store@@@store@@YAJAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$first@JUItem@user@@U?$Page@UItem@user@@@store@@@store@@YAJAEBU?$Paged@UItem@user@@U?$Page@UItem@user@@@store@@@0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

