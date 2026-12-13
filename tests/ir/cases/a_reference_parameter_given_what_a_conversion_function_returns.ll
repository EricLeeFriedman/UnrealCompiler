target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Take@@YAHAEBU?$Ptr@UEndpoint@@@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v36, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca i32, align 4
  %t0 = call ptr @"??0?$Ptr@UEndpoint@@@@QEAA@XZ"(ptr %v39)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 7, ptr %m1, align 4
  call void @"??BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m0)
  %t1 = call ptr @"??4?$Ptr@UEndpoint@@@@QEAAAEAU0@AEBU0@@Z"(ptr %v39, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  call void @"??BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ"(ptr %m3, ptr sret([16 x i8]) align 8 %m2)
  %t2 = call i32 @"?Take@@YAHAEBU?$Ptr@UEndpoint@@@@@Z"(ptr %m2)
  store i32 %t2, ptr %v40, align 4
  %t3 = load i32, ptr %v40, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load ptr, ptr %v39, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v39, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sdiv i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0?$Ptr@UEndpoint@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Ptr@UEndpoint@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v35 = getelementptr inbounds i8, ptr @"?e@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4UEndpoint@@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 0, ptr %v35, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA")
  br label %L3
L3:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr @"?e@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4UEndpoint@@A", align 4
  %t8 = call ptr @"??0?$Ptr@UEndpoint@@@@QEAA@PEAUEndpoint@@@Z"(ptr %ret, ptr @"?e@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4UEndpoint@@A")
  ret void
}

$"??BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Ptr@UEndpoint@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v26, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4?$Ptr@UEndpoint@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UEndpoint@@@@QEAA@PEAUEndpoint@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Ptr@UEndpoint@@@@QEAA@PEAUEndpoint@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?e@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4UEndpoint@@A" = comdat any

@"?e@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4UEndpoint@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA" = comdat any

@"?$TSS0@?1???BBuilder@@QEBA?AU?$Ptr@UEndpoint@@@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

