Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457516;
	b=L86U6hp2RH/dZlJZ3mMDrL/JEzb2ESfkUJ3zBjkcwpsflhtsIOh2DvwqzPUeCDrP3qdG
	 DOFveTktvMQa25F5XncQqyUeiwkzwt1F2gVtdRDPQ6AXp080cK4ogMiogpsbeCSNJvP9c
	 WSlrqnciS/9L0F5fSP/BkPhpQW9cUTzsrLO5xujR0eoxfNxa5op+X+u61JJLEqqOySaWh
	 EHIA/ocrGGZMVS1aRbKvYeWhIKvITAVqBpFsoUSZycS9vVrpn/kw5LjueCoq+5SZyZtTO
	 FLNhsdN8AOkssGb+ZM9F2XM7K9e1QPWuC2sSqYsuIjLcBxbhWlx3IgkHjMvNALiv89w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E/jXl1l1YG413B9UZTdk9WJqDGGU2vpRQKwdHHHmplg=;
	b=DNMZtstgrHv5QKCm+6jfR/CClygoXVBYyup4c54kAX04UAe6Ab1xkoLItPGIk03JTTHd
	 OrEBvB3IwsufSHoK4FWpYN34xvGflLns8xJZOi/oeuqE85QXr73mpMqEExC9x7v0qFDGY
	 AsREPOcbVm10O3+aM0kLJZaJI5z6vN5U6oyvPRg4PD8bkIzjFRmuT9RCgIAtAwlLcRUTg
	 PJg9OYFXueRoMtedoCkBIdx5NMAHEaVBKItvkbZlSZBo3wFZb5Wv+m759LeK/pkdh2KH7
	 F086uro7W0EPLS80dU+698eVgHR4NlQZz0rwx3slYTQM7A0gxotJj2oYwgJsxqVyyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3oVGjzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714AD606A322
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 21:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3oVGjzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1F81F00936;
	Wed, 16 Dec 2026 21:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457516;
	bh=E/jXl1l1YG413B9UZTdk9WJqDGGU2vpRQKwdHHHmplg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A3oVGjzrjvHzB9Z2tEQx/7/E6p74qmdxGZ1m1iKyIJh3JnOopdGBK5NhJmaPu0x7T
	 lj8skFBAqV0yGZuoAvEDzVJ2/YCMpYfLjQR73IS/FmQaKZnd3NtVU/WHKs/8DXRizA
	 m+8XtFuOZMW35XTNiMZkc9B5iPw24SdzQLvj3IFdyLBvv+5CZUWVHiFrrDrZhXwT19
	 ZlgdXlieRGFb5nHWZsT8gFqyD7+40IoeqfCU9M0epttDiRT7jwUv5F5SMYOwZu/MUb
	 FIMlGP2Z4jcteb1ShxsmB542Roc5Jt7Ntql4WNQACxttaN3dsf2B+NhDWOcvQ5SYGK
	 kqk2E8xj7cz4A==
Message-ID: <sashiko-outbox-273990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>, sparclinux@vger.kernel.org
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org>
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
Date: Wed, 16 Dec 2026 21:45:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] uapi: arch compiler-macro allowlist in asm-generic/msgbuf.h
  drops BE checks
- [Low] uapi: misleading commit message and deleted big-endian comment
  in msgbuf.h
- [Low] uapi: asm-generic/msgbuf.h renames parisc and sparc __unused1/2
  fields
--

commit a9f853a97ae5e9b3e2e43f5232cbbd8be63f8b15
Author: Helge Deller <deller@gmx.de>

uapi: Fix struct msqid64_ds for big-endian architectures

This patch removes the comment about big-endian time field ordering in
include/uapi/asm-generic/msgbuf.h and adds an #elif branch with the
high/low layout for 32-bit mips, xtensa, powerpc, sparc, and parisc.

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic=
/msgbuf.h
> index 6504d7b741cea..8d496ba5423e6 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.

[Severity: Low]
As reported by Arnd Bergmann on v1 [1], is it accurate to drop this
warning and state in the commit message that it does not reflect reality?

Six 32-bit big-endian targets (m68k, openrisc, armeb, microblaze-be,
sh-be, and arc-be) still use this header and hit the #else branch with
the low half first.  Keeping the warning, as sembuf.h and shmbuf.h do,
helps prevent future changes from breaking their UAPI ABI.

[ ... ]

> @@ -29,6 +27,15 @@ struct msqid64_ds {
>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;

[Severity: Low]
Should this generic UAPI header hardcode an architecture macro allowlist
instead of using an __ARCH_WANT_* selector or keeping per-arch headers?

No other header in include/uapi/asm-generic/ enumerates architectures
like this, and all five listed targets still maintain per-arch sembuf.h
and shmbuf.h headers.

Switching xtensa and mips to this header also drops their #error and
#warning guards when no endianness macro is defined, silently selecting
the #else layout under non-standard preprocessors or header checks.

[Severity: Low]
Will switching parisc and sparc to this generic header rename their
exported __unused1 and __unused2 fields to __unused4 and __unused5?

Both arch headers use __unused1 and __unused2 on 32-bit and 64-bit
targets.  While the binary layout is unchanged, this rename breaks
userspace code referencing those fields by name and affects 64-bit
targets despite the commit message stating otherwise.

[1] https://lore.kernel.org/r/7650299c-9365-4e6b-b96f-8d865c9b9659@app.fast=
mail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216213059.2350=
8-1-deller@kernel.org?part=3D1
