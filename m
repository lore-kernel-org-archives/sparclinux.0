Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539997;
	b=wrYhlKKZXhiLeHlyr0epXc3rXNG80chNt+wQx6QfvrDq4ATsLT0bo7RnsPUdPFqCxI72
	 dBpqskY3b7vbHuxko24GP22JpaV7vQ9hRSi8yA60KQZtdVHRRGzFTYCvKOH0e9CKJH++N
	 EQrMSWzOAhbMEh9hXgJ1fxk6qc06v9QSYZ5XdticHyYUkysbDeNIcPwLzT73OdxEBsF1H
	 Px6PLAXbwHHg+v3n7jzd+rICGMgCUNn3TZFAk1qZ927199El2HOUrBQi1ugGyfKfPUBRL
	 CY10WyrA88hqrQoEnqYS6/nQkITDOBqRTcBrZ1NIRrhG5arhg0vCQ8JxBihhYkcJlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	b=Io9GpCl8L2jPKWvwxUbZWzczOsuHk3+oOVF38eV8P+4IMD3GiM+brNXqF2OKUKdIhWia
	 4J8uf4AivyG+RR9UcBssN88CTCGcGUHf1lPS1vD7SrSvJIHPFDN44BwvkMkB0ijkALr0m
	 vVhsAvvXYGbQyKJCEWulkIUYEmYBEgET2+yNBBs8dd8nOzk8n/YzINNjM5qeiFoSruTj0
	 wmWCBt0wZUQ2GjGiWntrtdll+BvNQ0bnQuPFtsNNXmgp24R6J/uQM6jn9ZqQltIpu8rBL
	 libpB77LB+gqj5oP97GXP4Ahwmsip+D3Caj/BKYLUl7jdukgfvSQuJ9wTpoxjPBc5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQr+EyJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC76606A32F;
	Thu, 17 Dec 2026 20:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQr+EyJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A761F000DA;
	Thu, 17 Dec 2026 20:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539997;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQr+EyJx7d6lQ2gT23w6L8DoFlX1P1KCUi+/LvbEsxtcd5QTuOHfWf6uB7V0dvJGI
	 Vtm1u99BQoNIGL85m8r+sg4a1eW+IrdhJVSJFmQf9V+taiCH/D2HOeEJfBXk167qYG
	 hjHN/877k0ca3Wpo8xPGtVK6XL0xst2M6/+RVjYVV/ErNTyGT8rt64mkhgIvOr4+vF
	 ETmB1Ozpm8vWtOUekg1K4OOx24E+AJ2R8ByJCRItfGUKjkNlfWM2E/uBZjl27UcX/y
	 9MAYMFS1pjRRY+/1jg6ohbeXOxSplD3LaibPQQujht+Cwhf9JjaiPqkJ1x02priJx5
	 1WNp4qnvX8NAg==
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
Subject: [PATCH v4 2/7] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:41 +0100
Message-ID: <20261217203946.4540-3-deller@kernel.org>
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

