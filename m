Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844825;
	b=k0IHLNBQbqdgrUfGLJIXzz54bTCLHVpsd5h212MTXuXAq/AXhzskzthcJWugxtmweGvJ
	 Tu2xOjvgsBw6K06JcvhFcpDzyUwY51v0PpBWEQwY0qG+Z1ncpuH2ZTkpN3Jn7srdYjvvQ
	 QhOxu3gt8FTUWgirYdvh8hInlcSDjxU3cisb0EdRspylRUBmWDkEGJj5IwUQY3LXiNoqm
	 ycYhw7HX9NVnw3+bWV0+q9hOmNNUuWhLAzXqn4WhPFVQgcLoNzzpABo95F0spZCBLkZ6E
	 qmP4pJGASi2Ej9MMsqF2xRmt2I2LRWvyBmufzDQD6tX4W7rwpIXO2E3BlrLsWdGPU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IJSHEhD5f1RcqfcWCB189nzNLYxGRSOvvmlHvWFpmcM=;
	b=ZmbwZZdMVl39ZgV028AnNBZChPz+vxj+ljRjSmrQ/ibe2gHXzon+NYX1jArxr4gwXpQH
	 qQ3BQ9o53hSbAoY+gxYrWc3dwohvciMIAUlgnsKU2IbNQSP5DYedWZbc+z/0ish+ase3q
	 ghvgNaZLKPSKRCC8h0daYz2WBau61cVxUp5t+xFWfHjyCBy2a8IPTcHpggmOGTpnce51H
	 fLin8XfJvyIDUH3bECJ/+FGwNU+uMNUYtT1XCwHcR4pQzPxNHlSkzqA1WmXemm73PlX5y
	 29i1ms7XV51HvVUk2d5i1/YY5z6aHqpwHHGYzAjmWGMZO/5nTXyc0R6G5zbFU2ghVjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZZ12HHH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D476606A331;
	Wed,  9 Dec 2026 19:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZZ12HHH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3DC1F00936;
	Wed,  9 Dec 2026 19:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844824;
	bh=IJSHEhD5f1RcqfcWCB189nzNLYxGRSOvvmlHvWFpmcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZZ12HHHO5LNAsMipZ2xcuKcpsoLH7qRCRjk0IazeM91CWRmzyKclfADw6Np9hdIs
	 ps/+4/Wp0OlQWgtNbGSM1KNupQ3nG3qWLG7GjIV95G8tdjtgBRXWQPpZFi54xLonyx
	 +MxV3sSoYP7v3tmOq4fEuk9CletZkKBehqozylNPzk9Shr33CwNUUn0m6oE4eLtTM3
	 m+lnAGD6a6UfLU+4GUtmaovAQ5MP+Brc9JXfKRwMnXl8dn43EMPis9DStBno5mkNX+
	 Fx2CW5O+w5QrEa52lFcSihKtHOJu4hI68C+sOzj37qUyjNeglJTwTlIFM0kPpt8lx/
	 uJJxLa+/+Z7nQ==
Message-ID: <sashiko-outbox-259490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/16] scripts/syscall.tbl: Use the common table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-3-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-3-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scripts/sbom: syscall parsers omit --common-tbl from SBOM
  dependencies
- [Low] docs: adding-syscalls.rst still directs adding syscalls >=3D 403
  to old tables
--

commit 7d056027dd1a2083418cf7b169d2108203e5d4de
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

scripts/syscall.tbl: Use the common table

This commit removes syscalls 403 through 472 from scripts/syscall.tbl and
arch/arm64/tools/syscall_32.tbl, passing scripts/syscall_common.tbl via
--common-tbl in scripts/Makefile.asm-headers and enabling the clone3 ABI
on the affected architectures.

> diff --git a/scripts/Makefile.asm-headers b/scripts/Makefile.asm-headers
> index f1c3d287c14b0..89706d20f8967 100644
> --- a/scripts/Makefile.asm-headers
> +++ b/scripts/Makefile.asm-headers

[ ... ]

> @@ -57,14 +58,14 @@ quiet_cmd_remove =3D REMOVE  $(unwanted)
>        cmd_remove =3D rm -f $(unwanted); find $(obj) -type d -empty -dele=
te
> =20
>  quiet_cmd_syshdr =3D SYSHDR  $@
> -      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) \
> +      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --common-tbl $(syscalltbl=
_common) \
>  		   $(if $(syshdr-args-$*),$(syshdr-args-$*),$(syshdr-args)) \
>  		   $(if $(syscall_compat),--prefix "compat$*_") \
>  		   --abis $(subst $(space),$(comma),$(strip $(syscall_abis_$*))) \
>  		   $< $@
> =20
>  quiet_cmd_systbl =3D SYSTBL  $@
> -      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) \
> +      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) --common-tbl $(syscalltbl=
_common) \
>  		   $(if $(systbl-args-$*),$(systbl-args-$*),$(systbl-args)) \
>  		   --abis $(subst $(space),$(comma),$(strip $(syscall_abis_$*))) \
>  		   $< $@

[Severity: Low]
Does passing scripts/syscall_common.tbl via --common-tbl omit it from the
SBOM generated by make sbom?

For if_changed command-only .cmd files, CmdFile.get_dependencies() relies
on parse_inputs_from_commands() to discover header inputs.

_parse_syscallhdr_command() and _parse_syscalltbl_command() in
scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
only return positionals[2] and discard option arguments, dropping
scripts/syscall_common.tbl from the SBOM dependency graph.

Collecting the --common-tbl option value in both parsers would keep the
dependency graph complete.

[ ... ]

> diff --git a/scripts/syscall.tbl b/scripts/syscall.tbl
> index 0ab5316051202..ee828d03094ed 100644
> --- a/scripts/syscall.tbl
> +++ b/scripts/syscall.tbl
> @@ -344,72 +344,3 @@
>  293	common	rseq				sys_rseq
>  294	common	kexec_file_load			sys_kexec_file_load
>  # 295 through 402 are unassigned to sync up with generic numbers don't u=
se
> -403	32	clock_gettime64			sys_clock_gettime
> -404	32	clock_settime64			sys_clock_settime

[Severity: Low]
Should Documentation/process/adding-syscalls.rst also be updated to point
to scripts/syscall_common.tbl?

That document still instructs adding new syscalls (403 and above, using
468 as the example) to scripts/syscall.tbl and
arch/arm64/tools/syscall_32.tbl.

Because scripts/syscalltbl.sh runs gen_tbl() on the architecture table
before scripts/syscall_common.tbl with a shared nxt counter, adding an
entry >=3D 403 to either of those tables now fails the build with a sorting
or duplicate syscall number error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D3
