Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758330;
	b=WGRHcERSJX0EJdxKYBa3QXVNMUPCTAXf+la+0uhf1jxIrpKl/JdT/M//dNrrtKoEBQco
	 67bFTuv9JdZlFHf4pWXRVb8cseB/lqpfAm37nNDn3J9mKWpOtBcltgejS2CHjMDc6RC2K
	 bPJevOjrUWPE5NjVtjtJ+sFgIjwjcUMofQ9zYLW1QxMQMQlz0VntIvHI/6gcIgaoyen92
	 ZRrt5VPlPjcWsbLNk8Uahtb3my1NBBgm9Tr89/beetdLoC+AVF+zc3T16Xutvt6MhLXh/
	 nNPoMx0+xpia/ZD0b5LAZACXAaCWU+95oCikYpewty0C9DN/KGtYOzMAf4CRZ1QfdiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758330;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=mjZ0ILJQDUB7/WbnVlwsuVvez94YmOPiIieAqVG81C8=;
	b=LVCRgZv5OPJe8nw5J07X9W7thdCEs4OMSju+lyHIsOkUZWHARLkosW7YN8avYXgZtigr
	 SPTZ6NSOh/WOjFnhm/e+o2Ybx8rPWxC7FNyWB+kHVyE4kBcB98nMsqUXmm20sYa8A93BH
	 svUOBrZgrWOSYwu/h+zd65krMCHFENASVxstL67JsCqLmWra+85slzcgGecoJFKRlQOKx
	 Vhx1oo6JBfIDiHISdXHwHmmkxNn1fTs5fIUMHCHNDbmSqvd9oZsAkE4ozLaQMP/sNK0sK
	 nFE2RSHLqbSt8jZCQ0vq/P221u3QAfTSbYE71yILAN35bM+f8ytaOwAhhGn2Bs4pPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RPR0PSni;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA89606A339;
	Tue,  8 Dec 2026 19:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA89606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RPR0PSni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=mjZ0ILJQDUB7/WbnVlwsuVvez94YmOPiIieAqVG81C8=; t=1796758330; x=2112118330; 
	b=RPR0PSniJ8LIHzeczLxAG05KE/cNyFIvZV4jM6+6Y5nquznxp9gldebVjADXewYj6VE/NN+/XMs
	fWMD+RiU8lwWLQFueRFJ5YXf+w0fpWhPFna/0m5Yr52fim3wFkVeNlF0Q4nkSxETseiJApOhOo64H
	O2uWlRoWd3fpV8SzTsyvtlJESAtvqew2w3EsCgPDlZK265W202j2Jea/CM08pD9BMnaw2X0xx6ZO4
	oG/RqT2kmjDq9AskuxciA3dfCgbhGm0zOmxPuMnP1ke14TVCGJ1J2+EoNT0hC0J1bde88ItUyafMt
	NKmsajz0HX31Z9IFiCKl11iHc9tW8mCctRBg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0v0-00000003cRA-2Uk7;
	Tue, 08 Dec 2026 20:32:06 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:34 -0300
Subject: [PATCH v11 10/16] alpha: Define entry point for
 set_mempolicy_home_node syscall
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
Message-Id: <20261208-tonyk-syscall_table-v11-10-6785839ca190@igalia.com>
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

Instead of explicitly defining set_mempolicy_home_node as sys_ni_sycall in
the syscall table, define it as the real syscall entry point,
sys_set_mempolicy_home_node. As per commit fdb7d9b7acd0 ("alpha: remove
DISCONTIGMEM and NUMA"), alpha doesn't have NUMA support, so none of the
mempolicy sycalls will ever be compiled for alpha, resulting in the
COND_SYSCALL() fallback being used to result in the sys_ni_syscall.

There's no function change here, but this step helps to unify the syscall
tables and create a common table to rule them all.

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 arch/alpha/kernel/syscalls/syscall.tbl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/kernel/syscalls/syscall.tbl b/arch/alpha/kernel/syscalls/syscall.tbl
index f804988f90d6..d57c423026c3 100644
--- a/arch/alpha/kernel/syscalls/syscall.tbl
+++ b/arch/alpha/kernel/syscalls/syscall.tbl
@@ -489,7 +489,7 @@
 # 557 reserved for memfd_secret
 558	common	process_mrelease		sys_process_mrelease
 559	common  futex_waitv                     sys_futex_waitv
-560	common	set_mempolicy_home_node		sys_ni_syscall
+560	common	set_mempolicy_home_node		sys_set_mempolicy_home_node
 561	common	cachestat			sys_cachestat
 562	common	fchmodat2			sys_fchmodat2
 563	common	map_shadow_stack		sys_map_shadow_stack

-- 
2.56.1

