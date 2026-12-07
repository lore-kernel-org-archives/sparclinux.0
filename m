Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633677;
	b=OazHeJf0u8FG05WJMKYPFN2ebK7Z/5OtHfdvIamVj3h1dDTF3nXx6D/6jQSoOWUvJIzF
	 NdGqWgIZW10+Y7OnvfhkQHZrp5P3dXBdRvxlgiWSBZfE+IaaOiIPz6W6UXvbqxWeF92c/
	 KV8XpzEyVOxqFiKNy+DdZeMBIxkkIIiB70V8uFtwKkk7YSvnxC4r7Ls0jU75AGJI5gbP/
	 Wm5AEUiO61dazR7TJ/IPRcUNIVv1QiuGd0NhC4XC7Z1iW/y1hYCiWoZLzFWoqmf+bzLFJ
	 Birmq+J4w3L4wUjbEdt0lQWCTdmzXLMb9iJWwDD9gXYiB4MLFkPl6yYFZtzI2c4thww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633677;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=rXkRT2Cf2v38RbM8ZEuKxkGHPiRLwc+gwhaF5lreWLsp7Kv5n5F96C33XgZwsJX3TAqH
	 N5RCheV69Spy2DmAyDywPOgVjBewS1kKIxoJBwnWqs3W8FnLudrSJ71uRvlbOaRt40Gkd
	 b7SaM58jy+2lwJY9l5Th0e02G9RidzBJN+8i9x9lOuyBZT1pnePvZ6e9n/CKbxUOwLwOl
	 PTWBuPhtlzCR3u3RNF5wv8WqrAlJ1b7KnucrR1Z6lqTSmYgrmW8sdkCt0Ok5gshxp4UwG
	 k/8aKHqdHiOMLzgc7GIA2bpy8emS7naTopz6Mr5YhrO+BDWx57B2WLouFUDraIqksBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="SE3itLr/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A538F606A321;
	Mon,  7 Dec 2026 08:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A538F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SE3itLr/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=SE3itLr/Kps8zInA26K7kUhb7BHFBFz3o3dHnkv/WykbcXDoTMo3+efgEsfNIzfngea1XU
	mFC75gdtmPvXiH4eiB6VwkrtYThUq7U1uLwvUSQ00bZt8kR4n/1HoA6SDamvCKJn3VrD9u
	MxFYyH3rfC6cwi7E9HP3fALbazvx56y4j9oYk+3qGXNvJCJ7OOJLCU0coew7Gjb9O1bJdF
	kDcR5A0FKeuJ1LQKZsL3kyodvBTvKW0b/ZuQIuZwZef4jZ9osn5gGv4PZOUHNyg/5/DW0V
	D38Fw8nJVLNHuf7fv7EzgHTxtaE/Nva6yQnB2qcxRRJ/vW/zgXq+9QAGSZ+hqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=V7wRV7Am4jShfVSlP+VX7fn2Y46GgDhcwQ1EIX9XjN/UaUGrvpgNqXDHK0nIIORZ7pB4XA
	RMa2Pi0pYZDYEmCg==
Date: Mon, 07 Dec 2026 09:54:20 +0100
Subject: [PATCH v2 1/4] MIPS: vdso: Drop the inclusion of asm/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-1-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=668;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=WE29pet8h+o4xZqtkKxjV2F6rLOE3Oyw81OfjeLep7Q=;
 b=1wmmvt5YzWqQUuMAqGDW6CDYE+pWzJ46PqK+4gSt008nV6O6Cfd1bBTL81Ezh2O89GNz278Jy
 noJDwvIfHwsByxNvqX1JYC/bp7mbWwCPDThPgsIrsqO/MZsdjjlb0NJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 arch/mips/include/asm/vdso/gettimeofday.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/asm/vdso/gettimeofday.h
index 32d2d173fdc0..807cddd090ce 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
 
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
 

-- 
2.56.1

