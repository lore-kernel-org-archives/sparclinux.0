Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456668;
	b=Brf7Fea1BJ4m2I48l4vDMgn3H/y/mTQRUW9qzX/XV3zT9aQDcdX6BqgBEBjRO8vRPUvq
	 xf2L7MrV9wHEPjoBHDgNRu1OMWo/DWCO8GaFfbUwUFCPkDdbYcLfO/lCFoljpXJPszCam
	 3ckAGUR8kiIld8qDy/TQrzoNThmsXVFLp/7te+enDEwvMPIb2KE+P21OI9GEbN/16gxqX
	 YXxnreXGU/9uqCGKnOoAER04yFHqoSk0l6x3qRh32WAJa+1icZegKMHQf+4ItmSluJr13
	 heCVISZNIZ8F68c2OL/unz4o+x09yogQ6rlhJqtYr4XrzXMRKUUTGGPeW5MrGC8Qseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/4uWGqxCyHCf9CjlroudUz88YYu5ipAPoUOu/ajgi9k=;
	b=XNj1Ain5k5UTbKagjtnEyVK/WEscOz9LsS33/Gwn1ZinJ1/QAPAECFB3WNMYtimcgIoI
	 KDUrxCzn1e6beJHx1H+frQFXm+zBixXuWl+GJWO41UAKN7eANlZ73zQUkLCd54+yI7dXG
	 dBK9nlr+/H6Sf2URIB9AF1tJwNnovysWfvjQzyJ9Q7EHSIqMkqH/oVzmr4ylTEwSLsl7a
	 IkwZ9aiJI1fZYDF06dqR8JSj2HrSNG8HEaEYe705lXUztWi+k13ZTNFIPcMM5Ecafb+W9
	 iTEIM6PF/CXE/NjBfRdMvT5q2tQDfyMGdQrIRcaHCyGuZy0GJ40VICLEITRHn1VPH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T6/phZZS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05748606A32A;
	Wed, 16 Dec 2026 21:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6/phZZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CE21F00936;
	Wed, 16 Dec 2026 21:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456667;
	bh=/4uWGqxCyHCf9CjlroudUz88YYu5ipAPoUOu/ajgi9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6/phZZSQ+0quXL5pHsECozAyzum3FDG0ZtbdqmivrcZ10fhw0wBKeK70C8/Fjxwh
	 RN2U3zCv6FHm9iUYinJYTqn7RSzLeEYFOd6NHGd5hrGAkTgEFtMBjy+aBoPW4nRlyl
	 i1OsfJqnip2cIXqCeHE8shuu5A6+LNcmn+/xX1bWnc5CavC659wkAxRlW50+OvhEr/
	 5Ek+Ooi7usOAxHugLCWt/R6oIbZmTYiDSgh7ngI+/rIUwxmgfffnA7Kanf5IG97mIB
	 AjOTHMLdQFjc9WHz4ugE20u8FyOpfNDjokXvy2YrUwn1P5hOYm6QVOaKp13Sgcx8cT
	 St9/pUjffn88Q==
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
Subject: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Wed, 16 Dec 2026 22:30:54 +0100
Message-ID: <20261216213059.23508-2-deller@kernel.org>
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

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [the 64-bit time entries] is
in the wrong place."

This is wrong and does not reflect the reality.
Most big endian architectures in the tree have an own copy of this struct and
store the 64-bit value at the correct place (high/low layout).

Drop this wrong statement.
In addition, add the implementation for 32-bit big-endian targets, so that
upcoming patches can drop the architecture-specific headers and switch to this
generic header instead.

Note that this patch does not affect 64-bit architectures since they continue
to use the 64-bit "long" entries.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andreas Schwab <schwab@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-mips@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-parisc@vger.kernel.org
Cc: sparclinux@vger.kernel.org
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..8d496ba5423e 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,11 @@
  * Note extra padding because this structure is passed back and forth
  * between kernel and user space.
  *
- * msqid64_ds was originally meant to be architecture specific, but
- * everyone just ended up making identical copies without specific
- * optimizations, so we may just as well all use the same one.
- *
  * 64 bit architectures use a 64-bit long time field here, while
  * 32 bit architectures have a pair of unsigned long values.
- * On big-endian systems, the lower half is in the wrong place.
+ *
+ * Note that powerpc uses the high/low layout for both big-endian
+ * and little-endian userland.
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -29,6 +27,15 @@ struct msqid64_ds {
 	long		 msg_stime;	/* last msgsnd time */
 	long		 msg_rtime;	/* last msgrcv time */
 	long		 msg_ctime;	/* last change time */
+#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
+      defined(__PPC__)      || defined(__powerpc__)	|| \
+      defined(__sparc__)    || defined(__hppa__)
+	unsigned long	msg_stime_high; /* last msgsnd time */
+	unsigned long	msg_stime;
+	unsigned long	msg_rtime_high; /* last msgrcv time */
+	unsigned long	msg_rtime;
+	unsigned long	msg_ctime_high; /* last change time */
+	unsigned long	msg_ctime;
 #else
 	unsigned long	msg_stime;	/* last msgsnd time */
 	unsigned long	msg_stime_high;
-- 
2.54.0

