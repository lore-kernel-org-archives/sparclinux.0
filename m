Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513138;
	b=4vILS7Rg2O8xTsa6HRgRWHaj7azA7aq2wf2LQe6ISemchy7gozUeZ9VwgZC+uviieQ4+
	 cuJnxwx3VQbr00eCXfnzFed8tR1+rv4pmR3uLw1oWciEWQeNnCkHSq+y3F0bGAwedKpok
	 ZCpT926654raSoIf02QAjKDtMv1mwEV9zoM416wJSN8+15la8YZeQ+Vaaxxde0y+7a3WT
	 HWP0QUT4alYyjIhzAuiAf+/llFEL8a2nByjJ4aAhf6KvyhYZVchT42fM+WZpNe1LYfjbc
	 pWzxD9bczvEdBKfjp+7P837G/Lct5+q1zXJhrH8HNAKJzDyv1iY9unz32SPp2T9i6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
	b=E7nvYZt2tgZGG9E3krBuw8jYR7DCyMCMyjsHkmv34rezoyeHxspzPY0iikGLLwuOxJD5
	 oFGZLzEkFsA+3lZY4Ok8D6Wr5BzDv6groJBFzHuaXHetaPRDvmi8JcUmQ6eKFpMFJAcL8
	 vmgumzO/d/jyI/s4r7sWxm3EO90TNh3colGzCTu+PY/el+Ya4LTNiDryy8TNBDgokQcVW
	 9nAfB4w5HrQTu37ytJEohw8PWylhJuRN7TwAAKRn0xc+o22hoacxrQ0GsAu0F7lQNSl5c
	 Ok9O0O0xLsjTQHPpbuIzmIduYqiVXx6JiRS8FEnqrlR/XHYZz6D9wF6fri9IfmQqWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2982606A323
	for <sparclinux@vger.kernel.org>; Thu, 17 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2982606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4e8cea62795so385138f8f.0
        for <sparclinux@vger.kernel.org>; Thu, 17 Dec 2026 05:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513136; x=1798117936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=g3m7TJT+c88UTZ0q7FVPoxQTg53Bwg+wkPkofPpwMpXY0IYk0ZqgI8aYipRYJ2f2hN
         Vp3nmv5II0LGri48HzHKofXDw0T6WHfqEvESSMsI5nrAy/zLxlQX6jMeZ2NJO6xIWR5d
         l5RJYGO8HB39CHKIP98ID9BWgL0KdO6mBbwmOAhIyLeUF2bVgyWbFU4uWIwI+ubflVy8
         VxBie9Ib0cKcFSZ93gimP/EQbiDXJIazuNt6oBa++mQe3bx1t6vSIXFCsIWD9lA7qF5k
         aiy7kCvzS6IF+6wzPjZFXv3Gf10Z3aqiHrKddP3iN8Y49CqmcpYzsU/Da1PW8CF4t9Kh
         bvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513136; x=1798117936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=e0ldalST6wZ2PASh5S2Z/jwuM56jTmDiOhgauMsdkFoLXzG8E68tQLD9ScnC0XdWFy
         MoBnAnbO67PhUzjwCrgXWyfwP6fwC9jpi+5XI3SgS2PZRr2qjyExPE7XwOiOIN9/rh62
         OHF7hIySOilEqv3zN1EqbLGMLaTF/w1Oc3LfcbZ7V1MY15G8UBS5fo56d6kNmR8+Qw11
         t19kUu8xrgyE+TiVcMRyo2k0hwc6QhCFUl/iUUHV0zCSCd9mCrqFihkBqNrilxTvGsU/
         mvvkSYXEFc6nNnidEUHihAq79PN36gtti9bWyWtom6UvVJhbF5Lh0lhuqaFC6/LJc15A
         A6Dg==
X-Gm-Message-State: AB4q+uEp4SsLNGYyTN1Yt9ffvAqUS6cPISSo1yXBt6bFHiyjE0Tk6yE1
	GANoFftArL6xN1wFoy/WJXUbziZp5lAFes/QAPANakbbR/Mbtogq9UmU
X-Gm-Gg: AZFdTZf/w2yxVoAyBQCql3U8Gr2SCivLN8gsoVtLmoF/Skh4lBFbjiuFpGM+7R8+UQ+
	j6fRK8We8gIF0jA/62mL678MFjiugI4rYI+Ie6l1wAyRRbHDDMGeD63MS412D1E6APi4mjmOoVM
	roxyHgKclDZijQIVYTxo9PL5Bi2IhqH1MUD/4Q5l1EFNImiVjtJqzHLJZ2TxJB7i9iZzjNDNhl5
	9Ec8ErgXWmLNTgg2/Fp6auyOBsqEiRfipVkES9DuIeyAxP1jsRByMojc9lvN51iFc1NqxavEpbj
	VQ34+0IYmZC1s1Ox1cmD4O9Y1SY0tPC+B+kSvS9Khs6ymBRtihtBFix6vcL2s5IjE7xFnxrbiwe
	ia16ny9aSpVcDCs/HG5uViJjfleyelSbzdTJs0Z60buWtj16d+hcTELlT9Hb9+bVcgrdk+aTNv6
	jCQ8C9Z9KwLp4FIl9Z3/uoZA5Te4A9EeiJZx1knXOClVaVRi9LW/WExaU2eLFbLd2+k9eli4YMr
	ShUmbNR02VGHdv6pLu5kWoauos81f22eR+encZyv3BBcGPp0J9DqtajGAMG6FiD4xxxHf7QNjsM
	VX391k+imVwF+dkWAxm2L8B+bXApuFCWlri0UIw8GxqytSh6lvPu4Xze5f5ftBpJ71Flmooq+O4
	EWUu2seLEcQM=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr7030726f8f.6.1797513135945;
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm12576981f8f.24.2026.12.17.05.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 13:12:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Max Filippov
 <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, Andreas Schwab
 <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>,
 linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261217131210.0c2167de@pumpkin>
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
	<20261216213059.23508-2-deller@kernel.org>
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

On Wed, 16 Dec 2026 22:30:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong and does not reflect the reality.
> Most big endian architectures in the tree have an own copy of this struct and
> store the 64-bit value at the correct place (high/low layout).
> 
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so that
> upcoming patches can drop the architecture-specific headers and switch to this
> generic header instead.
> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.

Does that mean there is some 'really horrid (tm)' code for compat calls?

David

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
>  include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..8d496ba5423e 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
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
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -29,6 +27,15 @@ struct msqid64_ds {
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

