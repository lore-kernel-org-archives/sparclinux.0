Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604634;
	b=mZmFVhuinmLo/faPYGv/s2MzPc21rYM56t+pA/M4wxa7bf+7EO2Tl43y7UP9wLoau/Ru
	 pvsRYayNS1q950bZI0ttbrqqeuyJxWQiDd1sOA3hw+bb7mfi8LwV2Um2zByxjvSdtiGJ2
	 Rmw+ZEYI2v6/UBqWSgdqRb47OFKGvIpVCUnTF0OeRuBxgAitYkaq/UUYxLq6nhTOW8tDM
	 jVvG1LqzMQVK/zoJN5JNRmV7+jZ2SObpbjP4Iat4RcvPRoI8g0JQDLTwVg2lUw0STIx4c
	 vzQst+ls+jkkw6dEsvtEN8Za8OPalos38ttmUfsIZuYkkQylkcGQJRGwLYAOrIR5D8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604634;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nAlGmCtmPYRlAiEYRR7eXs38Sfd3EPbW2eXNGqrKamE=;
	b=LONq1tRSmePFo+LOAV49llbS+fSYKUMa4mp4u8awoWD/H80+ejLOUkgyXaAImSIKpNwy
	 syMx0F6YpDPiHHel2VhE8Gw/revEvAvw0QfSAIEh3MRlmwFltiuT4AjhDOSmQ1IEfJa0q
	 /iexY3PRgt//nQ77zeJw57LmhNdhJS1wW1/g5DPSgewXQyYdrf7wN+EdW+4ixU8Y4DBZy
	 IF9CK8r6MnaqFaDz6x6DeJgHr/86glf6FQkV/9/67Tu9lWU0e4tZneBlWJIUNW2IdTmaZ
	 jZqbIX0AAn2lvLUVForC4uSzecizjUz8lEmabI/xNJI9WZ6XiqFRBC/jIZ6Oyd2v56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0gJCx+kh;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5062606A32D;
	Fri, 18 Dec 2026 14:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5062606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0gJCx+kh
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B6D451380498;
	Fri, 18 Dec 2026 09:37:11 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:37:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797604631; x=
	1797608231; bh=nAlGmCtmPYRlAiEYRR7eXs38Sfd3EPbW2eXNGqrKamE=; b=0
	gJCx+kh04c+4xOxO7O28kbhcj27j9Yla/5cZ22HCSlQn8Eqm6K5fBaj96HcgAEXZ
	OE7E0Oyfd+qgy5fHCMydOROw+fNe5P5dQQnjTQKmxjwz0dMth2AyPbyJhws3Zekh
	+T1DoeTHXqA63Rzh/mo4GQlVyvciGQ1R0SCYs0D2132jOuX3prpo8ywxp26eHT7B
	+asa7li8En3VyRiBb1Puko/j19eFMQF94qdh3FdFU1XB5bA5QTaWrTf41wWa8+Dp
	CANDhz7Ty6TMKMPNopU6nlhHhAi3WFyOZfAmoH2giBEm6MG1RB0+DNLS7tl7k+hP
	PvniHEz8R/k4Ux+w+WpcQ==
X-ME-Sender: <xms:EUUlawHhQvyYAfK9KsYtlILbuiJY18W_ZRtcZYewr9hL8XAtd6hgUw>
    <xme:EUUla0KHG6WCewkHccJuRSlnBp8s3SoD50GhkXJXPVdm1Ns5ewc8qqGWf59K6idxw
    3ri62IjIFWDZQ2M845-VgIJuyxN0b-SsDDBAl2YCl2CHiSeV6VLEw>
X-ME-Proxy-Cause: dmFkZTGmHkfFPTPewBWs9gXvkoU8qHPWZsjnud+FchTCVuGLHFR/gB8+TSU01vjpranZFn
    50T5J1/m5FXckley/hDJEqnMpMpOjJElFMn35GrUWl6foFhZ9CXRDv85dphApEnSakEDAR
    CqZSL5QafMRZUrAzuegLjyKebWmKk9/H/jLZxNOmN2bIrydriEbzfiEIrl2oU6st+nc0gP
    +SL4LvDwCVs4OCSogs2hfDcryzeih8zjO7Yf8g47ctPdGDQqBYw02thNCgz9wp/Qb7i27Z
    eJ+2xwLd168yscghmZV9n+G1UeLdeMInSM3pDGyQFxZjDPtQu5C0SRrpylhxjvc/hky2E+
    gacGYjhqv3Rqj4Pdr/5G10xzTzsEadqegzSrmlapN4ix8d2RU+yYsAcHnx5QODb+gNDRrh
    KtALAOPdTcePqTsNja9Fq7kFG1KhqVG7Wmqy1YvAwnzchtsRhZbuEtvNnDspQ7iODvjCga
    t8kdgHoC06Fhq8fOcpLXIuik2bpZVWjvIE8X67X16oMKF0H2x6MyR3PRPZbotWHFRXmh+x
    uis/T9YkyLNNVWikPwJuQxg3FUO/Hf8a4SCJXi1EMwLJtSZzTFbJHyFtSbbvTSQeNO7+1q
    ack7w547e5PsHw2NGtPMMcbX3+KFJQ6R1Sfy5MSAuG0DEjTLshmMa624X8Ug
X-ME-Proxy: <xmx:FEUla0D5m2rdGEYG3D0wcDF0NyCt9X4ULVHjXcys9jD8r74TCx6jIA>
    <xmx:FEUla1_Ev-jJa7-Iia6mTKzwiee28yRScpR17Z1yMGF2gAJGquzHbg>
    <xmx:FEUla4r70mF9_WIhL9k4fXcv6ot2JkdKCzLdQ7AJoiRqjTkZ1Ouc3A>
    <xmx:FEUla_GItffoc60vQORIKRjERtHHitcwMC0oKKA-5HunPucr55Nx7A>
    <xmx:F0UlaxiGt99VbxgMcf8O7znz5E7-nEgaNtFyX0cKkAEitzHtBciVFbZs>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C5960F800A3; Fri, 18 Dec 2026 09:37:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AynJ7ksRxS4J
Date: Fri, 18 Dec 2026 15:36:45 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Max Filippov" <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, "Chris Zankel" <chris@zankel.net>,
 "Arnd Bergmann" <arnd@arndb.de>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 "TAKANO Mitsuhiro" <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "Andreas Schwab" <schwab@linux-m68k.org>, "Helge Deller" <deller@gmx.de>,
 "Helge Deller" <deller@kernel.org>
Message-Id: <9b36c068-552d-400a-a73b-bf5449c8c3fc@app.fastmail.com>
In-Reply-To: <20261218132811.70a09a6a@pumpkin>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi David,

On Fri, Dec 18, 2026, at 14:28, David Laight wrote:
> On Thu, 17 Dec 2026 21:39:40 +0100
> Helge Deller <deller@kernel.org> wrote:
>
>> From: Helge Deller <deller@gmx.de>
>> 
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [of the 64-bit time entries] is
>> in the wrong place."
>> 
>> This is wrong for some big-endian architectures which have an own copy of this
>> struct and store the 64-bit value at the correct place in high/low layout.
>> 
>> Drop this statement and add an implementation for 32-bit big-endian targets,
>> so that upcoming patches can drop the architecture-specific headers and switch
>> to this generic header instead.
>
> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> for the msg_time fields.

Won't that introduce compiler warnings or errors in existing code that
prints them using %lu?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
