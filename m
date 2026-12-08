Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712225;
	b=y0ZCysf/4uga4KQ4sceE6RAYHAfMo713fjcwFRCTaadqqbmkOei+hPYh18RMFcb3/GHI
	 PRRokQz0+ix7yN+lXKHanvNEIBVb/W0v1WpZEWLhbO1B04lv985/9wc7qjPZG7Ft0OB3M
	 UbjPCnxw0ttf8+MJQ7W84qtV776OMGsb6pssh9zwh63m2fmyb34TVcg8CqtXdEYWf7lXP
	 T3bcIQqbExGaH+FJadia9xAmyw5nw8c/QFJXKgI4dN4vg5NMSOKNIaGsUtPINHk7ekXaI
	 Jq8pGASfBOgXJoZNWpRJW0RbZ7whhNMAxpnJstjXOywo4VCh9oZQ9oq30ZMXxQcmkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712225;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZYVfZilIUcDm5w9RmN0NxzzUHbSGFDMM/aSWKvT3O7M=;
	b=lH7tv3YWlhQA/Ua0bKcJ8bh9J4vljsrCMBb4ussMMGP1hp/uQBRQPMi21NidyXtOOBT3
	 dp2T1zOxjCZI1T1mPds4zI6N5Mycc3coPMq1gYbIW5S9y9CxMRwt0C4eXviskMx0bkRIc
	 0Y4JjXPVmqKEnnSjPTWn/vtwuyHERKIScefL0SU8wYzU9EsKZJzfnEKpZhSMDJGZobrOH
	 eVuKEENUgbUHue6JWnahlxbtwWxbaRE+wZLSIZqjLyl/pfb8ys9+Eyv+/IkSk8Rv14bN8
	 zCZqoxTYBU5wrNFBNkh46CR0SOZIQQVl+DmMP1BSw0+D/LD1Nzc4gpDTeAEmjiyqhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WrHaU6Qf;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA82606A31D;
	Tue,  8 Dec 2026 06:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WrHaU6Qf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZY
	VfZilIUcDm5w9RmN0NxzzUHbSGFDMM/aSWKvT3O7M=; b=WrHaU6Qf2AUjyNu1By
	cVmnD+dQFc3KKSU/OrOUvUPwTNOxl5wFDqX37NoGhQz30mU/3rl68S/2sOH8HKPn
	xWiyoREjM6HqLwe3zkggi2wk2VkgrPsU3+2jcPf4hruVbaapz7/nImv/0bxojCxV
	w1IjWbAFnnqkjRq1ZB39tcEYY=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDn7_76phdruwe2Mw--.10729S4;
	Tue, 08 Dec 2026 14:43:12 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	make_ruc2021@163.com
Cc: sparclinux@vger.kernel.org,
	akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: [PATCH] sparc: Fix leaked platform_device references in IOMMU setup
Date: Tue,  8 Dec 2026 14:43:04 +0800
Message-ID: <20261208064304.4110323-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDn7_76phdruwe2Mw--.10729S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW3Gr1kWr15XrWfJw18Zrb_yoW8uF43pr
	WkCFZ7Jr18Ww4kCasrJF1kZFWjyrn0qrZ3X34YkrWYg3WYgrW7XryFvasaqw15trWvka1r
	t3Z8tF10qa1DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pipVb3UUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9gGKlWsXpwGSxQAA3l

iounit_init(), iommu_init() and sbus_init() all walk the device tree,
look up the platform device backing each node with
of_find_device_by_node() and hand it to the IOMMU initialisation code.

of_find_device_by_node() is documented in drivers/of/platform.c:

 * Takes a reference to the embedded struct device which needs to be
 * dropped after use.

None of the three drops it.  The reference is only needed while the
IOMMU setup and of_propagate_archdata() read from the device, so
release it once the loop body is done.

The devices stay registered on the platform bus, which keeps its own
reference, so the pointers cached in dev.archdata and used later by
the DMA and IRQ code remain valid.

Found by code review.

Fixes: e003934876e7 ("sparc32: Make IOMMU and IO-UNIT init work with device nodes.")
Fixes: 046e26a8ba10 ("sparc: Remove generic SBUS probing layer.")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 arch/sparc/kernel/sbus.c | 1 +
 arch/sparc/mm/io-unit.c  | 1 +
 arch/sparc/mm/iommu.c    | 1 +
 3 files changed, 3 insertions(+)

diff --git a/arch/sparc/kernel/sbus.c b/arch/sparc/kernel/sbus.c
index bb2794ce7aad..26844dc2db83 100644
--- a/arch/sparc/kernel/sbus.c
+++ b/arch/sparc/kernel/sbus.c
@@ -671,6 +671,7 @@ static int __init sbus_init(void)
 
 		sbus_iommu_init(op);
 		of_propagate_archdata(op);
+		platform_device_put(op);
 	}
 
 	return 0;
diff --git a/arch/sparc/mm/io-unit.c b/arch/sparc/mm/io-unit.c
index 2b5e40cc9d58..28be23ce2f69 100644
--- a/arch/sparc/mm/io-unit.c
+++ b/arch/sparc/mm/io-unit.c
@@ -84,6 +84,7 @@ static int __init iounit_init(void)
 
 		iounit_iommu_init(op);
 		of_propagate_archdata(op);
+		platform_device_put(op);
 	}
 
 	sun4d_init_sbi_irq();
diff --git a/arch/sparc/mm/iommu.c b/arch/sparc/mm/iommu.c
index df0eb99a4175..7b6f10d9d901 100644
--- a/arch/sparc/mm/iommu.c
+++ b/arch/sparc/mm/iommu.c
@@ -146,6 +146,7 @@ static int __init iommu_init(void)
 
 		sbus_iommu_init(op);
 		of_propagate_archdata(op);
+		platform_device_put(op);
 	}
 
 	return 0;
-- 
2.43.0

