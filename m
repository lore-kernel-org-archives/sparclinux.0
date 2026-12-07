Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633676;
	b=41UeWN/CFftqoqZf5sTSwL10tB9qsEEDITxwn+7Il4hI9val6LHG9PFUEYgVdacskJm7
	 VS9hIwerh0tj+zsylBs9ZRsmCbYqZr7iQdmznsqCHOAqqZzecOVMixYx9ekW72zPbKssg
	 Ke0YITqqm0o4VYSqSBrFdnx0zdMR8EhsCD7qctT2Bc2ZMxaSKMTWeAc4hLEIe3OJhkwV3
	 6+3uz5AUGcEelRUwmy4oalWK4Lm5YsAPVlawNvVMp6epmlEOIhT1gNBz2sbhSTW39dS/s
	 h1yAaZq78uG4g90Zo1hVoR2D4RRJudoXTf7DsY/MrZzGhRTBYz+fLmr5ZSIbPFCVXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633676;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=4KcDfodtfMf2v+hgXoegMKRjyrEFpXDnOo1piHi8+7dvm1AHeMMAHQZ+6o8fD4zpTCMn
	 tI+jRnPkRelwfCpx1alkZImm+Qx+DWTgzZAQYvGLWeHuFJZtYT6ojXoIQFPW6q1u8RsEr
	 yZ2ZME5tQXu9ENLvTorv2rvMFOkH37EpBvI5zkw8ZPEnTpXnfFvzJhWgiop+xB/3plFgG
	 vbOrGLodiBeSE3CIoMZ5yBrab/p4JtjeJiqZ6rTWwhy7hL74aoMnkRwYojuTNGW/MSFuE
	 CwwfCL5vqVkENFfXFbE6dkKFdVVNDYMuRKioS+fXW4IQ+MgXL2B4LrEA5rlYMRYjknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52D2606A31F;
	Mon,  7 Dec 2026 08:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=gpp5s2nDqqvuXCqLCBtXIQHbF20HlbwgpE2Y6CZ1twsTmE/7p41maa8j6f719AE5Kr4Fpm
	tjj0+NRwMdD1nPdKZv9IrDFxDGT3Jhxt6mqm9TIEDPmb0EED38+k8EX1I0NYtmnYUhHJOP
	yvoJQfIN/E41uV+N3slBvw4J6ZXU+/7NjBnu2eLLnpcnHT7rt6/sonWvxmgcKG1PaP9QA2
	fKpGB19ffXv182LoKoK+fKBMVoy6Ns6HUmNADRTYbfi/lQhlY6Vc+jhDlgdgXwZkgxGaCg
	TEhIwV6cpXLrdJ4YlsgaJmsAO0p8+sMosDOToUW3o8LtbTJnAz9R3ZYf4t8e+g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=NC98ej4YW+vKzgofKcEZVq1ZgaWFLEraIU/3Kf+F4E2jEp8K+5TgSOPA8HIzLXEliX5trC
	oJSNRW/bORNnHrBQ==
Subject: [PATCH v2 0/4] clocksource: Drop the inclusion of
 asm/clocksource.h
Date: Mon, 07 Dec 2026 09:54:19 +0100
Message-Id: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU07mAZdeQ/DAtupTMSWtNBgC
 He3krhz+V7y318hUWRKcKlWiJQ5cfAF8FCB6Tv/IMG2MKBErVDWItsURJdewgzBPFOYoyEhtXZ
 no9CitFCmYyTHy569tYV7TlOI7/0lq6/9BU//g1kJKbTrqKm1w0bfrwP7eYrB83K0BO22bR9w2
 s63vAAAAA==
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=1953;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=EJE7Hp0Zs4E9OtpjG0d2WLeLidLniaLUVkhWAs/ypp4=;
 b=ov3Jc3eSQWEbTWaEpe1CaWuAAabA6AGVxFERRjiWPNHqRZ8wVGVRBWkfaZkBA8Ve+w9db5F85
 2V2OQ5MIYCABfyKCykNOO65qw3ICNchlXgBiHks/zey8HKXSIQiAqYU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
includes this header all other architectures are force to provide it.
But on x86 all users of the header already include it explicitly,
making the inclusion from linux/clocksource.h unnecessary.

Drop the inclusion of asm/clocksource.h from linux/clocksource.h.

Also remove all the now unused architecture-specific files.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Changes in v2:
- Avoid build breakage for hyperv_timer.c with a new commit.
- Pick up Reviewed-by from Christophe.
- Link to v1: https://patch.msgid.link/20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de

---
Thomas Weißschuh (4):
      MIPS: vdso: Drop the inclusion of asm/clocksource.h
      x86/vdso: Drop the inclusion of asm/vdso/clocksource.h
      clocksource: hyper-v: Explicitly include asm/clocksource.h
      clocksource: Drop the inclusion of asm/clocksource.h

 arch/arm/include/asm/clocksource.h        |  7 -------
 arch/arm64/include/asm/clocksource.h      |  7 -------
 arch/csky/include/asm/clocksource.h       |  8 --------
 arch/loongarch/include/asm/clocksource.h  | 12 ------------
 arch/mips/include/asm/clocksource.h       | 11 -----------
 arch/mips/include/asm/vdso/gettimeofday.h |  1 -
 arch/powerpc/include/asm/clocksource.h    |  7 -------
 arch/riscv/include/asm/clocksource.h      |  7 -------
 arch/s390/include/asm/clocksource.h       |  7 -------
 arch/sparc/include/asm/clocksource.h      |  8 --------
 arch/x86/include/asm/clocksource.h        |  2 --
 drivers/clocksource/hyperv_timer.c        |  1 +
 include/linux/clocksource.h               |  4 ----
 13 files changed, 1 insertion(+), 81 deletions(-)
---
base-commit: 58729932fae6f6c2c326b82f4cf1ad5489a7ff96
change-id: 20261203-vdso-asm-clocksource-066f9c12d20d

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

