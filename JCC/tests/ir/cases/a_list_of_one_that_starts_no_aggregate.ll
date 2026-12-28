target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %v188 = alloca [4 x i8], align 4
  %v189 = alloca [4 x i8], align 4
  %v190 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v188, i8 0, i64 4, i1 false)
  store i32 1, ptr %v188, align 4
  %t0 = sext i32 0 to i64
  call void @"?Ix@PE@AP@@SA?AU12@_K@Z"(ptr sret([8 x i8]) align 8 %m2, i64 %t0)
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0?$AR@UPE@AP@@@@QEAA@V?$initializer_list@UPE@AP@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = call i32 @"?Zero@CU@@SA?AU1@XZ"()
  store i32 %t4, ptr %m4, align 4
  %t5 = call ptr @"??0LB@AP@@QEAA@PEBUDc@@II@Z"(ptr %m5, ptr %v188, i32 0, i32 0)
  %t6 = call ptr @"??0AP@@QEAA@ULB@0@AEBUCU@@U?$AR@UPE@AP@@@@_N3@Z"(ptr %v189, ptr %m5, ptr %m4, ptr %m0, i1 zeroext false, i1 zeroext false)
  %t7 = call ptr @"??0?$AR@PEBUDc@@@@QEAA@XZ"(ptr %m6)
  %t8 = call ptr @"??0AP@@QEAA@PEBUDc@@_NU?$AR@PEBUDc@@@@@Z"(ptr %v190, ptr %v188, i1 zeroext false, ptr %m6)
  %t9 = load i32, ptr %v189, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load i32, ptr %v190, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"?Ix@PE@AP@@SA?AU12@_K@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %v142 = alloca i64, align 8
  %v186 = getelementptr inbounds i8, ptr %ret, i64 0
  store i64 %a0, ptr %v142, align 8
  %t0 = call ptr @"??0PE@AP@@QEAA@XZ"(ptr %v186)
  %t1 = load i64, ptr %v142, align 8
  %t2 = sext i32 7 to i64
  %t3 = add i64 %t1, %t2
  store i64 %t3, ptr %v186, align 8
  ret void
}

$"?Ix@PE@AP@@SA?AU12@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@UPE@AP@@@@QEAA@V?$initializer_list@UPE@AP@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ"(ptr %t2)
  %t4 = load ptr, ptr %v96, align 8
  %t5 = call ptr @"?end@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ"(ptr %t4)
  %t6 = icmp eq ptr %t3, %t5
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  %t7 = load ptr, ptr %v96, align 8
  %t8 = call ptr @"?begin@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ"(ptr %t7)
  br label %L3
L3:
  %t9 = phi ptr [ null, %L1 ], [ %t8, %L2 ]
  store ptr %t9, ptr %t1, align 8
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = load ptr, ptr %v96, align 8
  %t12 = call i64 @"?size@?$initializer_list@UPE@AP@@@std@@QEBA_KXZ"(ptr %t11)
  store i64 %t12, ptr %t10, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0?$AR@UPE@AP@@@@QEAA@V?$initializer_list@UPE@AP@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Zero@CU@@SA?AU1@XZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"?Zero@CU@@SA?AU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0LB@AP@@QEAA@PEBUDc@@II@Z"(ptr %this, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v132 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v134 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v132, align 8
  store i32 %a1, ptr %v133, align 4
  store i32 %a2, ptr %v134, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v132, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v134, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0LB@AP@@QEAA@PEBUDc@@II@Z" = comdat any

define linkonce_odr dso_local ptr @"??0AP@@QEAA@ULB@0@AEBUCU@@U?$AR@UPE@AP@@@@_N3@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  %v167 = alloca i8, align 1
  %v168 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v164, align 8
  store ptr %a1, ptr %v165, align 8
  store ptr %a2, ptr %v166, align 8
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v167, align 1
  %t1 = zext i1 %a4 to i8
  store i8 %t1, ptr %v168, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v166, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i64, ptr %t8, align 8
  %t10 = sext i32 3 to i64
  %t11 = add i64 %t10, %t9
  %t12 = trunc i64 %t11 to i32
  store i32 %t12, ptr %t3, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0AP@@QEAA@ULB@0@AEBUCU@@U?$AR@UPE@AP@@@@_N3@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@PEBUDc@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$AR@PEBUDc@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0AP@@QEAA@PEBUDc@@_NU?$AR@PEBUDc@@@@@Z"(ptr %this, ptr %a0, i1 zeroext %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v182 = alloca ptr, align 8
  %v183 = alloca i8, align 1
  %v184 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v182, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v183, align 1
  store ptr %a2, ptr %v184, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v184, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 7 to i64
  %t7 = add i64 %t6, %t5
  %t8 = trunc i64 %t7 to i32
  store i32 %t8, ptr %t2, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0AP@@QEAA@PEBUDc@@_NU?$AR@PEBUDc@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0PE@AP@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0PE@AP@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UPE@AP@@@std@@QEBAPEBUPE@AP@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UPE@AP@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@UPE@AP@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

