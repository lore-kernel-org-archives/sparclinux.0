Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844828;
	b=dNOMgAIfm4NPSYywaYBjC+1o2Q2OgTkLey01NhF0L/P44OH9WR5dnA2pj0sR6bNVWSfq
	 Imz86bZADC0sqJDhSqYmxW1TfJtXdEuTI/MmADDwq3IE7L/86Y5A/87EDCcAT+wp38ngr
	 +0qhgvd6RtUBG9ysVbcr1FxdCi0O7js8jNuayaSd7XcrVL+dBglBRJk3QCKbk1ipgffLh
	 FQl6KbQX5okbBrGjInaXcBX4q3ogYDrXkoZ1OVJGDmb7dG4aYwPuMfYwznsEYIoCYczm5
	 NOlcSgim9g6Asi+J9hfwoNSLTaQT+ciwLCMATXgX84tRQsUbfuh2ZqtMywgLe6Gmgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=13jHfWdzbHdFo43BuFb9kqRcznJehuNj+7YPnvVX03g=;
	b=vLq9pgja4Ht4oe0gRRzoOCbXJjQfJMmoqyyOFRtQ8ijZeLKhDZue0nKWm2m0kOw3uHE/
	 Npa4jmJEvqviq3WfJZ18/wdmK3sZvkZrWGTW0q2pa4qUUIA7Vf2Zwgkh1tz9nWyFnyRui
	 MWC4nETilZQss23fkK9REn6N6XHzmGHOqd1Y1maoQK05iuogGOBKuCdRyWDUwrZ3uivS+
	 49wDFqoC3Cilp1DkrW0G/lSBdB5/8uam723osu8nyzAIR9kMQH2U/fr+3X1j8NQzdpBjQ
	 wWOFi2y2XLJwBAT+T8QFt9c4HXLWp5Yidnfo8lYOhijI/TZwK4Xg4RflN0WpgATjcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfpRslrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94F6606A33C;
	Wed,  9 Dec 2026 19:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfpRslrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4A71F00936;
	Wed,  9 Dec 2026 19:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844827;
	bh=13jHfWdzbHdFo43BuFb9kqRcznJehuNj+7YPnvVX03g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jfpRslrbtyHE/FIy4JzoL53IWVxwCPradDJ76Z3D8zYmqqFajH3ZvWY4BcZLk9l+9
	 yQDO2XMOgNCZpyxmugOS30WhVakF3tQd7qFnMS8GWmdv7zVJLH/ZL55AmtzSYW1l09
	 HWvyoZxA7qIH3StFi295y06KfSk+YsyoSxxpE4za19+2YVBnOwAYNvbKc3Vd/t4MlV
	 +GFUGeDrrwKudBEfICS1z3Cv84wvnkjflWgWRK2KPcEmd0xBbVdtKSAiKOGcpdgbUW
	 ipS+OwPTHSHzsBIpkHd7ddU+fCjrTfHTfCSuqMVASbF2S1/lF4+lWIQD7vMlhsfVug
	 uI/w7mDkpcoxw==
Message-ID: <sashiko-outbox-259496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/16] syscalls: Add an option for offsetting the
 common table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-9-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-9-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts: leak mktemp files on error or signal exit in gen_hdr()
  and gen_tbl()
--

commit 660fb2a4beb74d748bb98f79fdbeb12b2f4f426c
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

syscalls: Add an option for offsetting the common table

This commit adds a --common-offset option to scripts/syscallhdr.sh and
scripts/syscalltbl.sh so architectures can reuse the common syscall table
with shifted syscall numbers.

> diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
> index 8f7dfcf19a4c5..f2d670f45ec86 100755
> --- a/scripts/syscallhdr.sh
> +++ b/scripts/syscallhdr.sh

[ ... ]

> @@ -98,14 +103,19 @@ emit_end_guard() {
>  }
> =20
>  max=3D0
> -# gen_hdr(infile)
> +# gen_hdr(infile, offset_nr)
>  gen_hdr() {
>  	input=3D$1
>  	tmpfile=3D$(mktemp)
> +	offset_nr=3D$2
> =20
>  	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile

[ ... ]

> diff --git a/scripts/syscalltbl.sh b/scripts/syscalltbl.sh
> index 70da0039ab22f..1e9cac32c02d2 100755
> --- a/scripts/syscalltbl.sh
> +++ b/scripts/syscalltbl.sh

[ ... ]

> @@ -59,14 +64,19 @@ outfile=3D"$2"
> =20
>  nxt=3D0
> =20
> -# gen_tbl(infile)
> +# gen_tbl(infile, offset_nr)
>  gen_tbl() {
>  	input=3D$1
>  	tmpfile=3D$(mktemp)
> +	offset_nr=3D$2
> =20
>  	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
>  	while read nr abi name native compat noreturn; do
> =20
> +                if [ -n "$offset_nr" ]; then
> +                        nr=3D$((nr + offset_nr))
> +                fi
> +
>  		if [ $nxt -gt $nr ]; then
>  			echo "error: $input: syscall table is not sorted or duplicates the sa=
me syscall number" >&2
>  			exit 1

[Severity: Low]
Can gen_tbl() and gen_hdr() leak the temporary file created by mktemp?

Both functions only remove $tmpfile at the end with no trap handler.  If
an invalid --common-offset triggers the exit 1 check in gen_tbl(), or if
grep fails under set -e or the build is interrupted, the temporary file is
left behind in /tmp.

Registering a trap to remove $tmpfile on exit would ensure it is always
cleaned up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D9
