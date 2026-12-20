Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751406;
	b=dZXrusmUYc1iypRccRwAO26FoeNcrg7D3YbEdcj+nWozF3c2Yaamu+iBKw3eWqu9QG6d
	 C+P2IRp7FbKG/PD3D2UjUgvqYaaVLTRaNDwbLgoKE3AwDTeY9WKGpbv/5pec/+LODt2Gm
	 EjtLI5iCx2pDB003M5IBmJntyB+gcaqMNizb0DtILVQv10lVFxNMbLfByTUtBjkgOUHTP
	 fJ9nB/uJ93wkkYyufPNseo81t/b2lsYEYLp57juOoJXRsPW0W9YgURWIXhqmHPDfber/l
	 WCHJhxRxhJvkY/I+9xZmmDTCj1ojWDIRYN6fBh/dUHJD7ZCieTdP67hvEv+4sLK0Bcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
	b=Plsx2RC2j6CxGUDQMZR5LYBw3wB0DpQ41T6ext9DLL6zVl8OtPxnLydNt53zpX+AsKaw
	 bGlFcut42m3P7Ezsk6xeLa8Gt40CJRtXC2HPp8EXHKEiOQ6tGVGvKLQ25PCBKMwzA3Nyl
	 g8Z6lR/IcWV80ThonyM3K77vl9Br48KbFeTJsXsj3QEzmlubsvi5hxzGWbULAWs4fyJR4
	 exdbambr5Cw15mqxQ8fvD37ZUml+hCIK+0yYkZt2RgWe0XoHVc1xPVgG0ltMExPXJKxZO
	 mLIh5jaQIANXibjvpgvElRARPnzQGPmw+Pnq5KcMlLfBikvauR1kQWV/5euBueeOybw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fIxnKqO/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DF2606A31A
	for <sparclinux@vger.kernel.org>; Sun, 20 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIxnKqO/
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7991437b3.0
        for <sparclinux@vger.kernel.org>; Sat, 19 Dec 2026 23:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751405; cv=none;
        d=google.com; s=arc-20260327;
        b=LwT5Ryuj8qCkmZzryfzyIM6e2Rdzj2awAmA6n+gmju7hmG1wzX0xk+PqplJuPmA/4j
         M6EjzGbx2Wnr3SDOpW0oHn93suSVovlXeiOtUs/52pd4MpludlrBFY6RGKjTCZB+c05u
         4WAX+FhHPTZrqX8eX2KsONCpv8ji2PZidlcnPOlnp2EFUm/oAsD8JDDXsEwbFynWV5LG
         KpKjr8cwBno+P7TWZKnWXLBrJcuXfQAU8XOHAgGurzH38f4TfjSE9Z9ip+PF1p6x9/nt
         gqxAxfCGmPIMsIQXqwspLBENBQQtwfbKC6oNrEAPuRAIwPHdkjPtA5l9Dc9owqe6rNS0
         f8iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        fh=Yafz0dJ//j+rgxL/umguqqA+I7Shp5JOLONZVT0BE8U=;
        b=TZ6zT7w5PzVHs+uOpadT3QH4PmtjtDd21ydcp0ihQxd6hfNGPwEcOLFabqU6HsL7D5
         lZerP5IfrTlzPLjtd3Vf2LUXxFaC9ep40o4jOTZLXrMDmJ9wLzUZuonN8t9qdh0j76+2
         jwEURFFswdHGqQjUJOgPCGrZZQ9e/SQhmk2aV6LaqvNEXIOje8EzcqBpVWJFGsiMv5Yp
         uryN05eyoG6m6d3rQY9shtWWlKuJScUAiQvDE8jKxNz2hRKo0uS2XQSHS0YRoXSBqKSr
         +CnwKtgddofZ4dwLTcHomeclcA58vcfpWAluMioMSIPTbhkcNIGo68GFHx9Pk72wkPbd
         HDMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751405; x=1798356205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=fIxnKqO/TddLy2mFCpm8AFYoYN2k60o9u91O0+MMviRTNTEv7U/SrDA5P9kD6LZWex
         kcmtXWPgzIAn2wigg3h6AEjtcEvUh8j6vHNAg4WXgJ4+jSmW68cxiptCaO0GzixpQGmZ
         CJk+X+n2wa1/+tR2spuNgEinciaKoGBP1KTbc4NkcXPeS71VHD2NXXSZDRpEAe7wbDgA
         AadBJD66VnPe93uZauBwCosZARztAOg3p69x5N06F6TD+Ld/jfYPsejU7l6FGtR5i0hX
         +5tswlrJSlNCk5/t+M4SBkqTZjp5Z/n3uU0OSUohaxmgWbqkCqdUryKjJtlfcqc7bvoF
         EA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751405; x=1798356205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=E7RUXxwWdtzUEt0RosgCwejd+uKDX5sDRZysX70Am56gxwEewFfVVB54pkf7wadSHl
         fkLW1tCXhwbv74kLYUP14bH3/Wc0mvzHrUuN5YeD+e0JKKhjfPncn3PA3D83J/4upRUC
         HM/fxtObF2y38r4UafABLGZD2BNea+LDia1kuBmXR1DHTzkR3Q9kYgkrSmnFuMX3PLDC
         xVsCJQpUPjAVkyhFo+vS6UXveI7ySTKN3NIabCPLqIR5uIyAQAMFdtEaD3mIZ0FhClgY
         TTtNkl975ndk5BM4WRmi26u7nTaecZK3EXVC5VtaoqZgX6Jn+YgIMhtvBdHub/wCWJxU
         xcNA==
