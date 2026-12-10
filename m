Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893813;
	b=MFzVYbx//SnhRNsEPDDUsm6hYwkkr+v9YXie6vL8dxqLZoaAkW7ERO6Hihs6CYyDpbtE
	 GT7jqaVKua6Wf+EAP+qjqvTiHMwcQ2T5GWTixzSAhK/Vjza3ebKbBBrRV9w+78nHsrSoZ
	 1KPENDOaqWvr+4if+W3Pmh6ttx7aeIGA9btT9dW/60ZmlN6T/XFqDjA1b+G0VSIfwvgIs
	 exxK4xhH/mDP+nRRXgLlxBqClwUNEOlaSOu4lf6+/etEkSturOKWslUglhrwgrQGDUTDM
	 ZQ2icOXXGu911d1dOoB2cgCe4DQ0wJ7O4BU2JrmnRm/t8iDEum8rACTbepcRbPkMO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GzFThjrrqN36iB1kdRMrKIi2Xw5u+6XRt2DurhMkaBU=;
	b=qGJNhUN0lgWdWShjPJHAn7i+9FfeYohnNsRkDHBtc0AbnpLsfBxHiCn0k9CY2TVuXUyz
	 nCPGYfjZdnVH153J+b1cQwEaE7gD7KkouvqWcbYkMrgThD7mE+0yNi+vgGRAXgLpEY4YT
	 GLg8TYvdo77/qfv2gjEJQkbQvIbuzCAivZu0m5035yocwt2NEts5pR13Yk7DpwOmaeidL
	 U57g5/lrO5o2yU5eGcIaf3lsuOhS8Jo+r1KQjlEnIHO0OoopIg8xkGo6B2kw9DxAoAGUg
	 mjdAo/p9uhIQS3AlxFPe/LswlfJGzpVorWD8ZrS2jffNKYTxXvMeRRTaDsnobvci4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="S/6Bh4Gt";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C09606A31A;
	Thu, 10 Dec 2026 09:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S/6Bh4Gt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gz
	FThjrrqN36iB1kdRMrKIi2Xw5u+6XRt2DurhMkaBU=; b=S/6Bh4GtcqXG4OHZG2
	l1dWLUl/M/qVQBU7JWySgEb2uEEzdvdlmk9S+1vUL9AIkx/oXRkuBaIltY0ctxzc
	HXK0FgJ5rHIojpHQ7pVpzenScEVQPnZDnsviobyHBBEnfA6DZ9tjpMOnL7DM1OTa
	q0ymeeDTzmxFn7tktQSN2oKko=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnb6pRbBprYJ7mNw--.13240S4;
	Thu, 10 Dec 2026 17:09:45 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	make_ruc2021@163.com
Cc: sparclinux@vger.kernel.org,
	akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: [PATCH v2] sparc64: Fix leaked platform_device references in schizo error handlers
Date: Thu, 10 Dec 2026 17:09:36 +0800
Message-ID: <20261210090936.2015332-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDnb6pRbBprYJ7mNw--.13240S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFW5Kw48Xw1xtr1rGFy7GFg_yoW8KFy3pF
	yDWas8JrW8WFWj9a1DZFy0vF1qkanF939Y9ryrKa4xKw1YqryrtrWDGw1jkrn5JFWvy3WY
	vr1vqr4FvaykAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE8nYUUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9RmSnWsabFkJgQAA3v

schizo_register_error_handlers(), tomatillo_register_error_handlers()
look the PBM's platform device up with of_find_device_by_node(), which
returns it with a reference held, and never drop that reference:

  op = of_find_device_by_node(pbm->op->dev.of_node);

The device is already known.  schizo_pbm_init() stores it in pbm->op
before it calls schizo_scan_bus(), and schizo_scan_bus() is what
dispatches to these two functions, so pbm->op is the very device the
lookup returns.

Use pbm->op directly. That removes the unreleased reference and with
it the need to drop one, and the handlers no longer depend on a lookup
that can return NULL.

Found by code review.

Fixes: 2b1e59787198 ("[SPARC64]: of_device layer IRQ resolution")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v2:
- Cover tomatillo_register_error_handlers() as well. It has the same
  leak, and schizo_scan_bus() calls it instead of
  schizo_register_error_handlers() for PBM_CHIP_TYPE_TOMATILLO.
- Use pbm->op instead of looking device up again. schizo_pbm_init() 
  sets pbm->op before schizo_scan_bus() runs, so the lookup was 
  redundant and its result cannot be NULL here.
- Point Fixes: at 2b1e59787198, which introduced the lookups, rather 
  than at 22fecbae4446, which only changed their argument.
---
 arch/sparc/kernel/pci_schizo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/sparc/kernel/pci_schizo.c b/arch/sparc/kernel/pci_schizo.c
index 4348ca2c4a3f..0f6e7000dc34 100644
--- a/arch/sparc/kernel/pci_schizo.c
+++ b/arch/sparc/kernel/pci_schizo.c
@@ -850,7 +850,7 @@ static int pbm_routes_this_ino(struct pci_pbm_info *pbm, u32 ino)
  */
 static void tomatillo_register_error_handlers(struct pci_pbm_info *pbm)
 {
-	struct platform_device *op = of_find_device_by_node(pbm->op->dev.of_node);
+	struct platform_device *op = pbm->op;
 	u64 tmp, err_mask, err_no_mask;
 	int err;
 
@@ -945,7 +945,7 @@ static void tomatillo_register_error_handlers(struct pci_pbm_info *pbm)
 
 static void schizo_register_error_handlers(struct pci_pbm_info *pbm)
 {
-	struct platform_device *op = of_find_device_by_node(pbm->op->dev.of_node);
+	struct platform_device *op = pbm->op;
 	u64 tmp, err_mask, err_no_mask;
 	int err;
 
-- 
2.43.0

