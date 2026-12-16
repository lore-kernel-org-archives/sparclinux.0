Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456677;
	b=XCAcTPK95nw4GfHQWE/eMk010OXPRy50m2rrn6DEwhfEevzJwganWhBOjPiQObbNlV62
	 poc+fAfhSjfixZem3UIKuRydXqJrsmqYyg2YnSLwekicchRQKxMzTWVYa2cObcZvBMWHN
	 1CdoCZVuzoR2lybRHpgcCTv/oz9geqf8m7m3na8nG5QF0Ry6SZ5b42+eTA+LgmgQGc0VN
	 b67yYwgtuF0dACTu4N1M+UZoVABI/WQVnSpufZEql4gkW+ctVhajsey/0iCD4zdRF3HGz
	 7q7mHVp+Goc8mk3wFkev9jCmBDkUE71MUcGG6teF//1duahYuqHEYMq8W28iMlPCHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	b=LGoKLEOH52c94xuzC3ibADyquLrxYKoCPWckXLmth9gNXvCtfIO8sqet1OXxK4oPeosV
	 E3GjOzyWoxdoMTHDPlNnJ0xXnDavc+j611yz2Lnh9Ni9XvCWJ4Y8ErI6/PEVUaFWtqxbG
	 jSFhWCXxnaqxFhLEWwClzU8cAtoVU94PHHwuNGP4skl5SKmBwV3BzbzN9OnGBhIt2TrRn
	 Rzo3CYsloxdw0ieLITQfcrqvzUzKfpw94lPX43jwp6uPfdGTFzl/cR7kx61LZ7Q0oomO6
	 vvRXP7mL4esCkkr9nnVR38LZEJwTirw/8IU4SvLv/mJ6wNBjTvSYhOqQEKiHkTGjlug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5E9llU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68651606A32C;
	Wed, 16 Dec 2026 21:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5E9llU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ACBF1F00936;
	Wed, 16 Dec 2026 21:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456677;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aL5E9llU2r2u1a+xe5ubGYudQwmQdSwiQgutBPFNpC0rCCYdByhtQO/arShTy02lQ
	 nEAesm1wwqElo/ygNr6oYd6YXqWrRnwB7PfljjznAZOEGRaJ1izHBPaqGiFejmODEP
	 UCklTBr/yvX4g4sZDpObapmjqqsrfUSWJo0jlrLgpyOso41YM153x7eMx2KCcC9E2x
	 SVMxlggn5Lmxtfy29srpO+ghL1zz4AWyZH5JempwzNQER+jgaj58LYB3vvod2LnZRS
	 Iz4UqR5p4712Q3LBsO0S1M35d1O/NMjACY6cLrCTvTQ8Kr2NXKzMh1Mwd3PU0zgbdm
	 n4dxJSraYnXcg==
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
Subject: [PATCH v2 4/6] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:57 +0100
Message-ID: <20261216213059.23508-5-deller@kernel.org>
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

