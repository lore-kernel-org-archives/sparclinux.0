Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600495;
	b=1fWF9eMDupBTsvJ+9pvQPqvlJvmWkmbJsgNZRbSF7nk1bGSv2HUAsy+NA/4Ro/1p+hkX
	 3Ywu87+KJIRg+p2beTiTO+sdzILEN2mBw0wcGIt1jHeqkjeR3Erkutcl4fLoEBuBdlnbH
	 ++CZtmC6NDmmndWfZ4Smgmt3DSp6jk8BNrArg7wF57RuosI3P1nRSlAyUUH/AMtY+xKTU
	 SnWb0djansjZnGGXzPmZu6rrjnkxjVgVH26665m26IdDAgjAOVSwiHxuRgbd4iBpBEUmN
	 bKhhKLMtn05uaa28EagMgGFtw4HoIF0PYTyGZOZvIHdpQzjKXnNcXrwvTXsfBvDM7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
	b=U8MfB+RdJdkBN9d9YS7qWABc7Waz05k3agzUiMpod3cNpnUDGkL2PvkkOmaICa8vBXx0
	 Hk66lWsm6tYtmnRCE4vfMRc/vO9smsgYTCeLhYgg6v0fH3+dkSVDt7Pu5j3vKlA1WSpJK
	 Idb6NvfNzfBTEXJboFHHmxDdDP+hTHaE4HNf4srD2TstHt4NkJhhVnT6oDTNvRZo/Uc6+
	 qJTUo2AApCLZJ+A+078eVqEe1e+vtV7IiKI1xNKkZLNH3TKYK6O1YCfxwdbWb6b+0zuKw
	 50ZV1zYZEL9eWBfwmGnmFNCfnjojkgYTP72lAbxqD2dscuDQQbuVc3IlOm4u8pxitng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xrzt7jAv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86A5606A32F
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 13:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xrzt7jAv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso54714f8f.1
        for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 05:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600493; x=1798205293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
        b=Xrzt7jAvzisFeOjfipoWnGX7TU7CGgw7Gt2KJsewdW0rrqTyFqVcFlJEBpEuUsyDk4
         qn5phVTHz3CzWl8O3VfDrdVQXuifFHfIF9QTMcWOQFWePyrMcRRobkfBEC+Znb6LOLyd
         yE96GhSoAtvN3s/foIfQPyuYOjeN8cisDN5DzXoiW6ZPm1PelI/rsWzudrMX4wJJbj6+
         CAfrk2OtS+ZvS+5HUdkyG3MNyD99aNGm60pf05fHiQnehDqjQvDr5X/0R3I1pxKNwRhT
         nr0Wronoy09JBn9byAbXn1OZn7lKMOZbL+St1PzmQ0PdbrWAkHHVe1br3qP9p11w8Tzk
         SDzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600493; x=1798205293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
        b=JBLaJITc718nnkL9mzrkOWpdr+TBEvfvpqMGjF1xoDzPjmRM3RGyT33nF8+LeU1Qqt
         m5tVJ3s+17OesRm4hrVdfboa910Neq98dkksVNX6cV6d2Pq706qoOyTxW0JpQlwFnLYL
         UFU8xCDLhd8yqELKdngjobbiQjj6lkpt8YZpq1r4gp/oHZpaqwucR2M+sEJLOBP2uEyf
         g2NOq5ma720Kjmp3R9+5c7+9kTe4tuaNASUGVOSJfxQq7FBP4gbMh4AblEqUU40LTT2b
         Q6QmJqvjIu32vKQMIu6QZpZsOpAvCXRQQxeDjsPkrP5/dIUU34hPzdkdyTiqYSGgUbio
         XccQ==
X-Forwarded-Encrypted: i=1; AL+hErHPs/1Gnbv036P1joRQzlRUG+GXAbWYfbuG1V3KW0x/4GivxdkqR6ogVan8jf4dO0O0EJtsC15v3cWd@vger.kernel.org
X-Gm-Message-State: AB4q+uG4QKiMLVpyGUZKKMgLkU1j1OYE+TPzeBPVnjjA/80+jTkIc5SQ
	Ak9E34BMFXHh9edzqjIQj/UYBzwMPl5NdSjOdIa+9xrJjW/22bNFMqRO
