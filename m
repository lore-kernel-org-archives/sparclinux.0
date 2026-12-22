Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925829;
	b=5F2SteELuIOoxRnZOWKvcbxTjCzORUXWLJJGq5YDpNn43U9ImGLsDikW1/4HZApfjMWv
	 Hattf2d6N4nPMV4WTfj0ieXflCFdzttieyG4bCMkG/gE3aJ9FJot5PPwEQkjaqFF5dvR8
	 1bXW2Dl1WOg3zRSliWL79Eqc3SnDnRaVinf9qlKA6lPJE0esXpbhEau9BN1VC3FcPFEGl
	 B6Ib4jjxOTUrh+eX/QDIV+9hs4s70rQNLPONNVv3/Rm9YplSwLOgeLA3uUtyuPBVCYjG5
	 yX9zPzeslcloKnjJKrT55p1m8NMl6qxrZscmUiKAcKwmKbffQMXBJt7U0PCEmccfF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925829;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+hg1+/89RUYvhebYIcD1Fu7oGbRUQtE9oq/zcIytRP4=;
	b=w6y3AGtsIfm0uOqlUGhU1tWha2PKEmLokjHuw/EO+S8BaJ4pdVOhNK6ZzNBB2sXfc5oz
	 ZEeQKKkB0hJAmKij4GXJUMmcRnatMUq84gcH51gY6Ekgm3KThhupayFhpOvr796ajtzl0
	 NsckUnovi80+5PJB+xvBxBSD9Fvee3rYE0/myWi9MFW6Jtmt4xofrgkd+iKoWA3Y/x0Yk
	 l+cC48ONLDKprToKbF1ZI7n7Oj0Ue5Z+ZFjLQzLVDCxa6hkLOjz9JzBwd9K8sC4xO7lxP
	 e5qTdvKZOnKr3gIALQL9E1ig3CDga75Ag5+bIowk3Jn1ROuyaCvPjlLoWRhfkYo1Tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iXXcPf+V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="hsqwkO/P";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A57F606A687;
	Tue, 22 Dec 2026 07:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A57F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iXXcPf+V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hsqwkO/P
Date: Tue, 22 Dec 2026 08:50:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797925826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+hg1+/89RUYvhebYIcD1Fu7oGbRUQtE9oq/zcIytRP4=;
	b=iXXcPf+VtxaadBfMUSq1YugRelWI+tHlX3UE96fQtiLjCyXR8PR9oriN8lIqQlayFCxhjJ
	haWmsgA3FAmTYEuydEQWDh79dui/Sx31YPf+i7YFG72M2r7Ne+7quDtnKxUXQDE31zDGaU
	lV+Nm8DMcmWv9Q+SFz55ApLBZFeZX/1KpJDZGYmKhJKy/Z3prZFs1mVHlbKB7pDixR7LXe
	86bHlLazSSuIX/N/P7Qc/mJyetc2EoBeWIMNNkeZuuQwKnSWtDnzac/MxQl3Zl66Bunp8t
	pEoiOHTQfWJNfD8DMkYtdzx22xwjR01RxDDF5qkfpQS8eORKd0gxyYbQXynOmg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797925826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+hg1+/89RUYvhebYIcD1Fu7oGbRUQtE9oq/zcIytRP4=;
	b=hsqwkO/PhD4n6LQXtV4Q9TokzhU1/ym9LS5y0+mLT36g7kbXWMxCKg758cvyKjQN1kjsfB
	jK1ITtxUBJQnWDBQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Stian Halseth <stian@itx.no>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Andreas Larsson <andreas@gaisler.com>, Thomas Gleixner <tglx@kernel.org>, Imre Kaloz <kaloz@kernel.org>, 
	sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
Message-ID: <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
References: <20261221200901.515739-1-stian@itx.no>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221200901.515739-1-stian@itx.no>

On Mon, Dec 21, 2026 at 09:09:01PM +0100, Stian Halseth wrote:
> The vDSO time data page is written through the kernel linear mapping.
> Userspace reads it through a mapping that is placed without colour
> alignment. The L1 D-cache on sun4u is virtually indexed. When the two
> addresses differ in colour, the stores of the timekeeping CPU leave
> stale lines behind the user alias in its own D-cache.
> 
> The seqcount does not catch this. The line with seq and the lines with
> the clock data are refreshed independently. A reader can see an even,
> unchanged seq together with a mix of old and new fields.
> 
> On a Sun Fire V240 clock_gettime(CLOCK_MONOTONIC) through the vDSO is
> then wrong for most calls on the tick CPU, by up to a second. It
> happens in about half of all processes, those that got the other colour
> at exec. The syscall is correct. A deadline computed from the vDSO can
> already be in the past when the kernel gets it. The InnoDB log governor
> thread in MySQL spins on ETIMEDOUT this way.
> 
> Flush the page after every update, as arm does. On sun4v
> flush_dcache_folio() does nothing, since the caches there are
> physically indexed.
> 
> Fixes: 9a08862a5d2e ("vDSO for sparc")
> Fixes: 7c5fc16c7a56 ("sparc64: vdso: Switch to the generic vDSO library")
> Closes: https://github.com/sparclinux/issues/issues/94
> Signed-off-by: Stian Halseth <stian@itx.no>

Reviewed-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>

Sashiko has some complaints:
https://sashiko.dev/#/patchset/20261221200901.515739-1-stian%40itx.no

The __flush_dcache_range() would be something for the SPARC maintainers.
The preemption issue is something for the vDSO core to fix.

> ---
> v3: rebased onto v7.4. The header that v2 added a declaration to is
>     gone. The hook is now a static inline in a new asm/vdso/vsyscall.h,
>     as on arm.

7.4 is a bad base. The imminent v7.5 changes are not included.
It would be better to wait for v7.5-rc1. Or use torvalds/master which at
least has the SPARC changes already merged. I looked at the vDSO changes
and there seems to be no conflict with your patch.

>     Tested again on a Sun Fire V240. v7.4 has up to 98% wrong vDSO
>     readings, with the patch none.
>     Dropped the tags from Thomas and Imre since the code changed.
>     v7.1 to v7.3 need the v2 form.
> v2: https://lore.kernel.org/all/20260925080250.2874750-1-stian@itx.no/
>  arch/sparc/include/asm/vdso/vsyscall.h | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>  create mode 100644 arch/sparc/include/asm/vdso/vsyscall.h

(...)
