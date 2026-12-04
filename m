Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369793;
	b=m/uhBbfbntFsDWPvckJnqonPIrIvfI8/q+iBqyqOdcAWMxehUfjjwXDw/0B5IWqaZm3/
	 PwVg3eIPsmXXLqhe5OStAEjUXxZS2Cc0QsCIDygMotRzo0OpUOdBbdd8r8Cddijb1/rMX
	 pSNh9EnU9mLdc1i7KCLAu9mumflZoS5h+p8UGaNIc9ShJ6W4h2/DIFcmmeywI5mY2Hu31
	 owGKawqYPT35WXwnM1PKKlaWvmmzHLpGEMJ21QImzxetEKveLvKmCHRxrMnCVwX1zMFqp
	 5c1h//Ryj5aBPX3VYOWGHyVVVLKylo58jfbnFg/dEcL1G1nfStjiGY3nACWWScgqhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ogZs68tVQwN/wSF9Kvko6POISwtdw1M4CVfaDww1bT0=;
	b=towMkSx/yBp6wXaw0dXA2Lh+IaBbXxs5QswuFZQnDJmK9i8M8cnxN0FTVPvkZ8p2K88g
	 T+EsO8FJEu/7l7ORsZPfoomY45jXLJoGg0MpVRyTWuXF9nf5GQuAvFymcV9menVLvHuxv
	 njFqecxGQn3dslBtiuw09DfFHvsTRDPf/uWtKGwu8kf3oSaC7QcGufUkHCMc/u2o46KJQ
	 9BayCPjyGZq67seUFrBohNI4Q+LJqpOtM2wVEuBf0DRvUXb2C4sFe7aD1DLTdeaqWZE/E
	 qQfGcztCpEMR1Z7qzUfc+F+dCjBDszllNQ4xuOinCdxTPwHkyfpZ1OvapA/oy9rbYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzWHYW5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A537A606A322;
	Fri,  4 Dec 2026 07:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzWHYW5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A7C1F000C2;
	Fri,  4 Dec 2026 07:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369793;
	bh=ogZs68tVQwN/wSF9Kvko6POISwtdw1M4CVfaDww1bT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OzWHYW5tf42fGbcirZq7/ULOI0pj9de5vOTwVZJQmpjV9Wit7xcZ7nT5RGduibPGG
	 UEqMWUFy6Jp4/9yJGTPYbcY6b9IWYcEIg5BCF/XmGV0CUfOoOKAOuHiHQZ+eqqKzo3
	 h2DQW11HChqbrLwDSTBvhk8VNSPiZ19sB7jBvKcgCbOgmo4BxNktWK3cKyL94xLS2E
	 JB219VME/qVppUaKht60EkCzFdX3wy94UQSWiaeuoAcFrB97OVFr6MsPaL8xl1u6kV
	 sHbVYraY9vH0ASFlc/RMwzIiNKk8/7UGcsUXigf/OYxU2iFfpGKVw6yk9se8WlSi79
	 98TXkFwJWFEhA==
Message-ID: <sashiko-outbox-249326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] clocksource: Drop the inclusion of
 asm/clocksource.h
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-3-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
 <20261204-vdso-asm-clocksource-v1-3-6fae836f286b@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:36:32 +0000
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clocksource: hyperv_timer build failure due to missing
  vclocks_set_used()
--

commit 516c29910a9a9523a64fdf7b4abc3277fa3ca576
Author: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>

clocksource: Drop the inclusion of asm/clocksource.h

This commit removes the inclusion of asm/clocksource.h from
include/linux/clocksource.h and deletes the unused asm/clocksource.h
headers for non-x86 architectures.

> diff --git a/include/linux/clocksource.h b/include/linux/clocksource.h
> index 283d7297aa79b..f5939229697c0 100644
> --- a/include/linux/clocksource.h
> +++ b/include/linux/clocksource.h
> @@ -25,10 +25,6 @@ struct clocksource_base;
>  struct clocksource;
>  struct module;
> =20
> -#if defined(CONFIG_GENERIC_GETTIMEOFDAY)
> -#include <asm/clocksource.h>
> -#endif
> -
>  #include <vdso/clocksource.h>
> =20
>  /**

[Severity: High]
Does dropping this include break x86 builds with CONFIG_HYPERV=3Dy?

On x86, drivers/clocksource/hyperv_timer.c gets HAVE_VDSO_CLOCKMODE_HVCLOCK
from vdso/clocksource.h, so hv_cs_enable() compiles and calls
vclocks_set_used().  That helper is only defined in
arch/x86/include/asm/clocksource.h, which hyperv_timer.c no longer includes.

Including asm/clocksource.h in arch/x86/include/asm/hyperv_timer.h would
keep the declaration visible and avoid the build failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-vdso-asm-c=
locksource-v1-0-6fae836f286b@linutronix.de?part=3D3
