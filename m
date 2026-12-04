Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369188;
	b=zureW1+rsbgCZnqZ8YynODJYcBjodbQ0t0UxtKXrt2pCnEGTtjH+RnRUIf4oYiVKk/1K
	 HULNIA/HqTfLrj1vImLeUNX2LyCQJylqCtWeEq0aYqCZIpm4WSU5rHcprCicPBsBIqY0b
	 rYxr5MKj0lOL/EmEN6D/bs44Hy8eKmCaDFX0HJ+dryKcOs9xUnhqP1DYxEzuaMDg91/xm
	 8g2PrLM3V+oLZnKmCocN2ZU8UINw/EuMAmgvperwE38/B91J/kslMx/EyCuT64I0knCwY
	 HjWanHthVdRaYDyw5PgvQx4UGIDPVp3yZ5NQiXh3RDVLjaHICMFHI3IPHHhhN7FMr1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369188;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=b2YzTkWuF5CHgakjSFFZ/FSnbqNqF4s15xpysGHaHy7XjsfTv8CAUcHrHLn+aRjs/040
	 RDKw2u/AURhzfUAJGxw9Mf7mwmno/PvQJxzIATGMZtDDWbqCon6BU/cv8/sPnUyuCx6Cu
	 s3Xyn+vjbFb93H5qNW4yQEqzMy1O8NNp98w3Ul3ZcZb9t6DSYfSHci8OH9s5wPEjHgSOJ
	 F9gaQ+eOQJp93gVmbPO5WZlEaZE9uw9NMUtc22xrSdtLmXwAIyD7q/OEcwfCbmheDUohr
	 ckTM44be3ruZVZ4Fk1f4ThuMOIBi9jI8S1ve+5pNlg86bLKEC8qRVljovBJgIFBWZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BB1606A338;
	Fri,  4 Dec 2026 07:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BB1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=IbnXwTgrjIf6huwGG/iyv9hcmc+zXmtg/kd5AkMWehU9iUi9cTgTjtz4gem++3uL10+aHa
	3MmLgnlF8irMPlDV8E+vgkT8iEOp9ORx9d1bYvPPKh3S9mU11ta2yR+dcKpz7hnt8LxdY7
	7PGiLQ2lhp3keOTRU/9hyN8uVl63BkSMRYJfyNmn9BOpEgu22Tcbr3AMNntvsnxSIDdfiX
	t6ZL56wlyoZ9dzzgwPtq1SDD6mSNo5+A77QDDvMsfXQjltLAGcwflXuegUhoTFIV5c7nC3
	qAqHOca447Qy6qGWeYNNbHdcXbEi7n6dd/id3mbkriroOMYaDg4dZ3lYICdlIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=tRfluqQ4D/1fTveGylFyA0fpnrnbstwlWnz2OXuA74u0VpgfXrBA/JaHCmygWurmqxoo0U
	S+t1STlsQvl034AQ==
Date: Fri, 04 Dec 2026 08:26:08 +0100
Subject: [PATCH 2/3] x86/vdso: Drop the include of asm/vdso/clocksource.h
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
Message-Id: <20261204-vdso-asm-clocksource-v1-2-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=626;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tWqHvujf/eSmKDUhUIVHH9CHCj0pm51250vWUOWWIj0=;
 b=3sMONXsRh/v5k5OxmdDGshy2l6X37OE2x9ps4udXptSoMManO4AnK8mPDUiU/kIFMi87vqQZh
 LuYOw78xmwtCX8jwHwoo1CJatYJrFogNtqGJuBqEa1UwghDrSdOgGyt
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/x86/include/asm/clocksource.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocksource.h
index dc9dc7b3911a..70f0981d212c 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
 
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
 
 static inline bool vclock_was_used(int vclock)

-- 
2.56.1

