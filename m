Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844831;
	b=TWK/f7EQ7+UZRgGUzJxmq04WdVWCKAgRFsqR6dFLpuwVDbHMfQOdQZegO/A6bZIUJjwz
	 UtISD3xurQyDr3xhEDnTxKgZwKss7zmybXKoPK+/A3TODLcJAeJ1mvwoNLLTmAOxJ2Ir3
	 /UfiEB8lohF6k9F1xUHzqBZ2ZtCDsRk2gn1qRaA0OfvUhTQ7wSK2A4Tdjoy6c7z+dwyK/
	 aAw8YuDPEkRhHu4dZ1r9wvPIIFXppOi7PPFDTSD87zDztQj25YuIvosi8uy6dbbbZEb8+
	 5Rp3RtTNCzf9jjbtXbKD/nuNhX2sz+iGmGxgYgZsuiDeRli1iDCnkCuMfIySZFY81ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+nzL/isB1Oi2TPPZgduisEE73NLnwo7qEbYEUAZNNz4=;
	b=BKuskZL1byu+Aa9PwuseHGg5eLSsgHEvZTBYqqn60GUV05DV13acFLAIH66HpbjT6Lv9
	 AT3akO3WyaEIOTZBEZbOAJRCyMwkR+VvQgjzJnB6Zt8T7Z8i67J/mc/q7shTyxM/M31YQ
	 Uz2ON/qirdGM3UTedVSWLYNkvmTt6BREzh5dRiIrtxogiEz/5vNDv55lw0T2MnKZRsG09
	 9Ynh9rP41mAlyQR0WfuWU4C7uQZdB0Wrj0wlozqp5A3bwUNt0TknhK+fZf5qV3e/FKnP6
	 Jixn93zWszSIWYKrMP6a9AHxpT0DGFHRiGG46qPMI1aw5EXH8x02E3UqwS4HZGY2lmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpV6lOhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8053B606A325;
	Wed,  9 Dec 2026 19:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpV6lOhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893F71F00A06;
	Wed,  9 Dec 2026 19:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844831;
	bh=+nzL/isB1Oi2TPPZgduisEE73NLnwo7qEbYEUAZNNz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpV6lOheGhc6zHaszxQq2OoHcclXDIilz6bAttAokWRVVokp8/UA2aX+cqY3k0E6E
	 /VPPx7NesPi5wfJK4SLuUO43mBqsiujAf8rlkwfApxqLA6yqVPcHWhiwPY+gcJlKS4
	 /gsAP/yO/khQVZ78M6LFGff44v0JVZOeGBxf9i0ox57cALUkOUXleRzv3xnJWtgt/c
	 NDS0UBB6x2eAcFp1TxRbm2/BTkIvpfcJBzzv1xecAz1e4aFAXqZZFbSxpXMcSzBYss
	 6ThZT7ncUDPyRiO+usb7itIxaJqsplVE6D86IEydw8k6kfm7OWdWoQdud16P8VguLY
	 gO3FTqmxsHV9A==
Message-ID: <sashiko-outbox-259500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/16] arm: Reorganize syscall table and separated
 the ABIs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-13-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-13-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm: stale header format comment in arch/arm/tools/syscall.tbl
- [Low] arm: redundant redefinition of __SYSCALL_WITH_COMPAT in
  entry-common.S
--

commit 16a9bb6ef869ce8f809e6b6c9402a4e7f6df027a
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

arm: Reorganize syscall table and separated the ABIs

This commit introduces an explicit oabic ABI in arch/arm/tools/syscall.tbl,
removes the fifth compat entry point column from the table, and switches
sys_oabi_call_table to include calls-oabic.S with __SYSCALL_WITH_COMPAT()
expanding to native.

> diff --git a/arch/arm/kernel/entry-common.S b/arch/arm/kernel/entry-commo=
n.S
> index 88336a1292bb7..088317cee0393 100644
> --- a/arch/arm/kernel/entry-common.S
> +++ b/arch/arm/kernel/entry-common.S
> @@ -456,8 +456,8 @@ ENDPROC(sys_oabi_readahead)
>   */
>  	syscall_table_start sys_oabi_call_table
>  #undef __SYSCALL_WITH_COMPAT
> -#define __SYSCALL_WITH_COMPAT(nr, native, compat)	__SYSCALL(nr, compat)
> -#include <calls-oabi.S>
> +#define __SYSCALL_WITH_COMPAT(nr, native, compat)	__SYSCALL(nr, native)
> +#include <calls-oabic.S>
>  	syscall_table_end sys_oabi_call_table
> =20
>  #endif

[Severity: Low]
Can the #undef and redefinition of __SYSCALL_WITH_COMPAT be removed now?
It is already defined identically as __SYSCALL(nr, native) earlier in
entry-common.S before sys_call_table, and nothing between there and
sys_oabi_call_table undefines or redefines it.

[ ... ]

> diff --git a/arch/arm/tools/syscall.tbl b/arch/arm/tools/syscall.tbl
> index 55717ed32c27e..8e479c445de07 100644
> --- a/arch/arm/tools/syscall.tbl
> +++ b/arch/arm/tools/syscall.tbl
> @@ -26,6 +26,7 @@
>  11	common	execve			sys_execve
>  12	common	chdir			sys_chdir
>  13	oabi	time			sys_time32
> +13	oabic	time			sys_time32
>  14	common	mknod			sys_mknod

[Severity: Low]
Should the header comment at the top of arch/arm/tools/syscall.tbl also be
updated to match the new table format?

arch/arm/tools/syscall.tbl:
  # <num>	<abi>	<name>			[<entry point>			[<oabi compat entry point>]]
  #
  # Where abi is:
  #  common - for system calls shared between oabi and eabi (may have compa=
t)
  #  oabi   - for oabi-only system calls (may have compat)
  #  eabi   - for eabi-only system calls
  #
  # For each syscall number, "common" is mutually exclusive with oabi and e=
abi

It still documents the fifth compat column and omits oabic from the ABI
list and mutual-exclusivity note.  Because sys_oabi_call_table now ignores
the compat argument of __SYSCALL_WITH_COMPAT(), any future entry placed in
that fifth column would be silently ignored in favor of the native handler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D13
