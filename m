Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675053;
	b=RzhlyLsJA+mRSjNqvd6RU+N5+nxll3niEKRbHJ09eDKT2aS1xBL3GLhCqxk32p5IX7gg
	 Wv0wG3NNFaa0jkntoZo5vIG4YA3pokYjy4ZC2oIwWKOjaS/Rg+8fqgXtA1zPOhkHdRExP
	 3N/O4dNwsBmnitsz7AAberb4aWqtBfFK7giwIZQTbuwNas2oKI6ZBfZm4b0oatnbHOdfG
	 y9Nty2PS2dhcb0ZibH3eoE4a84O++7GokC4xn7tnEIOSXKzD3PU4AhzEEBwojTtx3mt+/
	 vBwep5g+/6oT11zQC6PtuhqJvbz/J6URPd/u5kLdylibGPLH2n+cEy+0jEq7jHAfjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
	b=aWWO3R9tMOiN8Fl5penr9udAw6GqFKe7j4IZ7nUJKc8P5PRrelWJhP9IPqNSu5qM8Ek0
	 R+CyUcYOxxGCukPPh6NGzvAGgDX7166tjKSXxCCCf9UovbC2BQmOxMDQRUdlaVp77/t00
	 CcD1KVb84W+fE/dispKTMMlgZqhnv7U088ByueJiEWlC5vuXkdTSPd0tPlR9AiTihs52b
	 Y0LnIzF4plFFBjUYZ7Hv/+Yoae4768ZLup4DfDyhJni6gdwdiUJ1y8fiP7NrCxUUtD8rO
	 Zl4fNa7+ETta727ZSE0iLmP60yOaQ2UNtvViSgdKAdLK6zEtgwN1/Ie2w7n2h0/E2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f3JyBxjX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB33606A32D
	for <sparclinux@vger.kernel.org>; Mon,  7 Dec 2026 20:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f3JyBxjX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so3079751f8f.1
        for <sparclinux@vger.kernel.org>; Mon, 07 Dec 2026 12:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796675051; x=1797279851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
        b=f3JyBxjXiVqVPxKu4+cik4qSuSRROprQ5vL/Rhk6h6qWOE7Js+hphDIIa65ZDgPYVe
         /0N76PosEa2oT3UEb0edQ5tunVDJyuQSs4CQE71QOz/jA/X88akHdMge8JE1KG9aDK5a
         QwFkGzEZT1q74mJDsAXhpgp44uBBAQ2yp0V+dZt18zMYNcfsXhmk6wVBUFhSUb0YNmAj
         hDi2uVSu3FwUa755UtsO/pDNOfq4OzVWSa0dO89cftjExilNAhQ+g3Mp7RbVnVrV6Hv2
         96TrEzfZm2ZaB9iGwbez+wJHEYzDxHIQF0+EIx55Hr2niIHeHOg91PLRctQd4aF/lLgm
         Mn7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675051; x=1797279851;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
        b=dm5ui78c0MeEdg0dNBwRW/14Pla+jBKbcSGEwjQFap0gDGL635TgzLilIC25qCXah3
         KErOOnkAItJroPtWHt/KTBP7s4045EGD0oUf7uRyA8U9AeJIfFaMu6qCR1cyv85JCag8
         p4RLEOPAP9oA6kfY5PQe+4m0rheoXikPcfePl85qKQLUkAyyNbEcLxLkV48TMyztkGTL
         +SP0726RglYnw/UzkYJcyj9hcRmRdJADMOmEzDWt+EA9t/kwXVQIEnv0OLQB3naZ8mjp
         jmVHXZVfwFjL1XVEjWmbxUOjFoPMtL8G1QVR6o2siJBD+znQaxtuPHGKF6Oef9G7VIOx
         svqw==
X-Forwarded-Encrypted: i=1; AL+hErFS8IkWBxH+G6qAPj5lIm01p/ObtjLtdZTxno43jbtkx7ag4bV+mGNVMAEfsQBmJFOMvK7/ekAGLgEu@vger.kernel.org
X-Gm-Message-State: AB4q+uGoPOFRt6BgmSQrYlA0j40qFAOIWQLgQ6cib5h5DvwaC+WN99M6
	aEwVN940iSM8BJrmkcGMf8MeuzO9cSi9GR3CFs8TDu4aDubEs60rO2kQ0CWQS5sqUzM=
