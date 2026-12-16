Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406299;
	b=0n22187E5Qqj3PEHyvoEeB1NWITpP2PfZZnRv8zgTDwgM8wdtymtuqYg3ltMcKuzNXE0
	 LzT77iNTHEglEG51ihTfguSAAetoTIw0/yu8TA1JUnimvTT9EPymRQT8gD+NPAwTf7SrM
	 tsq31zhOZno1yscR+nA89Hazvg2chplC1kedYxRIHK6esyVQXNGZzl5kyRi0jHXlrhIkD
	 zX6zF6RBcLsis4yZ7uB5bjPyAyJmWtqTFuSAjsGqcAUM+Wgd8AZu8L5Y4OiQGLX14FXkp
	 TUAj/P3392ht1ox1eyzdpoHI5XAImYreUKquQ9ZmM9UugmmYxS4C5n0s91E5VDtdDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406299;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=;
	b=CdcgOz03M8wdoHxKbDzqEsNCMGp9m8p3kyMeYBap3pTICAbaJ1nVeXRKNDvJl1cJmcbU
	 giBp1Rro+SWDG6JCxt/giYRdNqKVIQnIRXOySAStUk47+is+MQbzjbpcBN/UVabukSGER
	 PR2Ol/gXekpxv62zGbkJfd9n9itR40K8JkUhw+YES5LM+tOK8xM91wAVOZiOI3bO38DlQ
	 0ijkWlZmriRtgigIdLLaqv2bG1sH9aGhqqM3PYiLNTkq5TwpBcbXCcG7GE9OWRWX96jgV
	 aB2VN9uqLnx53CnbMoZ73Owu4ueYmdWiH4xSXs7kUpePG9m0HRs6xUpRshkGT8ko0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ftAVpa2J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1INTYxSH;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDC9606A32E
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 07:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDC9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ftAVpa2J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1INTYxSH
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 26A037A009D
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 02:31:38 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 02:31:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797406290;
	 x=1797492690; bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=; b=
	ftAVpa2J680swZ9zISBQPVvkwRV0tiZVh3HYF6Xyw09Vrk4jkx4ilAe0RGdXm+wc
	bbfMsZiTvhB5YmWiPOSwi40JjvU4uU+cenA930YjfI6PWrndBTfsJbeWN4SNWdKC
	w76g9aAWYU5OM7XQi1UBus14RHPf86rWMsdPG5zUkx5Y3o+rCTwm1da1O30Og4OV
	UcfdP9FK8YlbjEiSQcGG03dK1atnGRzMuB5+uoSgRPpTvIjP5OQPogd4FXNSJMAC
	8pfa8M2dcFwhNhEGiPCAiqV3CqM2syfNRczj4Oyq/gWZyc7SmCCyG2ALHJ/sktMI
	WKJVMT1Xl/btU83m8hHoRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797406290; x=
	1797492690; bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=; b=1
	INTYxSHaVCWBVtzTe3axEuYvyn7e/PtgfhCmPov+pGb1z2Yhws9JzN8C+52mfhV1
	5L7p8XmHxP7TlSySlyvfBxQMzQnt26NwfTeNuGhrCxTCkyNE5NfGWBic0y6+nynZ
	z3qnb9eCHFu50tmOQV1v2lvvFbYipJlevk1iFL8O6u5RYm00p/XNLWbJdR3TRHRj
	uC4jK5EHrgn5XEnMtJeCNqIsnAV5GAw3rRb2eqCJUeCUxKwMkGkpOaYWa/LnDMin
	Hgxaz/KcQExEodxexoNfCdv65w350XNosIWEpGr58bAmZAXVfXPnio+3hR4zXafS
	dMQ1JMdYoikh0EYe03NmA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797406290; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:MtfcKG5phR6n75jbg0Q6xmc0lDO8RD/uwH4z2dl3uw57ATL
	/8zlcFHP04o4UlTui/pXUomDTA2vIrUVPdU10IDqKA8NjbSz/XcNgW+0eCLipou6
	5l9khn6rf5ONFDoahwG4llD7KhEx0D0sTq5yfdkDHyh03kAae5JYZP3Bcvzoyns7
	vRTzZyrUKknSNrWIhkrVwvNF6WyPoi0grkEKWWL8pbPulCcbix7/PKfi+7KdIjPY
	Fto4fSWjVWQSQbh2t81ngguzjm6lcFrRoVaip6NkRJH1YtUl2yztDYeXfn5fHPQa
	us4zM2wpBBxFIRUd4mNoW19Zlp+/azZf2cDpfrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CrjOuXDkkOy47pJKM6ecYcRmX1xo4cT6UdeH7AyHHwI=:UaOJCLJ4H+JmEW9289QrVmNj+0RGAJj64JpJCVHhLy4=;
