Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788515;
	b=vWKSy3DtXCWOBrm9dwYwSHIiBehaUiUEoWX8fTrTCtB5tjtOdRrK5VFL2bakAKdfn63h
	 p7y0iIxn+EO2+iVr6Va/va3jz0qYEu5xPJ09rO/HaDKHad3A3bThAr+0vt4PqvRBRPOhW
	 Jt+4ozrryn2+vrbtbLp76FOwekn2nhaMSMZC39utflLtvo7oyzwpB3hY+cHoh0f0XAGbF
	 qzbLLQvYo/WRkjvzxA94IpAjunHYIOXSZZ8EFeoQoR8lIHf8hACHc9fcpe2OkfPl4Eidw
	 f/0FXVF7/RY29n0Cn5jKZN6VzLjyztP+mcwsjCpQ8B0EreEkqWeNgdR76eHjLLeLKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DaRaOKfAkFQdOS46ks8kHrQ/tgl4X0d9ZMGMZW/ohaY=;
	b=XmsbWxSQyRWRg9F3Q2D/CbInGqr29uff/I3rWEIHuxLoj97l0985jMJiAwvEPdjU9Phr
	 CfpHlNSlqwcVuN0+0DDzkfTfVud0+91Hq18076kmjB5Ac3NYLkkW3/QbSlaksOcLBFU7b
	 RprPA1NBJmLx0xQ0PKrQXb8Fl3nRnvE3ll3jFZELyKYshju8ZUKi36ybauaiF9s4xNCnn
	 VnmtKb4r9GcWSxr74D1B3BqoGd1+DCiexA0HDbDbfD3zluGBaMO4Ctk7TsBctfeAKPuVr
	 sLSSmd/fHBNyWne0QYUPJbsWYAirmu0G7QkJVwi1cj0ed6WwoGhF4b9gbewsCftcdLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+82HKNW;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D7F606A31D
	for <sparclinux@vger.kernel.org>; Wed,  9 Dec 2026 03:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+82HKNW
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so174259eec.1
        for <sparclinux@vger.kernel.org>; Tue, 08 Dec 2026 19:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788514; x=1797393314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DaRaOKfAkFQdOS46ks8kHrQ/tgl4X0d9ZMGMZW/ohaY=;
        b=W+82HKNWgtdBice9A1102AtJSdGJPWTl0tctSn9KWVNHu3dg+oNEhWTXNFQn11/Cvz
         OmSELE16nVvveYkdKNP1JMGp+oSDUsPhGohwQm6tKeMHpiDagmZhxfrMgJxAt7E3Yx61
         R/EsrO9j3u97lvRW5S6dxYRgjlGxvV2NsUO9cY9nSFOzjof3huf9MQ7B8CRiSsIy/Buk
         XpYUUHHKgbdiyYXB3h8/bbnuaglYOMfonJvzdJz7AD3tJredPFUcKKRtVOGsNK6qvBb9
         phZ5NRmk5/xBoaOs6H2NrjH2OqbuHyonBdasbqPo8GSl9dB7fmCjapjQrw+BnYvPuEmH
         hSRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788514; x=1797393314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DaRaOKfAkFQdOS46ks8kHrQ/tgl4X0d9ZMGMZW/ohaY=;
        b=TrKxP++HB1CXniT2Gh/ezdFcQPMIhBKPRL75DW6j8CItIZ99ZdZuAi51eNe+DUsawJ
         xT3K1lxeU3c5GD/iY3ywSsUDJRUBMfyq2eF1qwZC9is7WK6Z4c6DrBBgnOz09Y2cKE+B
         2jmyoxjhC6KQRsfwVNSiiVuYSTc4zs29Of/sN6z9COXdznwoCaeBSKOQr2A4TL1Q/65s
         M5CSSUUWCdAsRO7f5MsmhYpwKwekNBR+xdVrQNby+mjU+NV7SC93X7tWD+25l6eZbgLS
         vLhq/Ln1BOs7gK0ekZ0YrEqqDIxAMI4ztW5glaviTMReRXucl3iD3db5wDVV402PreKY
         jlTw==
X-Gm-Message-State: APuU4Z9rWI40is4LIYFU46x//MMm/YhO8hqUndwI04Awa79hkF9op10x
	0il03z7hl5YGdFipnvTuNijGh4URy6s99iTljGveZtSGm6GjXlvK43ED3BiuuTvWTWo=
