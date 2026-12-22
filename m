Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929435;
	b=hhsN056xPEZh/pPpIZVqY5m/RnLtVfl2qS3FWYfWhFU+87yuN4gqrmcEJozdj+B6xtz/
	 gKZdPcEt/zKm6EcD8Kl74LB4nZTxgqyRBEZCEew7eRDoKGfnHMO6N7fh7US82uiIaSMh2
	 4/R97mTAwpkb2uyDUWa5OAa4eDKZtDYtGZ5OCi4U7midamLYw3y69Mm7eTEL8S7El3TPE
	 j72D204gCCPoYcKihoflLi3ZDlKJPNGlPhIi3ng8ZeFEvN84AIcMEyFMXijhOeFRSgcJk
	 n+AaJgRXDTLkLEEFOL574dbFXyevh6LuwosvKcPnWBmIPY/+yAXDCU2tXwRBtR1JMDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
	b=PUaiq7MlgLCs6SLuQZwhdz5tcC5O03nz013gQu04mWWKoqdoyYftWHTT5SheCtDRMGvC
	 MZfgGwBa8pSkvM2T3zfpPi/BZG7N1aeEPnzgRSC7ugmLkiX0/ddRD5yxUbJ6W3lcnQPdL
	 YlAS9l/FElHpKYDXZp7CmKPxoXo4SWtJlJla2rOMHiqQzQAiFnWUeQaKv5w0n8qeRkjDT
	 sqC0OGoh3Wnf3kfAuLLc0DkjnpiPBGbpkvrian5LtAXHg9v4qZ6Nhmf0P4hGjv9JdPXlH
	 ffg1RfpEKRJPeWiNdHaGuwuiglDLkw7Rj1jnICus8tVJyjwdgw/DDnTMljVkjdgKjQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuNA5COE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4BD606A333
	for <sparclinux@vger.kernel.org>; Tue, 22 Dec 2026 08:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuNA5COE
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a192844so99714966b.1
        for <sparclinux@vger.kernel.org>; Tue, 22 Dec 2026 00:50:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797929434; cv=none;
        d=google.com; s=arc-20260327;
        b=IQ49+3uRR6U4Eyc1JwdTdcLJKSrEYPBxRDIK3gXLfdH4susBBNFqUQAR1SXR/tLOl/
         x94tyk6CJkfgrw915LsV2CVD23Kc6kM/NraMpwGLGLh7ZxuaUf01iggkIv7i/P0mXZQP
         g6xVrobjM98+xKc2tBBXDtHwrXsx5EhU8tbNyftVzHo0r0WrF+0VdIVzm4I4OVuZbao4
         b91+IDflOadWfp11nQ7yOdXWiWnvBNnmVGldcfkP85ZBO6uBm1fJsYwi7GSWCao7uy1F
         zq8Fzp5spVubpWg/SFRLMbiX6pSmI0el6kcR1PI6iUm5nMKS2rjPKredVw06c5yb464J
         6hCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        fh=dzTzPSJCsGHX4Ksl11IWUvMLOfrDTtY3jqxkIRkt2iM=;
        b=mjrYZwkuxix5HXp3cLTe+MC5p9z4FiKPaxnwFNBcaofC81IpkT7bO+dXiUWri3vsKW
         Ao/kDuvKq8R5RbbeQ/HXZsTIAj3iJcNEMvkbyUWfh6FLmeiTto/FO4gGxJKawdMrUIGd
         j/l4YTCc5Iczo3UW3jHuqzxt6qF2JBiKF+LMnb4BhkIsuOsHjtQ+PnMDkqlDjQAHZfNE
         UXI0e72A0X5JkGzE13DCRSWjwvSV5Nd29FPsTOAg+N+uc1btqQmhGT68uEao71b5/W1e
         RF5wnxoD83fe261BZg7dzwEvb9aGkahIJu6FVuGH1nSGxMMI2zdQxxooVnAAv9K2iRqx
         UTxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929434; x=1798534234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        b=OuNA5COEm0h6zVA/fXzoitcWlSatsWu3yekMKYD4tyB60zgJSmdB/hhRptpiBS3Wrr
         cwHei2XIifxGXkCNOUnYq3zOT5S3eiU/3/fIomBYEia9PYNtutd3OgLisCLONT61L3Pz
         2tdwGrQrjVaywgE5d7NuqJ8Yc+6fng6pTAadPF7hMiG7uh4bL4eb1GBN8ZET2T7P+DaY
         T1s2La3OC0FE5YOEfuxNL8Au3NxtK4Lrs+1ACTSEb392TWr3rlNULBHNsITxJpLYnbwY
         XW/II1ut6uKIsEuUosZlxsNtxHkhKVjtTyEgeqwiei9FEvdfxMGe3nkwpeTpqOgpdHZ1
         Fo6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929434; x=1798534234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ksIXs9fTovgfp/Jw8QVBygS3xTQeA5YYy9NoBYjFik=;
        b=DrLoBu8Wsd9mnH8sKV2OTkXq6IqbEnONbMOSkgYegfBgkguL+oTxU79eYPUL9vP83X
         KlKinE/3ADOdbPnwYJiZVFKOh8n0XJuLDtSkIz0pkXyFUkEEK8/OPjBW+f3Cym1/jZ+8
         bdCjD+vNRYOaw4+TMFEFsiY0DPvWI4LLAmreQ0zDrJKlp7HeXMZyBkFvaHIDeond90cc
         a0D3CPlSQxWq4v8VmB/69+qrloZx7tsD/wEmpkhR4KDKNhc7hTX0gSH5CA29K4sezP4L
         k54bQL28q2W4f77+12imu/NedP6IUYqJix6fvq8hzLlJ5nXe+6TTZ+iLrUZ3ydfzQPJo
         BMCQ==
