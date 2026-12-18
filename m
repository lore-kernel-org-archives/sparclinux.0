Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598865;
	b=jCRQ8+0aNuUFJIDFu6xsfihXJ/123V9USmVVAX/Jl0Z0D3Rtcr9N/UhmcYMGe5RKeSLI
	 oWViyyzTicU8hRKNwJ3urku4/IXQix1eIXKzvez2Nce+z3TTwgotBGexyzdLT2XRbD2oK
	 l3ECBjui/hLKPLuwkxR2dRtZO8HCO262CBs/BG34UbssF+Zi0gLRclEBsgOsbELImMs/g
	 LhMFGI9nHT5CDZEp4n+qNoOYmZhBnMAi7n2kixR4NrFdhiqbVqqf2byXhMsOZ6Jlse0Ly
	 uK6V4i97r/Y5L4pQmIw/vyyJXdOMwFC6y1EJpyvlLxC+AtGbx1+hzpfQQWPOqpUnDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	b=g4buxLQ0T5JPXQVu9Oh4eKVLd+Uvr/iA0aEtsJH9g8xD43gppBY41kkql/i2XyLXdk3l
	 5+bUqP8lSnsSy1nYvTpHsCwYfogsX4LgG7S/nDt96xYS6f8XAxPmNOWf9Ybec/TSUbU6x
	 Oy5pw9es6I9SFoJMgZ1OMLqJhkM/cUAnvr2F78IAUdWdVeeFcfv2l1sKBC6Rc8047tSmW
	 VCsN0uajPj0z3x2xuurUUA0sv+6U/rKeiyWJFF4VhFaSoANMp1eJWqeDg4gDrS5/gFPuu
	 dgo5mmcmWX3IKIVEsOzKRI87/fG7fd4Md9g+ahp7uMb4uaTnpLyGiRJkR+NrPTrcW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7qVHhq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A73606A6AE;
	Fri, 18 Dec 2026 13:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7qVHhq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0391F000D9;
	Fri, 18 Dec 2026 13:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598865;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7qVHhq5Al+vkWquDC9ne9BdouDly9ybULLcMxfLlVh60QTdERPwyiErO4/Sz4fD6
	 KTaPK6YBF49CbxXexyolFpbKiDuOQLa1ZB2FS/uSU47V4FzG6IqROOZ9Rh4OnVwQdM
	 QAky62Mn7N5j5EqTSOP2WZpcGbVTAB97hk3L/AP+VjRJZbFmaAP2cGrXKkRSdisVfM
	 5v00tAKzXhlI21/LaIAMfmGrSH625zavUqfv/vQ8nDAK7L4EnTq0SxDF2PeFprjVJf
	 eJA8vDZlpUTXvMBc9S2YbryiwqoQVuOF+KGJJVoGxyEP02exSah2VIWqHja16t9quw
	 wwbq3pQoZwwzA==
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
Subject: [PATCH v5 2/7] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:49 +0100
Message-ID: <20261218130054.3105-3-deller@kernel.org>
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
Cc: linux-parisc@vger.kernel.org
---
 arch/parisc/include/uapi/asm/msgbuf.h | 40 ---------------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h

diff --git a/arch/parisc/include/uapi/asm/msgbuf.h b/arch/parisc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 3b4de5b668c3..000000000000
--- a/arch/parisc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,40 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _PARISC_MSGBUF_H
-#define _PARISC_MSGBUF_H
-
-#include <asm/bitsperlong.h>
-#include <asm/ipcbuf.h>
-
-/* 
- * The msqid64_ds structure for parisc architecture, copied from sparc.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long	msg_stime_high;
-	unsigned long	msg_stime;	/* last msgsnd time */
-	unsigned long	msg_rtime_high;
-	unsigned long	msg_rtime;	/* last msgrcv time */
-	unsigned long	msg_ctime_high;
-	unsigned long	msg_ctime;	/* last change time */
-#endif
-	unsigned long	msg_cbytes;	/* current number of bytes on queue */
-	unsigned long	msg_qnum;	/* number of messages in queue */
-	unsigned long	msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t	msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t	msg_lrpid;	/* last receive pid */
-	unsigned long	__unused1;
-	unsigned long	__unused2;
-};
-
-#endif /* _PARISC_MSGBUF_H */
-- 
2.54.0

