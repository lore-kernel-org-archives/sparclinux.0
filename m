Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884150;
	b=IKzC6+GRwDfpz4VdTi7mCU6im7pQyNyCIpbtRY4hpUne6FymGqmek0mNkiisEiLT5LMR
	 4Anul2hMv9DlcNv+LbNoCx9s+NE24xSQPMFiXSNBife5Dh714lj46uiyo06N2xj/6Y1/F
	 PlF/2ayFPCf+Es6Nll/lQLbuxhCVPOmTjdi5lZvHuDm24kHLlLX5RJl2X0lU5F9AVE94H
	 pGplt+NQVCThBpWpg3aG+rciMv9Q+49hDGD6ng7+zrz0I1jBcyahMLbJsbcn7i1f9qCG9
	 TtWj3SMNzE2aEffYX2itF+leMZtR/xgLM1ylYdJZ/dphqITfx5D9j5O8ZuiWXQODCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884150;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kyNmpMzOKqdiiC0MZ4JmD75yrVaQn4QxeknW6RtvvRs=;
	b=wGJIFndsGkPelsn6ho9oRiwlc2XgPLZiZgM6bylgMTnS8vcS9YIlHIfvus6nwbwFV0W3
	 KtZfT79dqpSs9cr3jwT6tdH6hpTgtt2PVtWqott/+obmEaBL50olwBLGa5EfJ1ROKN99n
	 9nlgEccOJYB8jF/UnJ0KOmtOwpmZERi9yclx4J1vj0NU+xvkORnwpQqQAYjfV+MPFpTsm
	 8fJVrQXLeHrLdd4LDfm4yqY879p9/QjdvBWKK5vCyo+8jy8WT7YyAS16IxQAaB51jaBWs
	 fHgyqGa/wRbSIxLCXQbc40eZD/BmwCifDE0s+Ql9QInXImK9ARNlpNLlRbpad+/Eg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mVYIS+5i;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27453606A31A;
	Thu, 10 Dec 2026 06:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27453606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mVYIS+5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ky
	NmpMzOKqdiiC0MZ4JmD75yrVaQn4QxeknW6RtvvRs=; b=mVYIS+5i38/8vs7P2G
	sXQTN5Cq5n0m1TufsU+GwD1ii5FpaLBs7lvG6EAWp9Nw9vjhyTzKmXrbQmOjfmR0
	qyzExDmZ9hoY2s61uku8uRuXnlFIEjvqgxqH/LYEs9I5AKQdo99KkpLGSgAbupgl
	ZHsa6tLpYFu9QoiKEsGTL8Oks=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHDyh9Rhpr2an5Ng--.26054S4;
	Thu, 10 Dec 2026 14:28:21 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	u.kleine-koenig@baylibre.com,
	bhelgaas@google.com,
	make_ruc2021@163.com,
	o-takashi@sakamocchi.jp,
	dakr@kernel.org
Cc: sparclinux@vger.kernel.org,
	akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: [PATCH v4] sparc: Fix leaked platform_device references from of_find_device_by_node()
Date: Thu, 10 Dec 2026 14:28:12 +0800
Message-ID: <20261210062812.1983872-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDHDyh9Rhpr2an5Ng--.26054S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrWUCryUAr17Ww4DZrWUArb_yoW7Wr45pr
	ZrCayftrW8Wr109w4kX3WkZF1Skr12yws5Ww13GF1S934fJryYvr1rta4vga45JrWjkayj
	yFs8tFW8GFWqvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piJGYdUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9gUUH2saRoXocwAA3R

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

Release the reference on every path out of the function, including the
one taken when the index is out of range, which returned while still
holding it.

of_propagate_archdata() also dereferences the device without checking
that the lookup succeeded, so a child node that has no platform device
takes the boot down.  Skip such children.

Found by code review.

