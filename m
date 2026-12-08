Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758288;
	b=oG7URsrBBZeYdJCYe1R/CtckC4Zez2PFO1Ecei5m0oPiZa8qyZh9Mk/v5VQAJYRCYPvi
	 WwuIRTpagaxY8XY284+GrHs7SdVfdTt+mwsBqrCtJR+cS4Ono8rgTtK101E8PPQuLsgki
	 qVrKyf9eAJGX/X7afUW9B0UdBacYZYnAUtSSXMyuf1FwOgaeFWn5+6PBetNcPA7k1Mq+k
	 yQMY1Og13n5p67PWy5X/8CqGiVdlXUMF8mmuvMbpbjkaaUkMwoCYfRTIWq5fE+30m6WV9
	 NssPEKS8bspwGaDAnvhUytSmLdk29Mz6gVY2aQ0hr4T05heElMBMYRR5V4deeHk2JCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758288;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=A3uG7/gpB0iY92Gq+oLwrC+DGDmsjpq9q8rzd1WGlUw=;
	b=ojb+ulYr1Y5E97F0YiFknQzuZ1VZUP4V5J0yl5pmv126yS/rQp6z9/pQUtnxpJ2d46Rc
	 WP9ABpHJdzfDTOLVTQMvmCl0DtHFhxv/EvzsqBj55ujHgoho6UJMaGiEByY18bJNa/1kM
	 pg2uvf8e1LFcI9NFCZ8IlTmfPREQuQP/idFB7X0WXuCTCM1+ebeg+t70svEr/vju2uYCW
	 65FwkYl4BcCtKTslAdamU8Syb0b3vTc1FPb8boN2O4nysKAk2bkL8hXE+AmdM9ZqbJ8y0
	 rm4r83yiYVbrHWJaQu8jEn5E7P+E9mErmy7MneqsFK4AOCvauCdGfq2Yvv5nhGF8xZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M4+5e2X6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E389606A691;
	Tue,  8 Dec 2026 19:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E389606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M4+5e2X6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=A3uG7/gpB0iY92Gq+oLwrC+DGDmsjpq9q8rzd1WGlUw=; t=1796758287; x=2112118287; 
	b=M4+5e2X6uiHnhY95z0ndB2ZIGz1/a6WYFFvevdJkkVnC0DerueTJ4XpJXI6J6yzxAAYHPyDgtsK
	+1kIUGK1duER6Bh2bWjiEy/u+8JiySCmDQ4DX14mxgT9DyDAhJwQlwYB8x2QowNi6bRdgz1PE4WMS
	Ru1D5kCGH2wEn7drJX4zZ4DFna4NToe9hONd305uTl39ZieWRvK2AdZ0pUeHLEmwtO+HmfI97HDFt
	SQv0XOqQNqbiuDo/Ptgt2QwTTt8RuqEDndq6P0Z7qWSUxQAEJy6xsHelg7VYhuGIKXnFsBWefNZld
	hQ6YMObESnvV0s+ZKrcaccN/8uO3EwjLtgbQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0uL-00000003cRA-2aUA;
	Tue, 08 Dec 2026 20:31:25 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:25 -0300
Subject: [PATCH v11 01/16] syscalls: Make --abis parsing more robust
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-tonyk-syscall_table-v11-1-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

Some archs Makefile have something like this as the rule for making the
syscall files:

  cmd_systbl = $(CONFIG_SHELL) $(systbl) --abis common,$* $< $@

The $* symbol is evaluated to the variable found at $(uapi)/unistd-%.h,
where % is 32 or 64, resulting in e.g. `--abis common,32`. Sometimes the
rule for the file won't have a %, resulting in a trailing comma e.g.
`--abis common,`.

Currently this input is transformed into (common|). This is problematic
because grep will then match any ABI because of the trailing `|`. Make the
syscalls scripts more robust by removing any trailing comma.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 scripts/syscallhdr.sh | 2 +-
 scripts/syscalltbl.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
index 22e34cd46b9b..bad1ab606a0f 100755
--- a/scripts/syscallhdr.sh
+++ b/scripts/syscallhdr.sh
@@ -39,7 +39,7 @@ while [ $# -gt 0 ]
 do
 	case $1 in
 	--abis)
-		abis=$(echo "($2)" | tr ',' '|')
+		abis="($(echo "${2%,}" | tr ',' '|'))"
 		shift 2;;
 	--emit-nr)
 		emit_nr=1
diff --git a/scripts/syscalltbl.sh b/scripts/syscalltbl.sh
index 6a903b87a7c2..c4b1f85c2dd6 100755
--- a/scripts/syscalltbl.sh
+++ b/scripts/syscalltbl.sh
@@ -33,7 +33,7 @@ while [ $# -gt 0 ]
 do
 	case $1 in
 	--abis)
-		abis=$(echo "($2)" | tr ',' '|')
+		abis="($(echo "${2%,}" | tr ',' '|'))"
 		shift 2;;
 	-*)
 		echo "$1: unknown option" >&2

-- 
2.56.1

