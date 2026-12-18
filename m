Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604389;
	b=e+mKHqxWsWc7EPAVsJt09iUf5T9S5FmnOhFKMLiHe26jlsyPEVQCu8IJboh1NQSV5iyo
	 b+GTFLXs39EXySdtcPtkjvKSs6t3N+JFPci+mhsA+AkW4WG0W7AcMilRqKCCkeWUTbH6z
	 78QCuEXwwzNsqC5VGgRx0eZs2IOcLsK648VhelP3nOkoMFkuOFK9kc/qwTgXpNNq8SMYG
	 HArKPoC7qFMhrzqMM5ZHanXc1Heuzxq6FGGl9CmFFTNQm/QaCbluberm14ilS6jvq7gPV
	 g7rLqNIB4vamIH1Au34VI9orNCK4e9rYi6sRUbQsX0Srj3ICAOb59ypPzr931SyuNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
	b=jnj/x+A64xM3lWtaQ9ZSaPIR89mWTysaycE3Kb599nuyx6O6O4FkhCmRvDhZWAiM6vmR
	 FP7JxfQPGBBchmqboWZBZkbykuQiuqWQpjkWQ2SIBeT/ytroJJ/ODNvYw+EDz5+BFWMXM
	 XCKe+qiXjwHmtaoR6IaB+yDDVpDAlsySFQCYXxdzVLvZSucuuvoOXrfl6N/d1Q3tw+Rpa
	 ZXEAJmyFhGtfKQDiHPwoQIY3xrsOk2qbcExhYVaiGVwtuzgVSBYpO6N/tsFaanU0dQFA9
	 6B80YMqauiV8vAOJQuuxoJxlu7RiHd4NvREN4KnFk4o3gBZSST1qW4Nkuq9ym6ALdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YftLA8dw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04314606A32D
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 14:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04314606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YftLA8dw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5140075e9.1
        for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 06:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604387; x=1798209187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=YftLA8dwethr/dyn4dwDKgRPcupZDw7pFqVBe1/awCEwPwCzEQ0Sf14ZMVVh2ayzae
         7mRfPHdm9P8fAM2H/Tl1ClOhnJTGOMbHBbc4SEy//X1hc02VGN0kCtOFQyXlGYB+N1AK
         XkBxGhFVyCz0SUk0f+LgEbS3ZEGGrl8FGf84TGDom6+k02Y5O7cA++zO9FYZ80eRFy5j
         oioJEv1oZUprNmYL5w2fwPFjO02I/BuZ7GzajzUs9m8zX4i2NvmJGFrdvgtQPixnCRYR
         BsBX8H+6n+OwZOVbJgf809Jdm4vta/sZR23brpzAcU/GvfIGY4YISvjb83Dl9HCNhf0s
         Ft5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604387; x=1798209187;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=ZmSzlBMYRhp1rRkJcmXgSWQjGesDReGxBt1yicbvPyeSy7yOvy7aTeBmpOTDfHEUUv
         0TQZ5BPgtSQbUbS67OUoPC/P0Oro2O3eyAQVDYuYWHDVJA3Dc81AO0ddInUs4H9d7rrg
         OJA3yV4GFASFJFWlEftxHsWer0IiH7uAU/sFNEoKaqdYQ17bQP4NICsr/YQ7ynTlWOY9
         T+Afu9TZzO+O7x1VR644QAcATembi32/SeVv7IMoKAA9i1yf6Kp2v0aJDPnIZ9x1ByAy
         26Y39iB65M+u88Ldn32R0G7y0sLPnlvIbHWN+0NNyg2KgyLytQX9dp1lcu7TxaBZaW2N
         Kb8Q==
X-Forwarded-Encrypted: i=1; AL+hErG49IKMzutYsjUo4idU7Kf3RR6D3Aaph3ZEidb4LTuMa4q30dDT/iY8FncazePmSI1zQjgTMfB+r0G7@vger.kernel.org
X-Gm-Message-State: AB4q+uG9WwiInG1o4NNZhZ1jHLisdXj8KnbeDsOfnHL7WL99ZRrl1wcI
	E9XahzJqrodkT9Sf0BKXimnEkZg1NSJrOyc71geYsU6pzElLOGwr+1FYiHkE/sNF
X-Gm-Gg: AZFdTZckAfXR8MGRepm6xr7UdIVX16WmXZDH36tcKWOLPjdkZ83hs7rInsuG2bbFKWu
	MLf7AKn7Ukww1NKXODJDkZUJKgevgmJm77SVzCMClz1lQ864qoz6XO6TTWZOkVTkNlUjgOtlBka
	SNpEW29TQsPc1xv6yT/KGS7MB1EHRwYkyJRN614cav+CEFQF/WyiCJpkgsEQ3VVQvEKrIZihsMe
	b8urJzuo2eGHWi5jFji2sQEdN1Pn8N35lLZOZYf8PmPHtdEHPaDAz9k5C2R9vXtYgnswsJ8DxBg
	CVhYKr4JaLnlilwBWEwSE7Xh8duZYJRhsRsptFCErKH8R+Pehhq5yA57YNXm4oTcPm8vAty8AcV
	anksOFbS4EDU9JUA+k65z4rdw7A8+UhAH/Fi4+w0hnSrxBApU4q3B6tT0Q+az/f1jipg8lAV1rk
	YJKNyn5ZxB3v3LshyAXZtYWh/TVHfOVid0NeLnsPr8YCkLq3CWwiQSlfukJgwlUJJQEhxbmpEbk
	5kA9TFRBb3bdr0iJ1rA1BKW12CgynjLTR3+pD/FzEVUMWngTbMuDs8bYeZo0pSbK4zepe5HGCkS
	8IKaeEFe2ksxGhZgsMKd/Q/6cvKj2/OCxJFxJqYdbtqsc+XdYfUpqR0VHcELGqROJ5GG/u9e6Sw
	GY2LYFEGmzkaKjEZcj8DThQBRgRsSXluo
