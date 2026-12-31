Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739543;
	b=aQTzWzee+WxUeQVgx1EJquZ2zux3ixXIMjtGg9nvLPuXxOFEpC46TFkAfCyq7dyeXb+A
	 JWMetfWC2ybX4SM3qabUW6QwN5YFxtqDj+kpXIgYzVyym6XsYMT1MsVFd5oEuLQ4Pk4Mh
	 9E4UBeiWa/EWQcxMrEDa99QoYsKYGsntcguGozAwuIM5YjmrkdjTozL1RFZio3OVzfDyT
	 5MBk2QsZHH9LxWWApiKM0ZG0kmSmEnQEoRi38jtN5X4ziPkeNqXcx70/RYY8//P9QbTd2
	 6Qnu0JeJMb/F84JOS9+44wLxBVZe0NcbnKS/ynMgNd7XJPT4xsG3hKJMQ9m+lxlSliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oAayi4wxe339j2I3SrpB48KScjHLvUnxnaxfpJTII+A=;
	b=yTthCc/xBMAQvXTJh1w5H0zaHYubjlF/GkOYqnr9520B8mmFIxfzOgtYeQmV9Md5Q2Ge
	 w9gaSAy0QsOUCtbjDSjZrojnqRlEq/K6pksd2WPnn2cqDKmIwVtIe2hsrEJM4dC1nex9Y
	 0qw9AtSR4o5dh1ENxdvHSw+/2XmSMwebH23n9rmJGF28+Xc6PyVPWPBuXJWam404t6yTC
	 TYCTlIkZSMfMAlc8t95wAlP+REH8dy1WcePMcoQXQAWSzbKSv4oxGqmrCNVpjdXwtrXxg
	 p6bFsj9CIn86p7UFIw6sNAENEImJnwfZ2NEuICKhKSAhhlUActqc84ZRe0driFsBTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaoRoMme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E67606A31F;
	Thu, 31 Dec 2026 17:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaoRoMme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7AC1F000C4;
	Thu, 31 Dec 2026 17:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739542;
	bh=oAayi4wxe339j2I3SrpB48KScjHLvUnxnaxfpJTII+A=;
	h=From:To:Cc:Subject:Date;
	b=MaoRoMmeE06rWMniFpaZ5Kzwuy5sfAOIVgS4SJcSNHFGZ2cMT+XhtN1W9uP7G1fe6
	 SCLyoUAfa/UltqFoj7v0Qua3Jve7QjPLN3iM7R3iyLH6quU/NR60cXoffFgUxpRM0Q
	 qwnMc9lvAyYVJtBEJd07Nst/xQZRxosCh4Lm8adZqfFhlp1l2RxlSYMQC6kWYUAaC+
	 kVymqLqmNXQh6RSIO+nTDUGlARM9q0a69KQkp9ckKmvXsL29JfyEJ4fYM70S06ity4
	 CunpXcSKtib/wUycTyZ0ohRkzJelBDxmruJNKDY+r43wCB/k/6QTq05XU/l5D4rKIA
	 uDfFEDBVmfZUA==
From: Imre Kaloz <kaloz@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,
	linux-mips@vger.kernel.org,
	sparclinux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI/MSI: Clear desc->irq in the legacy teardown
Date: Thu, 31 Dec 2026 18:52:19 +0100
Message-ID: <20261231175219.26654-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

msi_domain_free_descs() warns about and leaks a descriptor which still
has an interrupt associated. The weak arch_teardown_msi_irqs() tears
down every vector but leaves desc->irq set, so clear it.

Fixes: 2f2940d16823 ("genirq/msi: Remove filter from msi_free_descs_free_range()")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/pci/msi/legacy.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/msi/legacy.c b/drivers/pci/msi/legacy.c
index db761adef652..f17485948555 100644
--- a/drivers/pci/msi/legacy.c
+++ b/drivers/pci/msi/legacy.c
@@ -45,6 +45,7 @@ void __weak arch_teardown_msi_irqs(struct pci_dev *dev)
 	msi_for_each_desc(desc, &dev->dev, MSI_DESC_ASSOCIATED) {
 		for (i = 0; i < desc->nvec_used; i++)
 			arch_teardown_msi_irq(desc->irq + i);
+		desc->irq = 0;
 	}
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

