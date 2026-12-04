Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380407;
	b=KPhKvFZdzy6XMo21WaDpKwTBqaKGpvIc2rMlTPmmHulARspgnAK08ppku3Ls74RhunBw
	 PC5xhSPScmbjQnpLq6SzuSskZ99409zkbWYY3THt6Wa43XemUN7F3RipI9wnR27h3UD6I
	 nK4TfUesBEKU/E5K0ne2Pd1kap8FmJ+s6Te5Pz4CUVQQWs4yEWjHeItyZyzF1rM7QTgVi
	 ypOkhZvAmX0xVuUC4tNjgquy9R0BfZ1L3KYjomEazBr7QRMXcdWh7XKmL2/DzFFlVbGnn
	 tYLW3oV4fJx3NXSTUSoWJJq/AgkLSr5aor0kfCFE65t4woBP9IBeg66cH+KSSsFZ6Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380407;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	b=QtZCJk936lBeDBTnXAUq2nocYishJ7IfhbaNdz594xqmTXVlkpVqwYuxt5sobXJMyThX
	 pQb3uUp3zRuChBSPok6Ki3nQtQH5MkvmsenO9lPnZBCCaa/va523h3csfX2Pv9wwyAcv4
	 heNkkXOyuFNInHy8SIzJifVdnnTDcFR9kOmKosMwGXSQYqN5yKUyNL8Cy+moypXdnJ3vg
	 FTQ1bph8+B0APhCHNIUIPjtJsG1moht99prpGecVfWRv3/8swLVyBKH2toL3nfcK1K0sq
	 P0UzHBKA9VUXVkp4noThb84EuqEY2QVCcGsudqesI4guNbcE23gTgz/Z+9NRw18uI/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2241606A322;
	Fri,  4 Dec 2026 10:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA8E1F000C2;
	Fri,  4 Dec 2026 10:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380407;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I9xVOxy0MOoa8jY8eyYN/A7P8zjyZT6RPkvrW19Fhq38odaLFmjDxObfzpvtZJyga
	 WFXAThKskJGfHRQPc7o+Rny2uC0TMYvAPMm2AtXsWtEwiArSsNM4dXP8UKLKuryENA
	 8j4Zip0Ce6vgkH5SeoeeYsa2Z/4p8VrBmKyS/P104DOanQyjXfVDrrGebLMIyNesJC
	 m6cWnj9x9vhQKwVxbRQsyE3EKvsfl+apMdjbeYPT68pVZd0ZB43q6PhwNtFLovOk3p
	 1uj7d6CTP4vnUHRqCIVpXuBZImlNGwRMnkRBMS1MCoKFKFz7CfVrnVLcW8K1R2LvAN
	 VwTt1ajJlq6gg==
Message-ID: <dd16168b-d95f-4cca-bd53-65267210db04@kernel.org>
Date: Fri, 4 Dec 2026 11:33:20 +0100
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 sparclinux@vger.kernel.org
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 04/12/2026 à 08:26, Thomas Weißschuh a écrit :
> Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
> includes this header all other architectures are force to provide it.
> But on x86 all users of the header already include it explicitly,
> making the inclusion from linux/clocksource.h unnecessary.
> 
> Drop the inclusion of asm/clocksource.h from linux/clocksource.h.
> 
> Also remove all the now unused architecture-specific files.
> 
> Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
> Thomas Weißschuh (3):
>        MIPS: vdso: Drop the include of asm/clocksource.h
>        x86/vdso: Drop the include of asm/vdso/clocksource.h
>        clocksource: Drop the inclusion of asm/clocksource.h
> 
>   arch/arm/include/asm/clocksource.h        |  7 -------
>   arch/arm64/include/asm/clocksource.h      |  7 -------
>   arch/csky/include/asm/clocksource.h       |  8 --------
>   arch/loongarch/include/asm/clocksource.h  | 12 ------------
>   arch/mips/include/asm/clocksource.h       | 11 -----------
>   arch/mips/include/asm/vdso/gettimeofday.h |  1 -
>   arch/powerpc/include/asm/clocksource.h    |  7 -------
>   arch/riscv/include/asm/clocksource.h      |  7 -------
>   arch/s390/include/asm/clocksource.h       |  7 -------
>   arch/sparc/include/asm/clocksource.h      |  8 --------
>   arch/x86/include/asm/clocksource.h        |  2 --
>   include/linux/clocksource.h               |  4 ----
>   12 files changed, 81 deletions(-)
> ---
> base-commit: 13ce64b722d15fc70ba54dd5d4bafc99f2a1bc11
> change-id: 20261203-vdso-asm-clocksource-066f9c12d20d
> 
> Best regards,
> --
> Thomas Weißschuh <thomas.weissschuh@linutronix.de>
> 
> 

