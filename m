Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613762;
	b=g8+u69M9uqGjHZfFr6nCgPqWcSTn0sm+UPWlAOVLIMO84KQq6PbpflOL5reW2nH5sQPX
	 +EkvwXuCQJangqdfe/0zUWTBIbjh6AUO5T8LcDGMlSfJ9a7oL/g5mNxB+LpP8bNbAWlgO
	 a4IWur8uGLTfmxsP2+c+pAilDmpopdf0+Qm/aIkKgIGAPADMHoMPyFkDUqh5JAU6NTket
	 hI9LhL8p9gpuOYhMIFPBQqZrTL8G0D4M0ARu/Q2SsXhW0YwpBMf/N+JEWN9Sqd3+WL/7e
	 mKfxJ2Wa0ikhbnkShyl63zYDuoYMe+sGwGJHmCkXyfJ4gF/wfrIExuUgBh5C+IPW5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613762;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=;
	b=X3mZR5kMURUx4BqcgwflhoX5+q/ADdZ5wAP5qTTzDA+ZjuOJKeQI6SOFcv80NdxhDPYP
	 fMLqmjcyF+6MB/jJsTSjZe3K6JQcwT87VK0xgDz0JufDyPacoj6Mc6p25A6elwbWwKrpk
	 dXmmoXWGWpT9nBHk785MjhXvmfrefNI+bFrFkJ2XaTl7/n+BUDtNj+g+shn1JMOsUR1y2
	 0NckqVg9th9/X5ysGFMoQn9IvtYzSA5awW5xI2c38gV2a4gePfTpm3+2RuLCMApmWidoY
	 o8o+vEhDEBfyCbmcVsf0m+zYPENKnm7U8mfaXZ5dhBTRJcxTLBsfTt8z1U4n+b3NtiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=rIujCGzg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RT4Ssyxm;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE75606A680
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 17:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE75606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=rIujCGzg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RT4Ssyxm
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7F91D14001EF
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 12:09:21 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 12:09:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797613756;
	 x=1797700156; bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=; b=
	rIujCGzgagssIT8GX7VdrpNZWmUUx45Ce5MTYF/2Yd3tO3neYwsh1tLSBX6PDtbC
	1J0ZRbIdIbaZ/zBFHgqDZBHGm9rGTVSXT7/SNT+uEI+DpUmWrq+B9waQ6S7r5UV9
	n7So/irRJAi2F7LKNIx1neR5H58/6r75zlhVul6OvLzxgQN1fE1gFsQFIVTwAEEY
	XfZqWaRqzAN90YCtudRgYvmJYgbe7qVbXku/5zug+B/yUNzJ6TN8ptqjJkU9ykfY
	fkBj5Dakz12VtYHnbnas7ETe3EKSTUWZU25aLL034/vlC/R0/1DH51S3s1cQLu6E
	MLynQlZdOmCZ1G6U0npm3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797613756; x=
	1797700156; bh=V4GjlQpo86DvAIBtS7+iWxy2LsV5J0aIMTCSKu4CNYY=; b=R
	T4SsyxmpBofy5GcjDQH91r/7ZFbRH/Arzmu90K2vA0gJS2hV+En+9q9LjUfB+g+q
	swouZLh9tKBPKmxX6ysu5DNtWTgFe36Scd631VZEgcJwyFH1VwYTgzspKWiKCA5I
	h/cOGHF5Dla8cxpeoo1iomB2VrIRsroYndlmExilq5qEGThWtXHulgamH6igXQjW
	5d67Gz6Gm4cXM78xyWJTCte1ufkQpkrP/8iGlOuW4J+XqsLppVw9ehO0IQdoqpqd
	0nciAB71COVJOKyLysnTDMcqzrhFeVOp//WUcgAtzKQ4wx6yPZFcnJhe/gsOTJJW
	5PFVRn2OSr8FQQGO+JFlQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797613756; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:lx+40H8uNKfr0bXaiWD0XnVvlB0C2tYeyIZ9vDDHl9WueM1
	qYcxhcDTStLJY0zjTtzkubj2w52iqnm7slKDhONugDOTF7db6UkA/neVfcnqHmJp
	h0Evu/9QAQZk1J3PN4RViNQ90y6orqmF1Rk+NaYJVAjYp3UpATk7duxXdXMztEnr
	/VQGdAI4Bc2d1UGh60JdTRoOUjIE81ZEKo9xMbmcHHIU1y5tWD7lRDOOHUBH978U
	cX4firpmmH5lewndfusnFY9U/p41+EGbI0gDS6LbFhm9d7mPwWo8wDdSxmj7Qp+P
	pLZQ+i9ffpUvcvg9TkHWT4i4qKlyeu4BU7GMXmg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:99YZjzrNpHvZIe3XGuKG80hNKK5P1IpK28TuB7k84os=:g3P4+Kd3+yE1Epr1OAjp5JgENwAmkLUlxKjFxlWPf7w=;
