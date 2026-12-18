Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608220;
	b=sZylcW+ilhf5bXF6OMSGx5/qbbxyJHiQpanJzBu87LcOkuLX43tYDO/6HW01Asu9zRiT
	 cmzsPdbxr5UEmg4EZS62IHW1HqgTQ6MbBwsuopGkwmRlVArKWJqrgT3h2q1Ynv6iSerBM
	 URGsq3b7rrU5Nyi9vE5wtp0lHunT6bW4VA6p4V2x9nZlQlizN5lgfdo6aNzV8BqIYIPG8
	 z8vB67xXFwHxYG5YetOvS0mQzn1+p5h+wzv8t1NGwqkHmsSdYnTWAD2nyDdulnNQIbiys
	 GQKLsrO1YtCp9DRQTV2t0SoKomRkg5CtJF9pq26s8byEYPfyf4G62Im8INhPGpWVaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
	b=qeR+gVjMPT++WrZ8n8yyVKVMbh/b7MRO2ni2/XuYXnxP50KUFgbb8ZYPM2VwdZwA9vhs
	 9ydW7WvbMxxVzAvZe5Ba1faHDFAmYgJ4cm3C7govxaALdP6GYIacHMgaW4kzdQPWIahjv
	 qARP/tjnGETkVy/AuKhmQctt3Ocf8Vf0vUxBSLUVyinJnzf8psCIzIU7WXhKtEUcMX7F2
	 8uBBvfAHZi3tLKPK3ly2z8R27AtbWkcBcup4LkPJD8MoYAdGMb2x/xwJRyP4/fy2wdxUh
	 Vd9ZhX+G5X9d4MgxprTgLO5nlpyXgBkD595/8vKaSWDa8O0qKiEee9gZbUKCT4q6XHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iw4WT7YE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3DE606A32D
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 15:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iw4WT7YE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15795565e9.3
        for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 07:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608219; x=1798213019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=iw4WT7YEEowV5+ptvNXkdsxjrO/m4JH7sQfbNtG3JSbT7JtM/CuAbVnPvt9YyfuO9N
         CIVWJSrWymBHEtqS2di5reCWjvprxdGF3HaZsdcgX9IZs4hQM6iSPdPjDHYiFWWJUbTu
         kujWeX8FzJBKTp5FsPQiopqXkeBLrlDBFAsCH1+yKRC+HR0HKzw50gm654XDT2BQ7YWl
         +W60NgbvyS4D88X74mKylRMw4QfS5t+A8vwLhWXCWTBL4W/QX9a62rUnua1lfIKfYL9b
         1eWLEfEKlXHsspEzVxA6EkbB596608RaBQJuaTVqFQDrAYIgy72LMcCjbq8DK8/0HIqi
         xiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608219; x=1798213019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=g7GCFBd02IiNMPRbmKCNjfbTrtRGDlb8v2uqmbNCsSKc5m8NEkVhCvAaCTL/eUmDSl
         uYSLWiTkQX5YD0sqCfhG8JUhIbaFEMnRPWNysf1AY0bIPR85zT4JaxKPwpl2Fmvc40gN
         3C8QnkeiVXG50fsHuJ3yDxLc0XIwIKlDz+9LvhB/4ptrdDn4bbGgAFYyYjOr8hGMX8VY
         lneRpFqcqstvPHKwB21VFjV2XQNxpun8oEiGhBFyBZgsLGigweZcTcG48XGM+k1KxaWZ
         K7AnYo8UhLBHoVt/X0o833CYPZm5uFpLRLNzW0ZuMtvHe1ugeIi4u17oqw65ASzHs2B3
         HqCw==
X-Forwarded-Encrypted: i=1; AL+hErEGNeR0l3BHad+jNi+tluRYdNnAxyhN836QCn/a6GPMFZffCTbS5CvjBU/MVK5INQSdFESwnnFTHo0a@vger.kernel.org
X-Gm-Message-State: AB4q+uHKUsclbjoah5LCR1DP1ZysawMhAMtrVh2JP5F82ZwfTJp00NZs
	eTBQ5goX9NBjbipLkAL8ogmyzFrpP8NDeVY7WacsXDRgG8/FpnlqZT2M
