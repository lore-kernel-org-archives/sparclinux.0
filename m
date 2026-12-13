Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166440;
	b=iCBHrPPl+ajQVH1KKjFRlQHfdr4L/mjUDE1kjyy8q50VQTvqAGfElDxRHVfZdCkCYvBw
	 tQB74znp74bIKyRu8rpLB/WqcftYB3r3ujqoLnbEND6cgBfTeDIQ8yJapYAOywCIGrx2O
	 vpqaAJVcWf7YswiEdPhoxbTfzZGiWXTkDCSwnYDn05mVmBC9omNkB+dl149PQ6mmrCpAQ
	 T1XOStivomavHclPAVic9ySghLY0yihRKL/2LdiX0vCagzgAApYpf4Qd843qe6EAoModx
	 SUfiWOpb6woULYfGkyqr8YCE6V+qT/u+G7u0eUzLcdltQEuMU48XHBJ4ewiqA+haEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3v5qatKSGQN4pd9C+WZuGS+G37dRtYiaKfQHa/F6asw=;
	b=x/HOvh8FPEyc3fqv8LBbO10BykH2xVdRhCc44jEV6ihtGs7N9I9o1/SNTpX1PNaFQlYf
	 xJydr52daDTUQ5F+/7U5YKdv7Fqnc4XaHisVMPomDCiNpGn+0MR36ZlTLdEXgVgGxGGxK
	 xsJy5Lc7upsT2/REw4bjw6h+vIwo4d4M3bWfjhNmazqWGJCwpA9Ry6nIDw5/ipSyH93wC
	 /D55MsmCB8f17XfeO8rXQaiha56/sHJwOkNchB7fmh28WlVU+xrSgb3+ttcAT4PGU0DI0
	 xgaqfbym3zGP1AltvprFvNaqHY0GeYJo27+gyiXJam7GBnYMp6WdYDFAYu6+cwVnonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODbrCi6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B41606A31D
	for <sparclinux@vger.kernel.org>; Sun, 13 Dec 2026 12:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODbrCi6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4307C1F00936;
	Sun, 13 Dec 2026 12:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797166440;
	bh=3v5qatKSGQN4pd9C+WZuGS+G37dRtYiaKfQHa/F6asw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODbrCi6AXLMKFS2kL9SxY2Db5lsqMCvc7WA5u15yNzVxnrs8b71fz9dwNLOk25jNw
	 OEFeunFzX6s5hCPMiibqlUtxZDjfn9Bd57oS9DGXmQHzwZW1nx3cRkMCgPiq/l3dIG
	 +UirZOSV0P3FwKAI+P98gLjLjtQVM90PhJsd09Fh7tnPqLZRw1XSuff8b6R+qOgBa+
	 LseerZd76Vj9780i5pGQlLtHaQXWGToPFxk/WRUysSlzrqGWd/aG3iLHFrdZ6wk4l/
	 0ALPZCrbpdQFMh4tx0pD6n7+ii1S7cvRdXzbHjeXqrVIiOd4SjfPtw2zQA6gKuA56O
	 Wea86pZPIfd7w==
Message-ID: <sashiko-outbox-266789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] sparc32: run interrupt handlers on per-CPU stacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Magnus Lindholm" <linmag7@gmail.com>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261213123841.2744997-1-linmag7@gmail.com>
References: <20261213123841.2744997-1-linmag7@gmail.com>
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
Date: Sun, 13 Dec 2026 12:53:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sparc32: irq_stack_save dereferences %g6 on PIL 15 NMIs
  during PROM calls
- [Medium] sparc32: missing HAVE_IRQ_EXIT_ON_IRQ_STACK adds redundant
  softirq trampoline
- [Low] sparc32: static NR_CPUS IRQ stack array wastes lowmem and boot
  BSS zeroing
--

commit 607768ea9a656dbf2242be9cee5bfe37621ef890
Author: Magnus Lindholm <linmag7@gmail.com>

sparc32: run interrupt handlers on per-CPU stacks

This commit adds per-CPU 16 KiB interrupt stacks for sparc32 and switches
hard IRQ handlers and synchronous softirqs onto them via assembly
trampolines in entry.S.  It also teaches show_stack() to unwind frames on
the current CPU's IRQ stack.

> diff --git a/arch/sparc/Kconfig b/arch/sparc/Kconfig
> index 29efac409a1a3..5e4bfa1841b2c 100644
> --- a/arch/sparc/Kconfig
> +++ b/arch/sparc/Kconfig
> @@ -61,6 +61,7 @@ config SPARC32
>  	select GENERIC_ATOMIC64
>  	select GENERIC_LIB_CMPDI2
>  	select GENERIC_LIB_UCMPDI2
> +	select HAVE_SOFTIRQ_ON_OWN_STACK
>  	select HAVE_UID16
>  	select HAVE_PAGE_SIZE_4KB
>  	select LOCK_MM_AND_FIND_VMA

