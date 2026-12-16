Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431725;
	b=vh9x+yt4+J0Lq1aHDD3MF9wVWbRYUdQkn1MOYfb4Jh9k7EhqlDLmzemElb7p4KaYHM7+
	 H0aRw8SYvLNFPYEewYn8eF2yOpXCdfbmxl4h+f0Dd8ezQbaTgQi6LZWjUxpjIS+NLUgA0
	 /tavS00TIyUO16TgXDpN8dgbXv8jGYhoVL8cBH0uSamI/YxXlqE6U4eMR7/9J5/XW7Udu
	 moOprne6TK/07uOSaVfEaLbOi23LIvgYrKJ5EDfXziafGLJR/Z67tOsyKxWXkxmXDkfPV
	 pSrJS34YFHN91XGTPMyUPn8sqw0gUtW6UjNmdleJGGF/yBZ2a2dT9UIyP7EZJxdajQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431725;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ivzqY5IXy8sJeFxAPrxHoLrCHuqNc94W7MwbqFcOn0c=;
	b=t6KlkBuGEh+TsrqO//TbE2tVH/0rSfeJ7WQEWlrxR/5zUEbRhZJp985f/V82WDBm/umh
	 7avq2FHdkfZoi5Iy52orgZOFvK9OtOxSqtBLeaftDlPr9cC5U3vqrvimAy8X61TP+FWsK
	 /KxKQrnGiLP0LRfnkjB8l+76lAvYvdF7hcTbtq8bWZSSI1w6TLBv5CgpcUhIpj7ZCocH4
	 /tedamLD8SgHbr+6z1DNB4K6UL3pn66FEzbBQZVZsskcfZeyCQFDAcsFI68iZS1cwwUNS
	 QW4AnevGwTrRvWGCqouhpaUrTU6wTJS2c9D0AG7RudLjUmYSXhchzwfPCtqnEhZ0M1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=A8DB9gxY;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EE4606A31D
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 14:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=A8DB9gxY
DKIM2-Signature:  i=1; m=1; t=1797431722;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:FQeKFw/tMNjG9MdUdMYL1clyVtS6
   ZBaTen37RPYW7q2EJs3Cx2zN09+T3oKlVlJcsXAtDrDR5vWVS+mcQh9HXjOx/xDJL2en834zja8
   92VaAGDCc9B8wNh2nuxpuVQEGVvgSJLLguAj0qNPys5DH77zt5OiEwdqTORXwK80yJwd/7ZwoKy
   Vy7cYl1xdgTemmJHehDn22Wt4+WIUmTy20Igor3k7SPS8f+ItLW0QzZHUpDyR4YfH3EDwCvRdB5
   kWvFr8h+Hhrj2R6zC9ILW6esi1dAGqJ5QZKwR9kUEwVXVMo8cQB5M4pNXGyQij+KTPw7xevFOHy
   nf6kF+rdj1qMOw==;
Message-Instance:  m=1;
 h=sha256:
   4ElaA1qhvggv74AEz09Nplb78AwUtEAadZJM72I9dIE=:
   ONaB1cT6C0VYSQk5HFT3/Z+/WApr+7ITXYaA5fcrIag=,
  sha512:
   8BwRKPXopb9179ivN8WLDyrmi6mDL8FRe6HJ1jr022jlP9g91bkfGdx93vASlP2SWx7r0rsCEBG+VhQWeHXvHQ==:
   BD1U2qvjYiZuMe5BqnJ3q0VAHYU5ULdcYORTm1L8+bGlUmODDjuIIyZdaNMcxr+7fPVdzEqQ8Tfm6QmcgSAXfQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797431704; x=1798036504; i=deller@gmx.de;
	bh=ivzqY5IXy8sJeFxAPrxHoLrCHuqNc94W7MwbqFcOn0c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=A8DB9gxYTTsuoguo+f794bNs3a8Zdz2CXd8r4zTGACQDe6ugx7oDwpcUQ4j6rAAB
	 nFOuKv4dckteI6KbHC4h6R4bgPDf7/rIEboz+ZnZBsrlHjfpU9BGglWcmCT5O8Ndy
	 i40fjcdANusQdBb1vb44tmU3Z4ZcbJB7swFnyCkidxJwjiU47Mm+0Y9YPc6JEcZaR
	 Lo6yobHbWRZF66gCyY9LCuroM2kGFIfGXt6uEV1q24Dno/ILq4uja1VL0tXAqjz4w
	 QSTDR/m2QHYf67ZYLPqruvCfkLEBmG6VCrglkb7jIyw/tT03lOBUNShNWu/KJtW+q
	 oUvWBEpMEibjt/smKA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MSt8W-1xpREk2U4E-00LDiP; Wed, 16
 Dec 2026 15:35:04 +0100
