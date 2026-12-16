Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457841;
	b=WagJtqd0vRpgY5GTTF5q/4nK5mtKgww6ikqw7Rcjpmo8gIA2qFWG2uuDYfeLTMsTzkL+
	 GXhwTNCedf1RfUr9WoSxoddlKWq2ibAOGbuzTDHQU+iq+y7XDlxvfSH8U+APgme9dEswb
	 wqa893P0rWozOllGlNwa7PSSrOyF7UrW/r3i8c6JIoh2tSUo/6yzdL2vREaM6x6yhPuJo
	 640nFUYNWGcpcn6W69evJnnlDZJFy5hLTxdefRp5+GUIIbfGKv1TV7TIA7pT4I/WUBSvh
	 gyM9/x+7MFD3JEwXltuR9GXzroP0VWY52F91zFmlPWv9dksVfRgmzTp3VhQnsm2Ly+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IRBdyoh4t+Afmy9Cun2apHDxuvRyxw4M8W6Xkmf/MY8=;
	b=oEIH3+n0Gn+LejTQROKOKmgkgjaMUEoPAMoEr+jbGarwzZrO4mt0iComjm/dD+HDIkSO
	 jjiCAChFKaLXD9X65RUPUK69f3lL5MVh45lH7X74PcmHhxvCUDiLhr2Qg48LuCJlN4L6Y
	 azqyfeF1bmx5HydDuPjk/++ue3sms1Kxeq7xxJ0KIRTks3J5tt3ubCCQz5rhA1jBnBpsO
	 g/3DpKRQ29HdUYsyXRcSCQFKGyM4BGHR4mVFs3pEK8T3YA2f0rlBMnyrMuBM2hOcW9OnR
	 xdQHMut/SDMamYzGwh3dvW/2lQMtqPBxobdZ/f+zhqNbTLMvA2GBIyH0cwXeRN8u+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNoRxYJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49C5606A339
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 21:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNoRxYJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F1B1F00936;
	Wed, 16 Dec 2026 21:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457840;
	bh=IRBdyoh4t+Afmy9Cun2apHDxuvRyxw4M8W6Xkmf/MY8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QNoRxYJD332eI5G83QD05/kT/VXRaWeN/LE8Mqgbc3rnBcZK8JP5i2EcNeToQjAkn
	 yt967WjElFyy+YjI3oQ+pomwa9YT2qGTKl46WuKj/3xjviB/Chk9ykqViUdwNdGduN
	 WS5186J2J6N7oHjY6rdzhTkEynK39d2uRHEJHnVE2r+cTwVaUB/UqV6N7HhkwaihRZ
	 vFx9SXRDU8Q/8AdDXuByhKd87/YBAEHzApLv3VUOcH/ljW+kCq9biLkVjG6I9Nud0o
	 Yispq3kZJXRuGmo1oANDVuLHrP7SvSF9OX36KCJmFGc2mGcl8/QVkZUsnRofKTPSPm
	 FKSDVEZYDOzkA==
Message-ID: <sashiko-outbox-274022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] mips: Use generic uapi/asm/msgbuf.h header file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>, sparclinux@vger.kernel.org
In-Reply-To: <20261216213059.23508-7-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-7-deller@kernel.org>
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
Date: Wed, 16 Dec 2026 21:50:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mips: undisclosed n32 UAPI msqid64_ds layout change in commit
  message
--

commit e333e4fbe6096d8c92d8f6dd2feb2e273d7b93c3
Author: Helge Deller <deller@gmx.de>

> mips: Use generic uapi/asm/msgbuf.h header file
>
> The generic header now handles the big-endian case correctly.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: linux-mips@vger.kernel.org

[Severity: Low]
Should the commit message also note the MIPS n32 UAPI layout change to
struct msqid64_ds?

The deleted arch/mips/include/uapi/asm/msgbuf.h gated the 64-bit layout on
defined(__mips64), which is true on MIPS n32 even though sizeof(long) is 4,
giving a 76-byte struct with three signed long timestamps.  The generic
header checks __BITS_PER_LONG =3D=3D 64, which is false on n32.

As a result, MIPS n32 switches to the 88-byte layout with six unsigned long
timestamp fields, shifting msg_cbytes through __unused5 by 12 bytes.  This
aligns the UAPI header with struct compat_msqid64_ds used by
compat_sys_old_msgctl, but changes the compiled layout for n32 userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216213059.2350=
8-1-deller@kernel.org?part=3D6
