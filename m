Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598880;
	b=sU4TCnRIf27mouHfIDYNlq4JH1HAvizcJzKFh2/9u8yPi6uvhGr8aNt7Ns0d2Cg6YeDL
	 O1tLwRFI53ktt/XyBEmd2F75XD0hGX9abyhSF4ieimi7b5CDkES4T+3OLFRPtEiUXhJ+R
	 MEneMjVo88F+LP6NPSGfH7I2TcR8Y/ka8gd6EyZ82TNdOxGxyJx3CeTYZ0e2pYqnNl6wW
	 7UbIM+Y12mYXcUXyVftypCaBZ/0tCCjn3qEp5EmeMMx2k6j9zKwAcnd9PFmebvBZ9FPUp
	 k15/tky7biqeVcsQG3TGabv3ksq5Ga2mcofaT+IollCfDcsiXnPnYnXpT4fqArCSX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	b=ZkT+LEoaXf2ZF12u64O63w9P+Usix9fEk6I5D2vf06rVKvuOSoE7a3pmWlZ7EYuZCVdf
	 j/C3m7ezp5g5rfUYdzQeIs3jJF0A8TEsyfUCSIrG9N0Gcc4sT53aW8H2gxFju/T3ekguy
	 2hK83ZJWoi4OUQsulg5HRo7QBXB0mKLZim83kvtIIMVrVt3AGNZfIqYp/7mcGxSgCvGs4
	 1z89HNtnJufWMCgu7l7pn0KSNCe1/wSGL+R9Qo93LG6HAzT9bkrHtmZ2aaUiAeE4FEbXA
	 +riE19/eMyPmfCnb3C32glLAMdnV5JXJ/EBwlVi68Am3WR2kQzBWwOqcTLKMqtaaPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc33TD1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA9B606A6A4;
	Fri, 18 Dec 2026 13:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc33TD1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5D81F000DC;
	Fri, 18 Dec 2026 13:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598880;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fc33TD1jYjQ+4dNVtQ4/z/TOMm4hukm9JO9yS/3SZvU3enUv5djnKhj9Ecs044HQ8
	 tQvMPr0f5jTpBU0GtkA8wgDhJZqMqydXi1qAblTKC7jWy8RAf123eaxn27d+6VnfQf
	 539EkiZSol6gL6KAHdM6VsQgikganpKL3lffT8yemvRZ33smEFCGDgDM51z/zg4lkk
	 H9cT13rW+4Vhdpap4BOCymCJTZuJOT+5Ijx+By/deel14vhlqALArO3qUUlNoyfatR
	 ytsrknGWM/HvdA47PpSfS75vvx1Hjb6ForWtiu8vzoKUCGY4e0uqU6izEnMl1SYHmO
	 zoq40fol66P0A==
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
Subject: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:54 +0100
Message-ID: <20261218130054.3105-8-deller@kernel.org>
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

