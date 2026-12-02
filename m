Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201217;
	b=bTXkNhjMyw4I96s5aS0lbVrEDoiS5EWyrUiwcDnqnUwq7lhVcKfk46sNSRsmM0wIpVgr
	 rv6j8QvFkONsq5w/b2MJGG/r5QSgLdBKlV1HPBZlOaSwmX0y2+QeaEeEmDuhl3eN6c1JJ
	 YoDoPp4ecRoHBPFAoWa2+zof82lwBaHSnUKxBCy/2HVPewUWjFmnkCFP7XAKpAR1qOPmL
	 q85NN2WysQa3u9UPMXJxUS8ZWWlQOUyfCkyacjC9i3VUja7es65K4jpQpfw5sEfKvZd+f
	 OxzdhrUkhpo6+Gg6HK69549Q8qC4EVFRywFjX/qaYB2Vm84avMUlFqXgi6B99POnzQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201217;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X9zZtpBTNtwIeKmOEiZ6v6fbm/DBfQrHDFlivSmpwJY=;
	b=UgWPbeb1oUaxdgZ7sn86403xYE5n4COnUiQQ8xvNhTaB+bEW3+0SMKrmCILmiWOmYa9z
	 z0Fp63aw5fy4S/x0wjzB6627PDX7kM6lmBFCSjvYQ69gR8UePFugiYMO5mwb0x5tMHE1n
	 +0qq93r6YcAtuSIpt98Rlj8tok/L5DY2oysarEnUlmz5sYZcvY/v2uaHKzApNhbs/qAu+
	 esBinATUDTnbyM+W17RZ0+zO9Gx820IqWCcrKmzISoOeeEtNReGbksMOkZmuBrGk4h+yw
	 hV+LcKVNDFyql2YYSr9SxTI8ANU4Y2moqYFq2qIMTu5W7MvbBXsMAh5N++hYzPfYl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HdMNyWRb;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7CE606A699;
	Wed,  2 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7CE606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HdMNyWRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=X9
	zZtpBTNtwIeKmOEiZ6v6fbm/DBfQrHDFlivSmpwJY=; b=HdMNyWRbCxAzYfsUQx
	kODcLk6u/o2XD9cG3MH528sqGF8n9DdOK9hBA2L+b/c9JNHuq0N+9pL754g7z+4D
	vA6KeM0yondnpH3kTfTrnGUIHeJWSmUlkllYCWDXj/IVjotg+bt0JAboWeQDWGiu
	hUi4WmhYXbr4AytkRYdhTDkvQ=
Received: from ubuntu.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCnD5DG2g9rP7+kJQ--.38053S4;
	Wed, 02 Dec 2026 16:46:05 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	o-takashi@sakamocchi.jp,
	make_ruc2021@163.com,
	u.kleine-koenig@baylibre.com,
	bhelgaas@google.com,
	dakr@kernel.org
Cc: sparclinux@vger.kernel.org,
	akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: [RESEND PATCH v2] sparc: Fix leaked platform_device references from of_find_device_by_node()
Date: Wed,  2 Dec 2026 16:45:56 +0800
Message-ID: <20261202084556.1829535-1-make_ruc2021@163.com>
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
X-CM-TRANSID:QCgvCgCnD5DG2g9rP7+kJQ--.38053S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1kGw47CFy5WFW5Ww1xXwb_yoW5urWUpr
	ZrAay3GrW8Wr109r4kXr1kZF4F9r1Iyws3Wr13KF9Ygwn8JryYvr1Fqas2gFW5trWjka1j
	yFs8tFW8J3yqvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEVyIUUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0w2Ik2sP2s0d5wAA3M

of_find_device_by_node() is documented in drivers/of/platform.c:

 * Takes a reference to the embedded struct device which needs to be
 * dropped after use.

Several functions in arch/sparc/kernel/of_device_common.c look a
device up that way and never drop the reference:
irq_of_parse_and_map(), of_address_to_resource(), of_iomap() and
of_propagate_archdata(). On sparc these are the arch overrides of the
generic OF helpers, so a reference leaks on every interrupt mapping,
address translation and ioremap, and of_propagate_archdata()
additionally leaks one per child node because it recurses.

Release the reference once the value has been read out of the device.

Found by code review.

Fixes: 44266215e3c8 ("sparc: Implement irq_of_parse_and_map() and irq_dispose_mapping().")
Fixes: 930952af15f8 ("sparc: Implement of_address_to_resource().")
Fixes: 9889376ab91f ("sparc: Implement of_iomap().")
Fixes: 5059625ed886 ("sparc: Add OF archdata propagation helper.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v2:
- Cover irq_of_parse_and_map(), of_address_to_resource() and 
  of_iomap() as well. They are in the same file and leaked the 
  reference in the same way, so the subject was widened from "in 
  archdata propagation" to match, and the Fixes tags are now one per 
  function.
- of_create_pci_dev() in arch/sparc/kernel/pci.c looks similar but is 
  not. It hands the device to pci_init_dev_archdata(), which stores it
  in sd->op, and keeps using it afterwards, so the reference is 
  deliberately held there.
---
 arch/sparc/kernel/of_device_common.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/sparc/kernel/of_device_common.c b/arch/sparc/kernel/of_device_common.c
index 7f2f9972b59b..e2e1c1e97f90 100644
--- a/arch/sparc/kernel/of_device_common.c
+++ b/arch/sparc/kernel/of_device_common.c
@@ -15,11 +15,15 @@
 unsigned int irq_of_parse_and_map(struct device_node *node, int index)
 {
 	struct platform_device *op = of_find_device_by_node(node);
+	unsigned int irq;
 
 	if (!op || index >= op->archdata.num_irqs)
 		return 0;
 
-	return op->archdata.irqs[index];
+	irq = op->archdata.irqs[index];
+	platform_device_put(op);
+
+	return irq;
 }
 EXPORT_SYMBOL(irq_of_parse_and_map);
 
@@ -32,6 +36,8 @@ int of_address_to_resource(struct device_node *node, int index,
 		return -EINVAL;
 
 	memcpy(r, &op->archdata.resource[index], sizeof(*r));
+	platform_device_put(op);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(of_address_to_resource);
@@ -40,13 +46,16 @@ void __iomem *of_iomap(struct device_node *node, int index)
 {
 	struct platform_device *op = of_find_device_by_node(node);
 	struct resource *r;
+	void __iomem *ret;
 
 	if (!op || index >= op->num_resources)
 		return NULL;
 
 	r = &op->archdata.resource[index];
+	ret = of_ioremap(r, 0, resource_size(r), (char *) r->name);
+	platform_device_put(op);
 
-	return of_ioremap(r, 0, resource_size(r), (char *) r->name);
+	return ret;
 }
 EXPORT_SYMBOL(of_iomap);
 
@@ -70,6 +79,8 @@ void of_propagate_archdata(struct platform_device *bus)
 
 		if (dp->child)
 			of_propagate_archdata(op);
+
+		platform_device_put(op);
 	}
 }
 
-- 
2.43.0

