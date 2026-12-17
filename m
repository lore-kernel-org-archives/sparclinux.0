Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540012;
	b=NjIRF4bE3m/S7iKYMJPLS1p+uGR/hWFajIFfruhT7b0UoBXacedaE6tOmeA/8QTLVeGh
	 r5CaV+jSDxyJVZUONcHXOW4dy/HRqRoZ1SKPZkZyYWVq7E6N7wg1eLvZJ4caOLsTvMBZW
	 6d1HiMGP3CTSxqVwv0wXtNyPajPXxJ5Ktc3WQUC4ct+DEnEY5UgIfTN91vGfBjNNeWMwh
	 V1SLDC4rsZgiNlAhdBow6YkKNX2ArWRXwA9PPGW2rsoQAJekFHAc83fNEdaXQ/5F/3SV2
	 r9oRSydyWBK9rCPrcOVag6Vo+2T7QGrxZCHpRHkKXiFu3VHxw4jWvyNBItM4nIxyHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	b=tK2KDY1AoAgttZ+b+TffHuWU+/HBYFgT6EQdPrgHVYfRav24PoJXKNZmnDLWgeRYhE+O
	 +BUynqAp1uUJtopJYa6zMdYCa1hdgfASm3iv2MKUnMUO0zNriAuKahJ2dcelrONiAjrWC
	 uZJ5Cy552/tfa17bpYSu7vr4szVxrkkyqfbejxfzAyMzn7JQmA4JrHmeottVmHjeLPWux
	 Nf4znoXyxbivFPZtv43MHZeBPQkWoN7EqT1yHqgHv3so1h9JSgCn9Jj1ZudSdnL7BVaiz
	 LaZi5DhCrbdIa1p8xtAu3Wa1GKH6mSIuCdws89Pb0K786COZVLxam+WQP2RifUwktFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGy5YWE0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46FA606A32C;
	Thu, 17 Dec 2026 20:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGy5YWE0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0591F000D9;
	Thu, 17 Dec 2026 20:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540012;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGy5YWE0xvHtjtQHQhactWgxR+aZGB8Df2OCtD9Pu9CtqiCrhrz22Ku/mqyTJeicD
	 ebBgvWPbFVYXKknuxaLI2kmm6n5YnNVsvEOrZSfkeN4Zc+pJTE3/evHH4fbSvDSHhF
	 sVV6heN3Dkxpg+WJK0LMV8jPzntfoY36Qk8BzpF6RHmllcgkWhF8rTkutfxaZI/OCu
	 SW6cl7SSy+KERGFxRw7KAWgLn+U08Upx0BGc3yd4omS+VXS7Q/2SLNzM3/08zlRZfT
	 Z29bam0zbC9cmvOgunb4NUni+NWF03RNfMEAzwixgAvMZ0WXE8h+9qvBG204JREszM
	 9EL5wgkpulluA==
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
Subject: [PATCH v4 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:46 +0100
Message-ID: <20261217203946.4540-8-deller@kernel.org>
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

The generic header can handle x86-32, x86-64 and x32 targets now.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
 1 file changed, 35 deletions(-)
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h

diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
deleted file mode 100644
index ac83e25bbf37..000000000000
--- a/arch/x86/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,35 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef __ASM_X64_MSGBUF_H
-#define __ASM_X64_MSGBUF_H
-
-#if !defined(__x86_64__) || !defined(__ILP32__)
-#include <asm-generic/msgbuf.h>
-#else
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for x86 architecture with x32 ABI.
- *
- * On x86-32 and x86-64 we can just use the generic definition, but
- * x32 uses the same binary layout as x86_64, which is different
- * from other 32-bit architectures.
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	__kernel_long_t msg_stime;	/* last msgsnd time */
-	__kernel_long_t msg_rtime;	/* last msgrcv time */
-	__kernel_long_t msg_ctime;	/* last change time */
-	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
-	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
-	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	__kernel_ulong_t __unused4;
-	__kernel_ulong_t __unused5;
-};
-
-#endif
-
-#endif /* __ASM_GENERIC_MSGBUF_H */
-- 
2.54.0

