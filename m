Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950504;
	b=uQc0/rzYRgcmgf5RE01uaSAMpkhS9+e8y0vng9aa2Itdan8fRYw6ckoSl1WRmG4TUeeJ
	 4oOe8jVL8GgU0Z6dhOJeCT8LfSxitKTJ9IV6CzCzcPqKLUtysVnA0xRPDTaNgM4d8iz9E
	 qMrw/+wKCR2KFw30/vyw/SNUsVyxNyjjtudaBsGaVqxptJcWV+uGcQdhETKXis6DeY585
	 Q1Nrr7bT+22OHni7FCmYKt95dMUixPLwZ5fc15ZmnqNbKt0i+WfaMV1L5cTDPqY25YlsS
	 3u4QpVr39wIoLdI8kXw8XcGXqhubcZ9Mj4kNXXLEn9jdaiR0OSQlpHQ0K6mfKSMPtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950504;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=1Jk+ZOfa2Nf1wwcExYwXy1ahec78AF86/sszzcHQgcU=;
	b=yuWy3b+ZBntZS7Y9r9n1hh/1wJUwymuWku9sazpsq+Ac7jTqvfjxeFiNi/YMEVG048vB
	 9DduIl9P9GQ2cS5Khjx4RGABeKLMaz8PDnUbpO5Z3TrIEmGqZx5dl6OnlZLRZqX1OoUKp
	 QnQD+cURBTRfNtnLUGzdznNhK/uGe9zO01Jw9w8qAtzhfOL1CGvbeJptIWgFrxhzYOE8A
	 wgvDLOIhdddLzUbryb8pzaF2C2bRGDUTEYkptm4dItuVVj+xS7FgOnGIs+rvGlagfx+pB
	 7K3DQhiA04HPo1+UilBvoVt4r8rvKQ0yAO1tdKurS6pa8lG+jYcJsGuvYdSLx8Co6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b="P2/CMSbU";
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C0A606A339
	for <sparclinux@vger.kernel.org>; Tue, 22 Dec 2026 14:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C0A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=P2/CMSbU
Message-ID: <a611b44a38e9618f9616fdca44db01acd795b602.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797950502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1Jk+ZOfa2Nf1wwcExYwXy1ahec78AF86/sszzcHQgcU=;
	b=P2/CMSbU95hS4KTlJOyTsRKFL5GxJNn4m/qzVKtkIOCODlCrVX2SWnWfkXjD1JVDeiSi8L
	w5adsPmMwzOCPYnOJ+LYpSaaFA/nZdunmXHrtUmBZGw27HNFFfDniDHjqZrOq//zy1/T6c
	+dLRowS4Q4n7PNSb/sjNQoXCFtLoLn0=
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
From: Stian Halseth <stian@itx.no>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: sashiko-reviews@lists.linux.dev, sparclinux@vger.kernel.org
Date: Tue, 22 Dec 2026 15:41:41 +0100
In-Reply-To: <20261222112734-3cb0af0b-fbd1-4291-9f92-3aef0efdde66@linutronix.de>
References: <20261221200901.515739-1-stian@itx.no>
	 <sashiko-outbox-283259@kernel.org>
	 <d30abd2bb3d572931de9e83b29a49df2db7b9f85.camel@itx.no>
	 <20261222112734-3cb0af0b-fbd1-4291-9f92-3aef0efdde66@linutronix.de>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-hol3mAVEfvs3a2SdtcEX"
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-hol3mAVEfvs3a2SdtcEX
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,

On Tue, 2026-12-22 at 12:25 +0100, Thomas Wei=DFschuh wrote:
>=20
> I disagree to do it with a simple preemption disable.
>=20
> The whole timezone handling is currently completely unsynchronized.

Understood, thanks for the list. Then I'll leave the timezone part
alone and not send anything for it.

/Stian

--=-hol3mAVEfvs3a2SdtcEX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCayqMJQAKCRDoeAEuJe36
Vr2GAQCkIp7AGsD0M5IzolSH6TnPKASUlfqNgt4gpSJLUfDt0AD9FvV8MBT3NWyZ
Jz6aTXwjB80QE5l9PYScGIV/gLOqIA8=
=Wcs2
-----END PGP SIGNATURE-----

--=-hol3mAVEfvs3a2SdtcEX--
