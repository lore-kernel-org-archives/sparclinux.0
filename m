Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975400;
	b=NZzUO90MkKHL5jLlurJ4fLCLnYaoGSIHm3cJfSQj7tN7cAWNBeqYRlevO04UHy7FmCC2
	 5HIEtx613GaqQ8mpgJQTZzyDTtUQDoOnbau469WOnyVvhb3Tp4QCyO/a5w3hQjUiI6i3z
	 9KbpSWwgeBcoXURbpOszZyPrQ9mHUdZPOrxG1Eu6cLz0qpGlETlqZeTaEQF6rw5gsFqKb
	 6b5f61V4PMSj/XdGT5EsoxXWFVLQFRgBSBQBXO3Wy/O+Cb01sDJJh6W56FVI6dCs6R+6n
	 eb5Hn+rrMjwquB+6CgOCiJtqzSpEnSgnrQYP42SLN837MxyUtxx7hd9SVvaal5Ly3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
	b=baxY6iL2GlcViqTrRcg/XSBr5Ts7QWmKNWSLISOmZpBd6rwi3zGcCujMRxXnJ13hoYjl
	 7Wfj3q7cqZBxJw6b/wQ7lK1Td32+C79h8YNITh4SqCjs/w9k/3Yxx6a3Yf9GJ836mUNby
	 clfP4KU8LkYPziy3wxGvDqeQez9fAnXRWS6DVFLEIX9I4O5Ip4pWP8ic5OZTdciYMpcIM
	 vYdyLiU9nqbb4/KO1PymsckrovCfEH1VIYN0sXnfGj9fq2neLfHZU+XlyD2Gf38B3mVOJ
	 11kocYSYKphb1pGtcZvqRR1JZsW9ukW9Lfj3WG2UOzYRbDI+RDERfrpnnCYjVdgmMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1D7606A336
	for <sparclinux@vger.kernel.org>; Tue, 22 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1D7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso650283f8f.1
        for <sparclinux@vger.kernel.org>; Tue, 22 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975398; x=1798580198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=Nw0ivLiYtxZXjSS9uzVxclG0GC/oexQ9mgU6qfmLrpQ6rKxOMhK9Xfm7fBdLGJ1nAv
         TltBLXyqDBLSzCokKoajmCVxIoyuaMXhrly9DB49a4G7BsPr/oFa0ZKFBrM4XvYjfIL3
         enTr+PfZ17OPigZNOVkH3CLUVl+1fv5JtPvBhE7GsQ0WFaTnrRvuxDoZSm8hYMV5tqjm
         0S7cGA/NogIfkMWaDU6XdM+2EZHHgzLjkMpODUBxH2SY1XdY83bj7sa2zc9yWKDBoXSu
         6xi+57G76fDJjTt1bjflx/pIcqDNUZWqRtIHdxbhmHYCU1z6ouqRTOsPstooJV88vKxA
         nCGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975398; x=1798580198;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=1FJNl0CxHgOu0mubcuOhxnbiDq5+6nv/vosbTM2rb1bzJkCdbyCAZXpEhxc6gPDZz5
         XPe9qm7LaLDZkBggGIGGmgGe3t3dbnMfrskn6UjtZ6CKxK25C5P50UTSfblYmQW+K4vY
         5jR0VDp1/PqupkV2ijxe4yXzVCJOSsDbMjOsXx9pvOei/F4tBOuM4xSfskJ1pVshs2f/
         fGDfMhAmALpGwQBZFiVzKwaLG9nL8G7Rj1fypOPJh+j6bDiGJhMH3zmDInn6rnHbHRkc
         6j1KJif7alrfEzWC6GaR2erCwbpfhBp4OCKHCTGB4pOh6F0tzRpqYh+ezmrH6cuigqU/
         Ooxg==
X-Forwarded-Encrypted: i=1; AL+hErHIrlfrM+LeRg3M4Er7iYbcCWXM0aiKmXmUJWAiw1RhYWr5aWExCvAnAeTW4bVnBWePDIPnJyhRlU6o@vger.kernel.org
X-Gm-Message-State: AB4q+uHcENyJ8q+mSrkMTz7LMAPzqevZflZCuakFG9ZaJiOPbCLHwaV4
	YlilYZUekxdptvi+LTkALgH7X14yZwMqbGYfK2GLEBWG2G53h5ppPVl+
