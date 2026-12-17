Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503929;
	b=IX0IFryaV5RL30JHhv5ZU4zfom58pxEh7VTRujSd1fTAALGWU9g2+s9OXSmHNb9Hiu0I
	 Qys2LkT2nvVf+UnPgKT44gLnD3FMU5TUIXJ1kyyGKuX9l+wgAa2bX2djhe9sdq9lLrVJM
	 iq33Rq0ShOfIEdH59unXqRv0I9Nwo5Z6ybH3rTVn4+lqUm4PIbBExY+t4x1oSY/NW81Ty
	 RwUJyEbDOt2Z5rF8S9EHEOP6cjChM3l7AFeeSYIAQPTCkXOiSJO4lk8dIK+lmnaASMWQY
	 warlVBoJbQmFP30RCWe6KbeR2rQUVY599vnT1VpqfxX4aB29HvxoyKJX/JhxwaWJkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503929;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KdWabCV5uIGuG0E6/auuRh7fYbcnZOrAS1FnsaKMAaw=;
	b=Ayz2N27c1pX5oNFy8avsI6k8WKPzyOcNxgiYBzwbmc2cZpcl4B7s9lUGBF+fyHQk3ASM
	 ZxDEJ5UPq9jTywFNa2WrvhhH+IQNUfdUqaBJU1iT/VihHx+ayxcazFErSITBQeH6NmHAs
	 25JnxOUkFToNRSso4gAdR754cTp0loPL8zExR5TIUjrt5HYOlnB4xMYtgnDyxZlC/oxfx
	 QdUk665DIsofsmTZjzuWpy939m/prbs0c1n1qFVx3jFxcn4ZC4WhNpH4KSqhWteJbKR6Q
	 S8/OmUGPLp5TblBnWFwFGdxyYR56HTQo/uvov20soPLU4el229Ji2gcFNzk5axJTm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=NuK8VYOw;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7F8606A32C;
	Thu, 17 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=NuK8VYOw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797503920;
	bh=1s5nUhG1h2rCIpZnfHBODOHvn3Yrh3IFjqgdds/8V7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NuK8VYOwfapF0es36VR+P6PyXQGv1X0G1UrcBwoWa3DBDJeYV/SYFOWCHfVVdxPzL
	 2Sr8FlwbecXvNVwy8LguWqJD1usAsSatjIrONR5sW7ptD7RZoB5FcuXz4SEhx84Jan
	 HW84NzWxipdab/wUSgX4cVR77iRlC/hkqigZsf6s=
Date: Thu, 17 Dec 2026 11:38:40 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, 
	Andreas Schwab <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <89c9b502-3014-4668-887e-0819b4b6c964@message-id.t-8ch.de>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org>
 <ayMXCEfDBdeLuNxR@p100>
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
In-Reply-To: <ayMXCEfDBdeLuNxR@p100>

Hi Helge,

On 2026-12-16 23:56:08+0100, Helge Deller wrote:
(...)

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..87664cc3e909 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,16 @@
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
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -25,10 +28,19 @@
>  
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> +#if (__BITS_PER_LONG == 64) || defined(__mips64)

If the architecture checks are in this header anyways, it should
also be easy to add x32 support, to make the migration complete.

-#if (__BITS_PER_LONG == 64) || defined(__mips64)
- 	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
+#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
+ 	__kernel_long_t	 msg_stime;	/* last msgsnd time */
+	__kernel_long_t	 msg_rtime;	/* last msgrcv time */
...

>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;
