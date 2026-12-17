Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539994;
	b=xqIeSA6fZzuXdcLtrksW3I2rS5/j/smh3u6p4YxMDsdt7pvXEKA6X/hhqNaQkXqYHjdl
	 fMQItheADMkrvvk7aPw87ADIoqvw2jeuubuIFj9k9IQmIojDWgDlvgAoLHKwxauDLqtqM
	 +4kRwR3pIShATUzzc4p/CDJqWpsqTS5ikaYTZUBM87aI56pj+NsO7MgoAHK1Z2EZaMPhH
	 57pf58uBdLZJnLtP/0WhnXqmiEULEwv9nL+fPbSNjosS3LIcrqEzCBuJ6GGOMovx/ng77
	 3HhM71dzjPgWyN1fmYndqwti4aCmKC9uzGzpevUTyigXJQCoEWDcLdg44ftuc+MTRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H6BSnDug7GW/VbGwLRP/ry/wYwXO+aUSQyA6swP9m+E=;
	b=PtHsx5Jh7/SB5x9atCN57NuZqvB5drXsa85PBxrMjoqq+fn6QliYRLnVZEJ2NL75N/XY
	 KEnokhhqw/ORJZUC5PCQAWWuvMDfKwKa87XzPCDYPJ1DDThN9qyZiI6anaZ+wTOfe11R3
	 eR6q0g803PLVReYNPJ44SWStCWKcMHZisUozyqGW0+oYhSGzSUPuy78wCN7YyG6J3H9Rl
	 p0fXsu3/o4/kR1Yttaf8pSCcTEoG7LrOPrCuKQXPkCNw/DARZWAuOqyuZHxUmEfN5zQIk
	 ortg63yvBYZyCkQOT7z/NqZvZkk1IcqI8+fW79DahUPEiU3ou9nM8K7ml1mHhg4Yxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0AuR98t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B5E606A31D;
	Thu, 17 Dec 2026 20:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0AuR98t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59CE1F000D9;
	Thu, 17 Dec 2026 20:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539994;
	bh=H6BSnDug7GW/VbGwLRP/ry/wYwXO+aUSQyA6swP9m+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0AuR98tzD9dX6nfFMULL55Fz9xmFigYPwAPENfDme1o/scMShS/ejGNdqGW/9dV9
	 rBg2mMkuv/Vf+RpetNUZUkA7hlbgRkXJy94p14ilJHjhoLeGsgBKoR2t4YLBn/aLCA
	 Zu8xGq/IPpopcmlsQV6tfbE7lRDu0xejTWx4VEzxul537MT86e5FSnF39FCBTjr1yj
	 B4GwzwyTmGIwhOqTpdBsgThHSdbTJV8vBaKa3A6PaP0b8SBxVi8qYetwgnz/i6PzAC
	 2Vq1H2HwgTb50vN6bIRVAl11Wi/a7T90ncfHSs+5KjQrLGaOr8nfN1CekK1IkZQeA2
	 21EVIQ+CYbj9A==
From: Helge Deller <deller@kernel.org>
To: Max Filippov <jcmvbkbc@gmail.com>,
	linux-kernel@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andreas Schwab <schwab@linux-m68k.org>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Thu, 17 Dec 2026 21:39:40 +0100
Message-ID: <20261217203946.4540-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217203946.4540-1-deller@kernel.org>
References: <20261217203946.4540-1-deller@kernel.org>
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
 include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
 1 file changed, 35 insertions(+), 22 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..fedbce3e6737 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,17 @@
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
+ * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
+ *   __BITS_PER_LONG == 32
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
+ * - x32 uses the same binary layout as 64-bit x86_64
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,25 +29,34 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
+#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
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