X-Gm-Gg: AZFdTZdPKg+Fd1zLqGB37s+rlm+gUbg4DPgqOY2NMYeLcIeBffqRS6k/7yY6I4KrISa
	L+TYl+dVaqA2eDapjMC2za7mtgT3uicyIaf74Sv4O+jwe42LMGTDAlvQWzDTLrB9BceqVMcKO29
	HjWN8uOk/XISnnlJTL4BdakGDfPMGO/lumLWFEQTJFLKIqRCG6yspTnCqYVvTm2N9qnohCEAYot
	tH+oo6E2Wd6DC5AFmLusWsYjo2U85X3/vc8jOn94hmFrX1tgzRlRWTc/gF+sFOK2whOWuNvpt+4
	4Qq5JAPwxL/3d16gIm1xk8w+yTaR6XW3fz0qy8qwJc+nXO/52skRw6nt9d7UhBHaEa6UtWDeWdY
	tANkwGgskbc/9zv2ENDcv8uV2JJtK7uCjFNYHb/7du7R+W3uu3ZGK5nkyU8AdoDSGSeI6Nynaxd
	ERZJ4MEyklPqzlVirzFOc5EFx1klhpoin9UgwkNFQs+usLYGWMHzykaY/Cs3OklOvZBQ/0nceB9
	FfqnvhTMk6+iqLUKkzx7BS/lXrZW+TGfPnAqVFTZIan6vc+hc+gEqdPV5bWIhFenZfKsBmEo6eA
	uaAr0r8pnR5Tg9XcNwkozU47H+S6brYxD8uNoModmDfXGu3K4sZ+3auyIRtRJ/KfkBNY8xYQBv+
	epRqkMw==
X-Received: by 2002:a05:6000:43d7:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4f00ccb5279mr5802820f8f.13.1797975398354;
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm10595394f8f.34.2026.12.22.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Date: Tue, 22 Dec 2026 21:36:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, TAKANO Mitsuhiro <takano32@gmail.com>, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org, Max Filippov
 <jcmvbkbc@gmail.com>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Message-ID: <20261222213636.10762774@pumpkin>
In-Reply-To: <20261218130054.3105-8-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
	<20261218130054.3105-8-deller@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 14:00:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The generic header can handle x86-32, x86-64 and x32 targets now.

I thought the idea was to leave x32 using its private header until it is
removed.
Then the common header doesn't have to worry about userspace 'long'
being the wrong size?

David


> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
>  arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
>  1 file changed, 35 deletions(-)
>  delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
> 
> diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
> deleted file mode 100644
> index ac83e25bbf37..000000000000
> --- a/arch/x86/include/uapi/asm/msgbuf.h
> +++ /dev/null
> @@ -1,35 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> -#ifndef __ASM_X64_MSGBUF_H
> -#define __ASM_X64_MSGBUF_H
> -
> -#if !defined(__x86_64__) || !defined(__ILP32__)
> -#include <asm-generic/msgbuf.h>
> -#else
> -
> -#include <asm/ipcbuf.h>
> -
> -/*
> - * The msqid64_ds structure for x86 architecture with x32 ABI.
> - *
> - * On x86-32 and x86-64 we can just use the generic definition, but
> - * x32 uses the same binary layout as x86_64, which is different
> - * from other 32-bit architectures.
> - */
> -
> -struct msqid64_ds {
> -	struct ipc64_perm msg_perm;
> -	__kernel_long_t msg_stime;	/* last msgsnd time */
> -	__kernel_long_t msg_rtime;	/* last msgrcv time */
> -	__kernel_long_t msg_ctime;	/* last change time */
> -	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> -	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> -	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	__kernel_ulong_t __unused4;
> -	__kernel_ulong_t __unused5;
> -};
> -
> -#endif
> -
> -#endif /* __ASM_GENERIC_MSGBUF_H */

