Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613522;
	b=Zpbv9ryruEXJr/rg1lK1gZUQqU5OEFQ/vVKG2iVecUMLIqXS6O1jRXImKDVSNsdaEpnQ
	 fHXqUn3XdhzeOBRLIhGWw7M9Sl2VNCv2QNVF0raF4W+DAL4Pz8XvNG0kC5rHydneI1UId
	 XuiPM0hIygfHpPKapPmIHtPH7x3RM46fObWWH1j+ZRmc4UOS2Oiv+NGjpiq/QEUvXuReY
	 UI9LPUOT2tUrsxSPo+ccc44sfFyYos+oCPyPR6UrhmeuOnQec9jtcj06t+KivFkJmxFe/
	 SdVG2PiQ1bt47M9wEPEC5/4TPexFsOF9b6M3UrNaJjlU4lnjAPJKunvzYsKo33FXyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613522;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GymVylX+l2j2CrVLD9A4Pp/u87hjb3Rmk1E7czp7o0w=;
	b=HhXrghXKWS1Pxx60T246LQGvFyunOZOy7ekrXamgRVQxF2fbV8BsiFnxqm1GXB4y65c/
	 7Mxi+ls3sXP62EfCUntRHxSfpsyp4aWh09OOeDS0qU5Rw2c/VS1frdohQDpjJNqw4VYgW
	 2YOlnF3xVyVEaj96QsPLy7ym2QZ85HIZI2oDNTPl0TO/1YmQ1KQpKd4zmrwNcr87Ne8ef
	 FKnYKfJi0sd35c7I3kX4jgvCa/4C9XmomzY0mdLPnsfGCAz2GVzGr8rtdLahMOkZD2vKU
	 umin5t/3OTbXP6iTSMMlU4rbV1L3VFsLBqRdoDuQq2WcmMMdP//P/EgDfWt+DfPBHRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b="Hie9nNK/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fjn8yAc5;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34174606A339
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 17:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34174606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Hie9nNK/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fjn8yAc5
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 38B85EC0263
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 12:05:21 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 12:05:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797613515;
	 x=1797699915; bh=GymVylX+l2j2CrVLD9A4Pp/u87hjb3Rmk1E7czp7o0w=; b=
	Hie9nNK/iiIsEHOmzZ8ixPBw+XAFiwFUFXNPWCx56vtDSVG9VjupKnJgxsCfBka+
	ZpK4RHGeLshlhCsPGQXNkOCU+KtlfLzXG9r1XX1P/tjpdTHK3qADlS+CFaloWfjY
	h9xb3reujIZt5EwD3xLBSG5Dg4m0HwncQT7klwvIaLZJh/W2pzdVl7x2en+ex+u0
	5vXMrie/hD7QhJaOZY27YL8tXDIDVufb3XR+4522oKpJMqEe9BIIVzTDaN/drui7
	6lhhz4DtMMaNs7joO96MOs3a+d4gzbtY5lnTV7wkaXnBDeZO3QG+kXF1zAxMSn7Y
	I7ip2w81uqxabFFb477avA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797613515; x=1797699915; bh=G
	ymVylX+l2j2CrVLD9A4Pp/u87hjb3Rmk1E7czp7o0w=; b=Fjn8yAc5hZqtgTZB0
	B2CPhKP1iElGhjYfviBpjlAG082FSxPlqd0WALoVNqdWJzjNAm8rn0GKaQNijppk
	hD5MNa19B6tPd9bf3JnF+ViuCEfqyg+SaoWTNg5/MPTw6G4CVyDYJLwM6goVndxv
	7htthux6ry8OGb/nCxyxjJzJq7kuyeznh3wj4PIhoLWkEstQM0fbLXN3beoaXP7w
	B7JtE8FV+LerQzcW19lfUHR+fl38XkBvB7h3kjd6z3ylxiVpkGQfahnKtCPdf8Qy
	U6WDp5gSGf0lQZ0J9HsmnDN/vm58Qi56E+zbfqfw3qSZhk1P0uGXwICJqLXnmktC
	gEPCA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797613515; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:NQ7rLSW+gFKQA0vWSd35KHBgmFEVpl0pwqEdbnqOTjIfKoz
	4bfZRNZHBmGtZIK1XZDiXhN2JslFIicUNpWsPLOmckcD+DNeqFf3tQKDtqutO1Lp
	6d4QxbkvKF5Eor8aJizYRe0hvlsI3S5BXnOaJ57xKniRu3BBeGK6XGozaLyKXMsB
	dSbBmA0Ksqm3znA63TYUAsjJMqJJVkPrR99ok6UYdxKKiYYjwwAHeKUskvDTXEX3
	U755lLRHVa8K/ogEoGq7QS8KH+BS0ezGnwBGOWPYN/utUD/fPnBUcxfYVjyHawlH
	SsA13e1ZS+AzIBWkUjwuI/YwF4OfDE4xi+70rxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fZ/fQBPkIVbLGlcihO+0V9rC9jT3ef58LywJ8yHt/FM=:lLXTrL1dNEgpXXItHiJmICSIXpvBDuDZlTTnw/1SlfY=;
