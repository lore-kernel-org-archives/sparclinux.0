Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610820;
	b=CVZHQe85fB4b8+FZ5wIDViDyjnjJfTc1+vN9Lo73tFG1zudI2Hm959XSZY2x4tZn9zCn
	 885UGYN6Iey7JeP4LUEVODgcKCtu2oUptwxD2FFEycYDSCSjIUrZoG/Ka2XuZ3yA5qO2k
	 fSIgf9LD0/MTLOA2ZiK2RT1q3Ls30rdQ4/J313HrVGs6pQYHqZVEPQGR9+I4jm5c42bCn
	 ZTqD9lI1GamxGi8bIio1jXfyfXwWckOZ7WMwbmDmJvWeIxGJKL3T4bhxloCt/t3eVDRZ9
	 8ymByc0lvKX2dF6ddk5obl2yfX/BX6OcGppnNiiK6rZmCnxPllOJeJyGows0YkLFaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610820;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=;
	b=Hpxt1avNKDZvCr3N32R2uLENSKrxcPLOH4D4IsxareuZk8YZo4GwkuY5QzdjK0uvRqrF
	 M2lOwoQbNeAuuF9ihMEyKY8qm7fdAtRxsSiBpvHHuOCZpuhP+xUmBzXpHGB47zgmf8zzp
	 4GfekoDzWTgKhT+5nEyUwLGOio77VtR9KVJEBYembCZKNHUPHepr0EcsI3NnaGj9bp/r7
	 hT7RlIKg6c7JpLP9vBCqDRN4Inzwv67pN8QZwGPQTiNZP29W+T8YkwYbKCAMjLGHqCRwX
	 vvL+zixqQ2vpGSJiSYgk0Em0h1BkEPMYvTcxz8mVxAH8MHbOy3ZT3crXl9lxpgitW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b="MXwy/I4l";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q8acHTHV;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEFF606A33B
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 16:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEFF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MXwy/I4l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q8acHTHV
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 55F74140010C
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 11:20:14 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:20:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797610808;
	 x=1797697208; bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=; b=
	MXwy/I4liECTX+WqySpJ+fgxUmu2c7TAWom2u+zvEjmzYZ1gAjvTDXOSbY4ShhCN
	2LoPD34F8NmXu7LOvhYGtc8f7Kx0Mz3XpSE5c5oDWy3hrZnxQKvC/4MAyTxXOa2u
	UwVaxcE5imGIcwKR8yv3I47qpgYrESbsYmfr0teINTC59qX0tyZlYgXFkNKeLG2U
	WZNmNWzbo94XMs0JxwT+AUPQFnUdbGIk4Xn4Kngyg+kAsITRDHriSlP3/houKQ/h
	tjiUg24QkYJ1ctxp/I4ThdMrBfyrjGQz4lTenCzpnd91Qo1iKxbR/R+eBzzclEdi
	GmeYFFam335hB/l9l15IsA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797610808; x=
	1797697208; bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=; b=Q
	8acHTHVYf92UwL2u4soFzuQNUauAFfK9NqodLwgJLgNxvTkiKg5cYz41s1Nl10nE
	GVCqNtWALlBGMQUF3MHY8oXcZnEAfcWk1/4OCwbi4544K/NEEQLLjo8gQgPDYcTw
	LGUzS+IhnH6zFYQT2jwfk+KefSfjijrPtnQXsju+9SntnJvakj0YXkS/SrfKPNuW
	1L+8/gCZePIyT3snx8zUw5bMi5MbY7EG3YPPXAgs0n3KICPiTgif2hMPIM65nZvT
	NomKagfgJ+jt7xHHSuzbRpb8hhmp7y2BLkHTVY8gqe3/h2WLy5A+hVE0tK9q/DT9
	01qfyRh52mpL8A1mjfXjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797610808; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:GGo9ggdHK6xCrt8CvM7tdSJrghHkVMRd5ppUbgW3CCvMf+w
	SWEnrP0VUfMGA9i3Ljtv332prhcj9w8f202Q94RMCfL/sAX/1+ctdVyrhDrw6khJ
	flmRSHgvxPZOwozkRz+JuT6V9+wXJbjYZn1xGUAI1EY6utFaYbx9i3HDbKvyy5FK
	Iyo+ZCopuPOUshB0BPQfm3+huSCQ8fshDjYIRO7JoCqY2eBiZQYby+lpMtnr0L2D
	FSLO9fTBdzSs0WJX+Nc3ARgbBEjHVihOc2m8mMbMRX2j54SD+oMW22C903B458Vu
	eKQ0iuWjD+JWj7lfqBktNGtV5CK/19DqYpXaYGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m/omZeILVCijLjZvxo6AME1SeNBl8mVp5hH3k3ALDNQ=:zaJeNMy464flbOjF7GGZ9ze/vIjGO4qPOFXpm7ojDCk=;
