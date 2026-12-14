target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = load i32, ptr %v79, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v77 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 0, ptr %v77, align 4
  %t0 = getelementptr inbounds i8, ptr %v77, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v77, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v77, i64 12
  store i32 8, ptr %t2, align 4
  %t3 = call i32 @"?Fractional@Filter@@QEBAHXZ"(ptr %v77)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"??$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v81, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call i32 @"??$Projection@PEQRate@@I$$V@@YA?A_P$$QEAPEQRate@@I@Z"(ptr %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %v81, align 8
  call void @"??$Projection@AEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@$$V@@YA?A_PAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %m1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v72 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v72, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load ptr, ptr %v81, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.1"(ptr %t0, i32 %t2, i32 %t4)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v72 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v72, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v72, i64 1, i1 false)
  store i32 3, ptr %m1, align 4
  store i32 4, ptr %m2, align 4
  %t0 = call i32 @"lambda.4"(ptr %m0, ptr %m1, ptr %m2)
  ret i32 %t0
}

$"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Projection@PEQRate@@I$$V@@YA?A_P$$QEAPEQRate@@I@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 -1, ptr %m0, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$Projection@PEQRate@@I$$V@@YA?A_P$$QEAPEQRate@@I@Z" = comdat any

define linkonce_odr dso_local void @"??$Projection@AEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@$$V@@YA?A_PAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  ret void
}

$"??$Projection@AEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@$$V@@YA?A_PAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z" = comdat any

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = icmp ugt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v70, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ult i32 %t2, %t5
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

define dso_local i32 @"?Fractional@Filter@@QEBAHXZ"(ptr %this) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v69 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v69, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %m2, align 4
  call void @"??$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m3, ptr %m2, ptr %v69)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m3, i64 16, i1 false)
  %t2 = call i32 @"??$Count@URate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ1@IAEBV2?0??Fractional@Filter@@QEBAHXZ@@Z@@@YAHAEAY02$$CBURate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ0@IAEBV1?0??Fractional@Filter@@QEBAHXZ@@Z@@Z"(ptr %t1, ptr %m1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 12
  %t6 = load i32, ptr %t5, align 4
  %t7 = udiv i32 %t6, 2
  %t8 = call zeroext i1 @"lambda.0"(ptr %v69, i32 %t7)
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t3, %t9
  ret i32 %t10
}

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v50, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = load ptr, ptr %v81, align 8
  %t3 = call ptr @"??$?RAEBURate@@@?$Field@PEQRate@@I@@QEBA?A_TAEBURate@@@Z"(ptr %t1, ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  %t5 = call zeroext i1 @"lambda.0"(ptr %t0, i32 %t4)
  ret i1 %t5
}

define linkonce_odr dso_local i32 @"??$Count@URate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ1@IAEBV2?0??Fractional@Filter@@QEBAHXZ@@Z@@@YAHAEAY02$$CBURate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ0@IAEBV1?0??Fractional@Filter@@QEBAHXZ@@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  store i32 0, ptr %v61, align 4
  %t0 = load ptr, ptr %v57, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v62, align 8
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v62, align 8
  %t8 = call zeroext i1 @"lambda.5"(ptr %t6, ptr %t7)
  br i1 %t8, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t9 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t10 = load i32, ptr %v61, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v61, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v61, align 4
  ret i32 %t14
}

$"??$Count@URate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ1@IAEBV2?0??Fractional@Filter@@QEBAHXZ@@Z@@@YAHAEAY02$$CBURate@@V<lambda_1>@?0???$Projection@PEQRate@@IAEBV<lambda_1>@?0??Fractional@Filter@@QEBAHXZ@@@YA?A_P$$QEAPEQ0@IAEBV1?0??Fractional@Filter@@QEBAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RAEBURate@@@?$Field@PEQRate@@I@@QEBA?A_TAEBURate@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??$?RAEBURate@@@?$Field@PEQRate@@I@@QEBA?A_TAEBURate@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

