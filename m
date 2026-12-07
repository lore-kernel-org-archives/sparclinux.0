Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619833;
	b=4aU2PtLf7ivDJJdiVlndRtv1iJF7xOWby987JaLLX2Kes8Hu6E8DFfooaaVIAwlkAiku
	 SZByBI3irEyBuciI8AIZdM0FFVWapAT+sgD9MB6dZXt2wZIe7qroiAAjwhnTPl+k9cYz6
	 Ho42rjnVl+GZDR8zO+YB/aatS4L6tbEGMYpWiNvl5mQ6uJCiTO/z0kX5rsjM1rf38U4lx
	 U2KN3rN+rmQAQ2J96MVdM/UOAQehAgJu2PYZETOhxj25gqS65S9Sj3CpD4z6yPHaapON2
	 Ud/r+MDKqUm58KTKEjYapNLg+vu5SyJH670lP+ej8gUpQkCFcoqfXwWBAHVPogBJilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
	b=pW051DxwBkQmDPKl2OYRawhrogO5Z4BEf9WKF1QEAN8ZuKftiuATyyXlUpZkc5P3XvKK
	 Yc+BEY4lhPVs5amIHYK5ZfxFp3gZL+L4D6BZyAz4zh3SQm0jextHK0xvhJT8WCZYMIjWA
	 Bsvo2BA7jiUfTuEgw/FPKWPaYU65qUHnP8XiZrH7BHjrojzC5r7zC/GJ+QF9TNT0jzXlk
	 knJDRs5AruoqtoZFO46HdZ3t9VmGBIE/HrZM1o4Iron5u3k4OiYs7zsonm2av3Yx4vkjN
	 1jRMpXD7ETybwvryeH3dJ7LuqIjyRteEnbH4PMjH/w+ihSvJWqERUCzVV4hPKg66UlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPn4n4Yy;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E562D606A336
	for <sparclinux@vger.kernel.org>; Mon,  7 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E562D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPn4n4Yy
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1356565a91.1
        for <sparclinux@vger.kernel.org>; Sun, 06 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619832; x=1797224632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=sPn4n4YyDWuggzXDEhf8Tw5k832cKCxZH8e3d3zQoho9uTxlOAShcOWP1jGIMM99lQ
         WAzEQ4RTSqyFQk5ZNXHf/eRmgjlfuKAY3OhasZ7ylO93wsLLItPbf4LlEGOv2f29eaUo
         HQULTY6tSVQ6Eetp77B9DWwH7n8oAZINgADEwc0QX1QuHUEmErLkNj/AfuXx97rt3S5z
         T594o2XilVvdgTuTRZ4hCEVVvBPcTxoqP8QuJ/M0mTBnGCMGtz8sVTY13OBmmlKN7+wB
         iWwMk0uGeMrJzpyMd1UnABpUMKUfa2m2y9gltujtygcoAWNNtWuEexBUPiMa1wXGexh3
         u3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619832; x=1797224632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=JiUcG0raQmEK79DqJh8ejGZjzFpsIKmM9NcVO3jGSqDFJtdGpDR3iwW2DkMOnxlAgk
         m2V0EBdQwdrSJAU0zUOdWHwszYhEhn8SHiT5DqCwKZA6qNL/Rtf0zQi+wXPjOlONCyKt
         HbDXj8Aj1af7xO/+iVnu71njwOw73nZDZRXAytBgBxVmULzHoS6eZ3Oi13kB2W6iG3o4
         AR+Z6CC3y8hxTrZnF7PtWXOLy0nJ+7knbCUpn8dXFKR3pJdP28rLz2ZoQgZVWWubEsoJ
         XfXC0Rlv2DPddCcpaXMUzJLTUDnHqsk9FD2WK8TVD0vFBkCoxtaA2KEKCaSmA/CiLnY3
         d4Tg==
X-Forwarded-Encrypted: i=1; AL+hErF2d84E9YCkphdGRNCmtTiesYE99/Nf2vbi/NCau2DLbIoMbESdPXtk/gbDjdk8DBRx3HINMPDHvFU8@vger.kernel.org
X-Gm-Message-State: AB4q+uE3O/nXTXqd60QWrFvLtDpO0+CpBukkLDX0OV5iD09ZsBLEP2sI
	7ceUij51S4ZxFK2TKYXZ9kMxT6IklNVDunWcFOl3UuWFmE+R5UfVqMTr
