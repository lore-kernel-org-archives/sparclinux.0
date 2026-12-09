Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844835;
	b=vDHAH3mBLBO39A0uwZnFHztjg5uVwNCWi/0cYG1zYQjdxAMTGwgAA7rgXsSwKl7Ggw1n
	 oQ0e7mrkpL1YW2woSL3ath2gE402aa+UCjmuYP+qxT655aLXeNlVvd6fIpTpCyDZp9iWc
	 qkNYBOlHt/XwhjogqcD5OZkPVOfi8Hg8DI9BKJKQCQRs0gbFmgm4QgLRlQ/kXLvoselDZ
	 3DusW+5x6L1gbWWOqgQFuuHPvqBjUCxEU+HQCas4YElBsWFSWKATNT+6Nt2yBPBGfw7kQ
	 BCJeDigfx5PsIeyZr02P4190+vuur5ebKBFAAZ1rUyncqc9NPBZWlQn2n6eGQknuKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t7qdYZfjX/Si3Yp9MQ2mr+Am6SDkKYBGZ1MMBXodxK4=;
	b=G5dI9Dt9kvZsXUKipfcftlmT0RjERingfdO4AirAqNDxM7nTyDm6pE6R3UdJmpCEIEFx
	 YNNoK+kGrd0TCSbieYjTIrFreCsv0YoT61tDO9Bo6ITX73ZRzkjUcdjoLl3tNNxvI/UfW
	 uQ9k4H2OwucYN85e56dtAvTmgdM1sve7Sf9C3Cg30igjc0y13Pvn53RU/h9Rgh3NZrn0P
	 6p5s+Kf9P73ll/E/ZRIB3RHGtQwj7VcENREy2UwgW1tcsFHCVAaF39L4PEaf+KHcfZ5Z2
	 YsA13ggXtsUu8izUT+qE7YT4470ZBgtwiYZLzYb7LH/PFGZ41TIAU9QjRhSTBP3bmug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDk9YhdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DAB606A31D;
	Wed,  9 Dec 2026 19:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDk9YhdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797DF1F00A07;
	Wed,  9 Dec 2026 19:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844835;
	bh=t7qdYZfjX/Si3Yp9MQ2mr+Am6SDkKYBGZ1MMBXodxK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eDk9YhdFLGQcjYrB6UxgKRU3oOtX27MOU45nDtBbUVK7lbMCUxma5qH65rBEz4rLJ
	 hPhWXnlS2PmlqWQGmcevklHmuF8a3fw3UTGL75RFCdmI1dMsGVXOyNnAIUahqVqIyo
	 pLs2aR79Ds+IyrRFJnuM6inI+jzzCSCuCCzZch83W4IbmQOoIb+29eD0Dt+CTYH6Eg
	 Yht1eRG0tzF2hPv7bDhS9Bmscd/lc+H6lB5T4Wl654HxAXTNojN0nnZwen0PvSYbGD
	 Ofz8c91jq3vVHO6ld+wNo+cfMkicgRIQfP3EvPEy74C2c9f8vRYMALtIG7vshhWdmy
	 l+zZic8gxfElA==
Message-ID: <sashiko-outbox-259503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 16/16] perf: Synchronize syscall tables with shared
 table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmanon" <arnd@arndb.de>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, linux-s390@vger.kernel.org, sparclinux@vger.kernel.org, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, "Ingo
 Molnar" <mingo@redhat.com>, "Magnus Lindholm" <linmag7@gmail.com>, nathan@kernel.org, nsc@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-16-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
 <20261208-tonyk-syscall_table-v11-16-6785839ca190@igalia.com>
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
Date: Wed, 09 Dec 2026 19:33:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: alpha and arm64 compat syscall tables not synced to
  common table
- [Low] perf: tools/scripts/syscall_common.tbl line 8 mismatch fails
  check-headers.sh
--

commit 7664685c49df04b6070e768b31be2ebb1269d712
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

perf: Synchronize syscall tables with shared table

This commit updates perf's copies of the syscall tables and syscalltbl.sh to
use a shared tools/scripts/syscall_common.tbl, and adds
scripts/syscall_common.tbl to tools/perf/check-headers.sh.

> diff --git a/tools/perf/trace/beauty/syscalltbl.sh b/tools/perf/trace/bea=
uty/syscalltbl.sh
> index 241ca2447a0ab..17fa3c9eb9cb4 100755
> --- a/tools/perf/trace/beauty/syscalltbl.sh
> +++ b/tools/perf/trace/beauty/syscalltbl.sh
> @@ -104,20 +104,20 @@ cat >> "$outfile" <<EOF
> =20
>  #if defined(ALL_SYSCALLTBL) || defined(__arm__) || defined(__aarch64__)
>  EOF
> -build_tables "$tools_dir/perf/arch/arm/entry/syscalls/syscall.tbl" "$out=
file" common,32,oabi EM_ARM
> -build_tables "$tools_dir/perf/arch/arm64/entry/syscalls/syscall_64.tbl" =
"$outfile" common,64,renameat,rlimit,memfd_secret EM_AARCH64
> +build_tables "$tools_dir/perf/arch/arm/entry/syscalls/syscall.tbl" "$out=
file" common,32,oabi,clone3 EM_ARM "$tools_dir/scripts/syscall_common.tbl"
> +build_tables "$tools_dir/perf/arch/arm64/entry/syscalls/syscall_64.tbl" =
"$outfile" common,64,renameat,rlimit,memfd_secret,clone3 EM_AARCH64 "$tools=
_dir/scripts/syscall_common.tbl"

[Severity: Medium]
Should the alpha and arm64 compat syscall tables also be synchronized with
the common table?

Earlier patches in this series migrated arch/alpha/kernel/syscalls/syscall.=
tbl
(with --common-offset 110) and arch/arm64/tools/syscall_32.tbl to
scripts/syscall_common.tbl, but perf's alpha table still keeps syscalls
534-572 inline (missing 573-582) and its arm64 compat copy keeps 403-462.

In addition, syscalltbl.sh still builds EM_ALPHA without
tools/scripts/syscall_common.tbl and build_tables() has no offset support.
Syncing perf's alpha table with the kernel copy will silently drop alpha
syscalls 534 and above unless build_tables() supports an offset.

[ ... ]

> diff --git a/tools/scripts/syscall_common.tbl b/tools/scripts/syscall_com=
mon.tbl
> new file mode 100644
> index 0000000000000..8085030eb869e
> --- /dev/null
> +++ b/tools/scripts/syscall_common.tbl
> @@ -0,0 +1,84 @@
> +# SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note
> +#
> +# syscall numbers shared by all architectures
> +#
> +# The format is:
> +# <number> <abi> <name> <entry point> [<compat entry point> [noreturn]]
> +#
> +# The abi can be "32", "clone3", "__cln3" and "memfd_secret"

[Severity: Low]
Does this comment mismatch cause tools/perf/check-headers.sh to warn on eve=
ry
perf build?

scripts/syscall_common.tbl includes "common" and spells "__clone3" in full,
so check-headers.sh's diff -B check will report a header sync difference
between tools/scripts/syscall_common.tbl and scripts/syscall_common.tbl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com?part=3D16