X-Forwarded-Encrypted: i=1; AL+hErFMJPxzEm0udvx7nsa+mkbaBZq0jx5gy1iAbOmOgN9OjZpL4SzkmgtNVh0wF+M+FuKORpc5hifD0mo9@vger.kernel.org
X-Gm-Message-State: AB4q+uFFAyG9tiImcRe3aO862HH/AT3mWxWOMu6fBmdau61UmcyH4YFv
	Bsd2dfs87rxQpx5tO6j7AFppi080z3X3ZSTtQFkYvEGh3YXelkr46tjjYzG7fS4is7KlUDLkQd5
	YVvMLBvxs6W59x/NFqsarx6CSy9hYELk=
X-Gm-Gg: AZFdTZcuoeeiBSm8RnEBtjZrlzwi4Cxketng71IkAaEiefBXs2ek2YcNRDm1CmTpCmn
	WyHG5LvUYcN8EV2YBKPK9g1i0tN5abegOKe7QlTc+Gq+6ZUM0CskQP8i1x6Rp4BQiXiXWYd/xft
	qTFQNIq7Do/CUAmWFXUyuibqWElNACK/IFcWOqgqnjuZvsha4/2hX+u9r2xCf32oLH8m27Izhn/
	zc6Cnp+YOK7YSgsBSxOAItNW4oLGiGVFrCukJ65iJdcdJ8mBdMKeVqEqiO9QmRR9Awy8MrOUPBy
	zaxkkVz6n8HSdZcGNb5XXZ6E56uKQrQgdk26sHnd4y646oGXfIidRQ+sZsDvUEC6jSNAptKgUQ8
	W5s6hahhTTyr3wtispr3IBgsBSVRzuWkypphUocYpNNIS748K7x+kMqMQQRdrqXdEZoMOWqD1Mi
	jgBdZ50BBFXkvZig2Nw7c/lKeIlYBrA4Nno2FYPwRO5a8=
