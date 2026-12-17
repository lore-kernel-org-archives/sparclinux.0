Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540009;
	b=FKzuk68cX00ewuIUrqQblUWVQ+tr/ekkcd2krqemVYizwGpf2EIituxnu1reOjPuZ6k6
	 AqY6bf3rdP3rOEi59y1Wo5PGLZ/pm1kWMYZxmtAxtyN1YapQYNJKmsKiA14wXc9uw/nI2
	 TGQDyumC9s6WidUp92aSfVHnaZMvJnkyBbG9RyIqAh/hiTP10AvbQD8MGvsO2BrhkItwo
	 Isnz13QGaGyrvOVs88wSfTXcS/otVOyq5+rQs1ud5YB7oxjqy4xoGWTLmccfGc3FRGFQ4
	 OsYaN+zsw/SxfummN9yqGB8bQtmzRuMwXDAN3w6FwIVvYVgrKjyi779v+q69Y+om/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	b=4byp+ycV2yPVEKZcqccWHhx50MWRp1Ml1TG2cckBfc03M+5urbQYGdRF8W8Jd49GL3X8
	 duc4ytXoPFjQ9pkrlVuWqefjndd1UGZG4pVQKbjXzYYc6ycyyAJoCEdqX7FpA5wcDJiXb
	 5NslKlpGz1CryfZczfcPl503N0hK8kWfNKD7RtaSEnEUlAGXTsW3Fin0+mqnypwrcyD4t
	 CRVCujIqU8G/xI/QXBr3sNvMQozcEOimp+E68N8i7zo9aG11drDRTs655hMlSJWhGQzuh
	 wvl0OpPKFpK02dl9y+3685p7Porsq/71kC9ngLrPqJnAbruaxsrUM+lvvzW+l34h/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZvRo0Av;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5EC606A32C;
	Thu, 17 Dec 2026 20:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZvRo0Av
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CA61F000D9;
	Thu, 17 Dec 2026 20:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540009;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XZvRo0AvZCnwINaxJOil3FxPY0LkYcLmc4NKv1LRoeF0BjhdJhF3LGO2Fc12KhVxO
	 3EwcIKAE8HuKcUsH5C7E4lUXj1cyoilY8/i/CTQ/gK4i0pBfjqv27RBCK6ao3ltMN0
	 Dw85orUovgjcAqmCWzxqMWvCAnsPfr1RDRwjb7PIe53cdiMn1WLC1SOKJV8MRcQ5c+
	 kKhiJ/TwjBPlpFgJ1c7O+UioKPqYoIidSYQjnLJE4XNGOt8ymj77/78JpLk2LsuRpq
	 8DsBOFM34T/QWuDGcSLzpqdOhnk88wK13NCAbXGsNet4nCwiiFb/wBnXasZMY/CRS4
	 3wASHtgr0+Zuw==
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
Subject: [PATCH v4 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:45 +0100
Message-ID: <20261217203946.4540-7-deller@kernel.org>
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

