target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHAEBUP@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v62, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v65 = alloca [12 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca [12 x i8], align 4
  %v68 = alloca [12 x i8], align 4
  %v69 = alloca [12 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 12, i1 false)
  store ptr @.str.0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  call void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@QEBDAEBU0@@Z"(ptr sret([12 x i8]) align 4 %v67, ptr %t0, ptr %v65)
  call void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@DAEBU0@@Z"(ptr sret([12 x i8]) align 4 %v68, i8 98, ptr %v65)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@D$$QEAU0@@Z"(ptr sret([12 x i8]) align 4 %v69, i8 99, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 4, i1 false)
  store i32 3, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v71, ptr align 4 %v70, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v71, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 7, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v72, ptr align 4 %v70, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v72, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 9, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v73, ptr align 4 %v70, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v67, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v68, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v69, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = srem i32 %t10, 1000
  %t12 = call i32 @"?take@@YAHAEBUP@@@Z"(ptr %v71)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?take@@YAHAEBUP@@@Z"(ptr %v72)
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v73, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@QEBDAEBU0@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v35 = alloca [12 x i8], align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %t0, i64 12, i1 false)
  %t1 = load ptr, ptr %v31, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v35, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i8 %t4 to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v35, i64 12, i1 false)
  ret void
}

$"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@QEBDAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@DAEBU0@@Z"(ptr sret([12 x i8]) align 4 %ret, i8 %a0, ptr %a1) comdat {
L0:
  %v39 = alloca i8, align 1
  %v40 = alloca ptr, align 8
  %v43 = alloca [12 x i8], align 4
  store i8 %a0, ptr %v39, align 1
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %t0, i64 12, i1 false)
  %t1 = load i8, ptr %v39, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 5
  %t4 = getelementptr inbounds i8, ptr %v43, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v43, i64 12, i1 false)
  ret void
}

$"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@DAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@D$$QEAU0@@Z"(ptr sret([12 x i8]) align 4 %ret, i8 %a0, ptr %a1) comdat {
L0:
  %v47 = alloca i8, align 1
  %v48 = alloca ptr, align 8
  %v51 = alloca [12 x i8], align 4
  store i8 %a0, ptr %v47, align 1
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %t0, i64 12, i1 false)
  %t1 = load i8, ptr %v47, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 7
  %t4 = getelementptr inbounds i8, ptr %v51, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v51, i64 12, i1 false)
  ret void
}

$"??$?HDU?$Tr@D@@U?$Al@D@@@@YA?AU?$Str@DU?$Tr@D@@U?$Al@D@@@@D$$QEAU0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