X-Received: by 2002:a05:600c:3b27:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdadde7468mr1780625e9.11.1797604387359;
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm286874965e9.1.2026.12.18.06.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Date: Fri, 18 Dec 2026 14:33:05 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: Helge Deller <deller@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, TAKANO
 Mitsuhiro <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Andreas Schwab <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218143305.7b8d3d8e@pumpkin>
In-Reply-To: <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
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

On Fri, 18 Dec 2026 14:38:24 +0100
Helge Deller <deller@gmx.de> wrote:

> On 12/18/26 14:28, David Laight wrote:
> > On Thu, 17 Dec 2026 21:39:40 +0100
> > Helge Deller <deller@kernel.org> wrote:
> >   
> >> From: Helge Deller <deller@gmx.de>
> >>
> >> The comment for the msqid64_ds states that:
> >> "On big-endian systems, the lower half [of the 64-bit time entries] is
> >> in the wrong place."
> >>
> >> This is wrong for some big-endian architectures which have an own copy of this
> >> struct and store the 64-bit value at the correct place in high/low layout.
> >>
> >> Drop this statement and add an implementation for 32-bit big-endian targets,
> >> so that upcoming patches can drop the architecture-specific headers and switch
> >> to this generic header instead.  
> > 
> > Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> > for the msg_time fields.  
> 
> It might be "clearer", but that would be very wrong.
> __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> platform. x32 and MIPS n32 seem to be such platforms.

Right, but you have a test that checks for that condition.
So after:
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)

The following are always 64bit

> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)

These are always 32bit

> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else

As are these

> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif

The fields lower down to have to be __kernel_long.

> > And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> 
> Not 100% sure. I kept the __BITS_PER_LONG because it was there before.

If you check sizeof(__kernel_ulong_t) you don't need the architecture checks.
It is also what you actually want to know.
(Since no 64bit arch seems to have a word-swapped time!)

David

>   
> >> Note that this patch does not affect 64-bit architectures since they continue
> >> to use the 64-bit "long" entries.
> >>
> >> Signed-off-by: Helge Deller <deller@gmx.de>
> >> Cc: Arnd Bergmann <arnd@arndb.de>
> >> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> >> Cc: Andreas Schwab <schwab@linux-m68k.org>
> >> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> >> Cc: linux-mips@vger.kernel.org
> >> Cc: linuxppc-dev@lists.ozlabs.org
> >> Cc: linux-parisc@vger.kernel.org
> >> Cc: sparclinux@vger.kernel.org
> >> Cc: Chris Zankel <chris@zankel.net>
> >> Cc: Max Filippov <jcmvbkbc@gmail.com>
> >> ---
> >>   include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
> >>   1 file changed, 35 insertions(+), 22 deletions(-)
> >>
> >> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> >> index 6504d7b741ce..fedbce3e6737 100644
> >> --- a/include/uapi/asm-generic/msgbuf.h
> >> +++ b/include/uapi/asm-generic/msgbuf.h
> >> @@ -11,13 +11,17 @@
> >>    * Note extra padding because this structure is passed back and forth
> >>    * between kernel and user space.
> >>    *
> >> - * msqid64_ds was originally meant to be architecture specific, but
> >> - * everyone just ended up making identical copies without specific
> >> - * optimizations, so we may just as well all use the same one.
> >> - *
> >>    * 64 bit architectures use a 64-bit long time field here, while
> >>    * 32 bit architectures have a pair of unsigned long values.
> >> - * On big-endian systems, the lower half is in the wrong place.
> >> + *
> >> + * Note that
> >> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >> + *   userland
> >> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >> + *   __BITS_PER_LONG == 32
> >> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >> + *   sh-be, and arc-be use the low/high layout
> >> + * - x32 uses the same binary layout as 64-bit x86_64
> >>    *
> >>    * Pad space is left for:
> >>    * - 2 miscellaneous 32-bit values  
> > 
> > That pad is 64-bit values for 64-bit kernels
> > (and you might be changing it for n32 (which matters) and x32 (which
> > probably doesn't)  
> 
> Right. I should change this in a v6...
>   
> >> @@ -25,25 +29,34 @@
> >>   
> >>   struct msqid64_ds {
> >>   	struct ipc64_perm msg_perm;
> >> -#if __BITS_PER_LONG == 64
> >> -	long		 msg_stime;	/* last msgsnd time */
> >> -	long		 msg_rtime;	/* last msgrcv time */
> >> -	long		 msg_ctime;	/* last change time */
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> > 
> > Any idea why those are signed?  
> 
> No idea. Seems historic.
> 
> Helge
> 
> 
> 
> 
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)
> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else
> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif
> >> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
> >> -	unsigned long	msg_qnum;	/* number of messages in queue */
> >> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
> >> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> >> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> >> -	unsigned long	 __unused4;
> >> -	unsigned long	 __unused5;
> >> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> >> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> >> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> >> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
> >> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
> >> +	__kernel_ulong_t __unused4;
> >> +	__kernel_ulong_t __unused5;
> >>   };
> >>   
> >>   #endif /* __ASM_GENERIC_MSGBUF_H */  
> >   
> 

