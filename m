Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540003;
	b=qi0WdQ9wHAQ6+ryEHvQR5Q+ZDshWDSfvEvH2lOpiORjAwQbh/HMntDlpFkMzovVFWJma
	 TfG1alVkqe3mZfN0YdraI6AQ0pcMJp2uWk//0RjerV7SzJeiaE9aoya2I02Flng8LiT+o
	 vEi5rXtF755fBwvdljRP0SqhQSGw2914Hv+WNkx8ToIQOQQ3TZzijQYlFm9juYgjWWUa6
	 7RTyRriuoBD1OH/tw3a+Nbkvtc4PVrJtBN3RmVR6pkWrugFBeGSNmiKcvx1C4pettUBi0
	 SkAgVpnrQtT3PMOhnSuuBa+/euFnORGvFPN3IenIjFinoMI/h2aH4nu5juN9sB0+29w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	b=s6D2gRU1NlupdHqMwOCrflUCsmkutVR5JSX3/zDJPY1YlGHQ765OhtqBrgpjsJRpxyI/
	 /P5bTL+sZ1KnaZJC8Yku91Tkw0u9ndvjS/f7LWVEUboc2QCAsIex8R3FppCHj/XUXmQXf
	 vq2e0WZq2BHH5zUlT2YMo3WPqjaMwFeIBiTNqozjIRf2T1fRaclCy/PC25JU7x2KjIHaF
	 WxH8RepOGOHMwLiCEw4+XBQC+OqPCWSMieJLfrbqdD7yqRA4Hwg+YtSUwPdMpBcRf0RLB
	 L97ShdZXTcAeRI+dqGCnbNLreBW8mhWJODFk8CIxqexxdngd/tQFqMtIcF5CXmgeKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7k16Qlr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07B6606A323;
	Thu, 17 Dec 2026 20:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7k16Qlr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF821F000DA;
	Thu, 17 Dec 2026 20:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540003;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l7k16QlrAcpStawqTmi6SPU/t8/IZU6+ivn4mjCn3bKDjwVsb3Z32AKSN8wNs89Bi
	 9A7t7vpynnrB7HTyL3F+hlXfmhBLCGy1tOAkn4lEDqOQfSj2N+oePnTUNGsfX4nqNj
	 8szAZUaNBK7gZGhXmE+aDxdb3IJphqUp485depisdnbSDoF8XtOJfFYKnpRp4AsZZ4
	 oaXYjkCy0LlNFuGRIakS4jEUduHQo/iqcrDQ5DoWtTgz6c3huIGzoucJx2Qlasj0dX
	 tUd2mtIdwH4y3Bw/4Fs2msC5AzWpEyWIEGqoflvwKGhsMelz9DV27306Mmd6RY1i2F
	 5mhdlWGE3o8kw==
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
Subject: [PATCH v4 4/7] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:43 +0100
Message-ID: <20261217203946.4540-5-deller@kernel.org>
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

Switch to the generic header which now supports big-endian targets too.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: sparclinux@vger.kernel.org
---
 arch/sparc/include/uapi/asm/msgbuf.h | 37 ----------------------------
 1 file changed, 37 deletions(-)
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h

diff --git a/arch/sparc/include/uapi/asm/msgbuf.h b/arch/sparc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 0954552da188..000000000000
--- a/arch/sparc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,37 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _SPARC_MSGBUF_H
-#define _SPARC_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for sparc64 architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- */
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#if defined(__sparc__) && defined(__arch64__)
-	long msg_stime;			/* last msgsnd time */
-	long msg_rtime;			/* last msgrcv time */
-	long msg_ctime;			/* last change time */
-#else
-	unsigned long msg_stime_high;
-	unsigned long msg_stime;	/* last msgsnd time */
-	unsigned long msg_rtime_high;
-	unsigned long msg_rtime;	/* last msgrcv time */
-	unsigned long msg_ctime_high;
-	unsigned long msg_ctime;	/* last change time */
-#endif
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused1;
-	unsigned long  __unused2;
-};
-#endif /* _SPARC_MSGBUF_H */
-- 
2.54.0