X-ME-Sender: <xms:Tj4ia9Yv-PdEY4XqrJzdExnQqfL6GU9neXrKa0VlE3P7R8PYdX-ozQ>
    <xme:Tj4ia_N1fRiyaRHfd2J7yL79n66KMN8VuT0i9OXgfNUGdgoN2-DODFeO2OdqnIkGG
    gLl448nuX-X5vy-rMuuFRKfEeTqHvuMazLln0D7b4PaXHjXca9BdpY>
X-ME-Proxy-Cause: dmFkZTENkWrnMd2O2DcH85mJVStZDe5O9gMGGDbCnI4fl1okGB3Pqu473ihI8rdiYmnOTn
    MmvgtuTHjOdym2LKDJsjv5OwUDXPWRbZ1hYHFBArVDJ9nGczZt2Om+QayeIsVYb6JJXl+I
    YSqQTaeG5j8jnfjdjT7KtynoyRGDF0ijQ2sjh/Dfwrc848fnGpxAMpCcCYea7MAq4obpXU
    WAFjtdkadsri3PSgRWKHk7kyc3LE6LqSvT/bGQmzDw50ajvndDsujpwRGm4eMBL+ZRBXAM
    tuDUxqIfbNuF3kmiGsa3drEIKJMpHkNCmvQWFV3Tma/ZYqpM6cQqqpECdb95N+3c73rnio
    8wOxzTDD/PIUKq4c4cc3Yxb4KfvG8zTRjJ0X+DEd5/5Nj6bN9u3KVVjQA6r1pEglCNrekm
    +PVu5uYPX9OnhDi8xAnwtVKDbgfmVhA8U1p/dxD9AeqAM4mhn/AgUPPIASH5UDxkMNogkz
    xKx5PiuhmSvTD0D4o8LrhhzhZm9SqepaYnQYWHBfoCHcn2Ngl2X6e/9BNcvASVj2KBGzsG
    o02S5lWaWP4iVKJTfBI2qp/77uD4AiifMONZ+FCpSxSUJHusEzgyFlYQPt0XPmLQi1koLQ
    OKsAssUSoeMjrHfL+puMxCKO/lpOdOFc5Vt2R34mPAMhXur8jgwQmoaMGkNQ
X-ME-Proxy: <xmx:UD4ia8NwawyVya_Yz8kXvJ_5b1xzNdFc9mhlKStZDPaY8DpntjxaGQ>
    <xmx:UD4ia_qAfOxw5Rt8PSlpNZeUil-49yYe7x5TT3I33VUrYXlAiuBFYA>
    <xmx:UD4ia3JpSbkGDAlM4aZ0pm4Vr1s9gGq3Lff8FAgxNB41TP7LEG8kZw>
    <xmx:UD4ia-1E3IeSxRiSkkmGCO4NJIr6pGsNnpwAP5JBWb6rgRZAPfEIGQ>
    <xmx:Uj4ia5apLP9YAaH5Mj8IlsdYa2JQOQh7Rr3nRzmqdlbFKu5ReBIhOQMe>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4471132A009C; Wed, 16 Dec 2026 02:31:26 -0500 (EST)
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
X-ThreadId: Ap6DvqNGUZWN
Date: Wed, 16 Dec 2026 08:31:05 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@kernel.org>, linux-kernel@vger.kernel.org
Cc: "Helge Deller" <deller@gmx.de>, "TAKANO Mitsuhiro" <takano32@gmail.com>,
 "Andreas Schwab" <schwab@linux-m68k.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 sparclinux@vger.kernel.org, "Chris Zankel" <chris@zankel.net>,
 "Max Filippov" <jcmvbkbc@gmail.com>
Message-Id: <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-2-deller@kernel.org>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 00:04, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct and
> stores the 64-bit value at the correct place, which is that the higher half is
> stored first at the lower address.

The statement is obviously meant only for big-endian architectures
using the asm-generic/msgbuf.h header instead of their own, i.e.
arc, arm, m68k, microblaze, openrisc, s390 and sh.

Historically, we already had the low/high layout on big-endian
arm, m68k, s390 and sh when they were initially merged. When we
created the asm-generic header there was a discussion about whether
to fix this for new architectures, but the version we ended up
with was the one without the check because that is what most
architectures were using already.

> +#elif defined(__BIG_ENDIAN) || \
> +      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)

I don't mind adding the check for the extra architectures here
if that helps eliminate their headers, but the check for __BIG_ENDIAN
breaks all existing BE targets that use the low/high layout.

The powerpc one may need to be mentioned because that uses
the high/low layout for both big-endian and little-endian
userland (I don't know if any users of LE ppc32 compat mode
remain, but it is technically supported on ppc64le kernels).

       Arnd
