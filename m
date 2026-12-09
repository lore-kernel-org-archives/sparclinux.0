Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844830;
	b=ok+sN0QYI4OuyKBJBKftGg7jOJ7gOf3QK8IlJ6LajzrprB0X5yVPaOpjF0gWYZUBy1CN
	 AGbZJ1ZglDGjbja+wsorXP2hQ7xVdZhyXWo9QVIBA9YeR5e0vr3BdmazOenM729Mrjpbr
	 T6fIPaJPrbojfG8LpSb/WPpEDjEOoyVuKrHSiPFxH+ZxCVPKUnZsVZE1JQw2/OSh2rlpe
	 3phlim2RlDOkPCs4nCMbQIq2JAkAJluxSpvwS2GL0h/WrYec/gI4HUdaalQOLe4ew0faO
	 nZRSMgRrg+1m6YHlrinlU3whvKOSUnJO2hU/hH8QAZ3fYnoZ1l9gD4+3DtU94bf7HcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/xXiyXN+MyQk6f+9Xavo2GdXXlsw0X6Dbhfrts8W7V8=;
	b=ZL6hdhI9cIjgujpJxVmMR6GpSNLIewegJxezjAg10uwXpWhKeC8D3TirJh/WTF5UZzIk
	 OumM+pliscNCrghZg2rFt3mil3Xw7U+A2/QNE+c4XbXS3+7p8qJ1Kij9ctOPGW5Xs6Z0W
	 FGRzqTNp05WGKzAxdWQOZ2ExrLOLiblOGTn/Di2oycJYL1JCrlL1Azaan2hEWnw0o1HvY
	 7OuPAtcyykTpqB0OGCj+46IHBezrOzFTSnJZ45gdWA8lz+LNQ9iyt1rSMrymHEn/7jfET
	 rn7OjoBA95zo7RQsBhYIJWIaEo9xxKA36RtpQ4XPDK1EeNjiPPDE3OKM2zX73fGEkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUjzPI70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36586606A682;
	Wed,  9 Dec 2026 19:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUjzPI70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395981F00A06;
	Wed,  9 Dec 2026 19:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844830;
	bh=/xXiyXN+MyQk6f+9Xavo2GdXXlsw0X6Dbhfrts8W7V8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUjzPI70yM08YyjQoiwJ8laUzYqCii8h70Db9h4q2L0S0u57rd8ABfJWP8Wa8eH47
	 QWXE6COmpwO3stwRdr/M+cs2M1jCcwHMhQj7cXwjw25JWqyTs33ILCwHRnA4YMsiA8
	 RxYwR5zVDEyMmf8i30xhENNCEQQBXUJ6t675P4EniXdXMVsFEhoPfTrSO5aLVt5yga
	 kTED6cfP51cvUVBWVRA+CU7g+TYtYGlnCXOYiwXftWssHt3E36pe63jkHadwF48+wD
	 JHuf4kjCEmWh2K1Y2UcfrmyHN6ANSu6SLmk0zYTwgFDh0r4k7h2NDw5CizPABIoKXO
	 4OpzztCaDmrPQ==
Message-ID: <sashiko-outbox-259499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/16] syscalls: Avoid matching substrings in the
 ABI parsing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-12-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-12-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scripts: temporary file leak in gen_hdr() and gen_tbl() on error
  exits
- [Low] scripts: missing Fixes trailers for substring ABI matching fix
--

commit 263a8e3e165948dec6728673b0966e80e32cfdd7
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> syscalls: Avoid matching substrings in the ABI parsing
>
> Currently, the abi parsing for grep will match substrings. For instance, =
an
> ABI called `abc` will match also the ABI called `abcde`. Use the space
> limiter to match a complete word and avoid matching substrings.
>
> While here, threat the return of grep command to avoid the script exiting
> earlier and being able to do the cleanup.
>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
This fixes substring ABI matching in both scripts.  Should this include:

  Fixes: b9da928abf45 ("scripts: add generic syscallhdr.sh")
  Fixes: 9df526b03c01 ("scripts: add generic syscalltbl.sh")

> diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
> index f2d670f45ec86..838acd4e8bb3c 100755
> --- a/scripts/syscallhdr.sh
> +++ b/scripts/syscallhdr.sh

[ ... ]

> @@ -109,7 +112,7 @@ gen_hdr() {
>  	tmpfile=3D$(mktemp)
>  	offset_nr=3D$2
> =20
> -	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
> +	grep -E "$entry_re" "$input" >"$tmpfile" || [ $? -eq 1 ]
>  	while read nr abi name native compat; do
> =20
>  		if [ -n "$offset_nr" ]; then

[Severity: Low]
Can this still leak the temporary file created by mktemp?

With set -e enabled, || [ $? -eq 1 ] only prevents an early exit when grep
finds no matches.  If grep fails with status 2 or higher, such as on an
unreadable input file, the script aborts before rm $tmpfile runs, leaving
the temporary file on disk.

gen_tbl() in scripts/syscalltbl.sh has the same issue and also calls exit 1
on table validation errors without removing the file.  In both scripts,
done < $tmpfile and rm $tmpfile also leave $tmpfile unquoted, which breaks
if the temporary directory path contains whitespace.

Installing a trap on exit to remove "$tmpfile" would cover all error exits
and signals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D12