X-ME-Sender: <xms:t2gla4xSNvzuGlgyh1cEQHP8ovsiM2OvBo96KPUFx_QN-O8mwnV55A>
    <xme:t2gla3HB6Y0GRU8RSl2wdVtB4x60FHUfnHOW3zZlEAOWt9Y7Sr4QuptG6E_ImVJP9
    eXxU913xAJMgXvUcM2x0IEQhm9M-8JGGXvnuPvHbb0FwEvP3iSOKPE>
X-ME-Proxy-Cause: dmFkZTGilCshAPEgHxHL+NzHzEQhenMf4NtdNLjlyOPg31R2CVqb3VdWUVgVZEhhqUbnLE
    3crtzoOY4rTHSuHTI9uQ3vWTEVAhV+tXxsDlYxImIEQfvYHNsLkMoCj6Ba4egqkvsuuLkl
    yD+cZHMygrOUKheE3s77q1+NPXNposIUJ6NQQu9N+d5hzDFf+n6lo5klUPhfeY+HCrv5py
    swut2DwTeIhE9T+VcKd3xKDXj2ihD0+cgloUlBRKQdGpaBnOZVsBckDjD37W+fboJlmUcf
    DUZJ3s+FLspp+so2LbEyTJ34V6NRQRuCI7hmzWMJX6sHCGq/wdnExreuuotwVUvj2CbXGC
    Xuh5FwyOJ+WOR7AzgSY3wiZPZmCqp40Rt0BLKD+JX4G1Yb5HdweMGryKWo9O7qFcfAZRv4
    xQMRRDcUC424laMjYn8HqI5bzMszWTT/187ytMwSjoWvnrfeddITSrz6GHAX9Dq2L4gU/m
    +sXHY5GjKbVeVtaCaP1Xe68aB9zqgBj9RvhcpCmdqc05ZZRgQNVvshy2v+wh5USoGRyPv+
    G7Ngl/mZJ9d7Ol7nJ/WSFNHM64EV0J9uo8IcSZ3xV0OnJcik3ZOfWmvi5GWO0JLmE3aaYr
    PkGG3Kj4ho/2REFRxMpATgwCayDLikuE7HBJT3fUO4oVoKM3Foe9fXfz2FZA
X-ME-Proxy: <xmx:uWgla-IYt1MZVK-IgbZIe_M9Em2jZpXbk0DwyEHI4MW-laWeIYgpKw>
    <xmx:uWgla1vjxq8KDRCf3djsqpozuH1ewfQdVMNctyNLQBc6sHY92-qu7w>
    <xmx:uWglazAjUuzzSyKDSqMbWn_9vdDPDpkn1Y_p6w-nlrmL0qiTmATCmg>
    <xmx:uWgla16btrt9YUmpnahN37xuk_vgihb45zXH5oT2etXNZAEn3TP40A>
    <xmx:vGglay-qu2R-HreSTXME_AfZrq7P9ANg330eYZYb1ZvBYzPaQ1zvSsLs>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 716C032A009C; Fri, 18 Dec 2026 12:09:11 -0500 (EST)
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
X-ThreadId: AXFcaBhkz6YF
Date: Fri, 18 Dec 2026 18:08:51 +0100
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
Message-Id: <7d3f7bef-9d4e-40ff-83b3-3fee523c7644@app.fastmail.com>
In-Reply-To: <20261218130054.3105-2-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-2-deller@kernel.org>
Subject: Re: [PATCH v5 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> -	long		 msg_stime;	/* last msgsnd time */
> -	long		 msg_rtime;	/* last msgrcv time */
> -	long		 msg_ctime;	/* last change time */
> +#if (__BITS_PER_LONG == 64) || defined(__x86_64__)
> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> +	__kernel_long_t msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> +	__kernel_ulong_t msg_stime;
> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */

Just to summarize what I commented on v4 before I saw this:

I would prefer to keep 'long' instead of '__kernel_long_t' here
and keep the x32 case out of it by leaving the '#if
(__BITS_PER_LONG == 64)' change. This basically is what
you had in v2.

    Arnd
