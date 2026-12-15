Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375892;
	b=C/SydMkWT3rZAoc3dgAS644bL+gbrsyvg/P64A4KrdFe1EOAhDRxI1k16fA8bHL8uXnd
	 tqibCkxO+uk5wIE3mo21c6ie9DVoG+zU8n6zTzbxUukNJTtKfHvnYrSVIkN5QMcMLwR64
	 R0aUFUgguxOkTjPCayBmQZ3GD6fVIZaR/2L+GCUiZJdv/kUm8DPdaDy11DqgPPWmNF8m4
	 gsEliDP4xyos+0VgvBGpQQax0vjMh+5RiXZirF9YsCJeu923zorUh75e2POZD79exy3De
	 hKULvqTdzX62LFSyDoF2CMAYb1UcpCvrtL3BeCRIcb8ssSRK+ASItm11ZVW+zrSju0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X97WLcc9EMyNimNna8xzTlrLNlsm7Ml/OSYKrzi+Lnc=;
	b=MFEP1vocdWHKdSksvDLIoQjekfZ7s1e88jfKvLtKuZcllfU+LMVPA/AYHNznWVzd7rpW
	 8ZsRze+HiqH0NUJFisdelAJciqkbdkipjEPzG1oMLN9T6FG40bKyR6aAxvePi8k4D4kjY
	 r2B8Uja8hVdEMOgcBPAdzuLNt3FMBvGpgr962mZ6R+AR8xdVYiNKBNWnMH6divIP52dWX
	 ta51MVjeLg/npBYJqTlJ0ebwmqC0lDnhIL0mB728ZRTir4iTrFUZ/yrS0HawiqGaXf7RD
	 SmaOTCJrN0QWWdxp9wV0Bm+N0cH1yRemRW0glDGb2Gk/7T6YnTdKO6I6p7x2KXBZRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTcu7t05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87119606A324;
	Tue, 15 Dec 2026 23:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTcu7t05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEED1F01565;
	Tue, 15 Dec 2026 23:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375892;
	bh=X97WLcc9EMyNimNna8xzTlrLNlsm7Ml/OSYKrzi+Lnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTcu7t05ToFISYwsb6+HvpX5DIyYed4vpyCIP+r4L8Dglj4WvOCRHEPVSszoT/L5H
	 l0BQELGk4R/TAPSiMeBs1nvKqEZtPytwOQKOW811n+9WdzXjvX3qr1FG6CvFAcqlN1
	 JZreEbRbm0+6VRwbNeXHBbsYxpvN74wUUCOYpT7jJ1h9sylCMQ53BnX7MUpUWx4ojZ
	 CW0xmyRU9oqs11YvDamoHAyMkFMJXpWO27djk6SAvdxdHDKPbgovPz0fjHjsgXsdgr
	 C0UEPmsjZlgOwOYWrJPr7nAHC2TH2Nl0e9h944Bwcf/m1M/MEqVaZmD3wHgwU4ntX6
	 d4/nUO/aLvyMg==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	Arnd Bergmann <arnd@arndb.de>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Andreas Schwab <schwab@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Wed, 16 Dec 2026 00:04:41 +0100
Message-ID: <20261215230446.22864-2-deller@kernel.org>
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

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [the 64-bit time entries] is
in the wrong place."

This is wrong and does not reflect the reality.
Every big endian architecture in the tree has an own copy of this struct and
stores the 64-bit value at the correct place, which is that the higher half is
stored first at the lower address.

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
 include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..b79324a14c2e 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,8 @@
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
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -29,6 +24,16 @@ struct msqid64_ds {
 	long		 msg_stime;	/* last msgsnd time */
 	long		 msg_rtime;	/* last msgrcv time */
 	long		 msg_ctime;	/* last change time */
+#elif defined(__BIG_ENDIAN) || \
+      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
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

