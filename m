Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598868;
	b=gnllt+9YCGn1gdzSdW3FTmg75bLhkkdtpKGiFKN9oQEe7X9hTF6QeKhLfcjwojSPT6sJ
	 Tf4o1irZCtGJ+GnL/b9BR6Fd06ZBdro75zk2DhON6bd5hdjKS8uUEWzFbuLaDp5tT5Grw
	 3g4whdLDuQxlHfixtSxUkCf6FLJPg1K0/BWTeRpNNWRl8xe6UxJTzpZXbhnmgnEG5xH5o
	 XsdFg+rYfDKfY5Rsn6WCuKrAPJXhequaUJ+y0+dxuX8gOmuMwNqeUQ3NrvY3M/SnvDi37
	 G1WUplteCXwVmNmdWbmTm9kvWlKUSvP+ntV2nThd/zMj5+G2iHPRqQiqOe3soEOfjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	b=udp060knRbCagByuDDTAyMQFinaySoRm1Zk4ZojQ/YlHIYaJ0lRJwXRRGjhMkRu1sHIo
	 wLRrzHqwXFw5JB+4YNq0c2qQqyCzwHjt5rfpqsm6mkyplV2Z72RGJ+OWi7v3/AcAoJgVg
	 Ho6AwUHb+gO/7hogp5LXV42x1NlTs9HE+COGR67u90fLYL6sltS8Wn7lE5rPdGkcIPl2l
	 bggBzMQA5nj20XN8zfYU8gne8lSna6XOO5zgD2evJS+eccqKezX94S3Bqp2WuIKiRLONP
	 FmOWqLDhvTpo6rX6RDzegRzMtjfa1PNERWVKP3uzqcVmnr0ghZr0g2sCemPET0C1RSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0wBnUP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C17A60A2605;
	Fri, 18 Dec 2026 13:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0wBnUP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E47E1F008B4;
	Fri, 18 Dec 2026 13:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598868;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R0wBnUP200BAouKpPsJGnBNWOsCRxSeOuY4yhslXpPe5XfWd8a7otuH+uuqkL5MmQ
	 hGA8hze9fnKNdmeLZcuR0P8/IRHxdo92iSsOfDT2w4DbjXa1zDSQAsgq7ewGm1SmAi
	 WroP9jzZ95xRb34BTtjWqsdyZIWdHNOof47DFIONy92wUC0F2qhMI7VusQt9DPiCwq
	 8t8eANHONZC0WSj9ynjH+DZj2yir+AjndDKGmOeQ21xacAHaYggECu3J7h5GkhMebX
	 kj6T8q0xsfCnBrThKaUCPexsiKMEhI2kOUy3ZqRB45ttHz1uAIVrhH6ILOhUWQDYPs
	 4m8EeytiCAoVQ==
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
Subject: [PATCH v5 3/7] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:50 +0100
Message-ID: <20261218130054.3105-4-deller@kernel.org>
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