X-ME-Sender: <xms:M10la7CUOXK7mDJzMZuid7Is5UT_sFhYYKa1kyLjPhHzJA4d5gXX0Q>
    <xme:M10la8VC6euucd2hDkM0W1VSTawwREM2HsRCWYRMW5agQw8z_q2hPbZmpy0mvb7cY
    _KIA7zCDJGyoUxRQ2lSRr48Jd-pzTeaMVpHTDHVf68AE6wsQZYHvjI>
X-ME-Proxy-Cause: dmFkZTENF0/8aJ/l2yXWD2pie7Bbix+dnCIWefdfbefCuYUIrYKfBQ637BLb+yUeJ8cEnB
    5CVhMwGdchCiQArjf6ak0UnAHE5nhag73y3hpd+I0JLG1YxdldrNoZLtxeJBLzlq/hz47F
    Spr6RupKaybUM0664HfEhG3D84nFfmct2qBy+EG2p2Tji5UeVc+7eu4yqe+1wxjnCFf1xS
    s/uz1MHNMj0PX4AXgNfvjuF+HfAEorup0meTYRTkS3urpbrAz8ViIG7mxOC5YpO4hVktYh
    EJYHEwNM6ipEYApOU2BE5mGt9r3PqYkCd6t9sPXEfBU3mNuULPAcnVZ6bjX+YMf3F6hwdu
    PfPv1kuKi2Bksyy5QrbIf4NABBKGuLXKly8qiHZl+O598o3FIR6eWFodCRP24GvDaG4RgA
    yiW5ZfZG1WzPuDdQFb72yI8RPmGgwcHhnmY3Q1PMSlSfssLsDpLbZXSwonfn7HhYkANnhK
    ERufm+Ht6aCzHy2R9E9tjN+Ro6d6MyKufelfhFaMO2qcN2jw8b2BDqQQVrcVZ8FqszRM4F
    uXDPLeP3Mf6YyurUyoVRERTK07WMu38I8NxQeGmW3FMNlByppsA2lb3NicFZ570tvgBuk4
    P4UWhdU2BkS1gQ/SepTQeR+IS6ULrIyaf5+nuncQEUXoD/wmv4W67rSjqwuw
X-ME-Proxy: <xmx:NV0layYztSBrEAqRS7Nu8EvFUyunj_6Nqg9SXiWvheV_Lfh86muyZw>
    <xmx:NV0la08qQXLcJHT_mF1Fg2m72mHNUMh9awkfwK--2wcFufhWKPhBRQ>
    <xmx:NV0laxSREZcwqP0P1ucNT9-ecb09a3JiX64YRXI-V9GlXM-wisavZQ>
    <xmx:NV0la3I9I3Jjz960EyHzlEnPi3eaMhfURG2bgMtNrRKfdNUHwHN_vA>
    <xmx:OF0lay6XHQOMAgLGnOgkY-H8jj-FG5Z8zXFp6gr9V2FaF2eSdjUGvo30>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 86DE532A009C; Fri, 18 Dec 2026 11:20:03 -0500 (EST)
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
Date: Fri, 18 Dec 2026 17:19:42 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@kernel.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 "Andreas Schwab" <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "TAKANO Mitsuhiro" <takano32@gmail.com>, "Chris Zankel" <chris@zankel.net>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org,
 "Max Filippov" <jcmvbkbc@gmail.com>
Cc: "Helge Deller" <deller@gmx.de>
Message-Id: <57ce6e05-b169-40b3-825f-8e469429da0d@app.fastmail.com>
In-Reply-To: <20261218130054.3105-7-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-7-deller@kernel.org>
Subject: Re: [PATCH v5 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
>
> The generic header now handles the big-endian case correctly.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: linux-mips@vger.kernel.org
> ---
>  arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------

I think we should fix the n32 case first and make sure it sees the
32-bit definitions that are actually used.

    ARnd
