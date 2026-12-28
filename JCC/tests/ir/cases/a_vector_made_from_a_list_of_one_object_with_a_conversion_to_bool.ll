target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0Variant@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0Variant@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local ptr @"??0Variant@@QEAA@M@Z"(ptr %this, float %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v98, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0Variant@@QEAA@UVec@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0Variant@@QEAA@UColor@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0Variant@@QEAA@UTex@@@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local zeroext i1 @"??BVariant@@QEBA_NXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v112 = alloca [16 x i8], align 8
  store ptr @"??_7E@@6B@", ptr %v112, align 8
  %t0 = getelementptr inbounds i8, ptr %v112, i64 8
  %t1 = call ptr @"??0Variant@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v112, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr %v112, ptr sret([8 x i8]) align 8 %m0)
  %t5 = load i64, ptr %m0, align 8
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

@"??_7E@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?args@E@@UEAA?AV?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@XZ"], comdat, align 8

$"??_7E@@6B@" = comdat any

define linkonce_odr dso_local void @"?args@E@@UEAA?AV?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??0Variant@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t1)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0?$allocator@UVariant@@@std@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@QEAA@V?$initializer_list@UVariant@@@1@AEBU?$allocator@UVariant@@@1@@Z"(ptr %ret, ptr %m2, ptr %m3)
  ret void
}

$"?args@E@@UEAA?AV?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$allocator@UVariant@@@std@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$allocator@UVariant@@@std@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@QEAA@V?$initializer_list@UVariant@@@1@AEBU?$allocator@UVariant@@@1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = call i64 @"?size@?$initializer_list@UVariant@@@std@@QEBA_KXZ"(ptr %t2)
  store i64 %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$vector@UVariant@@U?$allocator@UVariant@@@std@@@std@@QEAA@V?$initializer_list@UVariant@@@1@AEBU?$allocator@UVariant@@@1@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UVariant@@@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@UVariant@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

