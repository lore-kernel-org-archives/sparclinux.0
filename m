Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456680;
	b=n2RBipXru8N/DmoAeNRDZ8PScsAixn2bg+BavindLqdJv38eW7Xppazt6n7xO6q+7E4L
	 KPUsHmOPk5JauSkWCcT2xVlQmHHo3HAD7j7G/57AqMVWiqULP3qlEMEusdIMx9dgE8WGd
	 H+tTbwiVSB9/52jcE3k06T+POA++XcIMhYFd5MY1izeH2GfD0ZfAlftalqa5EuIEY0L+4
	 rPeGHen0hiWnTWXfnepONOCH3K3IApKBTpgI3OSaK6dE6qlJ7yF4BjwF9Eara24s6yaMu
	 q9YqwqqXQfaan1aNt7zWfgrzar+wjcC97snBtJq5rk6qGMQSmpAU5uNsEUrvES5SQEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	b=WxzoXXj+5KA022358OphLd6CmfeZLMprfPo14H3kiFONRjluUaQFSn6L7yDdhrR+0guE
	 i34E+8tfHYlgNUZcGhZdxL+4ajuzBKoFX7py2PZb06qQTt+J8HGvIKrHeGUk0gNBI4RWN
	 TNAs6gaewo0aimPWKs5STAnuZr2gx59cewNde3fDGmx5gO/58H3ROue4jTOW8GSn8Y98M
	 Z29Pg4A/GhnN2EuBuyczkvn7ch0y8t0K9V3GZaV8SaLrszlXIIh2pcp3tEGTKJolnh2xv
	 7e92DbY9UhmjZ8Jy/yjnHcTsqiR3gHkVvGFIQfVIjU3XfoZYU3MMYlKTwKbyR0SI/0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp+PDofz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A178606A33C;
	Wed, 16 Dec 2026 21:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp+PDofz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801151F01569;
	Wed, 16 Dec 2026 21:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456680;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pp+PDofzpbSi9k3ida6K3BR3AqQYxR7/WZDe2nU5mouFFwNIQBnG1CSCSPonAWNYX
	 d2VNTkLvNG0DIZ5NsJcCIBL+PO34NreLxj+/hyUz8DISOIjqOLQMPWWf8U6lfkf3zo
	 8u8eTcd7r9BvIdp+uQLsoL5mL59P3sFiQOXpm+IB4S0sLiAwgJzaQqufo0jGlrIj1Y
	 kbWacA68q5/PoyFGGJLrzBK/AAfW/P+V/wxywJWHsN6fcIa328cNnlFLfrEJjCHF3c
	 69H18tMKnlHJXcZI4BF6/Of697jau2m15HNvmnY2PjzrdkF4Z6q1eVwsjMbj/eG16p
	 FOgokSP+ZoxwQ==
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
Subject: [PATCH v2 5/6] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:58 +0100
Message-ID: <20261216213059.23508-6-deller@kernel.org>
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

