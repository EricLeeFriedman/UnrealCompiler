target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 5, ptr %v59, align 4
  %t0 = call i32 @"?f@A@@QEAAHXZ"(ptr %v59)
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, float %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca float, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v25, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v29 = getelementptr inbounds i8, ptr @"?stat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4U?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@A", i64 0
  %t6 = call ptr @"??0?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@QEAA@XZ"(ptr %v29)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr @"?stat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4U?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@A", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load float, ptr %v25, align 4
  %t12 = fptosi float %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  store i32 %a2, ptr %v33, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v37 = getelementptr inbounds i8, ptr @"?stat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4U?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@A", i64 0
  %t6 = call ptr @"??0?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@QEAA@XZ"(ptr %v37)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr %v31, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %v32, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v33, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr @"?stat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4U?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@A", align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define internal zeroext i1 @"lambda.2"(ptr %closure, float %a0) {
L0:
  %v39 = alloca float, align 4
  store float %a0, ptr %v39, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?stat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4U?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@A", i64 0
  %t6 = call ptr @"??0?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@QEAA@XZ"(ptr %v43)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA")
  br label %L3
L3:
  %t7 = load i32, ptr @"?stat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4U?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@A", align 4
  %t8 = icmp eq i32 %t7, 11
  ret i1 %t8
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v49 = getelementptr inbounds i8, ptr @"?stat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4U?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@A", i64 0
  %t6 = call ptr @"??0?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@QEAA@XZ"(ptr %v49)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  %t7 = load i32, ptr @"?stat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4U?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@A", align 4
  %t8 = load i32, ptr %v45, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v50, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v50, i64 4, i1 false)
  %t10 = load i32, ptr %m0, align 4
  ret i32 %t10
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v56 = getelementptr inbounds i8, ptr @"?stat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4U?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@A", i64 0
  %t6 = call ptr @"??0?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@QEAA@XZ"(ptr %v56)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA")
  br label %L3
L3:
  %t7 = load i32, ptr @"?stat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4U?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@A", align 4
  %t8 = load i32, ptr %v52, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?f@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v24 = alloca [8 x i8], align 8
  %v30 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v57 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v24, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  %t1 = call i32 @"lambda.0"(ptr %v24, float 0x4000000000000000)
  %t2 = call i32 @"lambda.1"(ptr %v30, ptr %v57, ptr %v57, i32 3)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call zeroext i1 @"lambda.2"(ptr %v38, float 0x3FF0000000000000)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.3"(ptr %v44, i32 1)
  store i32 %t7, ptr %m5, align 4
  %t8 = load i32, ptr %m5, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"lambda.4"(ptr %v51, i32 2)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

$"?f@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?Start@FStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?Start@FStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?Start@FStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?Start@FStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?Start@FStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@SAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Start@FStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?Start@FStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Start@FStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@SAHXZ"() comdat {
L0:
  ret i32 9
}

$"?Start@FStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Start@FStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@SAHXZ"() comdat {
L0:
  ret i32 11
}

$"?Start@FStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Start@FStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@SAHXZ"() comdat {
L0:
  ret i32 13
}

$"?Start@FStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Start@FStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@SAHXZ"() comdat {
L0:
  ret i32 15
}

$"?Start@FStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@SAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?stat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4U?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@A" = comdat any

@"?stat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4U?$Counted@UFStat@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@M@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?stat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4U?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@A" = comdat any

@"?stat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4U?$Counted@UFStat@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA" = comdat any

@"?$TSS0@?1???R<lambda_2>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@AEBUG@@0H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?stat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4U?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@A" = comdat any

@"?stat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4U?$Counted@UFStat@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA" = comdat any

@"?$TSS0@?1???R<lambda_3>@?0??f@A@@QEAAHXZ@QEBA@M@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?stat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4U?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@A" = comdat any

@"?stat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4U?$Counted@UFStat@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA" = comdat any

@"?$TSS0@?1???R<lambda_4>@?0??f@A@@QEAAHXZ@QEBA@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?stat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4U?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@A" = comdat any

@"?stat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4U?$Counted@UFStat@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA" = comdat any

@"?$TSS0@?1???R<lambda_5>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@H@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

