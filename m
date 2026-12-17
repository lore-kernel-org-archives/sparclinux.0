Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540727;
	b=4SYvBnLOR0oNiSAeIoEJJNqEpcFDoOivFocwezHSx71dgTUeYeYhk540hXJBv1KGVuDm
	 EF0Rv9u6r2HHmlreGPVm1lwEgoSw2XTREXk4IUzJzeH2N82duTlDkHaHggMytwi2if5X5
	 w6QkUCJk2RoRbmlE65wvdPOWgUEVX2fqNySJIXD6etmILC7BjEiu7mfSHAPAtc0EgzJnJ
	 mpq3ejUa8CfZ1Sra1L0rviaoEhc7uKz9cFPjeaCCR/6GnZZZ1/2q8BhD6Li9yVbW0FP9N
	 NoUHDVYIY7LN2JpYVLVirc3HsHeMOzc2WzT7+FsXInwBDo0gTAN91Qi9vZ+EBm3eg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jr7qkmQkPngIP7mo3g0VxLHXPCuKFYhOt7aZ5dO01gU=;
	b=Dw4obDvKj2HY/N5JsICbhty/BD8m46MK+f70tTVroboUhIwPjdq2REw/hkHh9zJBPUyX
	 kYoOsfa89M18+4ugASorlFLSi9rsJLe6Z9tOOp+MNxDEvYLQjALEmjdWJ+4Cow1KJJD1s
	 ZlpTPqWBEqMlSOkahCEfmxbqVWUtGpKqbe+xN97JznNWwgIFlh4NkklCs870RJrojdy+H
	 m62eP228YJiJ24sxFP2QqjVDVoXjrLJscOIkzMnBVB4DGe0g/6GPLR8wtX3Tn/ibxZVn9
	 MLgShsg3fh+0Drn71L3SMhhajigi8iG+gvjphaj/xFwt6HE9LGuw8U9EPcrktum8KqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtkPWasp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11A1606A31D
	for <sparclinux@vger.kernel.org>; Thu, 17 Dec 2026 20:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtkPWasp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B776F1F000D9;
	Thu, 17 Dec 2026 20:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540726;
	bh=Jr7qkmQkPngIP7mo3g0VxLHXPCuKFYhOt7aZ5dO01gU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AtkPWaspTI8B5RQOqZGITpSBPIejlYO2eESgIQP9Zz1t5bZmZIkbnn/UvuGoSMc/D
	 wXOZYWMwuofsk1jMIvc8EDWp0hIDl/8e2iPVNoNu3lkKUMbG2u1MJoouuG681RqJRq
	 1sAJf/eCs1KT63zlL8RaSplkj3l97Vgez7FkrQact6LCT7hetWzwA9Fn6EdWazsBbF
	 YvrUagkIIId7oGMRkehsY1WZfcO2/gHzoUoKDWyiJ+TxI0VxTetpkkn8aL+nxShUY/
	 jUouRQZFtsAa1lnhMnUGJ+R3u0z+2IuMhXvK5KD8Vkf2CXZKgvnXdVMQwYVcy0DHIq
	 DkDH39RQgm8Ew==
Message-ID: <sashiko-outbox-276204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>, sparclinux@vger.kernel.org
In-Reply-To: <20261217203946.4540-2-deller@kernel.org>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org>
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
Date: Thu, 17 Dec 2026 20:52:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] uapi: defined(__mips64) in asm-generic/msgbuf.h breaks MIPS n32
  ABI
- [Low] uapi: asm-generic/msgbuf.h renames parisc and sparc __unused1/2
  fields
--

commit f478a166be09abfb35275b0f050f84469fe2acff
Author: Helge Deller <deller@gmx.de>

uapi: Fix struct msqid64_ds for big-endian architectures

This commit updates struct msqid64_ds in include/uapi/asm-generic/msgbuf.h
to add the high/low 32-bit timestamp layout used by several big-endian
architectures and switches the struct fields to __kernel_long_t and
__kernel_ulong_t.

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic=
/msgbuf.h
> index 6504d7b741cea..fedbce3e6737a 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,17 @@
[ ... ]
> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even thou=
gh
> + *   __BITS_PER_LONG =3D=3D 32
[ ... ]
> @@ -25,25 +29,34 @@
> =20
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG =3D=3D 64
> -	long		 msg_stime;	/* last msgsnd time */
> -	long		 msg_rtime;	/* last msgrcv time */
> -	long		 msg_ctime;	/* last change time */
> +#if (__BITS_PER_LONG =3D=3D 64) || defined(__mips64) || defined(__x86_64=
__)
> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> +	__kernel_long_t msg_ctime;	/* last change time */

[Severity: High]
Does checking defined(__mips64) break the MIPS n32 ABI once MIPS switches
to this generic header?

Unlike x86 x32, arch/mips/include/uapi/asm/posix_types.h does not override
__kernel_long_t, so MIPS n32 inherits 32-bit long from
asm-generic/posix_types.h.  The new MIPS n32 comment is therefore
inaccurate, and this branch produces a 76-byte struct without *_high fields.

On MIPS n32, msgctl() calls compat_sys_old_msgctl(), which uses the
88-byte struct compat_msqid64_ds with six 32-bit timestamp words.
copy_compat_msqid_to_user() then overflows the caller's 76-byte buffer by
12 bytes on IPC_STAT, and IPC_SET reads msg_qbytes from __unused4.

Dropping || defined(__mips64) and updating the comment lets MIPS n64 use
__BITS_PER_LONG =3D=3D 64 while MIPS n32 falls through to the paired 32-bit
branches that match struct compat_msqid64_ds.

> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
[ ... ]
> -	unsigned long	 __unused4;
> -	unsigned long	 __unused5;
> +	__kernel_ulong_t __unused4;
> +	__kernel_ulong_t __unused5;

[Severity: Low]
Will switching parisc and sparc to this generic header break UAPI source
compatibility by renaming __unused1 and __unused2?

Both arch/parisc/include/uapi/asm/msgbuf.h and
arch/sparc/include/uapi/asm/msgbuf.h export those trailing padding fields
as __unused1 and __unused2 on both 32-bit and 64-bit targets.

Renaming them to __unused4 and __unused5 breaks compilation of userspace
code referencing those names, and affects 64-bit parisc and sparc despite
the commit message stating 64-bit architectures are unaffected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217203946.4540=
-1-deller@kernel.org?part=3D1
