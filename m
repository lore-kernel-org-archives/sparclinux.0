Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456683;
	b=3Uc4xBPqTdeEfX0IegM5zzXrZB3qttjo87eFETgKo4M4fKslXZuoOlgQCWOjJLKfXD1Z
	 KPmnywn09l07Il0pwqVMUc+jf/9j0lPu28n1Dc/BD1SV8FfmGWJY53noZNJgTTbgUtSWo
	 S6OngKpQFCBmF02Z/34oPHH4Xjv4wyxYAHkvkW8znQj5RtRrzj02i4xTm0kIu6+PMjsdj
	 Kfw4Q1mk/yJFBkVkMuYeonNW1DC8bXGEkpfFcAQX/S3pWhVaJ7ATbvomYkl1FVEvWQLyL
	 /ck8Oxd3pPp0b+wSGJvIlKu84NnkqnJQutF9JsjJCRWKPLpGEl+jj9DxBRj1XR+P56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	b=AvR4V6DQw2tj76+N7zfYxgJx5HYqEMeUFP5k0baBV4s3rFmntjhn5YIQgRJuCEBtGRLQ
	 C4yai6jfD1HLkmRGqVjRUO8BWwWTSRr5UCyEqRcKYJ6pUqnEGkfLI1t1h7Y+ijZzCaf0x
	 g1X18fzSmtrth/oWW1vOJmkU3DIDwVwFLlTKb0my7WwQRz7gHwL2fl1g/QuG+TgdVl4PK
	 8IUCtjXtTXuL/NWGX4qASe9BoRLSt9rj1AhcKL5DUXqdufUrsrWb5Bc0+SmK0y/36MrD7
	 +DSekXO2QT5r6R0Wwo03xK5r1UkMl+kQ7mD2cw6dkSXNymP9aYOuY960/1HCTy/R5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1qzOjjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF14606A32C;
	Wed, 16 Dec 2026 21:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1qzOjjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0F31F01569;
	Wed, 16 Dec 2026 21:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456683;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1qzOjjlDbPyBzIpWH8rTxuDYbLnuaZbtXA2EVqKPxRL1aemn8NzqsctRo91uR9vI
	 tjLPGh49+q1vyBYDtwPfsWBQsW7lb7SDl0P467GiXvxAluIuaBYMmRIq2rBuId6BzF
	 oreO1nqK1HkIM7J+kjQrP89RcrKfHLxAHZn7FtHZgdf8RpKZOEhmhyZn+qpgTdmIaG
	 G983xhvCSLuvXwyY+Nu9mhARubTiNXn5v/F4GBRDyBY0GDzCKcMDbDDKWwjEmT8dal
	 kQYWUD/vryg6C9c3CImukIfOpgsNGl5tIk8DgZiQeE+xe6DftrL2A7/jDrrzXwDvLT
	 89mUgCb/nCZAg==
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>,
	linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	linux-mips@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH v2 6/6] mips: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:59 +0100
Message-ID: <20261216213059.23508-7-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216213059.23508-1-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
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

The generic header now handles the big-endian case correctly.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linux-mips@vger.kernel.org
---
 arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------
 1 file changed, 68 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h

diff --git a/arch/mips/include/uapi/asm/msgbuf.h b/arch/mips/include/uapi/asm/msgbuf.h
deleted file mode 100644
index d546642fc67e..000000000000
--- a/arch/mips/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,68 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_MSGBUF_H
-#define _ASM_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the MIPS architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous unsigned long values
- */
-
-#if defined(__mips64)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	long msg_stime;			/* last msgsnd time */
-	long msg_rtime;			/* last msgrcv time */
-	long msg_ctime;			/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEB__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEL__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#else
-#warning no endianness set
-#endif
-
-#endif /* _ASM_MSGBUF_H */
-- 
2.54.0

