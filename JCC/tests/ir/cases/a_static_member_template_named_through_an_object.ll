target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v182 = alloca [1 x i8], align 1
  %v183 = alloca i32, align 4
  %v184 = alloca i32, align 4
  %v185 = alloca i32, align 4
  %v186 = alloca [48 x i8], align 8
  %v187 = alloca ptr, align 8
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v190 = alloca i32, align 4
  store i32 1, ptr %v183, align 4
  store i32 2, ptr %v184, align 4
  store i32 1, ptr %v185, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v186, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v186, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v186, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v186, i8 0, i64 16, i1 false)
  store ptr %v183, ptr %v186, align 8
  %t0 = getelementptr inbounds i8, ptr %v186, i64 8
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v186, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr %v184, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v186, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  store ptr %v185, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 0, ptr %t4, align 4
  store ptr %v186, ptr %v187, align 8
  %t5 = load ptr, ptr %v187, align 8
  %t6 = call i32 @"??$mem@P6A_NUNode@@@Z@CN@@QEBAHP6A_NUNode@@@ZAEBUDG@@@Z"(ptr %t5, ptr @"??$IsRef@$00@DG@@SA_NUNode@@@Z", ptr %v182)
  store i32 %t6, ptr %v188, align 4
  %t7 = load ptr, ptr %v187, align 8
  %t8 = call i32 @"??$mem@P6A_NUNode@@@Z@CN@@QEBAHP6A_NUNode@@@ZAEBUDG@@@Z"(ptr %t7, ptr @"??$IsRef@$01@DG@@SA_NUNode@@@Z", ptr %v182)
  store i32 %t8, ptr %v189, align 4
  %t9 = load ptr, ptr %v187, align 8
  %t10 = call ptr @"??$?0P6A_NUNode@@@Z$0A@@?$Fns@$$A6A_NUNode@@@Z@@QEAA@P6A_NUNode@@@Z@Z"(ptr %m0, ptr @"?IsD@DG@@SA_NUNode@@@Z")
  %t11 = load i64, ptr %m0, align 8
  %t12 = call i32 @"?mif@CN@@QEBAHU?$Fns@$$A6A_NUNode@@@Z@@AEBUDG@@@Z"(ptr %t9, i64 %t11, ptr %v182)
  store i32 %t12, ptr %v190, align 4
  %t13 = load i32, ptr %v188, align 4
  %t14 = load i32, ptr %v189, align 4
  %t15 = mul nsw i32 10, %t14
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v190, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local zeroext i1 @"??$IsRef@$00@DG@@SA_NUNode@@@Z"(ptr %a0) comdat {
L0:
  %v160 = alloca ptr, align 8
  store ptr %a0, ptr %v160, align 8
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i16 1 to i32
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

$"??$IsRef@$00@DG@@SA_NUNode@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mem@P6A_NUNode@@@Z@CN@@QEBAHP6A_NUNode@@@ZAEBUDG@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v169 = alloca ptr, align 8
  %v170 = alloca ptr, align 8
  %v177 = alloca i32, align 4
  %v178 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v169, align 8
  store ptr %a1, ptr %v170, align 8
  store i32 0, ptr %v177, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v178, align 8
  %t6 = load i32, ptr %v177, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = load ptr, ptr %v169, align 8
  %t9 = load ptr, ptr %v178, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %t9, i64 16, i1 false)
  %t10 = call zeroext i1 %t8(ptr %m2)
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t7, %t11
  store i32 %t12, ptr %v177, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v177, align 4
  ret i32 %t15
}

$"??$mem@P6A_NUNode@@@Z@CN@@QEBAHP6A_NUNode@@@ZAEBUDG@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$IsRef@$01@DG@@SA_NUNode@@@Z"(ptr %a0) comdat {
L0:
  %v160 = alloca ptr, align 8
  store ptr %a0, ptr %v160, align 8
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = zext i16 2 to i32
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

$"??$IsRef@$01@DG@@SA_NUNode@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsD@DG@@SA_NUNode@@@Z"(ptr %a0) comdat {
L0:
  %v163 = alloca ptr, align 8
  store ptr %a0, ptr %v163, align 8
  %t0 = load ptr, ptr %v163, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 1
  ret i1 %t3
}

$"?IsD@DG@@SA_NUNode@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0P6A_NUNode@@@Z$0A@@?$Fns@$$A6A_NUNode@@@Z@@QEAA@P6A_NUNode@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v152 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v152, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v152, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0P6A_NUNode@@@Z$0A@@?$Fns@$$A6A_NUNode@@@Z@@QEAA@P6A_NUNode@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?mif@CN@@QEBAHU?$Fns@$$A6A_NUNode@@@Z@@AEBUDG@@@Z"(ptr %this, i64 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v174 = alloca [8 x i8], align 8
  %v175 = alloca ptr, align 8
  %v179 = alloca i32, align 4
  %v180 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v174, align 8
  store ptr %a1, ptr %v175, align 8
  store i32 0, ptr %v179, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v180, align 8
  %t6 = load i32, ptr %v179, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = load ptr, ptr %v180, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %t8, i64 16, i1 false)
  %t9 = call zeroext i1 @"??R?$Fns@$$A6A_NUNode@@@Z@@QEBA_NUNode@@@Z"(ptr %v174, ptr %m2)
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v179, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v179, align 4
  ret i32 %t14
}

$"?mif@CN@@QEBAHU?$Fns@$$A6A_NUNode@@@Z@@AEBUDG@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$Fns@$$A6A_NUNode@@@Z@@QEBA_NUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v192 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v192, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v192, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t2, i64 16, i1 false)
  %t3 = call zeroext i1 %t1(ptr %m0)
  ret i1 %t3
}

$"??R?$Fns@$$A6A_NUNode@@@Z@@QEBA_NUNode@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

