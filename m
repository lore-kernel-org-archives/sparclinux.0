Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376529;
	b=wqrOVkkMTtH0H02nNSHEMZU0XT00BSDCvgjjo/YmW9kjlZsU9F1eYthNdMI1EjRO50Hv
	 eEjYJenkB6oR3+L56hQv10FsF5P4zcStHcdo9y2YRKg4nNvCFiLWljFzQtEXPnom+5Yem
	 eoanlSQyz1oZsc42oLnm8I+8OQBhX/ISnB2u7bUKcigy1vuqHki2JK3pvcjwoyFMP+WYY
	 JuECZnvOLqmxx3fVlxaEGkPSOPNP2FAfYal88uosAacwxb1f+4SaGrAPw/5/lexyL8Unv
	 X/D9EHL+j9Zkrwtn88FlJxlzJLrl4JesOBIZxHXen99dqgz2BEGEVRbQevRd1NS4jsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5OcbRL5LsTip2TzuLgQN0pZel6PETohctRoIqHmaY0s=;
	b=OqT4F8RGF3M855zp5yxrC8lJ6jLcLZcE+WU5CxU7V1+NZ5bKIzEFjCElX714E1makSOw
	 ovpV1sBRqIuFwCqUty50XOUSSR+n1OKDz3jvs6xsRGhYwb6lasAkAe+JsSACpF67lYEF/
	 1HvAYgmQ25dvMLZciGyZD3EHjSXK6gmQxIr1+neIXuXs/Xrotl9Q4MUpu2Fi2GRW6msPV
	 toZ0xmMJVqRL+Y6iX7eeQeEaB42lmlied7qh4mJetHCJv3DmGhfw6rhg3RFDunRbu4ns6
	 mFCkRET1nLm/ORIE05yzajnQl2JnPcuOSFFjxQ2P3HwbwRAFCZWySX8q/HThCMoVuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtROi1AP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C31606A31D
	for <sparclinux@vger.kernel.org>; Tue, 15 Dec 2026 23:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtROi1AP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED521F00936;
	Tue, 15 Dec 2026 23:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376529;
	bh=5OcbRL5LsTip2TzuLgQN0pZel6PETohctRoIqHmaY0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gtROi1AP3A2T1tTV/n4Y0ySbg/DITMMezFBOIRocksCudnhLdBNBAW5RPoHD4HHw6
	 J03Rs0m2/8Mo2TlIv0K3SuwynkxSs9u85iE7PzajXn4YLXiYQIZunZgDU+ZdXzGSaX
	 pn7quHFzzj4mwnP+YCpD9GQgDUGmDG+izdlfl7URWdS8VS4VFSRB/9gVzmcTbphAsE
	 N+hqaU7LX+KFDje/NWJSm3BMxN6JttHWzkzfiV53xN9Hp1J+6KFMZaOqwo5MSNM5Dh
	 aOwjgixsqO3M0K6ZaH70yyJxLz+ws+mBAk68eYnj9nutEg/PakRZrAYtuN2VZCEXS1
	 Gt6ld1StUopzQ==
Message-ID: <sashiko-outbox-271579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] sparc: Use generic uapi/asm/msgbuf.h header file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261215230446.22864-5-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-5-deller@kernel.org>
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
Date: Tue, 15 Dec 2026 23:15:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] uapi: generic msgbuf.h bare __BIG_ENDIAN check breaks
  32-bit ABI
- [Low] sparc: uapi struct msqid64_ds renames __unused1/__unused2 fields
--

commit 59f9a83d06776fff1cb56b076d11223806bb7b7f
Author: Helge Deller <deller@gmx.de>

sparc: Use generic uapi/asm/msgbuf.h header file

This commit removes arch/sparc/include/uapi/asm/msgbuf.h so that sparc
falls back to include/uapi/asm-generic/msgbuf.h.

> diff --git a/arch/sparc/include/uapi/asm/msgbuf.h b/arch/sparc/include/ua=
pi/asm/msgbuf.h
> deleted file mode 100644
> index 0954552da188a..0000000000000
> --- a/arch/sparc/include/uapi/asm/msgbuf.h
> +++ /dev/null
> @@ -1,37 +0,0 @@

[ ... ]

> -struct msqid64_ds {
> -	struct ipc64_perm msg_perm;
> -#if defined(__sparc__) && defined(__arch64__)
> -	long msg_stime;			/* last msgsnd time */
> -	long msg_rtime;			/* last msgrcv time */
> -	long msg_ctime;			/* last change time */
> -#else
> -	unsigned long msg_stime_high;
> -	unsigned long msg_stime;	/* last msgsnd time */
> -	unsigned long msg_rtime_high;
> -	unsigned long msg_rtime;	/* last msgrcv time */
> -	unsigned long msg_ctime_high;
> -	unsigned long msg_ctime;	/* last change time */
> -#endif

[Severity: Critical]
Does the generic header that this commit relies on break the 32-bit
struct msqid64_ds ABI on other architectures?

Earlier in this series, commit "uapi: Fix struct msqid64_ds for
big-endian architectures" added a bare defined(__BIG_ENDIAN) check in
include/uapi/asm-generic/msgbuf.h:

include/uapi/asm-generic/msgbuf.h:struct msqid64_ds {
    ...
#elif defined(__BIG_ENDIAN) || \
      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
      defined(__PPC__)      || defined(__powerpc__)	|| \
      defined(__sparc__)    || defined(__hppa__)
	unsigned long	msg_stime_high; /* last msgsnd time */
	unsigned long	msg_stime;
    ...
}

On 32-bit little-endian userspace, glibc and musl endian.h (included by
sys/types.h) define both __LITTLE_ENDIAN and __BIG_ENDIAN.  Including
endian.h before linux/msg.h takes the big-endian branch and silently
swaps msg_*time_high and msg_*time across msgctl().

Existing 32-bit big-endian users of the generic header (such as m68k and
openrisc) expect msg_stime before msg_stime_high, matching struct
compat_msqid64_ds.  Because msgbuf.h does not include asm/byteorder.h,
defined(__BIG_ENDIAN) flips their ABI depending on include order.

Dropping bare defined(__BIG_ENDIAN) in favor of the explicit architecture
macros would avoid both regressions.

[ ... ]

> -	unsigned long  __unused1;
> -	unsigned long  __unused2;
> -};
> -#endif /* _SPARC_MSGBUF_H */

[Severity: Low]
Can removing this header break sparc userspace code that compiles
directly against linux/msg.h or asm/msgbuf.h?

include/uapi/asm-generic/msgbuf.h names the trailing padding fields
__unused4 and __unused5 (under __ASM_GENERIC_MSGBUF_H) instead of
__unused1 and __unused2 (under _SPARC_MSGBUF_H).  Code referencing those
members will fail to build, and the commit message does not mention this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230446.2286=
4-1-deller@kernel.org?part=3D4