[Severity: Medium]
Should SPARC32 also select HAVE_IRQ_EXIT_ON_IRQ_STACK?

Every sparc32 irq_exit() call site already executes on sparc32_irq_stack.
Without HAVE_IRQ_EXIT_ON_IRQ_STACK, invoke_softirq() routes every
irq_exit() softirq through do_softirq_own_stack() and sparc32_call_irq
instead of calling __do_softirq() directly.

Even though irq_stack_save sees %sp is already on the IRQ stack, the
trampoline still allocates a redundant 96-byte frame, consumes one of the
scarce hardware register windows, and makes an indirect call, increasing
register-window spill/fill traps on softirq-heavy workloads.

[ ... ]

> diff --git a/arch/sparc/kernel/entry.S b/arch/sparc/kernel/entry.S
> index 5844e1093ce65..02f49917042c8 100644
> --- a/arch/sparc/kernel/entry.S
> +++ b/arch/sparc/kernel/entry.S
> @@ -44,6 +44,64 @@
> =20
>  	.text
> =20
> +/*
> + * This macro requires traps enabled and local IRQs masked and clobbers
> + * %o4, %o5 and the condition codes before save.
> + */
> +	.macro irq_stack_save
> +	set	sparc32_irq_stack, %o4
> +#ifdef CONFIG_SMP
> +	ld	[%g6 + TI_CPU], %o5
> +	sll	%o5, IRQ_STACK_SHIFT, %o5
> +	add	%o4, %o5, %o4
> +#endif
> +	xor	%sp, %o4, %o5
> +	srl	%o5, IRQ_STACK_SHIFT, %o5
> +	tst	%o5
> +	be,a	1f
> +	 mov	%sp, %o4
> +	sethi	%hi(IRQ_STACK_SIZE), %o5
> +	add	%o4, %o5, %o4
> +1:	save	%o4, -STACKFRAME_SZ, %sp
> +	.endm

[Severity: Medium]
Can irq_stack_save dereference a clobbered %g6 when a PIL 15 NMI
interrupts an OpenBoot PROM call?

Runtime PROM calls such as prom_nbputchar() hold spin_lock_irqsave() with
PSR_ET=3D1, which masks PIL 1..14 but leaves PIL 15 unmasked while firmware
clobbers %g6 before restore_current() runs:

prom_nbputchar()
  spin_lock_irqsave(&prom_lock, flags)   /* PIL 15 stays unmasked */
  ... PROM firmware clobbers %g6 ...
  <PIL 15 NMI: linux_trap_ipi15_sun4d>
    SAVE_ALL                             /* does not reload %g6 */
    call_irq smp4d_cross_call_irq
      irq_stack_save
        ld [%g6 + TI_CPU], %o5           <-- bogus %g6

Previously, smp4d_cross_call_irq() avoided %g6 by using
hard_smp_processor_id().  With PIL 15 entries routed through
irq_stack_save, a clobbered %g6 can fault inside the NMI handler or load a
garbage CPU index and switch %sp to an arbitrary out-of-bounds address.

Reading the hardware CPU ID via .cpuid_patch (as LOAD_CURRENT does) would
avoid dereferencing %g6 here.

[ ... ]

> diff --git a/arch/sparc/kernel/irq_32.c b/arch/sparc/kernel/irq_32.c
> index 22db727652ba2..fcec8a8f688fe 100644
> --- a/arch/sparc/kernel/irq_32.c
> +++ b/arch/sparc/kernel/irq_32.c
> @@ -25,6 +25,8 @@
>  #include "kernel.h"
>  #include "irq.h"
> =20
> +unsigned char sparc32_irq_stack[NR_CPUS][IRQ_STACK_SIZE] __aligned(IRQ_S=
TACK_SIZE);
> +
>  /* platform specific irq setup */
>  struct sparc_config sparc_config;

[Severity: Low]
Could sparc32_irq_stack be allocated at boot for possible CPUs instead of
statically sizing it to NR_CPUS?

With NR_CPUS defaulting to 32 on sparc32 SMP, this permanently pins 512 KiB
of contiguous lowmem in .bss (448 to 480 KiB unused on 2-to-4-CPU systems)
inside the 16 MiB early kernel mapping.  It also adds 524,288 iterations
to the byte-by-byte BSS zeroing loop in head_32.S:continue_boot.

Allocating stacks for_each_possible_cpu() via a pointer table, as sparc64
does in alloc_irqstack_bootmem(), avoids both the wasted lowmem and the
extra boot-time zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213123841.2744=
997-1-linmag7@gmail.com?part=3D1
