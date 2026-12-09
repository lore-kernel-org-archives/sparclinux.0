Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844828;
	b=zEEp5+RzFh8SXEQwvocHLCIy0RLF7BXtkyfu7ys3PqOrxfmjrOqI7ZbEnyjk0O/aLlSr
	 DtY61iwyCnwvPqUzNm0LDthnmrqhNhzZkQo8N9VmyuX7Rf80031o5UKoYXkOu0aflIzY+
	 tzGVqFboAohcj5qNzEB9SMXvAdMFQ5AY2PouN5jK2iqnSy8FoavVMr2eNppISsrSYVXhJ
	 tUiDtsuMbzRPdJYMMV9P7zh9IdUCNcOyrWTACz2FigtLlYt27tY2PrSn37/uAvA/4NgQ8
	 f4vPidLnVdLNNliAgBNX+TM6mSlPaZTeaD/w9T3coV/x9F3/TlN/9W1aIADgZ4pzF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwpZYTr/OU/5eqPliHDyeT+tbht7ZYA2sfFOoPeRdf0=;
	b=Fo/SgHk5zFmo1B7vrylJeHHSCBk3PPi3zDkpVg9sOSB+uzbQMGjnJy1x+hm7e48ShsUx
	 n4eWhiYhM6qDyU+awc4Irf12aPQOc1rbViytR8fjsc1Mbe5jqZN94V3N9LGVd7BOvF+zN
	 DO4vas1Xq6taXSKmuLGw3udQKYnFd2EwpGJ+MfkELqKpxp+mp2EqTm6OQLimeuAD1IOIS
	 yNTvR4a9eEczC24w8eFxAttvYNA0vbMSmpwtJNuUyjSx7N6F2JP9JD2tFWQgBVBO5B4Jg
	 EaogM+yp55HyO4627dVacLP5Iy0LyuTNNrM/1b5jqmKQ+obLGmMeS8KAMeFRhhdRqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWToxIsk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D831C606A68F;
	Wed,  9 Dec 2026 19:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWToxIsk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96521F00A06;
	Wed,  9 Dec 2026 19:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844828;
	bh=lwpZYTr/OU/5eqPliHDyeT+tbht7ZYA2sfFOoPeRdf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWToxIskOKwyMSxH41JfiLmEKlJFq+4TJj74LyZ5lDRiqx8wvMquP65ZRa834vCk7
	 J5LFy0efhxHeIdtvL1EZF6PMkRiIbf95j50O6umbIXTtx+JdG5JoZQSaNZUb9VbV3b
	 QmM8rgONtWuQFWlYobRmQzetsm7FOTrqlDEt7SFzt3gLojwlWY6JtzPEO/PLYCYOPW
	 OzfSxDqMcIJMqqdfFEhu9E/MQT+uQADYlsJVXaoHi+DYAxLEWYN41XkrjQ0xBV2a62
	 yKYKVTHHe8+BGnce/nThSzUGNif/8ZphEo5XCVhpXxW45DMQscg3PF9YAYnETshJT3
	 WkmHS/HB1ADDA==
Message-ID: <sashiko-outbox-259498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/16] alpha: Use the common syscall table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-11-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-11-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] alpha: --common-offset emits unevaluated expressions in UAPI
  unistd_32.h
- [Low] scripts/sbom: syscall savedcmd parsers ignore --common-tbl input
--

commit 46818ab73dfffb2867bcf5d69c0038e7f70c9318
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

alpha: Use the common syscall table

This commit switches Alpha to generate its syscall header and table using
scripts/syscall_common.tbl with an offset of 110, removing the duplicated
entries from arch/alpha/kernel/syscalls/syscall.tbl.

> diff --git a/arch/alpha/kernel/syscalls/Makefile b/arch/alpha/kernel/sysc=
alls/Makefile
> index b265e4bc16c2e..d12454986a0b6 100644
> --- a/arch/alpha/kernel/syscalls/Makefile
> +++ b/arch/alpha/kernel/syscalls/Makefile
> @@ -7,17 +7,23 @@ $(shell mkdir -p $(uapi) $(kapi))
>  syscall :=3D $(src)/syscall.tbl
>  syshdr :=3D $(srctree)/scripts/syscallhdr.sh
>  systbl :=3D $(srctree)/scripts/syscalltbl.sh
> +systbl_common :=3D $(srctree)/scripts/syscall_common.tbl
> +abis :=3D common,clone3
> =20
>  quiet_cmd_syshdr =3D SYSHDR  $@
> -      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --emit-nr $< $@
> +      cmd_syshdr =3D $(CONFIG_SHELL) $(syshdr) --emit-nr \
> +		   --common-tbl $(systbl_common) --common-offset 110 \
> +		   --abis $(abis) $< $@

[Severity: Medium]
Does passing --common-offset 110 to scripts/syscallhdr.sh change Alpha's
exported UAPI header unistd_32.h to emit unevaluated expressions like
"(424 + 110)" instead of plain decimal numbers for syscalls 534 through 582?

In scripts/syscallhdr.sh:gen_hdr():

	if [ -n "$offset_nr" ]; then
		nr=3D"($nr + $offset_nr)"
	fi

This changes macro stringification and token pasting and can break userspace
scripts or binding generators that parse asm/unistd_32.h expecting bare
decimal literals.  Evaluating nr=3D$((nr + offset_nr)) in gen_hdr(), matchi=
ng
scripts/syscalltbl.sh, would keep the generated UAPI header identical.

>  quiet_cmd_systbl =3D SYSTBL  $@
> -      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) $< $@
> +      cmd_systbl =3D $(CONFIG_SHELL) $(systbl) \
> +		   --common-tbl $(systbl_common) --common-offset 110 \
> +		   --abis $(abis) $< $@
> =20
> -$(uapi)/unistd_32.h: $(syscall) $(syshdr) FORCE
> +$(uapi)/unistd_32.h: $(syscall) $(systbl_common) $(syshdr) FORCE
>  	$(call if_changed,syshdr)
> =20
> -$(kapi)/syscall_table.h: $(syscall) $(systbl) FORCE
> +$(kapi)/syscall_table.h: $(syscall) $(systbl_common) $(systbl) FORCE
>  	$(call if_changed,systbl)

[Severity: Low]
Will scripts/sbom now miss scripts/syscall_common.tbl when tracking inputs
for Alpha's generated unistd_32.h and syscall_table.h?

Because these rules use if_changed, scripts/sbom extracts inputs from the
saved command via _parse_syscallhdr_command() and _parse_syscalltbl_command=
()
in scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py.
Both only return positionals[2] and ignore the --common-tbl option, so
scripts/syscall_common.tbl is omitted from the SBOM dependency graph.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D11
