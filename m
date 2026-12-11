Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989395;
	b=TzHksStbiFHlVudbdE08O8+f3JSB4IDSwWaNXGal7mR4p+fw2SNSbobktphVCMnz4Feu
	 vdWKR5TJA3eYZjB/c4PzHSTm2+hHZy1wgr3+RtP0Yu9HTPuWf8+cPyZCzxpB31T/PJts8
	 bpXWLNLm6S4gSFUCr+7U1Hqg9YoAcYhfixynk0b71zNzF0xRlAsCWctj4XdoXykh0pycB
	 +7zeGoQCpM6v4zG4clJD+Un9QWN2BnjbfAt4pP5NNFWNl7o0niGDUlF/b8jGPg0CvX3zK
	 xxkzyDjnxYHAG7e5BhSFHx1fPXrYtdOtIth/L8tuvcSte/XhDBEcJpY0CX8fAw4ZS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
	b=y+acsIAFYe6spIwAfPK4SYpGEkdcP/2lCS1CzL9D2tpapaXLrAxgj64eYDvbbjm+qtkS
	 ZmUNIKW9hOVv4KzJmw7uofUeXUcx3xNIDeXEJmcjSyURIHYCi3Lwp8wPzFKTFTyqe7CR9
	 LMwTH5D8i22VJfda5EQqUhcaU6gLp2Zt/wqxaJdfo8GEcvYOIaRAvgImmMPmuCGVth0DQ
	 2yJk8fYT2jIqndUbXwg1UkxAB/4BW1O7Fmds7iON/scSSs5T5sKa25l03T4Bo2EZSbaMr
	 2rD2//wEnK4uyWDTa+59RrE73Ln0jJwgVcnTfM5vRTPIeb8Jb/EFdVyQzHPFE+dszmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="XZk/FKdX";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86941606A325
	for <sparclinux@vger.kernel.org>; Fri, 11 Dec 2026 11:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86941606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XZk/FKdX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso4767475e9.2
        for <sparclinux@vger.kernel.org>; Fri, 11 Dec 2026 03:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796989393; x=1797594193; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=XZk/FKdX1pgwR5N2HNn1gxPW9DeVgkcsz75PFhHZ/f/nNJlrWstFN0vWFM/V2zt+ID
         KtBZDZrBLAspdaKt/LUFZhqlMLxuV9Lu86kLeEdsq5U0t8jreESL/JxqMtaCBbpVhMIY
         PF6BNF2VKF81BBwQnSGZjz3AqZZUAD/N/DTMZe3s5j7FFJXW6ScHsxfYaM86EYbFPGoS
         5ocFCM55Jf0iPjZAjnrnK4OhLBXXVsx9wWfom3FM8AAANlhSuQBPqCtGbA2/z9rXUJ6A
         j9NTiqqBPM/5pTy5IBXUzqgxfWhu/cmMkXxj4iQB2vm6b/eRA96fyO1Tma2BbQzDMD9G
         C4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989393; x=1797594193;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=RyvBfrxD1uixU0KuqRCLEfwBPuON0pMnPQj5M0/lX6TjbT+kUC2zF3XfQ8+bPT1BhS
         wkOIHOy7BnFUD4pWY4tIYGaXuKW236fpHOn6eN49Edw+FhiECXFR85wncU9zf0VFN+C4
         7sPD7OM0rSVr/yKMPW8roHP1i9kycY+ELFGhv/QpJ+Hvdq8N6sZlIsYdMtUpVZBq52fH
         zNCv8bUkyLKZteKzRXZtDxJO18EKw/TiJN8AWnkVk/jhHygSIaYCOL5UtJUZFhRTw0VP
         JFRJ6V1x/1sQ7nqC0SAl582bOBIG8aarManX/thSZJ+Z7aF9BYtqknnmcnoI/qA1Gb+4
         PGFw==
X-Gm-Message-State: APuU4Z/qyU3kLE1MK5Qo3rfU/b6gZN+cTxvQjaIgs+dqxUWWU0D4GEDK
	OYg9O1qj5G3vMDSOl+rZaAs9Y7dvMihi9IqPiFrpxANiYjeN0bi1WBIDd+C/Ldvm8irOmnWAY9S
	/oLygnONF