X-Forwarded-Encrypted: i=1; AL+hErFdU/rXEgJsJA9QJJUtfcnXE1nViDb01erj8ImuxgMirKZfFtwzDIUlSG4epQpIIuf1U1IaSYdbw/52@vger.kernel.org
X-Gm-Message-State: AB4q+uHhjFHuDCynxgKbYhzLOdU0BZ3V0UqLICCtzIRI6fB59LQh+dv8
	3pSQJ3QW3EDmW3CEWf9weOUlHZ/Dpuk9pmf/sZeVEHe6pLKunJOx/CVhtpYpqDRN+YDw2nmsFSZ
	5O1rgWHqZTmD1kGBR8MWFGzthFz0aRJA=
X-Gm-Gg: AZFdTZdNGFrvk1QoBFiL3sDOGpPRtl54ljadXyzAFeLeeW+JmQUnQdN8l9JCDUc6gD4
	2WseZelz4Hljl1ujOfwFW6fd9u1l22XNqqbpkNtXoPfxhvhPeNnblsU7DQgIYRid73P/KbOmocr
	E0JvN4iwKw7n6W8YLYR8Y+7LYOOgNIe3Vu9i0Hq87ldB4ZhfC7Dn+c7fqVVvDSQhSRSrwGI05pn
	+zq8JZTdPZctVu6Az7GHG0ZCv3Qoh4P3wlOmwbn3Eiad0UtQFmGbmPvzqMN04NwE6ln5UNjF1Xi
	IQVsR0AhAOW22SKt248KFgaZbOEkEt6DhVkgwsHHz2udZJgjI32SZN6CrRo8gQ/p7GAzuTmJhGB
	4di/AWgZE6q9BRJTkulBS1EQxVtiEE8HYlPodc4LdUhuIHrwEYtE2cmofPTA=
X-Received: by 2002:a05:690c:fcc:b0:8b1:f47:9c07 with SMTP id
 00721157ae682-8b8e3364c73mr13275877b3.25.1797751405294; Sat, 19 Dec 2026
 23:23:25 -0800 (PST)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218160328.3859305-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218160328.3859305-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:13 +0800
X-Gm-Features: Aa3M54prHYZhbgAlwsXjIsg9iVygIpQDOJ7wL7FRp_9sxg9dZFstg4mY-ygPee0
Message-ID: <CAAwbnpcwVvdAt5xfYPSN9ux9yYeqyz6sWJjaaTb_WmoPvd_S4Q@mail.gmail.com>
Subject: Re: [PATCH] tty: vcc: release machine description on allocation failure
To: davem@davemloft.net, gregkh@linuxfoundation.org, jirislaby@kernel.org
Cc: yiyang13@huawei.com, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:03=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> vcc_probe() holds a machine description reference while looking up the
> port's domain name. If kstrdup() fails, the error path unregisters the
> TTY but never releases that reference. As a result, the old machine
> description can remain allocated after an update.
>
> Release the reference before jumping to the cleanup path, as the other
> error paths after mdesc_grab() already do.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/tty/vcc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
> index 9adb533..49c03ae 100644
> --- a/drivers/tty/vcc.c
> +++ b/drivers/tty/vcc.c
> @@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const stru=
ct vio_device_id *id)
>         port->domain =3D kstrdup(domain, GFP_KERNEL);
>         if (!port->domain) {
>                 rv =3D -ENOMEM;
> +               mdesc_release(hp);
>                 goto unreg_tty;
>         }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
