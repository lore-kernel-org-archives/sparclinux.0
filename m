Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950449;
	b=BOoKCD67NKPa0upbNUajo/cOENpjGT6QN6AT/VmR8OhBNZYeLRcp9dXdIlsKdE5uGQhM
	 1lY3VeBQiza5v9yJNoOB5vLv06nlM0yLhn1GMh10ZmlguQAiWxnJeyPxSR87+YOKXB5nE
	 n9F+9N5Hm5ZGGGxuRFKZJtwYVDnVwjVO7pnB9Uz3XRNM5TrMKRr99YKhA65l7W873h6pK
	 eqZayleFIG3yhapmqsbVRDAfd6u+pv+qD+R5tp+3TCYRJ/8pRnWvft7+FvFmbjJhGAACq
	 4/TTuddQXEBb2sxpIaiKKC9zzc052zGvRSSKjgCR9zXOPW6qnDv9xIRGTnYVKw+zBQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950449;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=CgUH8f6dzxpjOGOI6Cff5EjO6/xUaAiR13WdLzX+vys=;
	b=Pf+T3qwU35efFWpp9EvzAsKL2025i9KSdK2HohyzUcYZ0tCC18SHOMRmojxph82yuxjT
	 AI6sE54Xf9BkL8JH7YfTdRcezzTrGpIAriLo9+YeGUt0+REpJIKwiyyOh1nXShDmX+lOy
	 NWzxAt8F5/cRRO7MHBp7waGOu6JSL6WstSgHb/zFNp9tVWFbkdhRh3/jdLkY7HwHuVZ4f
	 YwFhZlLjVsZJrmCn9G+sUR07/mtZId9mF7ALjSUZNZBCSnzmiYWn06xbWlhZWsUtMlz7G
	 tqyF3n25Dy2Sbx1KaJ8eEKzxuw6p3FS7Aj6EivUMJugop/fFsls6gZPYNzJvNlxClmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=hPuo+7k9;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CDA606A31A;
	Tue, 22 Dec 2026 14:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=hPuo+7k9
Message-ID: <396fcb8d7fcbe4a3635047b9ca2f47df5311ef8f.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797950445;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CgUH8f6dzxpjOGOI6Cff5EjO6/xUaAiR13WdLzX+vys=;
	b=hPuo+7k9nty583uTzRonlJDan/PbyoALtAIGkGbrzOVTcFT9D1XO551NaFIP3N4SFyyL2t
	T48f8yMGdB6eK928hwai9pWNXYxGlVLi7GP+bMqe/2PVxAlIQQ2M21Lk/AQHJ9eOq2aaet
	mIZkjCuIZ8Dwbc3X+oHWL9osr+66pMc=
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
From: Stian Halseth <stian@itx.no>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Andreas Larsson
 <andreas@gaisler.com>, Thomas Gleixner <tglx@kernel.org>,  Imre Kaloz
 <kaloz@kernel.org>, sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 15:40:44 +0100
In-Reply-To: <CA+=Fv5QhvgtSYJQgnTY0u691kYAnVUL3UjthkPRVCrHyLD-O5Q@mail.gmail.com>
References: <20261221200901.515739-1-stian@itx.no>
	 <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
	 <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
	 <CA+=Fv5QhvgtSYJQgnTY0u691kYAnVUL3UjthkPRVCrHyLD-O5Q@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-girwUC1W9fbVAHI2ZUHb"
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-girwUC1W9fbVAHI2ZUHb
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Magnus,

On Tue, 2026-12-22 at 09:50 +0100, Magnus Lindholm wrote:
>=20
>=20
> I tried Thomas's suggestion of using __flush_dcache_range() over
> sizeof(*vdata) (2304 bytes here) on a Sun Ultra 45 with a 1.6 GHz
> UltraSPARC IIIi, one CPU online and HZ=3D100.

Thanks a lot for testing, and for measuring this. Good to have real
numbers for the flush.
>=20
> Given the small absolute cost, I'd be happy to see v3 go in as-is.
> I'd suggest the range flush as a separate follow-up for Cheetah and
> Cheetah+, where the helper invalidates by physical address. On
> Spitfire it uses virtual indices and could miss the other alias.

Agreed. I'll leave v3 as it is, and the range flush can come later
on top.

/Stian


--=-girwUC1W9fbVAHI2ZUHb
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCayqL7AAKCRDoeAEuJe36
VtKkAQCAciEedqrjepisC92/5l1HZW4pS6vWfLhtgikJzoZA/QEA12GX7DPMge6v
9gWZmkpi0XT4jeZQ8pWRtmvLrVCVzww=
=8gDm
-----END PGP SIGNATURE-----

--=-girwUC1W9fbVAHI2ZUHb--
