Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598871;
	b=YqZkCntHtLC/Mb6ueATFfXC/HH7hJZvF2vT77AwYgKQpCxynMfTz91oXxBaMRrWmuatu
	 GJ5w7KqGK+dZekRpGf6dc03PLZ+R8kzaPz1Ilz2g4Lsg6gG58bHlgSglLuyqzfKJyH1ji
	 lKy0Iv3L1WdDV3gFTpfoSkNrIMQrKX3j/dYh2/RGUeNC5/oNPtfAlstJYANU+DYQjG1hJ
	 7x7MqWdvxrr9PnY8Soe23jomOzpDl7T4VLL6CFAbZRgT1Mhz9mmsJPTpXT/QnQQDHCjyO
	 5nDazq/PVS6/kf8JTwC3Ugo53VYeoXChcbcBVQPilpVfVVwc2i0x9PUSBxK+IFbCF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	b=NBbUqD0FihN+w/ntCvOzWH7mPGWWUJz9mi77lezrsZPL9/tx/ORYDMdQM3vK4O7L8NuQ
	 IXwAXBDg7rCtW8n2noiuCy05gGZEAKRjrbZfXCB0WPYNuUukKLK0As8hNs9+8hcl1ZRv+
	 A7BbS0DgQC+MaDo0QLDdiHtp7Z9gqwn/KLVxeRSx5gqKaubku/rdXbjUka+xSupI9K9On
	 FiAcSahVaiOalD3sz2GABnMeWRNNmgr5r5pzEUc2jKlUA0tJwwKMOcuWieCTRU2tp28tm
	 HoOKRcAHsthTdp9iAcJ9X3PgXLL4Cq6MnmlDrEdJPNyCYDj3mZ+humm/bsF3MgbkUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1WQM1um;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F3560A260A;
	Fri, 18 Dec 2026 13:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1WQM1um
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5C31F000D9;
	Fri, 18 Dec 2026 13:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598871;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V1WQM1umi2BmpxXM0s3O2viymoAiwRyKnygbJbz+Spq7icPSrw2sJXRPts72ywdyW
	 zvpRowBackT9xGdh7zg+EJ86GHtsOnVhY66pSflmJ7vyMtkUfL8YR5gYZirg7DZC1O
	 SIxXZOojFeZv9Lydbd5codk+jEr1JsVKZXMSUJP+sBTU7FfxYdJMoz2hO2avz9ASKz
	 as5l1V5DRhkHurI2oAIAseo1Cubi0EyCY18HZa7/2iGu4kEw1OkYsvCLoMiT3q0AAj
	 NQiRs9l27hbLJVmw8JiAeOqOYBTPCkVjycFQ33xRRK6uQlQ+yuKmXREnRs04Zgmldp
	 7JMh30TAEQUSw==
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
Subject: [PATCH v5 4/7] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:51 +0100
Message-ID: <20261218130054.3105-5-deller@kernel.org>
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

