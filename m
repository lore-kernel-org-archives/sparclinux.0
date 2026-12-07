Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633677;
	b=CaLOaXZVH+qQvjGHObAWFfayq7HI5Kp/nCumonNewPfepZL0Ycb/BIwzloLqwsu6oeBy
	 aNmaTL1/2Izi+ji1g2RQto19FFHOd0ltjA6aGwksCia6JcQNRiO5F+h24vJZy8jJdBs8+
	 pDJKTyS/j3pAAQwmeoaATZ8JZAKBAeKMNZli7460iNeJwdKgLdbiV0uVwahSJVVOxjZD/
	 Ha5shDgliuGorYT+3iGEpkXveVtVxTceyBaoc+JR4DKAXlEWEsR3raaBij0X5uPmgVoPt
	 6oEX7l+I2tio4ZRDY0tUznCRhUc250iNvrvlGzcwKgchK3QRgsljl4AU/kSNI3Aj/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633677;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=GBUYJBJbyRiYOH1qu67KicYg/y43WuVtU0QOCPwfi8E=;
	b=Rz5y0F8nBEeDknY4+w5i1R8ukxUr6fiK+iWjbCFiWIeRnvhd4x87l1Cxm3+YVophN2IM
	 rNMX7vIU01X4XZFdUbHPrKbOtk1F2W50tXJpdZm9T18Az1jjTnla507Vx6i86vfvHA+uK
	 prVGKovWqFFoZPPeQMDHOqKYPRk/5uq6oV44zGax9HHlijxRWAp234WsSPR4KlbFgVfcV
	 Jdhs+n/c6tYEbzh6AaVmbD+qi6yGz9THSBMyJZzDA/OSw/xe84GnnqlmcD5hN4J+S/U70
	 YTfExHFR4OgVpYF8ImOA2ijuLJU3NIkZn/3JkMimispOgiYC1oKNW9hf0Tr7nWnz77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uz61KBau;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wQZy3goU;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B3606A337;
	Mon,  7 Dec 2026 08:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uz61KBau;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wQZy3goU
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GBUYJBJbyRiYOH1qu67KicYg/y43WuVtU0QOCPwfi8E=;
	b=Uz61KBaufsk4oRs26mouS4ZltthFYYr5I3SE1di7NGm5CBhhHuIs9HvXTyZlZmhds+g7DI
	ocSEksiqpIBXnr2UshJ1GSGSV2lz9TBINYiB8PU5nlGX0i430whOBQf7kn2z15fdNMfxmf
	Y+m06OHJTT8nZyicoKnINkhB3FQwy4cxSuIsFZza9Xz1qxHu8j1wN482NQCa3HkMkR85Wu
	i4QIAi6SwCzqz/V50zqB1qghlvRcuo+2ZapvADL3pQ44ojDueDSzbOF4aVBvWzWefRi6xC
	5rhUxoSi4aTFgsFQIU8YCLgf3oPslr2EGIt7vROHhM4NLiMdtZQU9jusvsloog==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GBUYJBJbyRiYOH1qu67KicYg/y43WuVtU0QOCPwfi8E=;
	b=wQZy3goU/oxPofAUgpoCGk+Dak1ugNuNpa2tuMuyoFZnFpD986eEukNeDBB71YRDhBZnbh
	Y/8JWlOd/hkT0NAQ==
Date: Mon, 07 Dec 2026 09:54:23 +0100
Subject: [PATCH v2 4/4] clocksource: Drop the inclusion of
 asm/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-4-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=5643;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=z4H3rfYSOyit4WjzliLyGCACoCpx5g15lw+vaZeIM5Y=;
 b=CeyFwj592nM81ly0ao3De9VuSJ602ub1wfKSsuCsDt0ZljcI1rfL3jnsIU45MpcJzyIhFaNnn
 XeGsX6ruivTCMp5ueU4LLUMS2mXQDVZQLyuZ3PyUn+QeoRC+kydS4yy
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
includes this header all other architectures are force to provide it.
But on x86 all users of the header already include it explicitly,
making the inclusion from linux/clocksource.h unnecessary.

Drop the inclusion of asm/clocksource.h from linux/clocksource.h.

Also remove all the now unused architecture-specific files.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

