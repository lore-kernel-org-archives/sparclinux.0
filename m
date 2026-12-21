Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887263;
	b=GXDeEGSrmroAfwhWwsL+tKIx3vOlml9XD9IOuDPGttZR1h8CxQHgvu5ArXzdr/qOq7pU
	 gX7RaAplfL4r8Dsvwz0gbJ2pHuPrMFflcov/sR6/v1QZGsuzrSRkJHTAf6k47LJvjsBya
	 mza7Y3Wquwgp44SdKEWbCNxcUvCg6p1YTAgJhQC4XuLM1RFcuERRU7btsNyhzkYecqHgQ
	 NebR17zRaol8R/R/6D6G6YODKhz1uc4IsCSNCFDAwL8mrV8ifoaqWELAkNYCczCh3zKOB
	 vCzQc1jySxl8AAzUiXH+a9zNAa9V1opyvPLdq/rXgJdTZPrVy0vVFbyFdU3vmIgV7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887263;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=HodW36F2FY8Kx4+8TrJiM/m1Rp+Tnmr/G4cchVBMJOU=;
	b=Z0UWm2qmghfSZkMTNmfjISXYezNuF3TXw9BvoFyexLAagmmZBr+/aPbo7r6s4asKct+h
	 afTzXmMtvjN8RaYpyKwEd7wahbVWqBXFvwyKF7iKtuFP+F9TVep5zHkVEM8m5fJkUhh5V
	 ztAiXLlGodxiF5WK1HYbykCUyIUqeX4kuTphO7bNQhq0jiPmqC4n6FEnJHjw0kQbnz8My
	 UfFDygx+OR3qeaBD8xbzBal+8IztQKWfIwmbzRpVC+2VyPb7WUHOdV4ErRk30EYQu+ewg
	 T71B9G0VLz6xsEBY1elRXZP3SwRza0r466DORT5uMJpqJscxhv1xrEJnWKOjO/EDzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=FIzUgVoo;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB897606A330
	for <sparclinux@vger.kernel.org>; Mon, 21 Dec 2026 21:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB897606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=FIzUgVoo
Message-ID: <d30abd2bb3d572931de9e83b29a49df2db7b9f85.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797887260;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HodW36F2FY8Kx4+8TrJiM/m1Rp+Tnmr/G4cchVBMJOU=;
	b=FIzUgVooLS6ZECyMAACrbVa0pM+twzQ4ErPZOl8sQKS8s6vRpmLsF4NotSRE8irahE7Rxm
	bRNPiwCcStA76CREZ2ZBinzR1xAdvBN/GMeIZsc0R76Nr5sS1H8TIT79fLIkkqy9XcUhZj
	lqt4MN70wWhPQEg4HveCJSN6U2aIZow=
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
From: Stian Halseth <stian@itx.no>
To: sashiko-reviews@lists.linux.dev
Cc: sparclinux@vger.kernel.org
Date: Mon, 21 Dec 2026 22:07:39 +0100
In-Reply-To: <sashiko-outbox-283259@kernel.org>
References: <20261221200901.515739-1-stian@itx.no>
	 <sashiko-outbox-283259@kernel.org>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-CfpfNP5Rm3kzHg7AH+gY"
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-CfpfNP5Rm3kzHg7AH+gY
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-21 at 20:31 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Medium]
> Does flushing the entire 8KB page with flush_dcache_page() add unnecessar=
y
> IRQ-off latency under tkd->lock on every timer tick?

It flushes more than it has to, yes. It is the same call arm uses, and
v2 did the same. I have not measured what it costs on sun4u. I would
rather keep the fix simple and look at a narrower flush separately, if
the cost turns out to matter.

>=20
> [Severity: Low]
> Can preemption in update_vsyscall_tz() migrate the task away from the
> writing CPU before flush_dcache_page() runs?

Yes, I think that can happen. flush_dcache_page() only flushes the
local CPU for this page. The other callers run with interrupts off.
update_vsyscall_tz() does not.

It only affects the two timezone fields. I'd rather skip this one,
but I could make a patch that disables preemption around the stores
and the sync in update_vsyscall_tz(). Leaving that for the maintainers
to decide.

/Stian

--=-CfpfNP5Rm3kzHg7AH+gY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCaymVGwAKCRDoeAEuJe36
Vi54AQCTG+C26c41Hy0ZvTPWyH+AouUm0qYver51gubqxx2JIQEAhTiTYOpAzCac
R4M9IZ1afdMa76f6Ll8R2sT0vo+j1wg=
=3jOp
-----END PGP SIGNATURE-----

--=-CfpfNP5Rm3kzHg7AH+gY--
