Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804998;
	b=u1OVTOSPIf9WHze4k46cU3uiO8hnsaAg3rMdO4PKUgTSq6ddWUCRJ8zthWCZGxy1LrzL
	 g51AMzY8MWAnYMg96jnTgy7fovTBqs93B7g9YPmJEhyugBVrfQRJ6IuEyx3Sh9r25mXjV
	 XDCZNJLimRARylcrImPeERCqC1YZ5G4K/qB+NhLukjWa0p8jfaq6a6ohI6sTLWE0NWbUH
	 J9D4tWpVF48MEKZqe9P28uw6bOsw8b2qY03FJ1wy3HaJ7r1EYjAeWPZN27HlejsrUTEeo
	 hjnS0ZhU7iwXYFHPF495NnJi3pdM0Z7RMlfjpZiy+YT0d1Lrg4/WcdDtn7P7tAU/7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OFqOy3kW8x3XWlgL6Lx/cyKCOUdceDT23Wh8TQV8U/w=;
	b=Je+nGBIDStjJbaYtuFg2+AwyoJjaKabf+ug2XZpfxuAKlVaGRYaiol/Vl7YFJY/6Jb7K
	 miEQnK11HXk2Jl7DZMMte2xl3lffJWMHhwBHnzYfVyTW1nmV+udEx3t6HafTCEa0KZ8JA
	 eX0bE6viRmMmGOvlzgWXGEAb/CXQLfvkOBe4OZPZMhxKNa4cldc6RaLWO6B1ElYRCZkYp
	 Le/AMjCaDGYTiKgGvNxSsXpHKoUsE3GlfYG1YvD0N9yejQN0bmx07jqYsanyg16+ST26T
	 IHrO8rYnw7WQ0R4BwrhYa/bP0bEz5yK6r5/dakaEZfpsvtsnuPguFVE08/FG6RimXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WVNpADQL;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B8B606A33A;
	Wed,  9 Dec 2026 08:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B8B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WVNpADQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OF
	qOy3kW8x3XWlgL6Lx/cyKCOUdceDT23Wh8TQV8U/w=; b=WVNpADQLsXtDXKz/RC
	3nTaEPeH0BmN6+B3dKNnndU4vaJrszCqbyPIhuE7qodNcW1bjp+DOqgdiNtM/lHf
	8oyyRaMbM0CErbL7Bn0CeMDVFoGT+y2uNVwXUqH2V95wBafQiYhNak4nrTehLOmN
	hnYsHxSt/Ip6HaYjnK/bCrCM8=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnDw1FERlrv6YGOg--.47136S4;
	Wed, 09 Dec 2026 16:29:02 +0800 (CST)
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
Subject: [PATCH v3] sparc: Fix leaked platform_device references from of_find_device_by_node()
Date: Wed,  9 Dec 2026 16:28:52 +0800
Message-ID: <20261209082852.794971-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDnDw1FERlrv6YGOg--.47136S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1kGw47CFy5WFW5Ww4UArb_yoWrZw1kpr
	W7A3yrKrW8WF18uws7XF18ZF4S9w1Iyws5WrW3GFna9w15JryYvr15ta409a45GrWqkayj
	yFs8tFW8JFWqyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piJGYdUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0w94g2sZEU8a9QAA3k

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
holding it.  of_address_count() probes by calling
of_address_to_resource() with an increasing index until it fails, and
of_device_alloc() uses it to size its resource table, so that path is
walked for every platform device created from the device tree.

Found by code review.

Fixes: 44266215e3c8 ("sparc: Implement irq_of_parse_and_map() and irq_dispose_mapping().")
Fixes: 930952af15f8 ("sparc: Implement of_address_to_resource().")
Fixes: 9889376ab91f ("sparc: Implement of_iomap().")
Fixes: 5059625ed886 ("sparc: Add OF archdata propagation helper.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v3:
- Do not return from irq_of_parse_and_map(), of_address_to_resource() or
  of_iomap() while still holding the reference.  The out-of-bounds path
  returned early and leaked it, and of_address_count(), which
  of_device_alloc() uses to size its resource table, probes with an
  increasing index until of_address_to_resource() fails.  Reported by
  Sashiko.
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
 arch/sparc/kernel/of_device_common.c | 37 ++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/arch/sparc/kernel/of_device_common.c b/arch/sparc/kernel/of_device_common.c
index 7f2f9972b59b..7036dc9a36af 100644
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
 
@@ -70,6 +89,8 @@ void of_propagate_archdata(struct platform_device *bus)
 
 		if (dp->child)
 			of_propagate_archdata(op);
+
+		platform_device_put(op);
 	}
 }
 
-- 
2.43.0