X-Gm-Gg: AZFdTZfRKmSA0CDYGpv3QsMAVSYPBe80BFjJIVvlcRh9yrKpmysDVwNjibg/x5DeRrs
	B63sd0c6lXnTVppTKAZ1ayabxa1WhdrbzHaGRpRQGRXv4uGNirO/9P9a7Xc1pZNsRZU3bw85OwQ
	5tP/gT2HokOb0RkU+Jf8Y1YbLdgf+lE8XAEy8T8QqPesqv1XGT2z+fFagJEBKofrmMDIR/Favw2
	9up9L4MLSB+udrWk5Z3oGM+bbFSDxe0a0RdKJYN+Oxu2oprIkoBf/JIG6Uv4Z9Hag/gyXiG2W6v
	muIiPrmrgIOWCHZl0Lu6m9CwsR4+FhWASAuDGPyE3tSsZE/hErIGpedE5M/+NkzrHLvolgBodlQ
	pgevIvAiCTr6toQENo+qSylwBiJoVpuJyxO6l3oxf27pBmEYhU8rzVubByPSfA0ycv5Xd5THIJ2
	TLefwfl1Cs/QAnLO+EXQZbFFAEWEDnXhMXNHeibvM6ObozYPrbax1VWhlXVkFA/q0Ce/GVgbQ9i
	4LcVg1yuoWNdkzh35USTT/5kh1uAUiyN7alT14wPDGOS3CMzvncEGoZ8uDzz+uQPj0qKu5XxyTw
	G0w5R+HnkUOnd5g0ymOPE4miyS17H23rOHUqJTRyHaBX18AXEoTqeo6HKXPRd5AkKIqIS6ck58Q
	wFVUC+CdkvoEk0APLaoXLL5HI+N4b8wpZ2JwKaWAZxYSHw65NTQMKmUPEWDNIIjaKd8Xgp3z7Yj
	x6qY/8dm7BKTTwwniG1Wk=
X-Received: by 2002:a05:701b:4653:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5fe857c5cmr1044638c88.25.1796788514373;
        Tue, 08 Dec 2026 19:55:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm3272481c88.4.2026.12.08.19.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:55:14 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: sparclinux@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>
Subject: [PATCH] sparc: remove unused <asm/ecc.h> header
Date: Tue,  8 Dec 2026 19:55:03 -0800
Message-ID: <20261209035508.28448-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

arch/sparc/include/asm/ecc.h is unused, seemingly since at least
Linux 2.6.12-rc2. Remove it.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/sparc/include/asm/ecc.h | 123 -----------------------------------
 1 file changed, 123 deletions(-)
 delete mode 100644 arch/sparc/include/asm/ecc.h