X-Gm-Gg: AZFdTZfiZwdq+o6IPw5hgR3ztzkEI61wZGzVEIOzac7oyws0kyFwPZnbky9R5IAa3Ch
	87JyVK/QaWPg66t9rho/7tD7ozfYSVX6PXSkT1mk8yOOcZyBAJ3IFWRpqkH1PQzCNhp6P0fehK9
	67+42D+l7wb4KtJ4agV1wk4A4ZTPvxSw8GuD3sCv7PCy6jcKsgWeF/YRZSJySftlXS+ZND6hUOG
	ZSqNuqGt4AIb94rE5mLu97BEwYEL0zfIs+8d4wnL4VgjJ45+hfq/rthWxv/EpLeYmyPXXWkDfml
	ab4YwyUrs2SMtGFYw7jSHiee6j8l87mWpQbGUgoLXphbDE96jyXzEtYamNYzoqVR2Dzt06+fx4Y
	d8Gfiu+XPa4Wf2jRGrHC96LjVnbJGr405NIhs++LYQJAkVnF9bptOnw43mgXL5JBn00kItzUqtX
	Q+PRt48HzDpgqcMiAUB+HyYjKuzNjbxh4QNb6vwttxFtIZuCYf96TQkFft43ReyKak3Sk776cxr
	uPc4V7OmkaklTk24HDq5w7QcOiRGNzkjbNNRGcfOD9M70qtIA+v7AsU1hzzNINxeSP3NRoYCWU8
	CKaRkBz1LlW9eQKKMmHko9k6jQLgno9Mf0Tqe3VgTTQHrjvYIF15Wp0qQJPlX6+6BnLkI3ENyFn
	ggvYIjOQm
X-Received: by 2002:a05:600c:5013:b0:4bc:259c:fac4 with SMTP id 5b1f17b1804b1-4bc27a2e996mr41463165e9.22.1796989392898;
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a2c6sm3816799f8f.27.2026.12.11.03.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Message-ID: <998c5de1bd5d11d470b127c9ff1dd80a656f4b40.camel@amutable.com>
Subject: Re: [PATCH v1] openpromfs: fix out-of-bounds read in property_show
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Jiahao Li <lijiahao1@kylinos.cn>, davem@davemloft.net,
 andreas@gaisler.com, 	viro@zeniv.linux.org.uk, brauner@kernel.org,
 jack@suse.cz, 	linux-fsdevel@vger.kernel.org
Cc: sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 12:43:11 +0100
In-Reply-To: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
References: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 17:37 +0800, Jiahao Li wrote:
> is_string() only checks that each byte within prop->length is
> printable
> ASCII or an internal NUL; it does not require the buffer to be
> NUL-terminated.=C2=A0 When a device tree property value is not
> NUL-terminated, strlen(pval) and the following "%s" in seq_printf()
> scan past the end of prop->value, leaking kernel heap data to
> userspace via read() on /proc/openprom/<node>/<property> (or oopsing
> if the walk crosses into an unmapped page).
>=20
> Fix it by bounding the string walk: use strnlen(pval, len) instead of
> strlen(), and replace "%s" with "%.*s" plus the resulting length so
> that neither operation can read beyond prop->length.=C2=A0 NUL-terminated
> properties are printed exactly as before; a non-terminated buffer is
> printed up to its last byte and the loop then terminates.
>=20
> Fixes: 3d824a46b721 ("[OPENPROMFS]: Rewrite using in-kernel device
> tree and seq_file.")

Hi Jiahao,

> Signed-off-by: Jiahao Li <lijiahao1@kylinos.cn>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/openpromfs/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/openpromfs/inode.c b/fs/openpromfs/inode.c
> index fb8d84bdedfb..bb8b28c28425 100644
> --- a/fs/openpromfs/inode.c
> +++ b/fs/openpromfs/inode.c
> @@ -75,9 +75,9 @@ static int property_show(struct seq_file *f, void
> *v)
> =C2=A0
> =C2=A0	if (is_string(pval, len)) {
> =C2=A0		while (len > 0) {
> -			int n =3D strlen(pval);
> +			int n =3D strnlen(pval, len);
> =C2=A0
> -			seq_printf(f, "%s", (char *) pval);
> +			seq_printf(f, "%.*s", n, (char *) pval);
> =C2=A0
> =C2=A0			/* Skip over the NULL byte too.=C2=A0 */
> =C2=A0			pval +=3D n + 1;
