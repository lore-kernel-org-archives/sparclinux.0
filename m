Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929026;
	b=anFc/YQW0WBXvKG8Iwz/CV95alcP5+YUygLK8CVHHp7WqrQBcMcgO0yjejLeZbsYb356
	 YIC6o6BPGMuKlrrUYAqnjPPA6uyxsReFESzkajkHwYK3jA+pGNpwB8GFtPQ6Mz98GvBbI
	 aua4YGThx7/ARAhzYH9XD1qUHdFtyLV2psj9G+Qn8yZCZDEbBUUMQPqapX8AGwIXwW69D
	 1S8Qiz9mSYV97GTy6wVIffa3k9Id+DKnOIqy8x0Snvfxlp5d5yaXKZGu7fgU3XSX0zYJk
	 uOEINCg4gvmvSZk3kimC41o5W/s9pgLPb0cs4zpha68wPwS6ytzNULDyHg4nK3E75+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929026;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=Nn+b69t055ebYgArZJqxONVCq9xS+AcEnTiyxmOpRnE=;
	b=DXBiMJJgVyr7NVnP87gXPjv9XRgQDW8dlvVkIDaOYSmeudZbotZB+Tvoq5y28njw/Jy1
	 GflpJXVTjJJoFDO6XMPIIkdjHMR7OsbRl880ev+fPw5RR/tRWVj1khp17NgwUMBsb6LOq
	 6htNsqjUp7neIlbsaCL9PDGErtKwmVRyePv5MJc00QccnwZwo3NzSUvvj6WkDqbiyv0zk
	 WH6oEuNaBS4SahIQ89K97atqtj/CESMV3ETWWNzRxPrbZrfG0kpDuIPzoN31QnwQzZ0EX
	 u4m0VH60VSMFdUdYbthxT2k9HI5oDHvWpTiQwsS2yA1aJmk1rkk5PEovRQSupbeK6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=esU41Oad;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1355E606A31A;
	Tue, 22 Dec 2026 08:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1355E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=esU41Oad
Message-ID: <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797929023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nn+b69t055ebYgArZJqxONVCq9xS+AcEnTiyxmOpRnE=;
	b=esU41OadAU/gxUWZ3ys1LbNTstUE9kwN9x6RmR7AfhJxUp++V1tKHq9awQLhvdvIXaBiP9
	flYyIqkJJV20Nq+XwJlTcFnevLvofq9C04YMSjQCjuZR9qHqRG7Y4w5KkqB9pAad8b5g2/
	a2Cw8lx5LphQgI+3t/Fo3h1zFBiNnu8=
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
From: Stian Halseth <stian@itx.no>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: "David S. Miller" <davem@davemloft.net>, Andreas Larsson
 <andreas@gaisler.com>, Thomas Gleixner <tglx@kernel.org>, Imre Kaloz
 <kaloz@kernel.org>, sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 09:43:41 +0100
In-Reply-To: <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
References: <20261221200901.515739-1-stian@itx.no>
	 <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-T12mLhxeZQTTkkaxXkO7"
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-T12mLhxeZQTTkkaxXkO7
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,

Thank you for the review!

On Tue, 2026-12-22 at 08:50 +0100, Thomas Wei=DFschuh wrote:

> Sashiko has some complaints:
> https://sashiko.dev/#/patchset/20261221200901.515739-1-stian%40itx.no
>=20
> The __flush_dcache_range() would be something for the SPARC maintainers.
> The preemption issue is something for the vDSO core to fix.

Yes, I've replied to the Sashiko complaints here:
https://sashiko.dev/#/message/d30abd2bb3d572931de9e83b29a49df2db7b9f85.came=
l%40itx.no

Suggesting to keep the patch as-is, unless vDSO core or SPARC
maintainers would like changes. Those might be outside of this patch in
any case.

>=20
> 7.4 is a bad base. The imminent v7.5 changes are not included.
> It would be better to wait for v7.5-rc1. Or use torvalds/master which at
> least has the SPARC changes already merged. I looked at the vDSO changes
> and there seems to be no conflict with your patch.

You're absolutely right. I adapted the patch to 7.4 in order to install
it on my SPARC boxes, but should have used torvalds/master.=A0
I can confirm that it applies and builds on master.

/Stian

--=-T12mLhxeZQTTkkaxXkO7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCayo4PQAKCRDoeAEuJe36
VspGAP4kh0IDov4xV368iRObz+pQz0tEAW1l4+kTaTkhINmmFwEAuQ2clYUQKtzd
YxHLp87BhnYYP35ChlEURpOL+Mh6dwA=
=d7PE
-----END PGP SIGNATURE-----

--=-T12mLhxeZQTTkkaxXkO7--
