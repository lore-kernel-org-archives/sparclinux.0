Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740123;
	b=htz2YY7eeIaSiAoHDkeJGnpTdluHnUMb6UO+H8lACmjAmEZyho+pcaj/nw7v7MnP3r5t
	 UPec3Iar34kESVVS+/l5XVG5SJEIoVFSmDv8M9DHPY1cTtWmCFR6qCrVIutnHpKV+lrAf
	 e8gXyVf5Yu2fsADUjiTsMMkDJSE+BIu1cZpsP6LGzhOQF7UF5Gvi1du2BzmcDl/T4lPC+
	 m4smJPLxkAd+JWxy/Pi/1Z9ErdsKDcxNg6O76Lpr8UJwr9YoZf1LljvFfOaBGoP0Tmojn
	 ZSBAuaoakpLAQ2MW8/TmAnCEZ+jri+2VV1pg0uFAuTMBgFLdXVZ+Jz0m6SyUTRUaRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KLl6JCjPclNVK8G99sW0RehQO857yPzsggB2rshZc7Y=;
	b=pSCvX/hQxyTo9dfGqIWk35qePn9iD2tB4sVHtiiVu8Tj7PJxF6HOov8YPt8wVSIDBNWg
	 ZAQdq66Z74iieGFlebiTW9QXSixSJ2JKD53X5UN990ON68ki8nGZLXPY5hrSurzB8uIUs
	 w4SDOf5qBNmyqy+8IbbsTql0TTmiPjY1i43ua/GAZGjRiFrp5XSkxpbF00s33SarcipZC
	 bVdOaPJh+dh+BCw3uLRmh7o0OP1275vCfJPPG/PScH3riPB7xbSp50+JbWBaipLxMVAId
	 c1hPNnuYDmRDvrva3+RGlei7v38TLfMy9F506u2kVMycr70XUPJlTqogDcEwbFPmcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSN7c4P2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F474606A31F;
	Thu, 31 Dec 2026 18:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSN7c4P2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64041F000C4;
	Thu, 31 Dec 2026 18:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740122;
	bh=KLl6JCjPclNVK8G99sW0RehQO857yPzsggB2rshZc7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSN7c4P2TQQ3tVO4hVqOHBGLa6iB39BgDf/GCOKmb6Ud+7G8fGpbc8/CphvLgvHE4
	 bo4P4Idt0gnQRn7LI4YANaxqRatHdPcO/hR4aCqT1uTq5KY8127j7p9M7Yvno7Epa3
	 ucp8C6pDgO5qHVajOOCdd6vaFEKr54m2xTxpHY948pvBOcKc6Mc4L6egzXDcwdca+h
	 SB6VV0TyMfpPrNL+SKyGp8Esy3xMlIXYaIMwTz6hYzrUB7olhPVcriD0XpnfAlBLVB
	 y/ZK6ObSlqESRpdIN/QGdjI7Miv9+xAhU15hDYZd8Lgw17Y9H0E19oQv9eifzt7/49
	 dioC+eEJammfg==
Message-ID: <sashiko-outbox-294150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/MSI: Clear desc->irq in the legacy teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-pci@vger.kernel.org
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261231175219.26654-1-kaloz@kernel.org>
References: <20261231175219.26654-1-kaloz@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:02:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/MSI: arch_teardown_msi_irqs() leaves dangling irq_desc
  msi_desc pointer
--

commit 6a9d80461f4c382852ddc26fb2e354b4b111fe2c
Author: Imre Kaloz <kaloz@kernel.org>

PCI/MSI: Clear desc->irq in the legacy teardown

This commit clears desc->irq in the weak arch_teardown_msi_irqs()
implementation after tearing down each vector so msi_domain_free_descs()
can free the MSI descriptor.

> diff --git a/drivers/pci/msi/legacy.c b/drivers/pci/msi/legacy.c
> index db761adef652b..f174859485552 100644
> --- a/drivers/pci/msi/legacy.c
> +++ b/drivers/pci/msi/legacy.c
> @@ -45,6 +45,7 @@ void __weak arch_teardown_msi_irqs(struct pci_dev *dev)
>  	msi_for_each_desc(desc, &dev->dev, MSI_DESC_ASSOCIATED) {
>  		for (i =3D 0; i < desc->nvec_used; i++)
>  			arch_teardown_msi_irq(desc->irq + i);
> +		desc->irq =3D 0;
>  	}
>  }

[Severity: Medium]
Can clearing desc->irq here leave a dangling msi_desc pointer on irq_desc?

Once desc->irq is zeroed, pci_msi_teardown_msi_irqs() -> msi_free_msi_descs=
()
frees desc immediately.  On MIPS Octeon, arch_teardown_msi_irq() in
arch/mips/pci/msi-octeon.c never calls irq_set_msi_desc(irq, NULL) on its
static IRQ descriptors, leaving a dangling pointer on every teardown.

On SPARC64, sparc64_teardown_msi_irq() in arch/sparc/kernel/pci_msi.c
returns early if ops->msi_teardown() fails without clearing msi_desc or
freeing the IRQ.  That leaves a live irq_desc whose pci_msi_mask_irq() and
pci_msi_unmask_irq() callbacks can use-after-free desc.

Calling irq_set_msi_desc(desc->irq + i, NULL) here is not safe either, since
SPARC64's arch_teardown_msi_irq() reads irq_get_msi_desc(irq) before calling
irq_free().  The arch teardown hooks need to clear msi_desc before releasing
the IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231175219.2665=
4-1-kaloz@kernel.org?part=3D1