X-Gm-Gg: AZFdTZexBL/3F3333P5lFYQ2gK14KFzaxg78Hwtv6NHFKoZ6syHa1vogFZzoBikgjrE
	I+dtjjWIJEt0oL4zN9S/KC95kj13fhs8DVw1nMqfaiBYIMysUcA2HficCaWsuxXessN2TwY6g9S
	9Y1tlQq/oDp4XiK5FAz0QihW5kVJhVRF1oQKu3mnmR2Z6PH6Ukjh20wcXeDzoHuwC06j0K0ubro
	hRwjg7Fw4ClzQvXZ5GEDvGoC+Otx2NHTIevXLOYa4q8dyC8YW9JSHQC3ElEaQggUqB5kn99pcg+
	E2Oq4duLYwrj4Ye/KwmQrGzM4CER4VBkZpk6Aly2N3G9HrHYuko1Vi+6qsTs9kbbT+0MtzBHyFC
	VBtEAXV0OOj9q1M0hD2yEIfpqRAzm/aOGXcFPQxk6w7fTA6tKVdNiIgU1wxu93wmJn61DPDgc4S
	OnbELIevTeJd6KaPMNdX9IkfI+rmiuH6fuWkm9kyKQRR5XbI5r6j6RnDKOnq5eB157qRLMsMYJ+
	2ek18etpXLHsaPkaKwpDkRM0dSDSD2eI3dt98YtEGiOfBVbYwCzJ5vuwYWtWrXQ+r9LrHlLGk0D
	8UylwUu86yozOFExZ0w2MQ0DeFFGdbdYlvRoU5hoO+1bzKv6nZXSZgyGJwHFFOyi8guw2RQs36L
	/siRrgCWDPILScIY46qmyTqarKgZ68G/Hf4QBaTMnSQoQh3omg5TCpYYTNtMMCLiW1dXIj+mdgp
	4qPQkwAk7bJdLxlyH4p0j7CnKolQzsfYg=
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr8908694a91.60.1796619832180;
        Sun, 06 Dec 2026 21:03:52 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm20456871a91.10.2026.12.06.21.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:51 -0800 (PST)
Message-ID: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Date: Sun, 6 Dec 2026 21:03:46 -0800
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
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/27/26 23:33, Qingfang Deng wrote:
> The BSD-Compress decoder assumes that accm is 32 bits, but declares it
> as unsigned long. On 64-bit systems, consumed code bits survive the
> left shift and corrupt the next code. An x86-64 PPP-over-PTY loopback
> test reproduces a fatal bad-code error on the first compressed packet.
> 
> pppd normally requests Deflate in preference to BSD-Compress when both
> methods can be negotiated. If BSD-Compress is selected and encounters
> this fatal error, pppd disables compression and logs:
> 
>    Lost compression sync: disabling compression
> 
> The link remains up and traffic can continue uncompressed.
> 
> The core compression routine has remained unchanged since Linux 2.1.67
> (1997), and the decompression routine since its introduction in Linux
> 1.3.33 (1995). Later changes have updated module integration and
> lifetime handling, kernel APIs, allocation hardening, metadata and code
> organization, without correcting the decoder's accumulator width.
> 
> A related problem was reported in 2024, when review suggested using
> unsigned int. The decoder still uses unsigned long. The PPP protocol
> drivers and compressors are orphaned.
> 
> Retire the optional and unmaintained BSD-Compress codec and remove its
> Kconfig and Kbuild entries and defconfig/selftest selections. Remove the
> unused internal DO_BSD_COMPRESS definition. Preserve the UAPI protocol
> definitions and generic compressor interface. Deflate and MPPE support
> are unchanged.
> 
> With the optional BSD codec absent, PPPIOCSCOMPRESS returns -EINVAL.
> pppd already probes kernel support and disables BSD-Compress negotiation
> when the probe fails.
> 
> OpenAI Codex assisted with the commit message, cleanup, and PTY testing.
> 
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
Hi, Qingfang,

Thanks for this cleanup. I wonder if this is a record for the longest 
broken feature that went unnoticed by users...

There is a remaining reference to BSD-Compress in documentation:
Documentation/networking/ppp_generic.rst:(Deflate or BSD-Compress 
compression), as appropriate.  After this

If you fix that (just replace it with "Deflate compression or MPPE 
encryption"):
Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Ethan
