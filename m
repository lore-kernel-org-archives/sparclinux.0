Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540006;
	b=zan4xoyRLAql6cU4v3OBJu2mPTHXgLPMClg6hb7zNcnTIOHqG7e/kwC+hVJeHqpge1lo
	 P16ND+21Xyo1ou5b4MZ35uF/eWqPkJm7hThXzo+li6W1YTf0ra4d6AAlxIKBsyDyOd1Fo
	 9kCIC7AstuNsNlJTh2dkhIo6xlIwlTwKLQR1hqIYBgfpCQfDjG7xR62Aij0bb/AlvjmKN
	 Z/oNkgLjm26UTh85pX5XY2F3++QRSfJ7WlD0TfG6XXTuUbIIy/HGJ4AVvu6dpJQOk7XBy
	 47khnH///CJJdPLaCqhhbMgag997EuEjKwhTlXNNRz0rBPb+8cQ03nGPV6+w3pabsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	b=u76gc4NQ7y8frRZDDmzAFuf54WsHGlcB7YTGFrN7rlkNZvn1ztY6oUkjm2vN6AiYiLL6
	 neEErT2FXHh8Dq/Md5fhAra0uPBHBwl04IhmCEgJV1zIMW51/d9jfcmwoQ9ahnKUjQQfe
	 uksPFYswB/c7PyZKxNw9rqmIE2Vm4wWY2FIu2LzbX2MdKpChVOfc9bmxZVKWV+HPHilJG
	 KRce4omhzPfzk//EGIhfEoWF29ALOtMJokckR0H/dr7OfF0KG8Uply5sYp7BuNs1PK7KL
	 iyxITAK0u2a6YUkKUZdWASz6cpR8LSHsy2J6eBbsasO5wqqiJAUGr1E6RD5Mfqi+U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="glf1j/kE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17B4606A323;
	Thu, 17 Dec 2026 20:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glf1j/kE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFDE1F000D9;
	Thu, 17 Dec 2026 20:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540006;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glf1j/kEnDK6VxNrTilW+o2k+Ir7QLxKdj562FDWVFaZEPYqCHg1iPLucNBBDpGvz
	 AadwLiM3GomROWXsDJmIKYL6x2AINOZTQ+bv/XPIwU5HbtvPKoGXZP8hFvJYiMCdF+
	 TpkaaqwqHH4/Yn8c/XSzmjSC9APYN8b4KDjjlvmKqyJ+MY4j0eMaJ54p5oqdSB9jU2
	 N7wrDDFhCd1jh4I4QmZJfb1b8MxsjDSEk5EsJqEcguFTNxJkktSHxBPuam0w3O8eZm
	 WDfS5mOmyBZg+7A066biyR6EJB473s0GZtktehtM89jUNBeBw7n2SkGF3IFzERet36
	 VM1pjmkgaMs0Q==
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
Subject: [PATCH v4 5/7] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:44 +0100
Message-ID: <20261217203946.4540-6-deller@kernel.org>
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

