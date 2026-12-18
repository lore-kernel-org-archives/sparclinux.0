Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598874;
	b=snkhvL/3DYrazXLlJ2utZidr/x4gJRXL+iML1ucbALaoVMxRI1k7MI9q7MOjtTn+nGBG
	 l5X1t4XzrRfbmi/SVoPLmF5peB5TBs1iF0pM3BSl35J/vTD4YW3i8K1s2xmHOm3glnUWY
	 3/6MithT0gPh/Mww4TRNlo8FvQRq1ku6i2S4S1pwoM10XbeyH0gshrm2YO+yPOovPezfr
	 gtBR/UW1j1KtK203Ge79DkqRBreW3YVMnJibQMe969wpVwqZj3mnwPuomhHMm6hwb5wUa
	 b+SxaYWA+EyNqkAYK1f0XDwZlHs9zci6IQZ4QBn3R/edhUtTxrBnqugrIAU7y7is/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	b=CO5OEfNODHT65zX6e6Gy9yVV6OunQlhtVIZb6IvLrXGrcVPCAb9dMESMJ8W7CU9sq+QO
	 j9bInYdk0tBMie7FzGJWmyDq30R3AzLJSlvcBmRSraD7ieE1qyqnUhrXAGFNyTdjxGup0
	 vPLFo1m8UqzrRHnBUYXnpsfc8Ee50dMQPOCBem+7G+W5FNvSFHSqWlQCXzqxYqEM1vThP
	 B55Tu0nR1mMjXA4kSPAao9kK2h5VbO3iPAWz1l2ActdWgX7FnA89+YBJORh+gH1sbfQ5F
	 yYs6i5pWK1evzSatNO9w/iqszRYpw+LAB+5WJrjIBH7I2RUgElYQm6H2lmyrAaT0pQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4H98blY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7936E606A33C;
	Fri, 18 Dec 2026 13:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4H98blY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D1041F000E4;
	Fri, 18 Dec 2026 13:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598874;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k4H98blYMe05Epy5dyxbRtKcNkOhCJGomv1XXAOB0m1IFWih+oFbtFMZL4UYpI6W8
	 H+rN2+AiwZkfGDXvuFc9x0WK7kRcVA+5+OSh2J6NcPh97cTLIi+NZxqIH/Uv5j9iCP
	 kBt+zgUSLDoTu3gsUWoFmNNTA417nBQp5S05nwi9DyoV42KJWnIQw08C8dBeBAw0Td
	 yhgbdum+XTayBDi1/7hA2buqIST6NXiAVR1h7HkTF0zUgH9kLVC0cpdGP9vpVPg8p6
	 mTVX4OrYkVcIoRaBFZJd0aXrKfwPy3jCNyAKbX+1Jw8wG96iHKMXCQsRFO11rk73Yd
	 BYLhlQviZ2p5w==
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
Subject: [PATCH v5 5/7] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:52 +0100
Message-ID: <20261218130054.3105-6-deller@kernel.org>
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

Switch to the generic header which now supports big-endian targets too.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linuxppc-dev@lists.ozlabs.org
---
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h

diff --git a/arch/powerpc/include/uapi/asm/msgbuf.h b/arch/powerpc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 7919b2ba41b5..000000000000
--- a/arch/powerpc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_POWERPC_MSGBUF_H
-#define _ASM_POWERPC_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the PowerPC architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __powerpc64__
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-#endif
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-
-#endif	/* _ASM_POWERPC_MSGBUF_H */
-- 
2.54.0

