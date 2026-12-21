Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883765;
	b=KLCWLhOx2OY7Fw6JKcM0cTJI6VvXMa+m3c5w8941/yiU6h8w2ulZceTh4ME6Be1dAzD3
	 WgW7wKOESjvKK8PTY12+7rk7ZrWsUrJo7S5ds64hhRPJKfX53g19KVQuPdqP9niy5ATQW
	 Bq+BJ8mBSqXpsqUW5cbh1s+47r6HJa0+/Pml4qCX6juHLKaPN0QSgj151WUqCHJfHRxJA
	 vRAVWmjy1WitkB7jCuMf2hoZ+YLrocxrSyWyz38rqPGj4bJWGMJDwIkeQJMoYEwwP044j
	 Zc+K+gbLFRopmgWlKBTGjJo/JLs6zPiMIE0ImGfjsHQNkbZ1EmFg2XRnF5bCIfI3Svw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883765;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1wOcgP8f8ItV/GN0TvYTBimsKF3P3TmP55Ew7uu8Mpg=;
	b=ZQ9oLTLnRYc7cLP2JR99qk6QkdhcisVX1Fz4nYNtS1EF61ajgUGtdDWeKmZ4Ew9qnCU4
	 C7aorGaz6D68gEOgIBmp9/nzlBNPR8Lj4VCj0nZ0Towklbmi96WYttHAA98g3bmY41NXK
	 38CoIU3C/iQgwk1mO4mo9wRfTqOpOpGgj/ItkjGAlOUn+zFVnvGqvsUuCVEM8TEQWm5Mr
	 36sNHiOcoykDlxDO8chopSpiMlLXAMRSaJfSxi1VpXuD9o8DJ5J7OxBsLApgBC1jnGIKH
	 0rmLcV/D4p9WJGAxfm3OWUXyO1qc8Nh3qBUMCGaXMmZHXKa9vYk22rTNWox5ljKZAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=maC7kt5K;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8564606A31A;
	Mon, 21 Dec 2026 20:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8564606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=maC7kt5K
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1797883757;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1wOcgP8f8ItV/GN0TvYTBimsKF3P3TmP55Ew7uu8Mpg=;
	b=maC7kt5KxDPrBMODpQt7+3gCiIgtWDE2Tjplewcq3ZRqLVGqiAv13STJvD4gieRXO03vYo
	xZMyXYIgISiuZezrpISVO2S/X5u/KrxtAaRKh12BbW654aeWgKh39xnDJ/Ja1HF7iQXpfZ
	ZxlDC6WJOPHA1VwLbzzOB64hNQUYxPM=
To: "David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stian Halseth <stian@itx.no>
Subject: [PATCH v3] sparc64: vdso: Flush the D-cache after updating the time data
Date: Mon, 21 Dec 2026 21:09:01 +0100
Message-ID: <20261221200901.515739-1-stian@itx.no>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The vDSO time data page is written through the kernel linear mapping.
Userspace reads it through a mapping that is placed without colour
alignment. The L1 D-cache on sun4u is virtually indexed. When the two
addresses differ in colour, the stores of the timekeeping CPU leave
stale lines behind the user alias in its own D-cache.

The seqcount does not catch this. The line with seq and the lines with
the clock data are refreshed independently. A reader can see an even,
unchanged seq together with a mix of old and new fields.

On a Sun Fire V240 clock_gettime(CLOCK_MONOTONIC) through the vDSO is
then wrong for most calls on the tick CPU, by up to a second. It
happens in about half of all processes, those that got the other colour
at exec. The syscall is correct. A deadline computed from the vDSO can
already be in the past when the kernel gets it. The InnoDB log governor
thread in MySQL spins on ETIMEDOUT this way.

Flush the page after every update, as arm does. On sun4v
flush_dcache_folio() does nothing, since the caches there are
physically indexed.

Fixes: 9a08862a5d2e ("vDSO for sparc")
Fixes: 7c5fc16c7a56 ("sparc64: vdso: Switch to the generic vDSO library")
Closes: https://github.com/sparclinux/issues/issues/94
Signed-off-by: Stian Halseth <stian@itx.no>
---
v3: rebased onto v7.4. The header that v2 added a declaration to is
    gone. The hook is now a static inline in a new asm/vdso/vsyscall.h,
    as on arm.
    Tested again on a Sun Fire V240. v7.4 has up to 98% wrong vDSO
    readings, with the patch none.
    Dropped the tags from Thomas and Imre since the code changed.
    v7.1 to v7.3 need the v2 form.
v2: https://lore.kernel.org/all/20260925080250.2874750-1-stian@itx.no/
 arch/sparc/include/asm/vdso/vsyscall.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 arch/sparc/include/asm/vdso/vsyscall.h

diff --git a/arch/sparc/include/asm/vdso/vsyscall.h b/arch/sparc/include/asm/vdso/vsyscall.h
new file mode 100644
index 000000000..9567c3cd3
--- /dev/null
+++ b/arch/sparc/include/asm/vdso/vsyscall.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_SPARC_VDSO_VSYSCALL_H
+#define _ASM_SPARC_VDSO_VSYSCALL_H
+
+#include <vdso/datapage.h>
+#include <asm/cacheflush.h>
+
+/* The user mapping may alias the kernel one in the VIPT D-cache. */
+static __always_inline
+void __arch_sync_vdso_time_data(struct vdso_time_data *vdata)
+{
+	flush_dcache_page(virt_to_page(vdata));
+}
+#define __arch_sync_vdso_time_data __arch_sync_vdso_time_data
+
+#endif /* _ASM_SPARC_VDSO_VSYSCALL_H */

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

