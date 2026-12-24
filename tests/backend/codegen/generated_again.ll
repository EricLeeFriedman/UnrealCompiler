; A function that is generated a second time, as one is that was given too few registers, has by then what was loaded from two bytes
; in phis of 32 bits, in place of the zext that was between them. Such a phi is still a number with zeroes above it, and all 64 bits
; of it are kept, here in the frame.
target triple = "x86_64-pc-windows-msvc"

@shorts = global [12 x i16] [i16 -2, i16 -3, i16 -4, i16 -5, i16 -6, i16 -7, i16 -8, i16 -9, i16 -10, i16 -11, i16 -12, i16 -13]
@numbers = global [12 x i32] [i32 -300, i32 -301, i32 -302, i32 -303, i32 -304, i32 -305, i32 -306, i32 -307, i32 -308, i32 -309, i32 -310, i32 -311]

define i64 @opaque(i64 %x) noinline {
  ret i64 %x
}

define i64 @kept(i1 %which) noinline {
entry:
  br i1 %which, label %narrow, label %wide
narrow:
  %a0 = getelementptr i16, ptr @shorts, i64 0
  %s0 = load i16, ptr %a0
  %z0 = zext i16 %s0 to i32
  %a1 = getelementptr i16, ptr @shorts, i64 1
  %s1 = load i16, ptr %a1
  %z1 = zext i16 %s1 to i32
  %a2 = getelementptr i16, ptr @shorts, i64 2
  %s2 = load i16, ptr %a2
  %z2 = zext i16 %s2 to i32
  %a3 = getelementptr i16, ptr @shorts, i64 3
  %s3 = load i16, ptr %a3
  %z3 = zext i16 %s3 to i32
  %a4 = getelementptr i16, ptr @shorts, i64 4
  %s4 = load i16, ptr %a4
  %z4 = zext i16 %s4 to i32
  %a5 = getelementptr i16, ptr @shorts, i64 5
  %s5 = load i16, ptr %a5
  %z5 = zext i16 %s5 to i32
  %a6 = getelementptr i16, ptr @shorts, i64 6
  %s6 = load i16, ptr %a6
  %z6 = zext i16 %s6 to i32
  %a7 = getelementptr i16, ptr @shorts, i64 7
  %s7 = load i16, ptr %a7
  %z7 = zext i16 %s7 to i32
  %a8 = getelementptr i16, ptr @shorts, i64 8
  %s8 = load i16, ptr %a8
  %z8 = zext i16 %s8 to i32
  %a9 = getelementptr i16, ptr @shorts, i64 9
  %s9 = load i16, ptr %a9
  %z9 = zext i16 %s9 to i32
  %a10 = getelementptr i16, ptr @shorts, i64 10
  %s10 = load i16, ptr %a10
  %z10 = zext i16 %s10 to i32
  %a11 = getelementptr i16, ptr @shorts, i64 11
  %s11 = load i16, ptr %a11
  %z11 = zext i16 %s11 to i32
  br label %join
wide:
  %b0 = getelementptr i32, ptr @numbers, i64 0
  %n0 = load i32, ptr %b0
  %b1 = getelementptr i32, ptr @numbers, i64 1
  %n1 = load i32, ptr %b1
  %b2 = getelementptr i32, ptr @numbers, i64 2
  %n2 = load i32, ptr %b2
  %b3 = getelementptr i32, ptr @numbers, i64 3
  %n3 = load i32, ptr %b3
  %b4 = getelementptr i32, ptr @numbers, i64 4
  %n4 = load i32, ptr %b4
  %b5 = getelementptr i32, ptr @numbers, i64 5
  %n5 = load i32, ptr %b5
  %b6 = getelementptr i32, ptr @numbers, i64 6
  %n6 = load i32, ptr %b6
  %b7 = getelementptr i32, ptr @numbers, i64 7
  %n7 = load i32, ptr %b7
  %b8 = getelementptr i32, ptr @numbers, i64 8
  %n8 = load i32, ptr %b8
  %b9 = getelementptr i32, ptr @numbers, i64 9
  %n9 = load i32, ptr %b9
  %b10 = getelementptr i32, ptr @numbers, i64 10
  %n10 = load i32, ptr %b10
  %b11 = getelementptr i32, ptr @numbers, i64 11
  %n11 = load i32, ptr %b11
  br label %join
join:
  %p0 = phi i32 [ %z0, %narrow ], [ %n0, %wide ]
  %p1 = phi i32 [ %z1, %narrow ], [ %n1, %wide ]
  %p2 = phi i32 [ %z2, %narrow ], [ %n2, %wide ]
  %p3 = phi i32 [ %z3, %narrow ], [ %n3, %wide ]
  %p4 = phi i32 [ %z4, %narrow ], [ %n4, %wide ]
  %p5 = phi i32 [ %z5, %narrow ], [ %n5, %wide ]
  %p6 = phi i32 [ %z6, %narrow ], [ %n6, %wide ]
  %p7 = phi i32 [ %z7, %narrow ], [ %n7, %wide ]
  %p8 = phi i32 [ %z8, %narrow ], [ %n8, %wide ]
  %p9 = phi i32 [ %z9, %narrow ], [ %n9, %wide ]
  %p10 = phi i32 [ %z10, %narrow ], [ %n10, %wide ]
  %p11 = phi i32 [ %z11, %narrow ], [ %n11, %wide ]
  %w0 = zext i32 %p0 to i64
  %w1 = zext i32 %p1 to i64
  %w2 = zext i32 %p2 to i64
  %w3 = zext i32 %p3 to i64
  %w4 = zext i32 %p4 to i64
  %w5 = zext i32 %p5 to i64
  %w6 = zext i32 %p6 to i64
  %w7 = zext i32 %p7 to i64
  %w8 = zext i32 %p8 to i64
  %w9 = zext i32 %p9 to i64
  %w10 = zext i32 %p10 to i64
  %w11 = zext i32 %p11 to i64
  %r = call i64 @opaque(i64 0)
  %c0 = call i64 @opaque(i64 %w0)
  %t0 = add i64 %r, %c0
  %c1 = call i64 @opaque(i64 %w1)
  %t1 = add i64 %t0, %c1
  %c2 = call i64 @opaque(i64 %w2)
  %t2 = add i64 %t1, %c2
  %c3 = call i64 @opaque(i64 %w3)
  %t3 = add i64 %t2, %c3
  %c4 = call i64 @opaque(i64 %w4)
  %t4 = add i64 %t3, %c4
  %c5 = call i64 @opaque(i64 %w5)
  %t5 = add i64 %t4, %c5
  %c6 = call i64 @opaque(i64 %w6)
  %t6 = add i64 %t5, %c6
  %c7 = call i64 @opaque(i64 %w7)
  %t7 = add i64 %t6, %c7
  %c8 = call i64 @opaque(i64 %w8)
  %t8 = add i64 %t7, %c8
  %c9 = call i64 @opaque(i64 %w9)
  %t9 = add i64 %t8, %c9
  %c10 = call i64 @opaque(i64 %w10)
  %t10 = add i64 %t9, %c10
  %c11 = call i64 @opaque(i64 %w11)
  %t11 = add i64 %t10, %c11
  ret i64 %t11
}

; Leaves other numbers where the next function has its frame.
define void @dirty() noinline {
  %a = alloca [64 x i64]
  call void @llvm.memset.p0.i64(ptr %a, i8 -1, i64 512, i1 true)
  ret void
}
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

define i32 @main() {
  call void @dirty()
  %a = call i64 @kept(i1 true)
  call void @dirty()
  %b = call i64 @kept(i1 false)
  %ea = icmp eq i64 %a, 786342
  %eb = icmp eq i64 %b, 51539603886
  %ra = select i1 %ea, i32 0, i32 1
  %rb = select i1 %eb, i32 0, i32 2
  %r = add i32 %ra, %rb
  ret i32 %r
}
