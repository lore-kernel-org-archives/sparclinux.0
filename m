Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540000;
	b=Y1sGzGplEeCskHeV5olv/b56As7/mXoavGTsmUSrUbNgHHJJ4Eghb44qXVLT4r80Y9mV
	 axI1sBHtIv4P0RwZ6DsUXBmVAw3K4+8XBHc+bgBe07o2sGNqumpUcSFYRckzxad0JMFQX
	 rB0l7ySTElouXA7aSrZvXT3TE3SP173x589yT76yYmy0VxbTdtPnaJJAvtBdA36/Fyw5V
	 B7Mhc2/YDeY6/p118JJmsgnH193l8ZhU6aVLDhB0zBqtANHvJZ9NMC2hIevJy6FiGA71A
	 PSY7HKMmPhKDOYERQa6wEPtC9oiY6D6n7p5wtawzyD7VY6ossdmC2KeGZryOETymP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	b=3NFVn+a7AgkENNGB34juk+chNeiOaxKeSgTbePwyJlHIcNNAwO0+Acwif2Es9iiVl4JP
	 G0fdlgSsVZPuc0jjQYKjpEFnEd6KpUIo5YjLgNJK7U7K9swo5I+bM5fvh1ndxq7aHTmjB
	 8zqBzpB8D3sHz/pbtvwDKqiOpxjyREXY8eCSdJpmDUS+ISUDzfVj7gwQguH5pirDUpZ8P
	 vqhXNoWOJrTrr+WkU13/ObXL1gpZRTCSSAqTUTs22TeKRUjbxf2JUAXU31lTFQZznGBWz
	 W5+erjE5wf4gXbNtJmO6CRj71+nC10EuaQspbZC3rgeGmZRBeAOrqEtxCkvKoSnZDag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYpTtbAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB1F606A329;
	Thu, 17 Dec 2026 20:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYpTtbAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97701F000DA;
	Thu, 17 Dec 2026 20:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540000;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYpTtbAbNK45y2LsmVUwgdtdTfaCXDchgpdn4UaDA+OcUfI0bsLLTSdUU1qesk/32
	 zFzGlZ1lAe567vptDQdESou2CywKoV3KddJRT6TwL/pwWnec4/Fma+2/kLpDQwqEQV
	 iq0btOy1p4t1ABf+e5Wl+/002nAOheWf85AGGozzOagcZ5foalfsRde8+2NUt+XFyx
	 kGgUL2xTNPBrppG3HR4EsRNvWNYgQ6qd9mLR3FM1Z5UR4SChTlIcBJdqklBTBuFb/+
	 jrlLjWRBLqgXovYsjzpVLVytGEx4BHww502/kv6eayL8hO+Hy+VwdB2XAHVuKm8qif
	 xgqUEf0u13AAw==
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
Subject: [PATCH v4 3/7] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:42 +0100
Message-ID: <20261217203946.4540-4-deller@kernel.org>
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

