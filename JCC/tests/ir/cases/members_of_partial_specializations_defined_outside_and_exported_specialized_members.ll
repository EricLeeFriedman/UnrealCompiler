target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport void @"?Execute@?$Cmd@UCA@@@@QEAAXH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t0, align 8
  ret void
}

define dso_local dllexport void @"?Execute@?$Cmd@UCB@@@@QEAAXH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t0, align 8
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
  %v114 = alloca [1 x i8], align 1
  %v115 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v115, i8 0, i64 4, i1 false)
  store i32 1, ptr %v115, align 4
  %t0 = call i32 @"?G@?$TI@PEAH@@SAHHH@Z"(i32 4, i32 2)
  %t1 = call i32 @"?G@?$TI@U?$P@HN@@@@SAIXZ"()
  %t2 = add nsw i32 %t0, %t1
  store i32 3, ptr %m0, align 4
  call void @"??$Add@HH@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@U?$TAdd@H@@@@H$$QEAH@Z"(ptr %v114, ptr sret([4 x i8]) align 4 %m1, i32 2, ptr %m0)
  %t3 = load i32, ptr %m1, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 5, ptr %m2, align 4
  call void @"??$Add@HH@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HU?$TAdd@H@@@@H$$QEAH@Z"(ptr %v115, ptr sret([4 x i8]) align 4 %m3, i32 4, ptr %m2)
  %t5 = load i32, ptr %m3, align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"?Tag@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@H@@H@Z"(ptr %v114, ptr sret([4 x i8]) align 4 %m4, i32 6)
  %t7 = load i32, ptr %m4, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"?Tag@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HH@@H@Z"(ptr %v115, ptr sret([4 x i8]) align 4 %m5, i32 7)
  %t9 = load i32, ptr %m5, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?G@?$TI@PEAH@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?G@?$TI@PEAH@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?G@?$TI@U?$P@HN@@@@SAIXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?G@?$TI@U?$P@HN@@@@SAIXZ" = comdat any

define linkonce_odr dso_local void @"??$Add@HH@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@U?$TAdd@H@@@@H$$QEAH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  store ptr %a1, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v101, align 4
  %t1 = load ptr, ptr %v102, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %ret, align 4
  ret void
}

$"??$Add@HH@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@U?$TAdd@H@@@@H$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@HH@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HU?$TAdd@H@@@@H$$QEAH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  %v110 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  store ptr %a1, ptr %v110, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %v110, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %ret, align 4
  ret void
}

$"??$Add@HH@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HU?$TAdd@H@@@@H$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"?Tag@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@H@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v80, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

$"?Tag@?$Impl@U?$Seq@$S@@@@QEAA?AU?$B@H@@H@Z" = comdat any

define linkonce_odr dso_local void @"?Tag@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HH@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v97, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %ret, align 4
  ret void
}

$"?Tag@?$Impl@U?$Seq@$0A@@@H@@QEAA?AU?$B@HH@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

