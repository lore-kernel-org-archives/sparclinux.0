Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633677;
	b=Y0se5+iMvBDtkVtI26YwfjaH8HvzqhH16Vj3EOl3OYsFoIg+xuayqRHpCH2wN0HGFOp7
	 NgJbmtKtl14vitB7U3ps2BY5ufRi4YINGi7G0R3ODl6bJHlzXKOyBSf+MD+iaEc/4Tkb6
	 BX3BEF0p9NJOn7CSeX6Q1owxAekOUaxOweo1olL2ZY8UgpFL71Oq1PXrTI9mrJbUEo/4Y
	 za0c7MPVWb86EQWw6x+6d/WS9oaarpt74qjgZjZjQxXrJIy+Gl55pRXIfTIZDJXGLFtER
	 k98E35zjJGvQJtvHzHqDkJfquAj/M/hQmxKdmXfSMA5rRO7xr4glOog+ntwfEVPOeBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633677;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=jzd3nzucFiWXevVk5V9p6W1CnlNI1jiHWE7Vn8QLsIthcmOy+yWbQd0fi8dgwqxfgLKE
	 JgcNWlCKAprCACynEtH5FZUagjzHo2saNYUPBMbj+fx7QYlmzAtnhCZNqurNk7FJpvuyA
	 SRaCJ5Yv2djqTgk+UElPHYtA3/+ogH4MyrW+CitZSL6n1h9+VK/6yqEZn8I67s0T+Wd57
	 35Qy7g+tyiO+WrBTGhcyIpHXM5BfsBw9xUkm45d8msNJd5ucudtZ62jLQllk/ZIxHtfz+
	 ZfejDRZ1ZeJAwCaOxMC7vW8Jyscj9Z9Ads6IVjlk+3P7vwciZ5XFGdfnzBK4qlZ9r7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="bSI4Ga/w";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A742606A32F;
	Mon,  7 Dec 2026 08:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A742606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bSI4Ga/w;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bSI4Ga/wjPFwMEsqi/P5CAI3UAiB7OLCTdvPOWyCpx4S/HlR55k8fc+eSIBvo/TN42lBlx
	JoZxh+ss3zuMCdyOaMQR/JEJaPC/VYfRUl2nN4AIGvBm9xywg1DhqSDx0BYuXjVA8jte6G
	Tm/JAwwL1N+kPJYQuX5xrtmao+m/WHG9pB4eZBmf6rMgQoHnzbFZDFL9fIFBM4uFFT9B3p
	2Y98NMlfZm1jlNxpwee1U2Mi7M6VIBkWaOs/Gs6H8wTVHcoPM9pajFiwscPPV2TIjU08yo
	IDOi7Sr/HMK9ZzxX8p70IelTf0E7QhteBeQnkgyZ2DtZh9zyI5cumz2X75eH/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bg9S2XNe3fZJ1wBguqGUrkGCs5sADVcUeFm8aOaCyDMlfueoOKo9FkLpDIZ0V8fLGkQpWN
	t6FWWVcAEl89GxAQ==
Date: Mon, 07 Dec 2026 09:54:22 +0100
Subject: [PATCH v2 3/4] clocksource: hyper-v: Explicitly include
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
Message-Id: <20261207-vdso-asm-clocksource-v2-3-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=806;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=+PeVF8F4KZy2THd6xPfCEDSDJO37/2Adi89hMhXqZUg=;
 b=GCkitRxqWhQ2LmCdEZ94Ofn/jwPIjI/DwGzBz4/8WcEnDIO99ShPaQvosMfXDcp/CiTpGmQv6
 XBtC7410ufRAyoSxphH7NRQZJOyx3yBKiThnKX2Fzv8OH6xwQzy4hbC
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The driver needs vclock_set_used() from x86's asm/clocksource.h.
Currently this header is included transiently, but that inclusion is
about to go away.

Explicitly include the header.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 drivers/clocksource/hyperv_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/hyperv_timer.c b/drivers/clocksource/hyperv_timer.c
index dddfff458ebf..4abb98d97827 100644
--- a/drivers/clocksource/hyperv_timer.c
+++ b/drivers/clocksource/hyperv_timer.c
@@ -25,6 +25,7 @@
 #include <linux/export.h>
 #include <clocksource/hyperv_timer.h>
 #include <hyperv/hvhdk.h>
+#include <asm/clocksource.h>
 #include <asm/mshyperv.h>
 
 static struct clock_event_device __percpu *hv_clock_event;

-- 
2.56.1

