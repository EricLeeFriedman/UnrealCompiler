target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v21 = alloca i64, align 8
  %v22 = alloca ptr, align 8
  store i64 %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

define dso_local i32 @"?pick@@YAHAEBUOrdered@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?pick@@YAHAEBUNamed@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define dso_local i32 @"?list_pick@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m2, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  %t2 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  %t4 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %t3, i32 3)
  store ptr %m2, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 12
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t7 = call ptr @"??0Ordered@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m0, ptr %m3)
  %t8 = call i32 @"?pick@@YAHAEBUOrdered@@@Z"(ptr %m0)
  ret i32 %t8
}

define dso_local i32 @"?pack_tie@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tie@H@@YAHH@Z"(i32 5)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$tie@HH@@YAHHH@Z"(i32 5, i32 6)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v68 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v68, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = load ptr, ptr %v68, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?closure_new@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v67 = alloca [16 x i8], align 1
  %v68 = alloca i32, align 4
  %v69 = alloca [4 x i8], align 4
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store i32 7, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v69, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %v69, i64 4, i1 false)
  store ptr %v67, ptr %v72, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v69, i64 4, i1 false)
  store ptr %t1, ptr %v73, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = call i32 @"lambda.0"(ptr %t2, i32 1)
  store i32 %t3, ptr %v74, align 4
  %t4 = load ptr, ptr %v73, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L2
L2:
  %t6 = load ptr, ptr %v72, align 8
  %t7 = call i32 @"lambda.0"(ptr %t6, i32 3)
  %t8 = load i32, ptr %v74, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?list_pick@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?pack_tie@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?closure_new@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$logf@HH@@YAHPEBDHH@Z"(ptr @.str.0, i32 1, i32 2)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?logf@@YAHPEBD@Z"(ptr @.str.1)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ordered@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Ordered@@QEAA@V?$initializer_list@UArg@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tie@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 3
}

$"??$tie@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tie@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v57 = alloca i32, align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v77, align 4
  ret i32 2
}

$"??$tie@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$logf@HH@@YAHPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v77, align 4
  store i32 %a2, ptr %v78, align 4
  %t0 = trunc i64 2 to i32
  %t1 = add nsw i32 1, %t0
  ret i32 %t1
}

$"??$logf@HH@@YAHPEBDHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?logf@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 100
}

$"?logf@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

