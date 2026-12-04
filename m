Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388041;
	b=CikKoenpWfwlqxp8XcepYMh4qSKxsN0hjgp4g1oIlb2rUhN15wdML6d7NdDw8bA12G52
	 2yialdP9U0cAm1eR06/yQgnNPw1OEomBw6qntQvoHUL/WtuilMzc/9Do1ok++ccBRyt7q
	 lnj0fWjJbv+Vf1Cuv9CLGfGLZEyV/La7ifvE2ygnvCNZiQxnCZJjXsSkA5P7PM75LXCQ5
	 gIAH1X1mZ4wBtULCZM1UqDMdblmw0LHYwc2LguCHf7YgTTpv55PRKRwOINaCdZHJR9J0E
	 xrtzr1MVOg1LIAP34/PtMWnqKvzeA8R/bQ7Bh0HbScaV3MYELhLZ8GlCTh3+SH9e4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388041;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lM4vIQEA3aIXXqsHs43Caw7SUqxd6r4etPP3PQcErMw=;
	b=jqUv46sjWcXwbss+wgUzoL3rHY3xS1ExpEV9RNzQzbx/VlXhmaDgNpK/aY4qIdoR5jT/
	 nX3Rqqb59W4Z7VtB3Cz4mF0xtBztCI26tC/mc03y1FHW/ycrtS+k+8U+twYtKx/fEQITj
	 V16OP7LuMd1m38adI7TRf5V0b2XMvXRNBScHzdP4ti4K1dvgJ6ASkKS1DfKi1g9O/CEbL
	 zYfDgGyTouvMP81TddaApJ5Ym3XU4xLsxNGUuSU8+fMS9nScHD3aFAvLW6kZ2OdXa/Wr/
	 EHS8xACnPv432ncoREEv+x79syXGoHHLrmdPBEZGQXX8+v98g7OOQnAObTjAVBSP5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="GMuInz/z";
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FE6606A32C
	for <sparclinux@vger.kernel.org>; Fri,  4 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GMuInz/z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796388035; bh=lM4vIQEA3aIXXqsHs43Caw7SUqxd6r4etPP3PQcErMw=;
	h=From:To:Cc:Subject:Date;
	b=GMuInz/z/yXntsW9PNG2cC3OodxaVSoGgqKYhpNu+uSduCYFkrm8ZF4VHHU9doRVy
	 1LJ+zXYp349DoooIee6Fi9XeWKG/aCIYhJT5/BcufiUmvV7j9gIc2AoLinjIk+FxbT
	 Dbo6+7xQkNUKTDn2wlJv0bA0QWseT3bAIsyWNrf0=
Received: from LAPTOP-A8STVENV ([117.147.101.125])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id A201E2BB; Fri, 04 Dec 2026 20:40:32 +0800
X-QQ-mid: xmsmtpt1796388032tirsr6zp7
Message-ID: <tencent_DC660D945BBBF4A260290AD4396EBF242909@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXpR9C2Jjf8uuf4peWrsdWH24Rtux8RWHuFWWH88yz1N8LyYQFZit
	 D90T42pXDX9L8zwNG8+ejObhTZmZPosdc/RwPNPdVi16HaW5TEkOmR7j6cNBtTa/2YIDsHk13r3J
	 YAm8CBX1Tpx+GMoJoW5N7OpewVHO/6oQNKtnkytp9LEhcTICnObg6WfGANAC2VuSJI8axmcIKds5
	 FRfmagIlUaQ8nnGb3SlC80qwgRNHJGP94jTcgi05ER/siyCLifg2hFx/PcJHSW9dp58KjfaZAOIK
	 HjKyvB4vpwDB3WgJ75dUXVy2UY51hJJn4ZWiwtw9QWMmi4CYeqdwvLoRv89uprc0dh67SbmBkStz
	 kK94s/o2XirTfH3npIONT07WlV/ss0NKlJcPZYKTdW/PoUXmzC0YLnvDXMCf0I39OKKTwEWRghvq
	 0Ag9awTOOzG5RAb8slPpt+oJNfUsLQ7Ih1mbKT8Pfiga9PWWSzyipljGP6l3Px7ppA9s2phT+WFY
	 GgLtRoBner9XxyFtmvpiwzc6Y/VMXMXzBWeyTGJ8CO5b/XaiS/KBHjIiXpYwKvgxuk++7XIQjWYb
	 j6hcXBmexxHQ8ovdeWSFliYklEXkl4dO1txReUUkorKFAM1PLuywque8X9i/gyS/rAh68+tf9jM/
	 CQEX8x45T9Srd1fyjbxiSsV+dio0q7jbMIeu7Cw4gDjpuSwR9bvyQQz17WwRHSJoPQXvqC+VEymF
	 Di0795EPNoMhj7akp23QMPFxIPyrAgp0GOufkLGUh3ksxKoIfuDski+yr289cvfS07bZY8U50ekQ
	 K2PQKq1BgtD93UNhUV7u9vc8ovzgtW7CJ77tDE6V5q8q7lgegjyi6r4iHoByOJQG/xru677uZ9zY
	 BgTaRZkE9XrE6j4ygijOnTqyy4z15VMo11e6YHr0+M2rnRsZfMELDxDJ4NF7gY/stELx7QrSJRBe
	 txmnDmvjI8EXS38m1xJ02G9g9KpVDHYFZDhSJoYVcfC3mn2U0Y4gvZHAe1ZlrsDTwWkSMiXQZEWe
	 P2VPIOGYGV+ATStGgb
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yuwei Chen <2522445001@qq.com>
To: "David S . Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>
Cc: sparclinux@vger.kernel.org
Subject: [PATCH] sbus: fix device node leak in openprom_init()
Date: Fri,  4 Dec 2026 20:40:31 +0800
X-OQ-MSGID: <20261204124031.1551-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

openprom_init() looks up "/" with of_find_node_by_path() and passes
that node to of_get_child_by_name(). The child lookup takes its own
reference on "options" and does not drop the root. The root pointer
is discarded. "options" is kept for the life of the driver and is not
dropped in openprom_cleanup().

The root reference has been leaked since sparc started using the
generic OF lookup, which increments the refcount. The "options"
reference was added when the open-coded sibling walk was replaced by
of_get_child_by_name().

Drop the root after the child lookup. Drop "options" when the module
unloads.

Fixes: a88b5ba8bd8a ("sparc,sparc64: unify kernel/")
Fixes: df58f37b5d8f ("sbus: Use of_get_child_by_name helper")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/sbus/char/openprom.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/sbus/char/openprom.c b/drivers/sbus/char/openprom.c
index 0b90a2450429..db55c3c0c34f 100644
--- a/drivers/sbus/char/openprom.c
+++ b/drivers/sbus/char/openprom.c
@@ -702,12 +702,15 @@ static struct miscdevice openprom_dev = {
 static int __init openprom_init(void)
 {
 	int err;
+	struct device_node *root;
 
 	err = misc_register(&openprom_dev);
 	if (err)
 		return err;
 
-	options_node = of_get_child_by_name(of_find_node_by_path("/"), "options");
+	root = of_find_node_by_path("/");
+	options_node = of_get_child_by_name(root, "options");
+	of_node_put(root);
 	if (!options_node) {
 		misc_deregister(&openprom_dev);
 		return -EIO;
@@ -719,6 +722,7 @@ static int __init openprom_init(void)
 static void __exit openprom_cleanup(void)
 {
 	misc_deregister(&openprom_dev);
+	of_node_put(options_node);
 }
 
 module_init(openprom_init);
-- 
2.53.0.windows.2

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

