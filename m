Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456674;
	b=BZKhraL7SH2iTihaKJzB3Kc2pAKYMUd67H8TVj8sZ6gU8uz5sQFc0cHDmINI1zIVZSy5
	 oX/EVdMWHxUaxUeLOI2OxxeGP/KgRDOPNAbmW+U41VHYvaRbkbbFT5Z8YZQjTzrL6e/Fs
	 oW3jpYwAB5rsDA3OnAqjR39a44XNFus1GFgwSbhyFYoOe8ycu4oNp1pPMJi2n4bI2hWm9
	 KvZ3aP9IUlsUXSCygMf9T9AcpetYYS9Tod2q8h9D3uLoXo7tr5UqXIUr2iNxEZ8dmFVeO
	 wkamwHWZ3W7p8a69+ePbR3XH3IHpn9ZyzYvLJiTBXxG3HLUMTjn49szGT/8X+47BWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	b=weJEb7DClJCH9EMqQ2iCuTxVrvpuuCe4DdzPwhsf07RkojoWOw8RKEouveYFd3ZXm5lb
	 lOExaEQPQ6opsTg8ONGDd/LUDBXj+UeJH178G+zFZuQlqtbrTb8DTQXZqBvC7F7Hcr78W
	 VRR3ZQDSgdnFpp7WIflKam5Ga2ofrHyRNVV1cBCsjajuwtiDQxZqk/GCNI/Q4Dlnoc2HC
	 2zriRWC3yIy6kpnUP+oJLEJx0VKeM108wQDeW7Q9f4p1+WU6jinn/mqX6nc74zrwgyRJt
	 gMrOrRkkyS/O3Eb57wOSxsXlciLeik7ZRJ9qlT74V+x+LCfySLjNo2Tr53NWYDImODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J+/SBm2p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D89606A329;
	Wed, 16 Dec 2026 21:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+/SBm2p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2209D1F01562;
	Wed, 16 Dec 2026 21:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456673;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+/SBm2p1UJpSTiZea9Fzj5zvf9+qzq7U4xRf/gVLVJY/CJUAiiBSohkcIgIU8v7g
	 aFaM03jVGlmsunCfkkwJi0ucixGr/wlIWy7wxcxx4dSI8dQXjfBCmBquvpraFtLpNP
	 oE5h6Ekmpm1hTsmOiFnFkpcB7688JMULCwhTJx4Gg6AxGRA3wNmKeXqXrE8vCx0R8P
	 okte3mfpbiS/TZ1Y4fShxl3DhtDzQ6Au6oh281A/0rkH6ygWrgQMt48plvWEmAbp8u
	 WOAqotCxyEDm1RymYweToDRvRP+xzii3Gz3NZxLMown0zIWr1sIVUgXx4NO9sGr8zr
	 VLwX7RctVvVvw==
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
Subject: [PATCH v2 3/6] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:56 +0100
Message-ID: <20261216213059.23508-4-deller@kernel.org>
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
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 arch/xtensa/include/uapi/asm/msgbuf.h | 50 ---------------------------
 1 file changed, 50 deletions(-)
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

diff --git a/arch/xtensa/include/uapi/asm/msgbuf.h b/arch/xtensa/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 1ed2c85b693a..000000000000
--- a/arch/xtensa/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,50 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-/*
- * include/asm-xtensa/msgbuf.h
- *
- * The msqid64_ds structure for the Xtensa architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- *
- * This file is subject to the terms and conditions of the GNU General
- * Public License.  See the file "COPYING" in the main directory of
- * this archive for more details.
- */
-
-#ifndef _XTENSA_MSGBUF_H
-#define _XTENSA_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __XTENSA_EB__
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-#elif defined(__XTENSA_EL__)
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-#else
-# error processor byte order undefined!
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
-#endif	/* _XTENSA_MSGBUF_H */
-- 
2.54.0

