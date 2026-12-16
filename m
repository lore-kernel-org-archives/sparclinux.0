Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461773;
	b=KppYr0DXGSg/C5g/RrEgFZV15GoLiEgqYWJV6g62RdHGY8uLtjIw/yHspu1js3I7A4w2
	 UwyF5lphLDcr1iGp4yE9I14UB30jvXdeVSJ3zjIXj1Wi5z+v6qTdZcg4iY8f0YiuZF4CH
	 EXb6hEW9vUmbMa4KGBUG72QQY4nijy4v2NDhBq1FsegIXbkZH2azD97Ap7kwNsxjJZEyv
	 j+g/Hv6HZJyEA/Qf0BCFGXBozgZHZwYzzNknpmI0v69og6rD9hlVCtDdxMC8kLMwpcWUw
	 fsdevtccMH0IfG+HY54FNZHf8TpAw2k3WrVumvK6iCvERjfyD/3veg/Z9ZBmL6yQVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461773;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YwzEkeAVlHaO/urpdRH2R053NJ5WYx6Api+9VvlR88s=;
	b=teQ5f6GSJzbeMXIM30c0fmkNJzFfnhduaqKq/F8iSlO/eDJzJPSTqJ5StfuU4TKCtUU+
	 PmDvTxVih05aLoH842teQEKtUd1Q7Y6uNJ3CUhpwgWYoDPc2FYA+fL71oahxMGkHnzblC
	 XHblA62DlUq4hh1ZBr3VRIOMz2S4lTiO1MM8LI6oG7vQOLZ2t7mHViFTQc38+66DTY+Oo
	 RF2UOw6W5BQsZ7vdKnbYh6+KAFUdACYc0OcrQyoUPEtDR+PvOoopZcB+YIcaeSoFxRpaB
	 PLkAwCJlrkGMXmOJ+guL1vziLbSNollEkRzmwisRAWqo/nC5+AHH186X4TvwddbGLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAfu7Hoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DF5606A31D;
	Wed, 16 Dec 2026 22:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAfu7Hoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768A51F00936;
	Wed, 16 Dec 2026 22:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461772;
	bh=YwzEkeAVlHaO/urpdRH2R053NJ5WYx6Api+9VvlR88s=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=VAfu7Hoa4mCFq2pKoFoLMXF1Mfc9wWfdm5vxV2/ibD8j6SaNJco2V6RZxnBXFMAeb
	 6eZX2/GMBtDzQvb/rfgKz50nHUjawUGK1hR98vIBIAxz2Un3hME3ewQVQi1Le2o4KF
	 HFDXQ6Mgen9ohQBJ9pQ2LW1/K5MSGdEFDvOlYMrT7S/r8VMHg1/osQoakcEwPW/LUU
	 rQCDoiQ6btEksrxM43zAAM5IElX9Mv5OhjZai2A3eH4Jt1BnNGDHVf6+ZForiadzJX
	 B0rLvGCMd2LwVyBnaksp4E3+UZbpqgcRbqjYBPnlLWI1qejD9GtPfz7hM8PetBGPGQ
	 469K1eIZBbgGA==
Date: Wed, 16 Dec 2026 23:56:08 +0100
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>, linux-mips@vger.kernel.org,
	deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <ayMXCEfDBdeLuNxR@p100>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>

Here is a preliminary v3 version of this specific patch, which includes feedback
by sashiko-bot:

From: Helge Deller <deller@gmx.de>
Subject: [PATCH v3] uapi: Fix struct msqid64_ds for big-endian architectures

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [of the 64-bit time entries] is
in the wrong place."

This is wrong for some big-endian architectures which have an own copy of this
struct and store the 64-bit value at the correct place in high/low layout.

Drop this statement and add an implementation for 32-bit big-endian targets,
so that upcoming patches can drop the architecture-specific headers and switch
to this generic header instead.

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

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..87664cc3e909 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,16 @@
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
+ * Note that
+ * - powerpc uses the high/low layout for both big-endian and little-endian
+ *   userland
+ * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
+ *   __BITS_PER_LONG == 32
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,10 +28,19 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
+#if (__BITS_PER_LONG == 64) || defined(__mips64)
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
