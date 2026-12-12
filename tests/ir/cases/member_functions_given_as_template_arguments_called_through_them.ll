target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0R@@QEAA@H@Z"(ptr %v45, i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 0, ptr %v46, align 4
  %t1 = call ptr @"??$From@H$1?Get@R@@QEBAHXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ"()
  call void %t1(ptr %v45, ptr %v46)
  %t2 = call ptr @"??$From@_N$1?Flag@R@@QEBA_NXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ"()
  call void %t2(ptr %v45, ptr %v46)
  %t3 = load i32, ptr %v46, align 4
  %t4 = call i32 @"??$Direct@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z"(ptr %v45)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Held@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z"(ptr %v45)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0R@@QEAA@H@Z" = comdat any

define internal void @"lambda.0"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call i32 @"?Get@R@@QEBAHXZ"(ptr %t1)
  call void @"?Write@Out@@QEAAXH@Z"(ptr %t0, i32 %t2)
  ret void
}

define linkonce_odr dso_local ptr @"??$From@H$1?Get@R@@QEBAHXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  ret ptr @"lambda.0.invoke"
}

$"??$From@H$1?Get@R@@QEBAHXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call zeroext i1 @"?Flag@R@@QEBA_NXZ"(ptr %t1)
  call void @"?Write@Out@@QEAAX_N@Z"(ptr %t0, i1 zeroext %t2)
  ret void
}

define linkonce_odr dso_local ptr @"??$From@_N$1?Flag@R@@QEBA_NXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  ret ptr @"lambda.1.invoke"
}

$"??$From@_N$1?Flag@R@@QEBA_NXZ@@YAP6AXAEBUR@@AEAUOut@@@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Direct@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?Get@R@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call i32 @"?Get@R@@QEBAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Direct@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Held@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr @"?Get@R@@QEBAHXZ", ptr %v43, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

$"??$Held@$1?Get@R@@QEBAHXZ@@YAHAEBUR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@R@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@R@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?Write@Out@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Write@Out@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Flag@R@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 1
  ret i1 %t2
}

$"?Flag@R@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?Write@Out@@QEAAX_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v24, align 1
  %t1 = load i8, ptr %v24, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"?Write@Out@@QEAAX_N@Z" = comdat any

define internal void @"lambda.0.invoke"(ptr %a0, ptr %a1) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0, ptr %a1)
  ret void
}

define internal void @"lambda.1.invoke"(ptr %a0, ptr %a1) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0, ptr %a1)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