Fixes: 44266215e3c8 ("sparc: Implement irq_of_parse_and_map() and irq_dispose_mapping().")
Fixes: 930952af15f8 ("sparc: Implement of_address_to_resource().")
Fixes: 9889376ab91f ("sparc: Implement of_iomap().")
Fixes: 5059625ed886 ("sparc: Add OF archdata propagation helper.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v4:
- Drop the claim about of_address_count() and of_device_alloc().  On
  sparc of_device_alloc() is not built, because it sits inside 
  CONFIG_OF_ADDRESS in drivers/of/platform.c, and that option depends
  on !SPARC. sparc builds its platform devices with scan_of_devices()
  instead. The out-of-range path is still worth fixing for any caller
  that queries an index past the end, so only the paragraph goes, not
  the change. Pointed out by Sashiko.
Changes in v3:
- Do not return from irq_of_parse_and_map(), of_address_to_resource() or
  of_iomap() while still holding the reference.  The out-of-bounds path
  returned early and leaked it.  Reported by Sashiko.
- Skip child nodes that have no platform device in
  of_propagate_archdata() instead of dereferencing a NULL pointer.
  Reported by Sashiko.
Changes in v2:
- Cover irq_of_parse_and_map(), of_address_to_resource() and of_iomap()
  as well. They are in the same file and leaked the reference in the same
  way, so the subject was widened from "in archdata propagation" to match,
  and the Fixes tags are now one per function.
- of_create_pci_dev() in arch/sparc/kernel/pci.c looks similar but is
  not. It hands the device to pci_init_dev_archdata(), which stores it in
  sd->op, and keeps using it afterwards, so the reference is deliberately
  held there.
---
 arch/sparc/kernel/of_device_common.c | 40 ++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/arch/sparc/kernel/of_device_common.c b/arch/sparc/kernel/of_device_common.c
index 7f2f9972b59b..9351e9634974 100644
--- a/arch/sparc/kernel/of_device_common.c
+++ b/arch/sparc/kernel/of_device_common.c
@@ -15,11 +15,17 @@
 unsigned int irq_of_parse_and_map(struct device_node *node, int index)
 {
 	struct platform_device *op = of_find_device_by_node(node);
+	unsigned int irq = 0;
 
-	if (!op || index >= op->archdata.num_irqs)
+	if (!op)
 		return 0;
 
-	return op->archdata.irqs[index];
+	if (index < op->archdata.num_irqs)
+		irq = op->archdata.irqs[index];
+
+	platform_device_put(op);
+
+	return irq;
 }
 EXPORT_SYMBOL(irq_of_parse_and_map);
 
@@ -27,12 +33,19 @@ int of_address_to_resource(struct device_node *node, int index,
 			   struct resource *r)
 {
 	struct platform_device *op = of_find_device_by_node(node);
+	int ret = -EINVAL;
 
-	if (!op || index >= op->num_resources)
+	if (!op)
 		return -EINVAL;
 
-	memcpy(r, &op->archdata.resource[index], sizeof(*r));
-	return 0;
+	if (index < op->num_resources) {
+		memcpy(r, &op->archdata.resource[index], sizeof(*r));
+		ret = 0;
+	}
+
+	platform_device_put(op);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(of_address_to_resource);
 
@@ -40,13 +53,19 @@ void __iomem *of_iomap(struct device_node *node, int index)
 {
 	struct platform_device *op = of_find_device_by_node(node);
 	struct resource *r;
+	void __iomem *ret = NULL;
 
-	if (!op || index >= op->num_resources)
+	if (!op)
 		return NULL;
 
-	r = &op->archdata.resource[index];
+	if (index < op->num_resources) {
+		r = &op->archdata.resource[index];
+		ret = of_ioremap(r, 0, resource_size(r), (char *) r->name);
+	}
+
+	platform_device_put(op);
 
-	return of_ioremap(r, 0, resource_size(r), (char *) r->name);
+	return ret;
 }
 EXPORT_SYMBOL(of_iomap);
 
@@ -62,6 +81,9 @@ void of_propagate_archdata(struct platform_device *bus)
 	for (dp = bus_dp->child; dp; dp = dp->sibling) {
 		struct platform_device *op = of_find_device_by_node(dp);
 
+		if (!op)
+			continue;
+
 		op->dev.archdata.iommu = bus_sd->iommu;
 		op->dev.archdata.stc = bus_sd->stc;
 		op->dev.archdata.host_controller = bus_sd->host_controller;
@@ -70,6 +92,8 @@ void of_propagate_archdata(struct platform_device *bus)
 
 		if (dp->child)
 			of_propagate_archdata(op);
+
+		platform_device_put(op);
 	}
 }
 
-- 
2.43.0

