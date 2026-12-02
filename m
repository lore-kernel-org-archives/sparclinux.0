Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200745;
	b=Y1JoALXEbIFE9JflMP9pcX8XKpCN4PqFpxD4dA405uMVyKgBvcoH95sOSNbNQJFVRXdu
	 vOlW64g8/NuZX9RLheEALnky37/Is9MXQ+fvUPY8gxruoGr6GncbWktBhnnAW2EYu60R8
	 2BOs5/XTHDz4gy3PGvhqnx4bbMwvSAYwpksxGOLOYiumcC7kaxCfigpU4VKp1fRRFL+jc
	 PYuU+dJfNw5dp8x3kvW/Uvb/C6SFPkN51LFVGmvPzoodYVQBYos+OeWMtL5IR2nZWIDZy
	 9WG4OmbfLOi76VmXbYBMqu3NcD52Lk87pZ1VaCsdjp/RZgXvy+yIFm68X/uTpb5Budw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200745;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2No19gjcCAleHLbC1vC1puofCJ/6DkwtwmQE8K5mKWk=;
	b=Nobb0d2rltllSGteb/dAQcdcfjsByZ4BNM1TK0O3MH7RqgGSjasGsyPMIKQgT2TseJR7
	 cxBrRHXiyxisuy4z6ne45vhQo4cJgSeKOcm7LtgCukVvE+RNSBeNLOyGUaX2dOYGsShpk
	 XW5UeepOWmq9pJyWZT05+WH/qYW9+hbYfLFSq1qybmfuPneYNvMtxwB3+V22cOY1Jj1tq
	 eLNuJp4y4XqSyjJ884lKGiVhIOlea3vo8Iq0ubHth4Xuj0cbCiuZ0hmydltyw8yIYL/WV
	 C6GrjtBTNeGw3jkU7eZFAKfZM1boAlkKqt5q9zUA0f4vfPZc+rtVhGPl5/LUpqJidpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eTtd+FYQ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC911606A322;
	Wed,  2 Dec 2026 08:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC911606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eTtd+FYQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2N
	o19gjcCAleHLbC1vC1puofCJ/6DkwtwmQE8K5mKWk=; b=eTtd+FYQOwxQWOIVDQ
	huMz0leWJG8V6Z9ofUw1qPvHwwa0Wde7TjSXV/6AA7Q9h/fszaUTtcGM2/DV9V+2
	ab9KTZ7tDc/oO3Uz15E1ed1rHep6OmW1PFZoYdwxKdMS/ynTZd2BSUuiwqGqeTo/
	DtAkfUpnU3rzN75OK4iZqWabs=
Received: from ubuntu.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCnIHIF2Q9rBg_WIQ--.33600S4;
	Wed, 02 Dec 2026 16:38:39 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	make_ruc2021@163.com
Cc: sparclinux@vger.kernel.org,
	akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: [RESEND PATCH] sparc64: Fix leaked platform_device reference in schizo_register_error_handlers()
Date: Wed,  2 Dec 2026 16:38:27 +0800
Message-ID: <20261202083827.1817564-1-make_ruc2021@163.com>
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
X-CM-TRANSID:PCgvCgCnIHIF2Q9rBg_WIQ--.33600S4
X-Coremail-Antispam: 1Uf129KBjvJXoWrZrW5ZFyrZry7WFWrJFW3Awb_yoW8JryUpr
	Z8C3ZxJF4UWFy0kayDZFy0vFWDAFnIvrWfur18Ka4Iqw15GFyFqrWDXF1vg348trWkta18
	tanaqr40qay8A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zErWFUUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9g8YI2sP2Q-JewAA3C

of_find_device_by_node() is documented in drivers/of/platform.c:

 * Takes a reference to the embedded struct device which needs to be
 * dropped after use.

schizo_register_error_handlers() looks up the platform device backing
the PBM and never drops that reference.
tomatillo_register_error_handlers() in the same file has the leak.

Release the reference once the error interrupts have been registered.

Found by code review.

Fixes: 22fecbae4446 ("sparc64: Record OF device instead of device node pointer in pci_pbm_info.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/sparc/kernel/pci_schizo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/sparc/kernel/pci_schizo.c b/arch/sparc/kernel/pci_schizo.c
index 4348ca2c4a3f..a8db997675cc 100644
--- a/arch/sparc/kernel/pci_schizo.c
+++ b/arch/sparc/kernel/pci_schizo.c
@@ -1050,6 +1050,8 @@ static void schizo_register_error_handlers(struct pci_pbm_info *pbm)
 
 	upa_writeq((SCHIZO_SAFERRCTRL_EN | err_mask),
 		   pbm->controller_regs + SCHIZO_SAFARI_ERRCTRL);
+
+	platform_device_put(op);
 }
 
 static void pbm_config_busmastering(struct pci_pbm_info *pbm)
-- 
2.43.0

