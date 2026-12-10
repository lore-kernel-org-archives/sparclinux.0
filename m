Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896183;
	b=u8lLvTDfpYKYKxcWuATSYggtVPHSLNFI0IJvVEhQoy29ObfuYvgLDdzQvyE6F33het3z
	 I2/Y2bpT4m4B5adXxERxDYFji+N0jXMkv2gu4BzmMyc1zgIFmz113sUMyrSFqjnpvnLBJ
	 FlH1tVj9NFssSdgAriGvYBBPHkZbhFLkbuj8h4wCcfWTsUdhqxaLry1DFwzjCo33YqYds
	 y66BtifRvbagRgMIZtXPscJkHjzU/K2GOjgoE12oTEcF8MR21Cm53MUJZ5wQFtK3ch1me
	 WgnqmTT25MbmKHVljWkYVN0MaQscvZBfXj9Ch91ij0oo9rxy5ZULpbRdJ+xVGfBrLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eDsLs4Cecfav41rTv0q5QJDkzHEudqYYRrYvoGDmcDs=;
	b=PMY/QMjksUvkzN1QVY8G0tIU1bKe03+63cCi2NBE+rpvvW6R0GBs8NHDGCFNYyzwlEKt
	 Djco1x4vxKaZqtNxfrvK39SiuEEmrlf7VEJdWtsJjg1KDr2ITXLd5uUmMkB78N+e5OOKa
	 6ubmNkdY9YZZV6YxBL+Zf6oGcSwIi3O98WlxuGGqAGx96S2lDFprr4ix9Ah0wpgP6tI9s
	 MIOmCgVdxEWfrlI7PXDsqPsHAZ/LbxbTOOTupmiHMLaR4nkeHj6SPPg6d3qTb6w3OtvOZ
	 opOi/S9PLtu+8pLatgn0pFrVXXmtOA+Wq+4CIz67mnkMG0krlNytP6ujuycbT5t3Agw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7EFTx8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CE4606A31D
	for <sparclinux@vger.kernel.org>; Thu, 10 Dec 2026 09:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7EFTx8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8CE1F00936;
	Thu, 10 Dec 2026 09:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896183;
	bh=eDsLs4Cecfav41rTv0q5QJDkzHEudqYYRrYvoGDmcDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xb7EFTx8QswuVfGA0KLG2q6v1tRGNnmi50KnGarnSrPoYFzbveYOdr7mZ3O3PWzul
	 j8JYta/d1kbvyoMxyHWfy1Gxh4jUrqYPSv8U/IULW/gNzdIqkwP9x7VF1O+v/44KiT
	 Dp2gBK4p2MXHEs9uuX591GXcNLDra0NiuagSMI0qm1oUQ1rpP16FEOgtWdI7kB1A9B
	 CMPf7G3hDyAaeW7tA6R6k4tk0p+c387VBbL4rGSco+JVw+myKihmYPXbdgZ1yGXzAk
	 qaCnDH6voayaeOIsmo0J9kCIOJhaslq8OrVwb4mmERPa6NVJUWmyYXA35sH1e6o2wY
	 dcNEFOe8QxGtQ==
Message-ID: <sashiko-outbox-260721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] openpromfs: fix out-of-bounds read in property_show
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiahao Li" <lijiahao1@kylinos.cn>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
References: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:49:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] openpromfs: %.*s precision cap in property_show() truncates
  and warns
--

commit b4f13c6da9f85f07b5e87d8609fd281f10afa12b
Author: Jiahao Li <lijiahao1@kylinos.cn>

openpromfs: fix out-of-bounds read in property_show

This commit bounds string printing in property_show() by replacing
strlen() with strnlen() and formatting each component with "%.*s" instead
of "%s".

> diff --git a/fs/openpromfs/inode.c b/fs/openpromfs/inode.c
> index 6cd02d456bac9..df4c04eea823d 100644
> --- a/fs/openpromfs/inode.c
> +++ b/fs/openpromfs/inode.c
> @@ -76,9 +76,9 @@ static int property_show(struct seq_file *f, void *v)
> =20
>  	if (is_string(pval, len)) {
>  		while (len > 0) {
> -			int n =3D strlen(pval);
> +			int n =3D strnlen(pval, len);
> =20
> -			seq_printf(f, "%s", (char *) pval);
> +			seq_printf(f, "%.*s", n, (char *) pval);
> =20
>  			/* Skip over the NULL byte too.  */
>  			pval +=3D n + 1;

[Severity: Medium]
Can passing n as the precision to "%.*s" truncate long string properties
and trigger a warning?

In lib/vsprintf.c, set_precision() clamps printf precision to 32767 and
calls WARN_ONCE() if the argument is larger.  Properties populated by
of_pdt_build_one_prop() are not capped at 32767 bytes, so a longer string
is truncated while pval still advances by n + 1.

Previously, "%s" printed long NUL-terminated properties in full, so this
is a regression that truncates /proc/openprom output and can panic systems
with panic_on_warn=3D1.  Using seq_write(f, pval, n) instead avoids the
precision limit while still bounding reads to n bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210093745.2895=
044-1-lijiahao1@kylinos.cn?part=3D1