Message-ID: <4290c470-01b1-4b5c-8111-c4ba8e8a490d@gmx.de>
Date: Wed, 16 Dec 2026 15:35:01 +0100
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
To: Arnd Bergmann <arnd@arndb.de>, Helge Deller <deller@kernel.org>,
 linux-kernel@vger.kernel.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-2-deller@kernel.org>
 <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 xsFNBF3Ia3MBEAD3nmWzMgQByYAWnb9cNqspnkb2GLVKzhoH2QD4eRpyDLA/3smlClbeKkWT
 HLnjgkbPFDmcmCz5V0Wv1mKYRClAHPCIBIJgyICqqUZo2qGmKstUx3pFAiztlXBANpRECgwJ
 r+8w6mkccOM9GhoPU0vMaD/UVJcJQzvrxVHO8EHS36aUkjKd6cOpdVbCt3qx8cEhCmaFEO6u
 CL+k5AZQoABbFQEBocZE1/lSYzaHkcHrjn4cQjc3CffXnUVYwlo8EYOtAHgMDC39s9a7S90L
 69l6G73lYBD/Br5lnDPlG6dKfGFZZpQ1h8/x+Qz366Ojfq9MuuRJg7ZQpe6foiOtqwKym/zV
 dVvSdOOc5sHSpfwu5+BVAAyBd6hw4NddlAQUjHSRs3zJ9OfrEx2d3mIfXZ7+pMhZ7qX0Axlq
 Lq+B5cfLpzkPAgKn11tfXFxP+hcPHIts0bnDz4EEp+HraW+oRCH2m57Y9zhcJTOJaLw4YpTY
 GRUlF076vZ2Hz/xMEvIJddRGId7UXZgH9a32NDf+BUjWEZvFt1wFSW1r7zb7oGCwZMy2LI/G
 aHQv/N0NeFMd28z+deyxd0k1CGefHJuJcOJDVtcE1rGQ43aDhWSpXvXKDj42vFD2We6uIo9D
 1VNre2+uAxFzqqf026H6cH8hin9Vnx7p3uq3Dka/Y/qmRFnKVQARAQABzRxIZWxnZSBEZWxs
 ZXIgPGRlbGxlckBnbXguZGU+wsGRBBMBCAA7AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheA
 FiEERUSCKCzZENvvPSX4Pl89BKeiRgMFAl3J1zsCGQEACgkQPl89BKeiRgNK7xAAg6kJTPje
 uBm9PJTUxXaoaLJFXbYdSPfXhqX/BI9Xi2VzhwC2nSmizdFbeobQBTtRIz5LPhjk95t11q0s
 uP5htzNISPpwxiYZGKrNnXfcPlziI2bUtlz4ke34cLK6MIl1kbS0/kJBxhiXyvyTWk2JmkMi
 REjR84lCMAoJd1OM9XGFOg94BT5aLlEKFcld9qj7B4UFpma8RbRUpUWdo0omAEgrnhaKJwV8
 qt0ULaF/kyP5qbI8iA2PAvIjq73dA4LNKdMFPG7Rw8yITQ1Vi0DlDgDT2RLvKxEQC0o3C6O4
 iQq7qamsThLK0JSDRdLDnq6Phv+Yahd7sDMYuk3gIdoyczRkXzncWAYq7XTWl7nZYBVXG1D8
 gkdclsnHzEKpTQIzn/rGyZshsjL4pxVUIpw/vdfx8oNRLKj7iduf11g2kFP71e9v2PP94ik3
 Xi9oszP+fP770J0B8QM8w745BrcQm41SsILjArK+5mMHrYhM4ZFN7aipK3UXDNs3vjN+t0zi
 qErzlrxXtsX4J6nqjs/mF9frVkpv7OTAzj7pjFHv0Bu8pRm4AyW6Y5/H6jOup6nkJdP/AFDu
 5ImdlA0jhr3iLk9s9WnjBUHyMYu+HD7qR3yhX6uWxg2oB2FWVMRLXbPEt2hRGq09rVQS7DBy
 dbZgPwou7pD8MTfQhGmDJFKm2jvOwU0EXchrcwEQAOsDQjdtPeaRt8EP2pc8tG+g9eiiX9Sh
 rX87SLSeKF6uHpEJ3VbhafIU6A7hy7RcIJnQz0hEUdXjH774B8YD3JKnAtfAyuIU2/rOGa/v
 UN4BY6U6TVIOv9piVQByBthGQh4YHhePSKtPzK9Pv/6rd8H3IWnJK/dXiUDQllkedrENXrZp
 eLUjhyp94ooo9XqRl44YqlsrSUh+BzW7wqwfmu26UjmAzIZYVCPCq5IjD96QrhLf6naY6En3
 ++tqCAWPkqKvWfRdXPOz4GK08uhcBp3jZHTVkcbo5qahVpv8Y8mzOvSIAxnIjb+cklVxjyY9
 dVlrhfKiK5L+zA2fWUreVBqLs1SjfHm5OGuQ2qqzVcMYJGH/uisJn22VXB1c48yYyGv2HUN5
 lC1JHQUV9734I5cczA2Gfo27nTHy3zANj4hy+s/q1adzvn7hMokU7OehwKrNXafFfwWVK3OG
 1dSjWtgIv5KJi1XZk5TV6JlPZSqj4D8pUwIx3KSp0cD7xTEZATRfc47Yc+cyKcXG034tNEAc
 xZNTR1kMi9njdxc1wzM9T6pspTtA0vuD3ee94Dg+nDrH1As24uwfFLguiILPzpl0kLaPYYgB
 wumlL2nGcB6RVRRFMiAS5uOTEk+sJ/tRiQwO3K8vmaECaNJRfJC7weH+jww1Dzo0f1TP6rUa
 fTBRABEBAAHCwXYEGAEIACAWIQRFRIIoLNkQ2+89Jfg+Xz0Ep6JGAwUCXchrcwIbDAAKCRA+
 Xz0Ep6JGAxtdEAC54NQMBwjUNqBNCMsh6WrwQwbg9tkJw718QHPw43gKFSxFIYzdBzD/YMPH
 l+2fFiefvmI4uNDjlyCITGSM+T6b8cA7YAKvZhzJyJSS7pRzsIKGjhk7zADL1+PJei9p9idy
 RbmFKo0dAL+ac0t/EZULHGPuIiavWLgwYLVoUEBwz86ZtEtVmDmEsj8ryWw75ZIarNDhV74s
 BdM2ffUJk3+vWe25BPcJiaZkTuFt+xt2CdbvpZv3IPrEkp9GAKof2hHdFCRKMtgxBo8Kao6p
 Ws/Vv68FusAi94ySuZT3fp1xGWWf5+1jX4ylC//w0Rj85QihTpA2MylORUNFvH0MRJx4mlFk
 XN6G+5jIIJhG46LUucQ28+VyEDNcGL3tarnkw8ngEhAbnvMJ2RTx8vGh7PssKaGzAUmNNZiG
 MB4mPKqvDZ02j1wp7vthQcOEg08z1+XHXb8ZZKST7yTVa5P89JymGE8CBGdQaAXnqYK3/yWf
 FwRDcGV6nxanxZGKEkSHHOm8jHwvQWvPP73pvuPBEPtKGLzbgd7OOcGZWtq2hNC6cRtsRdDx
 4TAGMCz4j238m+2mdbdhRh3iBnWT5yPFfnv/2IjFAk+sdix1Mrr+LIDF++kiekeq0yUpDdc4
 ExBy2xf6dd+tuFFBp3/VDN4U0UfG4QJ2fg19zE5Z8dS4jGIbLg==