X-Gm-Gg: AZFdTZeazotNgGy3z8gSRgbe1Fvoi3ifTgMN2NQtoVLB+BCNrXMEq5/gyGz75feBOAC
	z7oUyiKqc4lvC66sdyirm1AFUAl7nNHrqiYr4Ed4/hZOVwcri92v1ZV9Fz5bl1KwYM/0E/s9wbI
	TZCRWiuaxt2vLd2GSrcKxQOyBqG8vmFwrdIUOuC/4d0ps1GW9OShhONe7nMkiGOiMTskyyzy7gc
	cFk5Wz4m1O+tLkrD0PnY5H4Y8/00V1ZIGMlZY7x6QvVVrOGYQdsCQ4t8npfXKylJ6t09HK8flxb
	JTn57HHwQIjFmAhFd2B2drHgZzwDj81IuFVaJlG/46KOGjIMfeXDlhQAKTDriJlgmToZNd3KfyD
	GEHNg9QT3TCc0DPutnQKaHuCLWNZdKQ1hgaD4MHBeMalUlQVBYDPTkXSOrOgZIRZ+P1aPc56eVP
	QVDnc5qDeHxCcLBgyMYtNc5Q1oVsOFzN0rMe7LeJyGkBKn2bRWEcsd3do53dQMkCO1q4jOMdryR
	sjrDltg/16oGSHEFV/q8b8LWLxwpFfQtqSftJ6YUfmkVcb0bYESjqi7C9isHue8XZywyIi0X+pz
	3Ci0oNQXCh7v6Wz7B6Hi8y/cGKxy1kT1pNM4DFyEVD4J0fPDuOoE/zTgod5soiB3d6bzoSUlWaP
	e5TPl8MKH+Ng=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9e0b49f5mr86081705e9.15.1797600492984;
        Fri, 18 Dec 2026 05:28:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm236234735e9.10.2026.12.18.05.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:28:12 -0800 (PST)
Date: Fri, 18 Dec 2026 13:28:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Max Filippov <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-parisc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>, Thomas
 =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>, Andreas Schwab
 <schwab@linux-m68k.org>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218132811.70a09a6a@pumpkin>
In-Reply-To: <20261217203946.4540-2-deller@kernel.org>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 21:39:40 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [of the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong for some big-endian architectures which have an own copy of this
> struct and store the 64-bit value at the correct place in high/low layout.
> 
> Drop this statement and add an implementation for 32-bit big-endian targets,
> so that upcoming patches can drop the architecture-specific headers and switch
> to this generic header instead.

Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
for the msg_time fields.
And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.

> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.
> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
>  1 file changed, 35 insertions(+), 22 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..fedbce3e6737 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,17 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that
> + * - powerpc uses the high/low layout for both big-endian and little-endian
> + *   userland
> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> + *   __BITS_PER_LONG == 32
> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> + *   sh-be, and arc-be use the low/high layout
> + * - x32 uses the same binary layout as 64-bit x86_64
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values

That pad is 64-bit values for 64-bit kernels
(and you might be changing it for n32 (which matters) and x32 (which
probably doesn't).

> @@ -25,25 +29,34 @@
>  
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> -	long		 msg_stime;	/* last msgsnd time */
> -	long		 msg_rtime;	/* last msgrcv time */
> -	long		 msg_ctime;	/* last change time */
> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> +	__kernel_long_t msg_ctime;	/* last change time */

Any idea why those are signed?

David

> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> +	__kernel_ulong_t msg_stime;
> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> +	__kernel_ulong_t msg_rtime;
> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> +	__kernel_ulong_t msg_ctime;
>  #else
> -	unsigned long	msg_stime;	/* last msgsnd time */
> -	unsigned long	msg_stime_high;
> -	unsigned long	msg_rtime;	/* last msgrcv time */
> -	unsigned long	msg_rtime_high;
> -	unsigned long	msg_ctime;	/* last change time */
> -	unsigned long	msg_ctime_high;
> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> +	__kernel_ulong_t msg_stime_high;
> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> +	__kernel_ulong_t msg_rtime_high;
> +	__kernel_ulong_t msg_ctime;	/* last change time */
> +	__kernel_ulong_t msg_ctime_high;
>  #endif
> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
> -	unsigned long	msg_qnum;	/* number of messages in queue */
> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	unsigned long	 __unused4;
> -	unsigned long	 __unused5;
> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
> +	__kernel_ulong_t __unused4;
> +	__kernel_ulong_t __unused5;
>  };
>  
>  #endif /* __ASM_GENERIC_MSGBUF_H */

