Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599589;
	b=LaPE4uq2fAyF8+PPiEbtMuAblYaxKjwY6oiz9CI3cDYzjIwVHucJjkxt7HbUYjQuRqLu
	 DtH6/PIOBf008iOhdhwK1Q0mB91Ohf1C2KitDwwCpb2cqpaJ5BL+/Ochqkm1o515mRieF
	 6mNIaAFlnd3xgmy2uBWOcCWMpeTkCqiaJVoj7tbirHA2Zc6vZU7Mbqf+NjsNNLcAbVo0W
	 imY5/HaiMhhKUViiwq1QTHv+cc0tcYvgWXMZWtjhi2puOZ9s3eG1VI/aCPkjygnoO9/oV
	 oui5OlgxGsLP/OXhZSbKbHrANzmJLRVv8jVcl98KHvYB64GSvpMpJx8yOgjg+4HBELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VU3AaarlBmk9wcm5ASFbYikG5Z6vf5EeYxVCNvo3R0U=;
	b=kNZ131bHB0UHqXAi186uUK9hnH2804JWrLb/A2CsbpNVBAq9PhExIFDYfLa2C2MW6CvU
	 Q+bkpTGTbM9H2KPfkL30CiOUoRidqGHgUsTWjyeeX2nXYvcR/gUIU+nShejOchzgH9pe6
	 LQOE+XY5mVd5XsVTiAJBSxWQpBP4ocUHwzgzB83eIEWILvarmAAK0eLkkBMrkloOcIzDh
	 GBxPyuLQJWuDjFS9AM5JExZR+akTTp5Mly6vxnDoRWxLLpSxFFRuQRpv0xYyuNKiJ16ds
	 Z2elRym9bj5kXZW/8Z9LCkJlGQysienI6ntgAqQkDF/mIIS4KeTWb2BhKuEky8jLF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJcvFpMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F38606A32D
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 13:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJcvFpMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2771F000DB;
	Fri, 18 Dec 2026 13:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599588;
	bh=VU3AaarlBmk9wcm5ASFbYikG5Z6vf5EeYxVCNvo3R0U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EJcvFpMHnD7PTc8JqdUcTPE1oL9MdG13nPmJIGOJ6HXVRwfbVD1M5aPtIKE+0Yy10
	 qa+1l7coM0WVVSB76jfXpu08CWbmJTAkMPMjFZWzDy8QEmwQ8S+0sXgU+9BcWDn4FB
	 FMD7do42NPrKVN99tWzgI7gemmqiMFlku/u/eRbHrQ7fNdOrYk34vISg/x8IZCRTJ4
	 n7sjXTp3ho9H4kC5ERyYMGzzGWnPHhpscTolX8e69NtfDN1bScBgbIQRkSUU3fY3L3
	 aD0PbV8/Xq+MlU85mGQ4pmxGoJhdNTo1hNjyccdJbCcKZIRbHAC082KCp+rid0SZGv
	 2xTAMz8GGs6Dg==
Message-ID: <sashiko-outbox-277730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>, sparclinux@vger.kernel.org
In-Reply-To: <20261218130054.3105-2-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-2-deller@kernel.org>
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
Date: Fri, 18 Dec 2026 13:13:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] uapi: asm-generic/msgbuf.h renames parisc and sparc __unused1/2
  fields
--

commit 0d129ef61be064645725e57e1eb683196720aaa1
Author: Helge Deller <deller@gmx.de>

uapi: Fix struct msqid64_ds for big-endian architectures

This commit adds a 32-bit big-endian high/low time layout branch to the
generic struct msqid64_ds and converts its fields to __kernel_long_t and
__kernel_ulong_t so architecture-specific msgbuf.h headers can be dropped.

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic=
/msgbuf.h
> index 6504d7b741cea..6f8f711453e29 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h

[ ... ]

> @@ -25,25 +27,34 @@
> =20
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;

[ ... ]

> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)

[ ... ]

> -	unsigned long	 __unused4;
> -	unsigned long	 __unused5;
> +	__kernel_ulong_t __unused4;
> +	__kernel_ulong_t __unused5;
>  };

[Severity: Low]
Will switching parisc and sparc to the generic struct msqid64_ds break sour=
ce
compatibility by renaming __unused1 and __unused2 to __unused4 and __unused=
5?

Both arch/parisc/include/uapi/asm/msgbuf.h and
arch/sparc/include/uapi/asm/msgbuf.h export those trailing padding fields as
__unused1 and __unused2 on both 32-bit and 64-bit targets.

Once follow-up commits "parisc: Use generic uapi/asm/msgbuf.h header file"
and "sparc: Use generic uapi/asm/msgbuf.h header file" drop those headers,
userspace code or header tests referencing __unused1 or __unused2 by name
will fail to compile on parisc and sparc, including 64-bit builds.

If the rename is intentional, it should be noted in the commit messages;
otherwise, keeping __unused1 and __unused2 for __hppa__ and __sparc__ would
preserve the existing UAPI names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218130054.3105=
-1-deller@kernel.org?part=3D1
