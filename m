Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844834;
	b=dDePQnUEyZRlV2cCBTizLw/C1I5ai7rZO67rP1Xo/mF9vR1p9lO0V9FuE1zBDRan6Rw3
	 RdQXBbh+Vpp2wltupNYFZ5eO52PaZPtSD5BW0r0GC7Nd/Dpb8XNOVFHiUN1sP4xq5fbSN
	 sTYAkli6glyR/PPZbrbFwn7gvngc8gWEodRvLUEvteJbSEASq7zKTD4GBR8c96BAF7IYS
	 vmvIGPPFnbqfm715B5LUrYOtaPOTpHOE5i8I6cS2e8Xuuenj/cy5cgVqTjklV0a9Y/6+2
	 ZzWwdn3k662MJ9TUjLZUVSI78JWsp6Qal9qFqQjgs0+SLXXVtz+f3pKvWcK5HT6E5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6A1RkBGg2jwrnDD4FaDQd/wu3nW9Qcoc7Kl9mNppGQo=;
	b=PrK/q/zzDNT+W8HpggcJ9WrRmtM5Q/CrduWBH6flCV1Wb/FvEPvpwXPS1Zp0U+Ra1xb3
	 O1WsmEmgHLKurE8VEn6FuA+n278QXTEyWN2V9md/3SFhvjPNfQhu096yVOvwX8qLZXjIF
	 bUQZjSO6W6AJ9+2wBQv8hFPqQuUtNjmjM3M1JndHHVAadlgI8pndUAfTOWQzZjfDjvqqb
	 ApfGqOyp0Bp6f67yEdn6rQ+q+fKP6Q6NXApmAA7YcDh0C0pywa+FEEsdZUCl74FXlnHxd
	 ihF9IIUmj+2x3uZHQHdKJDpKkMIhzdO3LWkxWqr9uMBXWZM5syhW11lEPiN9yU/gp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALcuyb9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296A6606A32A;
	Wed,  9 Dec 2026 19:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALcuyb9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B581F00A24;
	Wed,  9 Dec 2026 19:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844834;
	bh=6A1RkBGg2jwrnDD4FaDQd/wu3nW9Qcoc7Kl9mNppGQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ALcuyb9fCmgfLYhFY3s98tRi77Lp3EQ3xsRcx2Dvb7SEhSLV19QjJkd+r97LWaEuH
	 YUE4dRIAwDPSx9CQXK2F4mJtLNfT7hTEo4vrVYwyvXx1Jm0wqwBVWdUUE3d0SsHmEX
	 m5trBHiNLe3thw0MK79YP5sIw/BsjCYlc+yGl+XBR6DjSKBWa0nacrivFtio+LdvSC
	 eeA+LqRYLPJH0CiCe6BUg3qnCyjm8+KRM6JyGUJVoopwwhZ7vfjLo/s/mTh1vjiNKd
	 J6s+Mv59Mfkhl5tlGPiZlsfIjPMe7oQ1x7ShnFlJEmy48wRmeH9XOVGG/FD9twWY8X
	 yli7Sv8eX2aGA==
Message-ID: <sashiko-outbox-259502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 15/16] perf: Add an option for common table for
 build_tables()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-15-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-15-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: aux_file not initialized or cleared across build_tables()
  calls
- [Low] perf: /tmp files leaked on error or signal exit in
  build_tables()
--

commit aa5d3c3cdf417bb93038ca55b8950d02158f95ed
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

perf: Add an option for common table for build_tables()

This commit adds a fifth argument to build_tables() in syscalltbl.sh to
concatenate a common syscall table with the architecture table, and
tightens the ABI grep pattern with a trailing whitespace match.

> diff --git a/tools/perf/trace/beauty/syscalltbl.sh b/tools/perf/trace/bea=
uty/syscalltbl.sh
> index e70a8c79e0190..241ca2447a0ab 100755
> --- a/tools/perf/trace/beauty/syscalltbl.sh
> +++ b/tools/perf/trace/beauty/syscalltbl.sh
> @@ -36,14 +36,24 @@ build_tables() {
>  	outfile=3D"$2"
>  	abis=3D$(echo "($3)" | tr ',' '|')
>  	e_machine=3D"$4"
> +	common_tbl=3D"$5"
> =20
>  	if [ ! -f "$infile" ]
>  	then
>  		echo "Missing file $infile"
>  		exit 1
>  	fi
> +
> +	# if there's a common syscall table, join to the arch table
> +	if [ -f "$common_tbl" ]
> +	then
> +		aux_file=3D$(mktemp /tmp/syscalltbl.XXXXXX)
> +		cat "$common_tbl" "$infile" > "$aux_file"
> +		infile=3D"$aux_file"
> +	fi
> +
>  	sorted_table=3D$(mktemp /tmp/syscalltbl.XXXXXX)

[Severity: Low]
Can aux_file be left behind in /tmp if build_tables() exits early?

Because syscalltbl.sh enables set -e without a trap handler, a failing
command (such as cat or the subsequent mktemp) or an interrupted build
exits before the cleanup at the end of build_tables(), leaving the
temporary file behind alongside sorted_table.  Adding a trap to remove
the temporary files on exit would prevent leaking them.

[ ... ]

>  	rm -f "$sorted_table"
> +
> +	[ -z "$aux_file" ] || rm -f "$aux_file"
>  }

[Severity: Low]
Should aux_file be initialized on entry to build_tables() and cleared
after removal?

Because /bin/sh function variables have global scope, once a call uses
common_tbl, aux_file keeps that path across later build_tables() calls
that omit common_tbl and runs rm -f on the stale path again.  If
aux_file happens to be set in the environment, the first call without
common_tbl will also delete that path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D15
