Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885119;
	b=JCmqiWTOL9F8u85Ro6d28wkg5uDfzt2vteDLC9DBH5sGQUZzahQvhbKsHqqNMza9nNHv
	 4ADet3VVbIGdd5m1DaZX+mn7c+gwYy5MJ5bH1QkMashoEY6QyJh86W31KyXzrv31jvaYx
	 t/wXSwuacV0H1uQ3sqkm7WMWodIjkpWblg5Y4P2eu6gMoJ8zHmtOMA2nlyGcdrVBLp+zK
	 6+ZWFTNVSYRNJ+93cMgK2Mj8Hf/05hHxIlYanQa8J7EVqIfpsHaBNsPsrskWGfvMy0Oy1
	 hjRCkZrxXwReZQWwiFyiRe3CdkdKnEWEWg63UvBXCBqadpdvn85LmqsmaPrRLRNPdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1efokF2EQoKuL+V2D/kIDIXv8i+uBXm5Cvap1ElqvnI=;
	b=Jeg9VqgN4tYzEOo0fERu4nEoVgRk8I+1mtbBjw6YC7SSwdTy7j18NNu/Dtz1y95zD7Ey
	 5jI9WoWBGVRWxuaWbw5XUCtw4KLpHPNh8ZfWRc87R9+49SWIU9maOmfe0K3kosL+7E1+L
	 tEPtDg7iJKPVAhrwqWhbvsq5/iJn46PrGYEkp+JeeBLeGBFPiISLC7vca9m82bn5TWUCM
	 B4p7mo0QQ2QXsbojuhMGqInVRFLoTEd7VbctFZyPAHKg4LUnoOZVB3XlRpz5OjmpIZ7bJ
	 /FTwd22ZbOBuPxdkpSWCG6sYGvihtBbkYbIZDfcKmPXUkwxAZphNnqEr/1ljDQ0ejZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA0Fh2hP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28D3606A31A
	for <sparclinux@vger.kernel.org>; Mon, 21 Dec 2026 20:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA0Fh2hP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF211F000D9;
	Mon, 21 Dec 2026 20:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885119;
	bh=1efokF2EQoKuL+V2D/kIDIXv8i+uBXm5Cvap1ElqvnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iA0Fh2hPog54lZODfX34kl6uyote0pTy4ZaxuuYhJ97MMt6Wa9vprNavp/QSVcRna
	 gLBHr/97H/4WS/uCYYxjiEGPn0R8S6xCmHDFbRmeR8o3sL+GCZ+I3QXfJz8iooFflX
	 kRfVnREkMTehu4P8LoJIjSjhppPJqyropDFN7URMEF7kNsx7HV2vuXss1humW9JuLK
	 qdnl5EHGRuFXMwsvYrxgj47xl/yUSu0QxSVqImPupWAueNtvKPkIIn6tW0CS3ZWKnh
	 74hWmsLUjgR4UIz+pTm+Jo+kh4U4o8TOVAXcns87iJdpQrtVzBcvRQXokGDwul299B
	 AmSbgwKdRResw==
Message-ID: <sashiko-outbox-283259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the
 time data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stian Halseth" <stian@itx.no>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261221200901.515739-1-stian@itx.no>
References: <20261221200901.515739-1-stian@itx.no>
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
Date: Mon, 21 Dec 2026 20:31:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sparc64: vdso: over-broad full-page D-cache flush under
  tkd->lock
- [Low] time/vsyscall: preemption race before local flush in
  update_vsyscall_tz()
--

commit 555faacd4e826ad1172dc8e750d10ac1f2d2d243
Author: Stian Halseth <stian@itx.no>

sparc64: vdso: Flush the D-cache after updating the time data

This patch adds arch/sparc/include/asm/vdso/vsyscall.h defining
__arch_sync_vdso_time_data() to call flush_dcache_page() on the vDSO time
data page so sun4u VIPT D-cache aliases do not serve stale timekeeping
data to userspace.

> diff --git a/arch/sparc/include/asm/vdso/vsyscall.h b/arch/sparc/include/=
asm/vdso/vsyscall.h
> new file mode 100644
> index 0000000000000..9567c3cd349c1
> --- /dev/null
> +++ b/arch/sparc/include/asm/vdso/vsyscall.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_SPARC_VDSO_VSYSCALL_H
> +#define _ASM_SPARC_VDSO_VSYSCALL_H
> +
> +#include <vdso/datapage.h>
> +#include <asm/cacheflush.h>
> +
> +/* The user mapping may alias the kernel one in the VIPT D-cache. */
> +static __always_inline
> +void __arch_sync_vdso_time_data(struct vdso_time_data *vdata)
> +{
> +	flush_dcache_page(virt_to_page(vdata));
> +}

[Severity: Medium]
Does flushing the entire 8KB page with flush_dcache_page() add unnecessary
IRQ-off latency under tkd->lock on every timer tick?

timekeeping_update_from_shadow() calls update_vsyscall() with tkd->lock
held (IRQs disabled) and tkd->seq odd, stalling concurrent ktime_get*()
readers on other CPUs.

On Cheetah/Cheetah+, __cheetah_flush_dcache_page() issues 256
ASI_DCACHE_INVALIDATE stores paired with pipeline-draining membar #Sync
barriers across the full 8KB page; on Spitfire, __flush_dcache_page()
scans all 512 L1 D-cache tag entries.

struct vdso_time_data is only about 2.3KB, and a regular tick only updates
clock_data[0..1] and hrtimer_res, leaving over 70% of the page unused.
Bounding the flush to sizeof(*vdata) (for instance via
__flush_dcache_range() on Cheetah/Cheetah+) would cut time under tkd->lock.

[Severity: Low]
Can preemption in update_vsyscall_tz() migrate the task away from the
writing CPU before flush_dcache_page() runs?

do_sys_settimeofday64() calls update_vsyscall_tz() with preemption enabled
and no lock held.  Because folio_flush_mapping() is NULL for
vdso_data_pages, flush_dcache_folio() only flushes the local CPU's L1
D-cache:

CPU0                          CPU1
do_sys_settimeofday64()
  update_vsyscall_tz()
    vdata->tz_* =3D ...
    <migrated to CPU1>
                                __arch_sync_vdso_time_data(vdata)
                                  flush_dcache_page(...)  <-- flushes CPU1

On SMP sun4u with CONFIG_PREEMPTION, an opposite-colour userspace reader
on CPU0 calling vDSO gettimeofday() can then observe stale timezone fields
until the next tick updates that cache line or it is evicted.  Disabling
preemption across the stores and flush in update_vsyscall_tz() prevents it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221200901.5157=
39-1-stian@itx.no?part=3D1