In-Reply-To: <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3ZmQeUCcDEx+2DOIcthjVFmrFuKNwrgt1Bswj/JBYLMGdXWJnoP
 k6j1URYlGAQq8znKTRm/Xt2azeZ+vT9b1v6tkbpvvDWug5r44hlMCU+N/c8uAQaiXY9Kvkb
 4dasjNpqiiIAH2K+2FyDJhQcEogpzlSiweoLWrC1FHqjr8PCaxjGfzkCcFovE/r+DmDTNb/
 u3BEE1O4RaU/WPXvFs0Mw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:g9mrnypgGgk=;r1B1j0+xupoTZ175Z29GvlLYu7F
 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
 ty8=

Hi Arnd,

On 12/16/26 08:31, Arnd Bergmann wrote:
> On Wed, Dec 16, 2026, at 00:04, Helge Deller wrote:
>> From: Helge Deller <deller@gmx.de>
>>
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [the 64-bit time entries] is
>> in the wrong place."
>>
>> This is wrong and does not reflect the reality.
>> Every big endian architecture in the tree has an own copy of this struc=
t and
>> stores the 64-bit value at the correct place, which is that the higher =
half is
>> stored first at the lower address.
>=20
> The statement is obviously meant only for big-endian architectures
> using the asm-generic/msgbuf.h header instead of their own, i.e.
> arc, arm, m68k, microblaze, openrisc, s390 and sh.
>=20
> Historically, we already had the low/high layout on big-endian
> arm, m68k, s390 and sh when they were initially merged. When we
> created the asm-generic header there was a discussion about whether
> to fix this for new architectures, but the version we ended up
> with was the one without the check because that is what most
> architectures were using already.

Thanks for summarizing the history!
 =20
>> +#elif defined(__BIG_ENDIAN) || \
>> +      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
>> +      defined(__PPC__)      || defined(__powerpc__)	|| \
>> +      defined(__sparc__)    || defined(__hppa__)
>=20
> I don't mind adding the check for the extra architectures here
> if that helps eliminate their headers, but the check for __BIG_ENDIAN
> breaks all existing BE targets that use the low/high layout.

You are right.
With the aim to just drop the existing header files, we should
keep the defines in those only.
I will drop the "defined(__BIG_ENDIAN)" part in the v2 series.

> The powerpc one may need to be mentioned because that uses
> the high/low layout for both big-endian and little-endian
> userland (I don't know if any users of LE ppc32 compat mode
> remain, but it is technically supported on ppc64le kernels).
I'll add that info.

Helge
