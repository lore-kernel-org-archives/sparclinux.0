Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376497;
	b=ycKFILlDw/jNr0bLK6RR5CdOM0UKH7ju+dlFDwe6zFOSWT5k9V0rIoPJ2GCGMxiwGUPr
	 zVA1yyxgZsojsr/yzNI5oHTyC4R7j6VcFfgYm/Q/8+KiFa+0Nc6CXu+lQmZaPrqCOew7h
	 EG4IzAh8sF9Hi2LdxlXDx/1Ptonq/q8DVZMb4a+EoLzDb01/bYZNDBMfITd5sdo5uhnAe
	 CK3jvw6fTWnS6KKY2OhW83qjLE9NWOhxNtLytJTyBL7bih9HGu13A+BepmyyBv3adnAzE
	 N5uPmwvpeivyrzX2WzW2rvQpkJbSPHM5P69mpzc1czLIDXK19FIBWTobZ7hkAgqUGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0UyG2Kh6VYkkVqATvuLNhq71PenKZi1dhRt+GUCv7+4=;
	b=g5uasWvKoqfTp6YxvAnVu5hVMvNybgxyOS22xjJnrSQPVGJeRKG5lIMHCCyHz1SQTbQV
	 991bUDICe3EcuewXCjZb5AzBBf6oHhHUCmZP+0Am4dv+ibMMDoTKI2d/ESP+SehEAgap/
	 Q+DsF0TM7Z9c+aikMCXbUGcK7zTDDj2illucldmnSCsnSb8RfT4qfv+2cukLPiEFtHP/j
	 6QGTdufvo/IeoN1Nu6E0LHL6d5cA2Nb5T5OZXlum5CZ0qhAtpsZ0cNSSaVYVftqDV8q/R
	 uiSNAcXbkjNS+LgvzV3h1l4DIWcU8esKCgpXzehE2WoJPk+sBxdg0S9Ow4XO1cs2+8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIvkqt9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FA9606A321
	for <sparclinux@vger.kernel.org>; Tue, 15 Dec 2026 23:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIvkqt9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A407C1F01566;
	Tue, 15 Dec 2026 23:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376496;
	bh=0UyG2Kh6VYkkVqATvuLNhq71PenKZi1dhRt+GUCv7+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hIvkqt9j65sB7wsU0PTqoZZTZIukJ1kY0gspYCJBf2ozDNZyjNUes8CHcyGdFcjIn
	 3+7J9GgqykxRxUjNqM/x3gaECdFFGwBUqmYMY1IUj5e3xO6zNHU7DdWEXAxPPssXrN
	 LHgIToYMIMzJYVVj8MLRHSOwRZ4+sQPzJNOPObyR+xpucA/rim1ucRl4xao8tjgrvE
	 tQ7u15lHkqbgXS/6nGZNsFtwB00/spJ3euURyyxqhOLhYWZx3lzCG7p0D9QKeiKDZ5
	 kAwj1hBRVtF+dlk2M4LFIDRcM1pMHYwfmM1mEFcYfNMi7p/rSCFsK8nbMsOvPJNOAo
	 7sGoYzo4zxkGw==
Message-ID: <sashiko-outbox-271577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-2-deller@kernel.org>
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
Date: Tue, 15 Dec 2026 23:14:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] uapi: swapping msg_*time fields breaks 32-bit big-endian
  msqid64_ds ABI
- [Critical] uapi: bare defined(__BIG_ENDIAN) breaks 32-bit
  little-endian msqid64_ds ABI
- [High] uapi: missing asm/byteorder.h makes msqid64_ds layout depend on
  include order
--

commit b5781267d8aba80462dfe362afd4da59f1ce2018
Author: Helge Deller <deller@gmx.de>

uapi: Fix struct msqid64_ds for big-endian architectures

This commit adds a big-endian branch to struct msqid64_ds in the generic
msgbuf.h header that places the msg_*time_high fields ahead of the lower
32-bit timestamp fields on 32-bit big-endian targets, and drops the comment
stating that big-endian systems have the lower half in the wrong place.

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic=
/msgbuf.h
> index 6504d7b741cea..b79324a14c2e1 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h

[ ... ]

> @@ -29,6 +24,16 @@ struct msqid64_ds {
>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__BIG_ENDIAN) || \
> +      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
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

[Severity: Critical]
Does matching defined(__BIG_ENDIAN) here break the userspace ABI for
32-bit big-endian architectures that already use asm-generic/msgbuf.h?

include/uapi/asm-generic/Kbuild lists mandatory-y +=3D msgbuf.h, so m68k,
openrisc, and big-endian arm, arc, microblaze, and sh already use this
header rather than arch-specific copies, with msg_*time before
msg_*time_high (matching asm-generic/sembuf.h and asm-generic/shmbuf.h).

Because ipc/msg.c pulls in asm/byteorder.h before asm/msgbuf.h,
__BIG_ENDIAN is defined during kernel builds and msgctl_stat() now writes
the high word first.  Existing binaries calling msgctl(IPC_STAT) on those
architectures will read zero or word-swapped timestamps.

To unify only the five legacy big-endian arch headers without breaking
existing asm-generic targets, this branch should not match
defined(__BIG_ENDIAN).

[Severity: Critical]
Can testing bare defined(__BIG_ENDIAN) also break 32-bit little-endian
userspace?

Userspace C libraries such as glibc and musl define both __LITTLE_ENDIAN
and __BIG_ENDIAN in endian.h (pulled in by sys/types.h).  Any 32-bit
little-endian program (for example on i386) that includes sys/types.h
before linux/msg.h will take this #elif branch and expect msg_*time_high.

Meanwhile, the 32-bit little-endian kernel only defines __LITTLE_ENDIAN,
so msgctl_stat() still writes msg_*time first and userspace reads
word-swapped timestamps from msgctl(IPC_STAT).

Other uapi headers such as include/uapi/linux/aio_abi.h avoid this by
checking defined(__BYTE_ORDER) ? __BYTE_ORDER =3D=3D __BIG_ENDIAN :
defined(__BIG_ENDIAN).

[Severity: High]
Will testing __BIG_ENDIAN without including asm/byteorder.h make the
layout of struct msqid64_ds depend on header include order?

Neither this header nor uapi/linux/msg.h includes asm/byteorder.h, and
compilers do not predefine __BIG_ENDIAN.  On unlisted 32-bit big-endian
targets (such as m68k or openrisc), including linux/msg.h directly leaves
__BIG_ENDIAN undefined and selects the #else branch.

A translation unit (or ipc/msg.c in the kernel) that pulls in
asm/byteorder.h or endian.h first selects the #elif branch, causing silent
layout mismatches.  If __BIG_ENDIAN is tested here, this header needs to
include asm/byteorder.h as include/uapi/linux/aio_abi.h does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230446.2286=
4-1-deller@kernel.org?part=3D1
