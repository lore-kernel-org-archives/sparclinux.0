Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844824;
	b=g2N9OIL690fmvOKTp2DJJB+bvGijf1585G7rkFHCwfZoeGxeSGakSs7jfCDhcCBAE4G1
	 VqbsK3rwUYSsiXQV8TI3aP4nNrvxsK1qW3743Z6efUI3xLg61TqzXBmKVZe1yBJ5Ru0n/
	 5VBX112w1GiTnX0QoF/9ACHBEXsYkFtvGyrAY/w+VMMov8eE0ruiV+mWeKvlxGHn2lduY
	 ECUPqsZGdNnILfm/7ZHHffGodMsNZFwqSInU4CPeSGBn+/kqxgWCbngsSmIE90Rplzj1e
	 vgtHLXdnHWBwy33mGmfhhIar+LB+Gi4mdNkNUb3f8XvRROvFJGZVDfyInhn4HKzer2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DcPGkLrFFoNXc1Bflnex/bYnYl4D1Ce6e56QfoQgA2I=;
	b=ASbuyq6D/c2q2k7ZZBS2p6zPskImhLmjgWcfrldKOnC+3VWELgH55doA2+mjMxoyzhM/
	 BsgZLs+cuJGxLdbnWcivDlmuBCxlPGdnwjyriF2MzU6hfc2L1HsxbqmEtoOCYoA6IV6yx
	 XSM846vKPblFozqvY0ZaZRNNK+LLyr7r1sOYdJbEGTLajjozmer+LsIqmWSKob80Icmke
	 USe+iW5G4vKRGNcl09kv6A3a280xHUx2hI6PrtjnfR5rvajk6U9rP5ktyNF7/HarY2t6m
	 filphyF+5aBrfVV2zOhBzNjUli6/mPLmW9YOwnx1oCkCuSXXBjv/FwfY8fsrw/vBw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e9D7Gan/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37835606A31A;
	Wed,  9 Dec 2026 19:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9D7Gan/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77A41F0092B;
	Wed,  9 Dec 2026 19:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844823;
	bh=DcPGkLrFFoNXc1Bflnex/bYnYl4D1Ce6e56QfoQgA2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e9D7Gan/3XjQ6WDGI65vJbnKZBAVecP9AWZIWuCUOuqqzifqCp1XAicYZQhRXnl/B
	 nLFqh4mXX/MfM72Z1a7BtXZMj5+Fa9BCFn37B4SKGeviHgMeR0OkX4Jo4Kw0h3jJlN
	 CWr9HK4CFdcitlt96dniohOqoV5IQueApAZAICSi2krxnyXq2PJCGItaOlppTGsIsT
	 DrYTcjGBRrcNKBSHIQT53EOMx1LlDXMQLdxEWkVWNcWvIhxg2fVwTT+qyCgHIby9Vx
	 7HklG+z+k26zBkZ7ec+em8KPNS6ddwZcp4Em2BfX9gITlbCwP/Ikn+CRhxuVatgAK8
	 eaz1g5uGOnTbg==
Message-ID: <sashiko-outbox-259489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 02/16] syscalls: Create unified partial table for
 all archs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-2-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-2-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] scripts/sbom: syscall parsers omit --common-tbl input file
- [Low] scripts: leak of mktemp files on error or signal in gen_hdr()
  and gen_tbl()
- [Low] scripts: unquoted path variables in syscallhdr.sh and
  syscalltbl.sh
- [Low] scripts: reversed parameter order in emit_nr() comment in
  syscallhdr.sh
--

commit 68eaacfa511b0b2bd211eba73fa8e359be5dda1b
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

syscalls: Create unified partial table for all archs

This commit adds scripts/syscall_common.tbl for syscall numbers shared
across architectures and updates scripts/syscallhdr.sh and
scripts/syscalltbl.sh to accept a --common-tbl option.

> diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
> index bad1ab606a0fb..8f7dfcf19a4c5 100755
> --- a/scripts/syscallhdr.sh
> +++ b/scripts/syscallhdr.sh

[ ... ]

> @@ -50,6 +53,10 @@ do
>  	--prefix)
>  		prefix=3D$2
>  		shift 2;;
> +	--common-tbl)
> +		common_tbl=3D1
> +		common_tbl_path=3D$2
> +		shift 2;;
>  	-*)

