Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844833;
	b=YcoxkHXdVveFgNZcjxrCrr4LIfk3Ltnsl6M5rdRRCBt6ML+HHGCFuEvlVm1RdfNPP36r
	 jnTREwez9OMKK3MhAo7Tk5DW6qOqjxaYE0D5yWdr0MMkeiLwL0jgmN9YB90dWtUf+Mf1U
	 SqmIZ3ODFBaSn1n63mDkHK3w3mOdMkAaCYD/qHeasEw/KX2ljqZJGLaCfV0VROzrBO8/t
	 vKPAvMlgfiINx/cdQqrdGgy+3FVYyebIqzkh93etBHmQqKwo71BuUJjpBgFy4eC8a7RQI
	 9dz0xJmU/ulF2BCkQ2NXnhwfSflzIySJSkci4WODZXkzmPB0dACpI1JsSUhApNOleaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c84pMMQBLwelehDNq8U8aIOZwPUmWJjuc4ROzWdapFg=;
	b=viMa8yuNwg4qb8UQyeRKJ2ms2llsrntIUxBaXnlptKccXXvW+jcaUYW0ecNG6+wUieI6
	 dRRbUdbN/qTmMgA0eFciSVpIKtHLcGCWm58Zy07YsH28J4+1NktYh6nyZ4Mutu12qbv8U
	 b4RuAOQ1uiq0w27j4sxkYcaEM8FTT1R/sUBjXuxodAotPtEbCRaPnh+EGr0VX2AxQ8STK
	 PHRzKYybzejTtyerAtzBJ5YkGLLdYu66Yn97+5+B9Jje8zj93mdUYDNASzSJhcYPLnHNN
	 3F7VKc69ulESasYLaNnC9IdL0UZKEjs3mF8FyNJ0E0Mot16OjWw2nrUfXxa54Vu0bvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYR8FzVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8AC606A330;
	Wed,  9 Dec 2026 19:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYR8FzVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C421F00A17;
	Wed,  9 Dec 2026 19:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844832;
	bh=c84pMMQBLwelehDNq8U8aIOZwPUmWJjuc4ROzWdapFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UYR8FzVBwadqHOCUYwEQ8KjPIzgn4aDiFKM2556tk6Va7XFii00ko5z+qga56HMfb
	 RGnKyxUlIIHOqrJvXzhJZ3Ls2oZFujgmwzzPytBp9T4jLcONM0t3/yswfs8I8RSWnj
	 nhwAQP5ubeCXoJ9+WjlpdlctQyDuYn/Cf3no2/3JpIChB+ggwAaPZDFp8l4jJfNNjS
	 dvQ3vNtbEMyP9Cwu5n5XTOOH4tFdW9QfNmOeYShtgnO9YvrVDgXc7HKKSkk3MRDgiL
	 jcpdaK+tzMdPfsUXev0oVomlOagSEd7rdj0IoEfD5nJzk7QuC5y5dfyc8IYmaHC6nW
	 3loWRP8uKr03g==
Message-ID: <sashiko-outbox-259501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/16] arm: Use common syscall table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-14-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-14-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/sbom: --common-tbl input omitted when parsing ARM
  syscall commands
--

commit 5b3136a33db0cff30c675727d4a210f715f16e08
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

arm: Use common syscall table

This commit switches the ARM syscall header and table generation to use
the shared scripts/syscall_common.tbl file, removing the duplicated
entries from arch/arm/tools/syscall.tbl.

> diff --git a/arch/arm/tools/Makefile b/arch/arm/tools/Makefile
> index bc761ef61b76c..97b71e3874093 100644
> --- a/arch/arm/tools/Makefile
> +++ b/arch/arm/tools/Makefile

[ ... ]

> @@ -39,20 +41,22 @@ $(kapi)/mach-types.h: $(src)/gen-mach-types $(src)/ma=
ch-types FORCE
>  	$(call if_changed,gen_mach)
> =20
>  quiet_cmd_syshdr =3D SYSHDR  $@
> -      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --abis common,$* \
> +      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --abis $(abis),$* \
> +		   --common-tbl $(syscalltbl_common) \
>  		   --offset __NR_SYSCALL_BASE $< $@
> =20
>  quiet_cmd_systbl =3D SYSTBL  $@
> -      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) --abis common,$* $< $@
> +      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) --abis $(abis),$* \
> +		   --common-tbl $(syscalltbl_common) $< $@

[Severity: Low]
Does passing --common-tbl here omit scripts/syscall_common.tbl from the
SBOM dependency graph for ARM unistd-*.h and calls-*.S?

Because these targets use if_changed, scripts/sbom extracts their inputs
from savedcmd via _parse_syscallhdr_command() and
_parse_syscalltbl_command() in
scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py.

Both parsers only return positional arguments (positionals[2]) and ignore
the --common-tbl option value, leaving SBOM provenance incomplete when
scripts/sbom runs on an ARM build.

Updating both parsers to also include the --common-tbl option value when
present would keep the SBOM dependency graph complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D14