diff --git a/arch/sparc/include/asm/ecc.h b/arch/sparc/include/asm/ecc.h
deleted file mode 100644
index 3d5edee36b4c..000000000000
--- a/arch/sparc/include/asm/ecc.h
+++ /dev/null
@@ -1,123 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * ecc.h: Definitions and defines for the external cache/memory
- *        controller on the sun4m.
- *
- * Copyright (C) 1995 David S. Miller (davem@caip.rutgers.edu)
- */
-
-#ifndef _SPARC_ECC_H
-#define _SPARC_ECC_H
-
-/* These registers are accessed through the SRMMU passthrough ASI 0x20 */
-#define ECC_ENABLE     0x00000000       /* ECC enable register */
-#define ECC_FSTATUS    0x00000008       /* ECC fault status register */
-#define ECC_FADDR      0x00000010       /* ECC fault address register */
-#define ECC_DIGNOSTIC  0x00000018       /* ECC diagnostics register */
-#define ECC_MBAENAB    0x00000020       /* MBus arbiter enable register */
-#define ECC_DMESG      0x00001000       /* Diagnostic message passing area */
-
-/* ECC MBus Arbiter Enable register:
- *
- * ----------------------------------------
- * |              |SBUS|MOD3|MOD2|MOD1|RSV|
- * ----------------------------------------
- *  31           5   4   3    2    1    0
- *
- * SBUS: Enable MBus Arbiter on the SBus 0=off 1=on
- * MOD3: Enable MBus Arbiter on MBus module 3  0=off 1=on
- * MOD2: Enable MBus Arbiter on MBus module 2  0=off 1=on
- * MOD1: Enable MBus Arbiter on MBus module 1  0=off 1=on
- */
-
-#define ECC_MBAE_SBUS     0x00000010
-#define ECC_MBAE_MOD3     0x00000008
-#define ECC_MBAE_MOD2     0x00000004
-#define ECC_MBAE_MOD1     0x00000002 
-
-/* ECC Fault Control Register layout:
- *
- * -----------------------------
- * |    RESV   | ECHECK | EINT |
- * -----------------------------
- *  31        2     1       0
- *
- * ECHECK:  Enable ECC checking.  0=off 1=on
- * EINT:  Enable Interrupts for correctable errors. 0=off 1=on
- */ 
-#define ECC_FCR_CHECK    0x00000002
-#define ECC_FCR_INTENAB  0x00000001
-
-/* ECC Fault Address Register Zero layout:
- *
- * -----------------------------------------------------
- * | MID | S | RSV |  VA   | BM |AT| C| SZ |TYP| PADDR |
- * -----------------------------------------------------
- *  31-28  27 26-22  21-14   13  12 11 10-8 7-4   3-0
- *
- * MID: ModuleID of the faulting processor. ie. who did it?
- * S: Supervisor/Privileged access? 0=no 1=yes
- * VA: Bits 19-12 of the virtual faulting address, these are the
- *     superset bits in the virtual cache and can be used for
- *     a flush operation if necessary.
- * BM: Boot mode? 0=no 1=yes  This is just like the SRMMU boot
- *     mode bit.
- * AT: Did this fault happen during an atomic instruction? 0=no
- *     1=yes.  This means either an 'ldstub' or 'swap' instruction
- *     was in progress (but not finished) when this fault happened.
- *     This indicated whether the bus was locked when the fault
- *     occurred.
- * C: Did the pte for this access indicate that it was cacheable?
- *    0=no 1=yes
- * SZ: The size of the transaction.
- * TYP: The transaction type.
- * PADDR: Bits 35-32 of the physical address for the fault.
- */
-#define ECC_FADDR0_MIDMASK   0xf0000000
-#define ECC_FADDR0_S         0x08000000
-#define ECC_FADDR0_VADDR     0x003fc000
-#define ECC_FADDR0_BMODE     0x00002000
-#define ECC_FADDR0_ATOMIC    0x00001000
-#define ECC_FADDR0_CACHE     0x00000800
-#define ECC_FADDR0_SIZE      0x00000700
-#define ECC_FADDR0_TYPE      0x000000f0
-#define ECC_FADDR0_PADDR     0x0000000f
-
-/* ECC Fault Address Register One layout:
- *
- * -------------------------------------
- * |          Physical Address 31-0    |
- * -------------------------------------
- *  31                               0
- *
- * You get the upper 4 bits of the physical address from the
- * PADDR field in ECC Fault Address Zero register.
- */
-
-/* ECC Fault Status Register layout:
- *
- * ----------------------------------------------
- * | RESV|C2E|MULT|SYNDROME|DWORD|UNC|TIMEO|BS|C|
- * ----------------------------------------------
- *  31-18  17  16    15-8    7-4   3    2    1 0
- *
- * C2E: A C2 graphics error occurred. 0=no 1=yes (SS10 only)
- * MULT: Multiple errors occurred ;-O 0=no 1=prom_panic(yes)
- * SYNDROME: Controller is mentally unstable.
- * DWORD:
- * UNC: Uncorrectable error.  0=no 1=yes
- * TIMEO: Timeout occurred. 0=no 1=yes
- * BS: C2 graphics bad slot access. 0=no 1=yes (SS10 only)
- * C: Correctable error? 0=no 1=yes
- */
-
-#define ECC_FSR_C2ERR    0x00020000
-#define ECC_FSR_MULT     0x00010000
-#define ECC_FSR_SYND     0x0000ff00
-#define ECC_FSR_DWORD    0x000000f0
-#define ECC_FSR_UNC      0x00000008
-#define ECC_FSR_TIMEO    0x00000004
-#define ECC_FSR_BADSLOT  0x00000002
-#define ECC_FSR_C        0x00000001
-
-#endif /* !(_SPARC_ECC_H) */
-- 
2.43.0

