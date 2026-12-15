Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375896;
	b=awwEKyWXzRbCLdA9h/EsN2L6Nl48wlt9WqEKTIg/MgaEavWbpLQAPFOLCJAznG642jfs
	 POTnUJs1b1WF3Rqnbe688YdLH0rQai569m+BDue+xpxTj8OU2eY0DQILY2/XOOquA3Oiq
	 kivr1UqsctiJJnEMBsU2yAsAjjZWeHMSK0jFDlxLv5gvOEkSWvs5uS2b93+72QMBJ7qAd
	 DoQrQPalfm/hbokI1etVMAvvKHpRS/dVLUuu6X/uajgejojwxuTcHD0uiTWjsDzDCIbku
	 fYlPGjXecEjBOQqy/jbt5xpef9SduKW7GNz5CNbLHbqL0WVq+0zkf0n5BkXuZQiNOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	b=OSOvS0AiaqC8PvGBmX3m12qSJG82jqMELk8b/H3vcZeymEtpF2XCruuIjoPD6e6VkP/8
	 xfBUo89tkF33EjVdOR9mHLOH/bmwdVvhvZ4RzodP8h1/I/bO+tTRkpxixbBwKo5LgTwNp
	 kgp4HWsVQJQKGLgz7vjJ412Y5qsYJt0HFlUiozGooDUOp/fkAXbpO4TVt+XZrAElJZPgT
	 QvbRa/Pf4RPvDaXMpSgXihI7093jFH00OBJ7s21GjOI0dY0DElI3uoAl+6E8pvPTqeTXu
	 PkAMgUKq+ODcZNDzydlbRhNw7Ho0zao170enes1nk74g3dVhAioSt2KjCGnIplqE2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIRXf11q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF82606A31D;
	Tue, 15 Dec 2026 23:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIRXf11q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D90B1F01564;
	Tue, 15 Dec 2026 23:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375896;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fIRXf11q7YRMSvPEXxm61CHVta8bnO6FkVDXOIyVt3teA7ZOGVKLMqAt1lDEAZ16n
	 S/UxjjlU05jbWe8dfEoVnVsdH7S0e1V0Fpqe7OF84OVhdIy43P6d7eItC/63R4LT1S
	 pKTxWn8KoeDVKdUjo3UGWOjdIr9s3/Nh1XWxtqGWodCOmNdVnG7nYho6b6ew4hHpXW
	 LmNAyXIONFGmdlNF9KiZcX0wQ6HjSZNhcHJGZAR9ELmRIdMH5mBST9kWEnxvYzfVHv
	 Ki8zHI9IuPt5HmWhH4DxIm+GAduTRECZwd09FTOkIV7oAU62wt7SZjFUZ8/5eABX30
	 T7jhed/7CrFAg==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	sparclinux@vger.kernel.org
Subject: [PATCH 4/6] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:44 +0100
Message-ID: <20261215230446.22864-5-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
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

