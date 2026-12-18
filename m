Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598862;
	b=CP1x/nTeITl2/m1wWA/QahU3ZuQFN+cE1r08iqwoQpIu/En9JjioiIS/0+wRrZgH7/ue
	 GwQdsDbrPKU0zu1zt+tPHC+VyQjIuGUHUs70XSz3Ya2Wm0JoB99LM4OADPk0JWV4VHiEv
	 HEFtUg1bGKYwHP3OWBWI3yk2eorJDPPZ4ofN/R6+vter2QwBklNbZfQi3gkm6rW36SoQD
	 lDEMR/X4QDUtZ2nyoxa6DDyR+xjKhFYCluOsqMatt1e7sx23YE267V+qwA8jLOm/yizOi
	 y/ygJWnCfYw1D4D5uWvxLJpUMqPHF2u5kFb1CjiKu84lwuDys2C2noYfQqPeB1YHstg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DHuSQnWdrEPLJjnmCXQCuOElxYY+/UR6MLiGUg5p3J8=;
	b=xOSdXX+S7rGRrZ3KzIvQnTMJ1qU5wnBBrGA2Ja/QDXKscHzUE0i741N2CmuIjfeh2CuQ
	 a6ZAI+LjyNiQjBesrDGDRdenopzzMjkgEK4ypqn1dHf//S54XQ0nlTB7ZO/IFWwAw9wnz
	 psjdZI21uU8Hkpm3pb87X6KgZntg1r67oQFlI2OzjZA3nnORlAR+0Xm+TD5dRw6Itpy0P
	 OvfjhJg9U0t2GaZow1wZtLWFFHlhnchDK8E6Jd0CVvU5C7v/JlNIVwC/CsrvVgEG0aHgR
	 LpXhoueDhVKaIYLfUMmqkOLjn0c+yfip3gUJnDOua5PE5P0aCdFPy4Jw53aO09NDvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjGjRi44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E6E606A33D;
	Fri, 18 Dec 2026 13:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjGjRi44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E36B1F000DD;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598862;
	bh=DHuSQnWdrEPLJjnmCXQCuOElxYY+/UR6MLiGUg5p3J8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjGjRi44w9XHqbIsYLblkjPx7fnejIEcxh5iAVk4vV/BCh60u8+M6uOunkKQiqW2P
	 5vAQEVLtmcD5uM1u5dRd+N+hDZZQb12mWB4BofkOJAEmvzZxJqCReCLIK3E1wGPn5G
	 lHogbwdomjrImJDGYKCrgVMlu67B63EDYMgKc0zpo3/vaQ9FxVBmUokMgdHqY2gPaT
	 epL+qvQKo3MMg9w2frMowgli2l9y4IeVPtJeyTJV1orr71VRj0LAqTxdXYkpq4zj5U
	 ZMsk4FWa0dcBVZSHEQm3gVRYTIOmYrUR4QWWvN/YGhRVONGCDNLmjeTQYWipClU/PL
	 nz1izmAIGe59w==
From: Helge Deller <deller@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	sparclinux@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	Max Filippov <jcmvbkbc@gmail.com>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v5 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Fri, 18 Dec 2026 14:00:48 +0100
Message-ID: <20261218130054.3105-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218130054.3105-1-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Helge Deller <deller@gmx.de>

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [of the 64-bit time entries] is
in the wrong place."

This is wrong for some big-endian architectures which have an own copy of this
struct and store the 64-bit value at the correct place in high/low layout.

Drop this statement and add an implementation for 32-bit big-endian targets,
so that upcoming patches can drop the architecture-specific headers and switch
to this generic header instead.

Note that this patch does not affect 64-bit architectures since they continue
to use the 64-bit "long" entries.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andreas Schwab <schwab@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-mips@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-parisc@vger.kernel.org
Cc: sparclinux@vger.kernel.org
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 include/uapi/asm-generic/msgbuf.h | 55 ++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..6f8f711453e2 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,15 @@
  * Note extra padding because this structure is passed back and forth
  * between kernel and user space.
  *
- * msqid64_ds was originally meant to be architecture specific, but
- * everyone just ended up making identical copies without specific
- * optimizations, so we may just as well all use the same one.
- *
  * 64 bit architectures use a 64-bit long time field here, while
  * 32 bit architectures have a pair of unsigned long values.
- * On big-endian systems, the lower half is in the wrong place.
+ *
+ * Note that
+ * - powerpc uses the high/low layout for both big-endian and little-endian
+ *   userland
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
+ * - x32 uses the same binary layout as 64-bit x86_64
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,25 +27,34 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
+#if (__BITS_PER_LONG == 64) || defined(__x86_64__)
+	__kernel_long_t msg_stime;	/* last msgsnd time */
+	__kernel_long_t msg_rtime;	/* last msgrcv time */
+	__kernel_long_t msg_ctime;	/* last change time */
+#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
+      defined(__PPC__)      || defined(__powerpc__)	|| \
+      defined(__sparc__)    || defined(__hppa__)
+	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
+	__kernel_ulong_t msg_stime;
+	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
+	__kernel_ulong_t msg_rtime;
+	__kernel_ulong_t msg_ctime_high; /* last change time */
+	__kernel_ulong_t msg_ctime;
 #else
-	unsigned long	msg_stime;	/* last msgsnd time */
-	unsigned long	msg_stime_high;
-	unsigned long	msg_rtime;	/* last msgrcv time */
-	unsigned long	msg_rtime_high;
-	unsigned long	msg_ctime;	/* last change time */
-	unsigned long	msg_ctime_high;
+	__kernel_ulong_t msg_stime;	/* last msgsnd time */
+	__kernel_ulong_t msg_stime_high;
+	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
+	__kernel_ulong_t msg_rtime_high;
+	__kernel_ulong_t msg_ctime;	/* last change time */
+	__kernel_ulong_t msg_ctime_high;
 #endif
-	unsigned long	msg_cbytes;	/* current number of bytes on queue */
-	unsigned long	msg_qnum;	/* number of messages in queue */
-	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long	 __unused4;
-	unsigned long	 __unused5;
+	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
+	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
+	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
+	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
+	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
+	__kernel_ulong_t __unused4;
+	__kernel_ulong_t __unused5;
 };
 
 #endif /* __ASM_GENERIC_MSGBUF_H */
-- 
2.54.0

