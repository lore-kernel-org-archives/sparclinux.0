Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844826;
	b=uElrjKYSJTc5Tzh0INOBeBnxdwNvUzHdFvjh7PyjVrj9q6V1FdHXrUO20yrNLdnvtdLB
	 BW6goUVxnuErTiiKPmqwKC4AkJE05tzyALhTTvubFnsgfux48SMw+urb6HvRr3AmQiSPG
	 vwmO7m2wHcQsnn556wWAMSHCymTEnebvB9N8U7fy99xusABWbPcC15fkhDsdPzBGLhrIC
	 tKWhHcudNP/RsSuBDcFSl3Hu9+8ku1SCb3hflvScrfiKeg4E7hG5yapwDCRZt5JwWXuuC
	 +sqFYJv3yhzRbomQwcDVlxWywUGJ0yC/slSJeqFz3zHdVm9PpW+CU2HhKr1fKZwWtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=snORkDGn71IplfoxQv/Xsee3tRTC13fT+Kzj4RfwOXY=;
	b=aStWg+JeYP7G9uzucYntm+hYZ6r0P7tl0+gzvlN9i1gMR9HAzCvPpEcYNW3uOTsgAvMf
	 MMZNuY8vYqXO9YyLZhHvTaJVDbJq4KhE+mtgtnAZLhe5t3oDNmQQYLEGGzppb6FiDnWZ0
	 Iwc8kj0oknMCcXlM9/JoWP2j+3u3+zxNO1Ouf3yWQbCU/jFJsMNJhXr5zRxqvGrK0XgtV
	 DPs8Fv8YWXiJgS7bFhOkjd2VFuQakqp2AUXBGh5GwPJ6SLzaNgzclkTt11YNdGDUyifAJ
	 ZAxRq5/WLpg0mKE/K4AWjOpCdG6vDfhj3vn+rrXL/RbMefUlbwSzIxnKq1jDSuxNj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FPpZ/m4q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A735606A329;
	Wed,  9 Dec 2026 19:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPpZ/m4q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EDD61F00936;
	Wed,  9 Dec 2026 19:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844826;
	bh=snORkDGn71IplfoxQv/Xsee3tRTC13fT+Kzj4RfwOXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPpZ/m4qVSfeowJPY1cAyzQeNvwz4fytvRVwLi1G7R6mb6feiSS0WtFAGF5BteaJq
	 ElUxD1Pk1qiIELhVbDReeTQUdAIdxfiAgJXjw+19USlXy/IvhUAQKrXrufC3U34QZZ
	 xAmplSCrkw+45hZKCFKRQHOUwd7iG8uycUYE9ctqyrd4wggWFkOJbFN0MkK6/n7B4C
	 jVG7nZQJ612OAGNIXT6e3mQG8gcVInnVNESm8wBDYpEFrdyha6i0IRQL1kG1wRRYm7
	 scYQsJCmDMtvxjwh3wyxZ8oBWdrscS0mujw+8h5S+5HoGDadW/96xUTUV6tj/gGMmX
	 xNLFt0a3DeRbQ==
Message-ID: <sashiko-outbox-259492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/16] sparc: Use the common syscall table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-5-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-5-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/sbom: syscall savedcmd parsers ignore --common-tbl input
--

commit 61fb0a5b9f9f28170522cc42d7e9d26244b6f8e3
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

sparc: Use the common syscall table

This commit switches sparc syscall header and table generation to pass
scripts/syscall_common.tbl via --common-tbl, removing the duplicated
entries from arch/sparc/kernel/syscalls/syscall.tbl.

> diff --git a/arch/sparc/kernel/syscalls/Makefile b/arch/sparc/kernel/sysc=
alls/Makefile
> index 8440c16dfb225..35ea0834aef3f 100644
> --- a/arch/sparc/kernel/syscalls/Makefile
> +++ b/arch/sparc/kernel/syscalls/Makefile
> @@ -5,19 +5,23 @@ uapi :=3D arch/$(SRCARCH)/include/generated/uapi/asm
>  $(shell mkdir -p $(uapi) $(kapi))
> =20
>  syscall :=3D $(src)/syscall.tbl
> +syscalltbl_common :=3D $(srctree)/scripts/syscall_common.tbl
>  syshdr :=3D $(srctree)/scripts/syscallhdr.sh
>  systbl :=3D $(srctree)/scripts/syscalltbl.sh
> +abis :=3D __clone3,common
> =20
>  quiet_cmd_syshdr =3D SYSHDR  $@
> -      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --emit-nr --abis common,$=
* $< $@
> +      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --emit-nr --abis $(abis),=
$* \
> +		   --common-tbl $(syscalltbl_common) $< $@
> =20
>  quiet_cmd_systbl =3D SYSTBL  $@
> -      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) --abis common,$* $< $@
> +      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) --abis $(abis),$* \
> +		   --common-tbl $(syscalltbl_common) $< $@
> =20
> -$(uapi)/unistd_%.h: $(syscall) $(syshdr) FORCE
> +$(uapi)/unistd_%.h: $(syscall) $(syscalltbl_common) $(syshdr) FORCE
>  	$(call if_changed,syshdr)
> =20
> -$(kapi)/syscall_table_%.h: $(syscall) $(systbl) FORCE
> +$(kapi)/syscall_table_%.h: $(syscall) $(syscalltbl_common) $(systbl) FOR=
CE
>  	$(call if_changed,systbl)

[Severity: Low]
Does passing scripts/syscall_common.tbl via --common-tbl cause
scripts/sbom to miss it as a build input?

Because these targets use if_changed, scripts/sbom discovers their inputs
by parsing the saved command line in _parse_syscallhdr_command() and
_parse_syscalltbl_command() in
scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py.

Both parsers return only positionals[2] (syscall.tbl) and ignore the
--common-tbl option token, so SBOM generation for sparc builds silently
omits scripts/syscall_common.tbl from the dependency graph of the
generated syscall headers and tables.  Extracting the --common-tbl option
value in both parsers when present would keep the SBOM inputs complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D5