[Severity: Low]
Should scripts/sbom also be updated to track --common-tbl as an input
file for both syscallhdr.sh and syscalltbl.sh?

_parse_syscallhdr_command() and _parse_syscalltbl_command() in
scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
only return positional arguments and discard Option tokens, so
scripts/syscall_common.tbl will be omitted from the SBOM dependency graph.

[ ... ]

> @@ -69,13 +76,35 @@ guard=3D_UAPI_ASM_$(basename "$outfile" |
>  	sed -e 'y/abcdefghijklmnopqrstuvwxyz/ABCDEFGHIJKLMNOPQRSTUVWXYZ/' \
>  	-e 's/[^A-Z0-9_]/_/g' -e 's/__/_/g')
> =20
> -grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$infile" | {
> +emit_start_guard() {
>  	echo "#ifndef $guard"
>  	echo "#define $guard"
>  	echo
> +}
> +
> +# emit_nr(prefix, nr)
> +emit_nr() {
> +	local nr=3D$1
> +	local prefix=3D$2

[Severity: Low]
The comment above emit_nr() lists the arguments as (prefix, nr), but the
implementation and call site pass (nr, prefix).

[ ... ]

> @@ -84,15 +113,21 @@ grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$infile"=
 | {
>  		fi
> =20
>  		echo "#define __NR_$prefix$name $nr"
> -	done
> =20
> -	if [ -n "$emit_nr" ]; then
> -		echo
> -		echo "#ifdef __KERNEL__"
> -		echo "#define __NR_${prefix}syscalls $(($max + 1))"
> -		echo "#endif"
> -	fi
> +	done < $tmpfile
> +	rm $tmpfile
> +}
> =20
> -	echo
> -	echo "#endif /* $guard */"
> -} > "$outfile"
> +emit_start_guard > $outfile
> +
> +gen_hdr $infile >> $outfile
> +
> +if [ -n "$common_tbl" ]; then
> +	gen_hdr $common_tbl_path  >> "$outfile"
> +fi
> +
> +if [ -n "$emit_nr" ]; then
> +	emit_nr $(($max + 1)) $prefix >> $outfile
> +fi
> +
> +emit_end_guard >> $outfile

[Severity: Low]
Should $tmpfile, $infile, $outfile, and $common_tbl_path remain double
quoted here and in scripts/syscalltbl.sh?

If TMPDIR or a passed path contains whitespace or glob characters,
unquoted expansions undergo word splitting and globbing, causing
redirection failures or making rm $tmpfile fail and leak the temporary
file under set -e.

> diff --git a/scripts/syscalltbl.sh b/scripts/syscalltbl.sh
> index c4b1f85c2dd63..70da0039ab22f 100755
> --- a/scripts/syscalltbl.sh
> +++ b/scripts/syscalltbl.sh

[ ... ]

> @@ -52,12 +59,16 @@ outfile=3D"$2"
> =20
>  nxt=3D0
> =20
> -grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | {
> +# gen_tbl(infile)
> +gen_tbl() {
> +	input=3D$1
> +	tmpfile=3D$(mktemp)
> =20
> +	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
>  	while read nr abi name native compat noreturn; do
> =20
>  		if [ $nxt -gt $nr ]; then
> -			echo "error: $infile: syscall table is not sorted or duplicates the s=
ame syscall number" >&2
> +			echo "error: $input: syscall table is not sorted or duplicates the sa=
me syscall number" >&2
>  			exit 1
>  		fi

[ ... ]

> @@ -88,5 +99,14 @@ grep -E "^[0-9]+[[:space:]]+$abis" "$infile" | {
>  			echo "__SYSCALL($nr, sys_ni_syscall)"
>  		fi
>  		nxt=3D$((nr + 1))
> -	done
> -} > "$outfile"
> +
> +	done < $tmpfile
> +	rm $tmpfile
> +
> +}

[Severity: Low]
Can gen_tbl() here and gen_hdr() in scripts/syscallhdr.sh leak the
temporary file created by mktemp?

If the script exits early on a table validation error, aborts under
set -e when grep fails, or is interrupted by a signal, rm $tmpfile is
skipped and the file is left behind in /tmp or TMPDIR.  Registering a
trap on EXIT/INT/TERM to remove the temporary file would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D2