X-Gm-Gg: AZFdTZcc63nLt08IlKcfJzLD6hOYEeVyg3WuBku9kZzdjsrdeRWCLHrBiS40GyJVIuM
	qDvFlNpwKfANoC4r7RRr/TlrjCdG+P2hUNH7mV4AG6atNm5UdOXbRQ8S4YiUbRDt08ILgwOROki
	I1Gd3VW6YGC+9lbmlta885qMASQcOA7w9RVK/DCENTIp8QGjz80QDaUAIbJOcfFWJQq2nIgKWoD
	mTOowdni2lyl+MP64UpBRy7OteHpjfbwUx76HbAqclL35PZ1NM0pTZ5GVAzsjAlfy6If71SgGSl
	5EbYwSzVRIkZxkBhVFQc5U1sXiVvOwWTRhLPa5ASKmdcrXuSx59I5Kb629NgCzEH+zbuuuwLcTv
	0whvBmtVRNh6/bw6FvAQWJDURuuVn5IGEJ79LJ2MZV8WMm7jMvoF9uX6De3SNFdavc06POREU6K
	65cOz/VcXRnm3N2ZzU1VbnFLtcFcaALqnVzOdhAOmsDQDh26fIeZBXpFtW4Lr8BZpGrHiFosxVK
	cjLyDbtNO9YLfpknprdaLpmgPKJMxJ69J56bYaRN5SNcRO0t9t/kVaMSTOD2jdo7szo9qD4Tu9m
	vQM0CdW4cWuLYnXQyG9tStYC7EW8syTb42rl/w06J1Ypt27ze7P3BMNK4rst/awshLX/D8Cv+7/
	eCez5pAiha703
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id 5b1f17b1804b1-4bda5ee1f50mr48682765e9.4.1797608218606;
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm3558925e9.0.2026.12.18.07.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Date: Fri, 18 Dec 2026 15:36:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, "Max Filippov" <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, "Chris Zankel"
 <chris@zankel.net>, "Geert Uytterhoeven" <geert@linux-m68k.org>,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, "TAKANO
 Mitsuhiro" <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, "Andreas Schwab" <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218153656.382f5af9@pumpkin>
In-Reply-To: <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
	<9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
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

On Fri, 18 Dec 2026 16:03:50 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

> On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
> > On 12/18/26 14:28, David Laight wrote:  
> >> On Thu, 17 Dec 2026 21:39:40 +0100
> >> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> >> for the msg_time fields.  
> >
> > It might be "clearer", but that would be very wrong.
> > __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> > platform. x32 and MIPS n32 seem to be such platforms.  
> 
> It's only x32, and that is probably going away in the next merge window.
> MIPS n32 has the normal 32-bit __kernel_{u,}long_t.

That means that n32 needs to be excluded from the initial check and
select the correct one of the two 32-bit options.
See bit lower down...

> 
> Please just leave x32 out of the change, to make it easier to remove
> that later along with the other __kernel_ulong_t references, and
> that means you don't have to pretend that these fields can ever
> be accessed together on 32-bit architectures.

Doesn't that also mean that the __kernel_long are always just long?
(which does let you use %lu)

> Note that things are more complicated for shmbuf.h which only has 48-bit
> timestamps on mips32 and sembuf.h, which has 64-bit timestamps but
> has the upper bits out of sequence there.
> 
> >> And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> >
> > Not 100% sure. I kept the __BITS_PER_LONG because it was there before.  
> 
> You cannot use sizeof() checks in preprocessor conditionals, so __BITS_PER_LONG
> is the correct thing to check for.

Brain-slap...

> On new compilers, we could use the
> builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
> userspace toolchains.

Would that be wrong for x32?
Isn't long still 32bits.

> 
> >>> + * Note that
> >>> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >>> + *   userland
> >>> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >>> + *   __BITS_PER_LONG == 32  
> 
> It looks like this was the case until 2019, but I broke the uapi header
> with commit caf5e32d4ea7 ("y2038: ipc: remove __kernel_time_t reference
> from headers"), failing to realize that __mips64 was defined on n32.
> 
> I checked glibc and musl, both of which have their own definition for
> msqid64_ds that matches the compat_msqid64_ds layout that is actually
> being used for n32, so neither kernel nor userspace actually used the
> broken definition.
> 
> >>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >>> + *   sh-be, and arc-be use the low/high layout
> >>> + * - x32 uses the same binary layout as 64-bit x86_64
> >>>    *
> >>>    * Pad space is left for:
> >>>    * - 2 miscellaneous 32-bit values  
> >> 
> >> That pad is 64-bit values for 64-bit kernels
> >> (and you might be changing it for n32 (which matters) and x32 (which
> >> probably doesn't)  
> >
> > Right. I should change this in a v6...  
> 
> In practice we can only use two 32-bit values for any portable
> extensions. In theory we could use a 'long' or a pointer.

What to glibc and musl have for the pad?
The kernel shouldn't do a RMW that goes beyond the end of the user
structure - if you are really unlucky it might break something. 

> 
> >>> @@ -25,25 +29,34 @@
> >>>   
> >>>   struct msqid64_ds {
> >>>   	struct ipc64_perm msg_perm;
> >>> -#if __BITS_PER_LONG == 64
> >>> -	long		 msg_stime;	/* last msgsnd time */
> >>> -	long		 msg_rtime;	/* last msgrcv time */
> >>> -	long		 msg_ctime;	/* last change time */
> >>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >>> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> 
> >> Any idea why those are signed?  
> >
> > No idea. Seems historic.  
> 
> The reason is that time_t is signed.

I guess it doesn't matter unless you set the system clock to 1960.
Splitting signed values in two is a recipe for bugs.
Especially since the static checkers (and clang?) don't like you
using shifts (in either direction) on signed values.

(I wish they wouldn't, it is only a problem for non 2's compliment
systems (which I think the next C standard requires and I don't think
gcc or clang support), and cpu without a sign replicating right shift
(nothing I know of for the last 50 years). Next they'll be warning
about memset() of structures containing pointers because NULL need
not be the all-zero bit pattern.)

David

> 
>     Arnd