X-Received: by 2002:a17:907:7294:b0:c57:d086:5360 with SMTP id
 a640c23a62f3a-c59ea829853mr71721266b.28.1797929433626; Tue, 22 Dec 2026
 00:50:33 -0800 (PST)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221200901.515739-1-stian@itx.no> <20261222083701-19c53b02-5010-4437-835f-1d43918c5856@linutronix.de>
 <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
In-Reply-To: <f8233977e60fe2045cd4695d80a7cb01fdea9e07.camel@itx.no>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 22 Dec 2026 09:50:21 +0100
X-Gm-Features: Aa3M54qAI2W1nJNNpHfqAIuG_0AgaGy9a8RCLjyHgQqFCUXOL5_TUySvjXTPVpo
Message-ID: <CA+=Fv5QhvgtSYJQgnTY0u691kYAnVUL3UjthkPRVCrHyLD-O5Q@mail.gmail.com>
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
To: Stian Halseth <stian@itx.no>
Cc: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	"David S. Miller" <davem@davemloft.net>, Andreas Larsson <andreas@gaisler.com>, 
	Thomas Gleixner <tglx@kernel.org>, Imre Kaloz <kaloz@kernel.org>, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stian, Thomas,

On Tue, Dec 22, 2026 at 9:43=E2=80=AFAM Stian Halseth <stian@itx.no> wrote:
>
> Hi Thomas,
>
> Thank you for the review!
>
> On Tue, 2026-12-22 at 08:50 +0100, Thomas Wei=C3=9Fschuh wrote:
>
> > Sashiko has some complaints:
> > https://sashiko.dev/#/patchset/20261221200901.515739-1-stian%40itx.no
> >
> > The __flush_dcache_range() would be something for the SPARC maintainers=
.
> > The preemption issue is something for the vDSO core to fix.
>
> Yes, I've replied to the Sashiko complaints here:
> https://sashiko.dev/#/message/d30abd2bb3d572931de9e83b29a49df2db7b9f85.ca=
mel%40itx.no
>
> Suggesting to keep the patch as-is, unless vDSO core or SPARC
> maintainers would like changes. Those might be outside of this patch in
> any case.
>
> >
> > 7.4 is a bad base. The imminent v7.5 changes are not included.
> > It would be better to wait for v7.5-rc1. Or use torvalds/master which a=
t
> > least has the SPARC changes already merged. I looked at the vDSO change=
s
> > and there seems to be no conflict with your patch.
>
> You're absolutely right. I adapted the patch to 7.4 in order to install
> it on my SPARC boxes, but should have used torvalds/master.
> I can confirm that it applies and builds on master.
>
> /Stian

I tried Thomas's suggestion of using __flush_dcache_range() over
sizeof(*vdata) (2304 bytes here) on a Sun Ultra 45 with a 1.6 GHz
UltraSPARC IIIi, one CPU online and HZ=3D100.

I timed about 3000 tick updates per case with %tick on the same
instrumented v7.4 boot. Both timings below are means. The IRQ-off
interval covers the timekeeper lock and includes the flush.

                              Flush       IRQ-off interval
  v3, full 8 KiB page         3.442 us       4.866 us
  __flush_dcache_range()      0.984 us       2.362 us

That's a 71% reduction in flush time. At 100 updates per second,
the flush itself costs about 0.034% of one CPU with v3 and 0.010%
with the range helper.

Stian's reproducer passed on both uninstrumented kernels. I also
checked over 20 million direct vDSO CLOCK_MONOTONIC reads per kernel
against bracketing syscalls, with no errors on either cache colour.

Given the small absolute cost, I'd be happy to see v3 go in as-is.
I'd suggest the range flush as a separate follow-up for Cheetah and
Cheetah+, where the helper invalidates by physical address. On
Spitfire it uses virtual indices and could miss the other alias.

For v3 as posted, please feel free to add

Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