X-Gm-Gg: AZFdTZfFUWrFtqATW4zGZ0qlv1OtKxouyUvBuSyq2yME1NZ1Q2ZpeHQpJ2vueeLUA+H
	M1ZJkQ/C+5H8dwppYQRZaiQvatzzL+RetSdDyEEdPyMhDVuetNGReuvBp9mu6Af2JDy6u7akz0k
	odAcpBo6r09maGphC2hIrmJ3c84hWngYoGCEjFXLhp29+MdNP49YLnZV8VQx8uNE8gaxrcAx9i8
	EqYdCtHITatSbiNSqYvyRUZ21YLNFgFJuBg+XadHgdL7YlrhOeODOLHzWSZS/YnwUCIALmRzIEi
	YwqF4vk04pDySH3nnF1t60LCydlwtQ6Ify94OPzgmnyswwS5fGwi/z718nLZmTf54Kg6T+BGwCe
	XipndUurBVNwoyEk9B8/c47msnAsJbJqZXBb1xbtA4918+SqvyBaIseuvAen5ui5joSwpqk3xeO
	at0onQ9A+jqeMcP4OMn5NePRMYWWLUO5iEg1U/00FKExVHqA8tyQR5Daeeev2cnOzj+O5yBl8tS
	rShCsEq/UqpJJejQe7KbGXGrePDDGDcaBsajsfTknGDCr0gPFl1HcxpH08bhazsUwfboLhkf7X+
	XGTHbp46SkkRui4xR6Fi0yT6RYC9T+9FYkjWxNrBJl2AvTXA6NI/MFg/Nfsbut4Nbwyr8zKKWFA
	=
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4d1eae45707mr22419203f8f.49.1796675051464;
        Mon, 07 Dec 2026 12:24:11 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d16e29b89dsm28835773f8f.8.2026.12.07.12.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:24:11 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	sparclinux@vger.kernel.org
Subject: [PATCH] vio: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 21:24:01 +0100
Message-ID: <20261207202401.1830399-2-u.kleine-koenig@baylibre.com>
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
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2586; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=owDCkaPwFoxVFRnsodwpgaIlNSVUnzrTQRHRFEBjoLM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFxXi/jX0o0gR7DFgEKg28daNa9uXLiwi9mlMr geyOmQ0xSiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxcV4gAKCRCPgPtYfRL+ TsYJB/490PmEUNDdfCPa/U0oeGuPiC0WZHhb2ruslGOsikUQDO9NGkg+Q/fG+kskINCGX/ROok8 Xo2btlqxFxUkwwBu2s5zxLC6j+i5bf3f0FlzI/hv4N9RkqYn+POj5orz+qXbHGkCM8vTWF6EWu4 w++3aSyXN/fuRw5U3O3JxeeTyrD2PfT4mr2Zzhs16Yd+zz1MblV0p5AmYc5gBXrVIbTFz3FFM1+ e7Mb/1/8bHEI/IMVr7m1F0kDnK3piMR7vTNStRI++5353hbGZ4PlrL3UvdPu/snHVBRNB+dd743 u86kxwWWb1SAeZN21eKRL4bvM6PI7JG2kCd6O8VhtIlGZzep
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From the various *_device_id the consumers of <asm/vio.h> only need
vio_device_id:

	$ git grep -ohE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -l asm/vio.h) arch/*/include/asm/vio.h | sort -u
	vio_device_id

So the include of <linux/mod_devicetable.h> can get replaced by
<linux/device-id/vio.h>.

This change brings us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

this patch can be split per arch without issues. Just tell me if this is
desired then I can send a v2 containing two patches.

Best regards
Uwe

 arch/powerpc/include/asm/vio.h | 2 +-
 arch/sparc/include/asm/vio.h   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/include/asm/vio.h b/arch/powerpc/include/asm/vio.h
index 7c444150c5ad..0813ad777134 100644
--- a/arch/powerpc/include/asm/vio.h
+++ b/arch/powerpc/include/asm/vio.h
@@ -14,7 +14,7 @@
 #include <linux/errno.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/vio.h>
 #include <linux/scatterlist.h>
 
 #include <asm/hvcall.h>
diff --git a/arch/sparc/include/asm/vio.h b/arch/sparc/include/asm/vio.h
index 0ca8c3463166..b837704cfc2c 100644
--- a/arch/sparc/include/asm/vio.h
+++ b/arch/sparc/include/asm/vio.h
@@ -4,7 +4,7 @@
 
 #include <linux/kernel.h>
 #include <linux/device.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/vio.h>
 #include <linux/timer.h>
 #include <linux/spinlock.h>
 #include <linux/completion.h>

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.0.rc1

