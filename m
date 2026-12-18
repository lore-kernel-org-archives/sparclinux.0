Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601207;
	b=RX4sozCL/zgXfEEUhHqMfFt3R0GYpWUdn9Mu6ghqWYpDrX7HJ7l/NmZgDtQPLJMpIqTt
	 5gY4mrvvFY1S8ns5TI1YeTsGvcVP4M3JUjqAaZNZIRT+XH5poeVua/DPSJAFqsyseoE/0
	 uX/mkpDUkQm5ptqlaNK/+c+YlQYVPBI1buOPvKvhzsv5Z8zF9MCGbZYt6NRX/8O3wsWnI
	 IB2+QbAC0bjyCkQcoV3EoZMeOafhNoMoQ9P/WR2jjaF6ZRkpits5o+5CPNeNB91Tb7Sqh
	 g26k41GwRtOiPWsvDmJo23jXaZ6dEyG4B1msQH/hZqyC3Wg8UjD1HS8mgiHFN/KmFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wpADabOxG3J60WXGcIciunounc2aUIusvWTTHjoR8GQ=;
	b=s7ktmdPiBfb+a6LQfIU9+JYTX6I/Fb5hFHnv5Emg/nFZxu85iOEkdAUht+GicvTggcIM
	 fEuwvy8VatQRjFUIMhZuSMQFjBnS0uiZ5BirdR6A8rpmsvG/MH6bkEdjKx3alQOFU5sGr
	 Nxl+QAXhJOTU1UR82CEND0soC5vYOIydw0ipTbn8ZiJgHGkwJOLjpW9dY6CHQ4el3JLlR
	 9CZJ2vw0694BEehXhayq0P0WSKy0jonaHw4sFUpU98pqW4ADxQ1cwzkMxfH4R7VQCm+pK
	 YBjdPzTWKjoqEEOY1Iy11lmfz+i1Mcq/wQcu98O3BY1arYtdlUEUyq8ZYByowThH0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcaAoUQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAA3606A32D
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 13:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcaAoUQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CCA01F000DD;
	Fri, 18 Dec 2026 13:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601207;
	bh=wpADabOxG3J60WXGcIciunounc2aUIusvWTTHjoR8GQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YcaAoUQlE5e78UF8ROi1v5Tzh2/XBun4n5h5vwLKNxGKS/VUkBB05WrdKJh2cfwcy
	 WvDKR3hlZbkYB/L6h9L5n4m/ku5KC6N0dnT4bXpwLnVZKfWxtbAm5hHDUdZKZYXx/J
	 DZPlwI1LQhnEnSKMHO75tXuywPbF3hcwnQQLsdNqt87FtkVw0agoxS+E+pE2f+aPIK
	 wojBdr/uw+8TekbB/E4Go0kTRQE5S1eEvWLQRmcCQGuKWbd1pq0xRx0/fK0/hpUUgO
	 yUdmqKNx4426KrAMvfmUsZ9iPvou9MdQmmCtSECu1VEgsc/XZI/Bxg/lPVyHeI1mVn
	 yp5QdJcplSrTQ==
Message-ID: <sashiko-outbox-277806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Helge Deller" <deller@kernel.org>, sparclinux@vger.kernel.org
In-Reply-To: <20261218130054.3105-7-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-7-deller@kernel.org>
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
Date: Fri, 18 Dec 2026 13:40:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mips: undisclosed MIPS N32 UAPI msqid64_ds layout change in
  commit message
--

commit ee1b09ef363dc33c52994e971a0e50a1c834d83c
Author: Helge Deller <deller@gmx.de>

> mips: Use generic uapi/asm/msgbuf.h header file
>
> The generic header now handles the big-endian case correctly.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: linux-mips@vger.kernel.org

[Severity: Low]
Should the commit message mention that this also changes the exported UAPI
struct msqid64_ds layout on MIPS N32?

The deleted header checked defined(__mips64), which matched N32 despite
__BITS_PER_LONG being 32 and exposed a 76-byte struct with three signed long
timestamps.  include/uapi/asm-generic/msgbuf.h checks __BITS_PER_LONG =3D=
=3D 64,
switching N32 to the 88-byte layout with six __kernel_ulong_t timestamps.

While this aligns the N32 UAPI header with struct compat_msqid64_ds used by
compat_sys_old_msgctl(), it changes the exported struct size, member offset=
s,
and timestamp types on MIPS N32 rather than being a no-op consolidation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218130054.3105=
-1-deller@kernel.org?part=3D6