X-ME-Sender: <xms:x2clazD9ey_JpkcpZlGBEJ9tC6Me9EvUgSMFn1yb7m891-_IInOuBw>
    <xme:x2cla0XBEoEur8buvwEqmkLNDEEhzj86NvbadCdweFTaAOMtP-9fBToYU8WXrYySh
    DdWodfvliYPH8uPjPC8WhdCNK-RGIyARkTILnpW69djr28A8SDbYP0>
X-ME-Proxy-Cause: dmFkZTGS0kRP10aYJA1h32FI7v2+UtI9v3Y4cH4ovPIcQbHMHJVCS5/dUppF72oDWrVyIL
    DWfSXcwj5mvRx6EeWa4w7D/KHgJHv3q05jXuEvQSCz9an3ueI0ud7mmIxwL2w1jwotVncz
    7IFx69i7fotLZSd2HlsqksjyXrHJoi6M0A4ssbH0jBbJM8ijcU1MAaW77eMPEg0UfLX2nj
    Gsf/KBrq0q4wpFd8ORMZXM62H6WT7u5gCrcbSUVWwCRJ3ncAmLUuyLqea/XGFCaibz+HyK
    CC99MIdcMgY/vNZUTnlI0jcw430RWxEGxgNrfJ11hARpRzG2nmoC/pRLJigiwR7xnBW2SF
    tliAti+shoK/HIWaGSJe9hpLGAYIK2s7pglmRUi44DpqeOptngDMH+Ky9uMoJp2H6AXuPY
    75HEWRzivyIcCMfI146TTZQXY1FRs6z9Y/r88rVykGW0NipwX1W6J3u+mtgMpTTqbkbUEW
    XilhaWbj2iEV7ojFO9jEm37YXqrm9sxGdIyyPO4kTinbI35fhn/x0z9/N6qVbIGLDgXf6q
    eQxTWFOMjCXAPQxxyj3Nqb7Non5ifUvyAQ6poJdEBCqPir3Y+2RD1Gnc0MVpoV5WlQzesN
    GJs6SlmOr/9aUep0W8r2TVFi2RzgVrN2MlDSa+VY06gZkPcpe5tDSSaFGcWw
X-ME-Proxy: <xmx:yWcla6a_6v5f8_3vbubHFf73y6KJWV3KqqepLK5jhhQ_i78YlGmMZA>
    <xmx:yWcla8_8SLE9710Xj4H2GAWguePcQIxaURuVXvP8_DVHivYt-97OeA>
    <xmx:yWcla5QxhYJKxVmng0nEYLFs30jb0yxPrMqhyAmh6eq-JVtTY4i44Q>
    <xmx:yWcla_KTkYqCZBRJEwG-FH-E5CkyrotoVr-S0iBMwR6YEOknD3KcrQ>
    <xmx:y2cla58Rfm_GJO2JOl9Vkd-2Z10kScXp28LrCYiab2Z77EdmrkR3Z13g>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0695932A009E; Fri, 18 Dec 2026 12:05:11 -0500 (EST)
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
X-ThreadId: AoBfxN1wvn3V
Date: Fri, 18 Dec 2026 18:04:35 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 "Andreas Schwab" <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "TAKANO Mitsuhiro" <takano32@gmail.com>, "Chris Zankel" <chris@zankel.net>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org,
 "Max Filippov" <jcmvbkbc@gmail.com>
Message-Id: <9140f34a-9eff-43a6-86fd-7fcf6f64604d@app.fastmail.com>
In-Reply-To: <b99a975e-deeb-412e-a01b-5c116b9500c0@gmx.de>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-7-deller@kernel.org>
 <57ce6e05-b169-40b3-825f-8e469429da0d@app.fastmail.com>
 <b99a975e-deeb-412e-a01b-5c116b9500c0@gmx.de>
Subject: Re: [PATCH v5 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, at 17:33, Helge Deller wrote:
> On 12/18/26 17:19, Arnd Bergmann wrote:
>> On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
>>> From: Helge Deller <deller@gmx.de>
>>>
>>> The generic header now handles the big-endian case correctly.
>>>
>>> Signed-off-by: Helge Deller <deller@gmx.de>
>>> Cc: linux-mips@vger.kernel.org
>>> ---
>>>   arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------
>> 
>> I think we should fix the n32 case first and make sure it sees the
>> 32-bit definitions that are actually used.
>
> Sure. If I understood you correctly, n32 is currently wrong in the tree?
> sashiko-bot complained, which is why I removed it, but do we need
> the "|| defined(__mips64)" again as in v5 patch?
> I'm getting confused....

I think the definition in your patch v5 1/7 is the one we want for n32,
I just want to make sure this doesn't happen by accident in patch 5
but is an intentional change, while removing the header as the second
step should not change the behavior.

      Arnd