---
An alternative would be to have an empty asm-generic/clocksource.h.
But given that the header only exsits on x86 and all users are
architecture-specific, I went with this aproach.
---
 arch/arm/include/asm/clocksource.h       |  7 -------
 arch/arm64/include/asm/clocksource.h     |  7 -------
 arch/csky/include/asm/clocksource.h      |  8 --------
 arch/loongarch/include/asm/clocksource.h | 12 ------------
 arch/mips/include/asm/clocksource.h      | 11 -----------
 arch/powerpc/include/asm/clocksource.h   |  7 -------
 arch/riscv/include/asm/clocksource.h     |  7 -------
 arch/s390/include/asm/clocksource.h      |  7 -------
 arch/sparc/include/asm/clocksource.h     |  8 --------
 include/linux/clocksource.h              |  4 ----
 10 files changed, 78 deletions(-)

diff --git a/arch/arm/include/asm/clocksource.h b/arch/arm/include/asm/clocksource.h
deleted file mode 100644
index 13651c731a81..000000000000
--- a/arch/arm/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_CLOCKSOURCE_H */
diff --git a/arch/arm64/include/asm/clocksource.h b/arch/arm64/include/asm/clocksource.h
deleted file mode 100644
index 482185566b0c..000000000000
--- a/arch/arm64/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/csky/include/asm/clocksource.h b/arch/csky/include/asm/clocksource.h
deleted file mode 100644
index 54da0e49efa1..000000000000
--- a/arch/csky/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef __ASM_VDSO_CSKY_CLOCKSOURCE_H
-#define __ASM_VDSO_CSKY_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/loongarch/include/asm/clocksource.h b/arch/loongarch/include/asm/clocksource.h
deleted file mode 100644
index 58e64aa05d26..000000000000
--- a/arch/loongarch/include/asm/clocksource.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Author: Huacai Chen <chenhuacai@loongson.cn>
- * Copyright (C) 2020-2022 Loongson Technology Corporation Limited
- */
-
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/mips/include/asm/clocksource.h b/arch/mips/include/asm/clocksource.h
deleted file mode 100644
index 2f1ebbea3d72..000000000000
--- a/arch/mips/include/asm/clocksource.h
+++ /dev/null
@@ -1,11 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/*
- * Copyright (C) 2015 Imagination Technologies
- * Author: Alex Smith <alex.smith@imgtec.com>
- */
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/powerpc/include/asm/clocksource.h b/arch/powerpc/include/asm/clocksource.h
deleted file mode 100644
index 0a26ef13a34a..000000000000
--- a/arch/powerpc/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_POWERPC_CLOCKSOURCE_H
-#define _ASM_POWERPC_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_POWERPC_CLOCKSOURCE_H */
diff --git a/arch/riscv/include/asm/clocksource.h b/arch/riscv/include/asm/clocksource.h
deleted file mode 100644
index 482185566b0c..000000000000
--- a/arch/riscv/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/s390/include/asm/clocksource.h b/arch/s390/include/asm/clocksource.h
deleted file mode 100644
index 03434369fce4..000000000000
--- a/arch/s390/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/* s390-specific clocksource additions */
-
-#ifndef _ASM_S390_CLOCKSOURCE_H
-#define _ASM_S390_CLOCKSOURCE_H
-
-#endif /* _ASM_S390_CLOCKSOURCE_H */
diff --git a/arch/sparc/include/asm/clocksource.h b/arch/sparc/include/asm/clocksource.h
deleted file mode 100644
index 68303ad26eb2..000000000000
--- a/arch/sparc/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/*
- * Copyright (c) 2017 Oracle and/or its affiliates. All rights reserved.
- */
-
-#ifndef _ASM_SPARC_CLOCKSOURCE_H
-#define _ASM_SPARC_CLOCKSOURCE_H
-
-#endif /* _ASM_SPARC_CLOCKSOURCE_H */
diff --git a/include/linux/clocksource.h b/include/linux/clocksource.h
index 283d7297aa79..f5939229697c 100644
--- a/include/linux/clocksource.h
+++ b/include/linux/clocksource.h
@@ -25,10 +25,6 @@ struct clocksource_base;
 struct clocksource;
 struct module;
 
-#if defined(CONFIG_GENERIC_GETTIMEOFDAY)
-#include <asm/clocksource.h>
-#endif
-
 #include <vdso/clocksource.h>
 
 /**

-- 
2.56.1

