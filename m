Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633677;
	b=ELrAnbGiuKH73pM9xVBieEvxDJFl/8pw153BwwTxtDi6SQQZLgD/cAVq1+/eN/9pCmw0
	 WxQaimz/Foz0KY7xvhzrovXibKebDJOVZpxwDTVdhevEIqJqeRghPWLUuT7mZ9sm4P9iY
	 15a6vU7RAIQ2IgASWMEsIVUxonjoJr2mrIamujMDyvaCyi+RSZ/UOVShHYCNbFiEIwt6J
	 TEv5oKQnqV9l6hQsUcVEAz0r2uSLGTEqA5zdnKAYDUMHdfeCOzg7xAyjM18WqNGTqpPNl
	 Z11g/anWT1H5ITKTC8gS7Frcq9rEYgJLOmjvkAJfumGjEncuuJ4Jm33fVrrNl7IePhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633677;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=ONNsk0V28T6Kaf7/6Yp/a8fNSYnfTUBN17p5713uYhc9igXdIEl7ATIo8jxD12Rz16NU
	 H7/2XLVMOT1VcZW3AxsCyvCtZovUVu5WubLw8DjNk0IAQ2VoAw/1FzbV8zGh6Inr9T9f2
	 PoeI6IbhOZZuxvalG29P7hcHt5LL/gI5N/gZRjHZYIpXfmsd5qPva0kNZ1qWmU3oje3r3
	 QrfaDzuda5uRcAyq+nVyTdh4I/B+WZyRd8uK4vl0o6mveEkgi1wXek3G1G5n2sVCaNI/m
	 09MaOI738UZn8Clape51z85MwpEnnmbP3R4xyBAWaep7T2n3JNdcA0NTBxCYk8lMbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468B1606A324;
	Mon,  7 Dec 2026 08:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468B1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=TO0EmlOrak7xp2MzOMrBSs5uZI/aTINyBiiD+53mSScOSlOiOnZBlL3EuhQEYG4UhDdg9K
	X5FTXidabP4yvjvg8ArbwVsRvzq6SJSihF6cXfymh7sGO+M3A582zUHUt1Vd3Im8RUVmfG
	TOHmCMH6GvrbUOwebRIr8fRlwvwOoufP/+JKzngbRsggk9CaRfjj0INrTYYkDQLGbXzvRi
	XsDBCjb1kRZScBnSjDl98DheevJR5B/5metZs3JPo35duVfXniOyEttBB1uDsM6ZY6HRhd
	+vXRkiO3WNc0aVBSp63FS6XXOjmIjIxkI+bo2Do57ojKg370KIaD8K3oq+28QQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=lAuJFsWCYoJZe2opg78Fhmu29zXt9hEIRfW3t1ePp9MpJbuQxgPZgNQrc+GUeihrEI/0le
	yzTfR+nn4I0rbkAA==
Date: Mon, 07 Dec 2026 09:54:21 +0100
Subject: [PATCH v2 2/4] x86/vdso: Drop the inclusion of
 asm/vdso/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=689;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=3RAP2xIRoMOitNJiQ/PWG0RPhPbv9zhUwuwhtnBbCFw=;
 b=/Sl09fz7Ij7VREMCHSkmyvRrhZWY6/dhWmvXLohFvGtOY75Lbe77pV1zRfL/z+uYAjM4qTWar
 MFmiLTBXRHpAQSuGQaNcfLH0m/NYUDpo4z8EDIiW+Pip4CWxDaZLgUJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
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

