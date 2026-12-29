Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572866;
	b=tQFmcELOO1WHP9Kg7A27PIHHITKiTkczVdj66IOgGLYrjqUi37LuLt9FaHWjiYZsnGXU
	 evifMrzn+oaOvURGrHNQ0IE/3hZRNp1F9O4CzRiOpd7VbaopcDvKhesjGJyxHIX0XU94z
	 xXUsl3Qb7OotUZLKC3gK3Br4P1WQaj5AAz7bGH1Z5bvqXBX0T3Du0+ljs7wcvZJ/HBdKK
	 QRS7sen0UxflWGx8Joo3nTMne/l0ZqepB2YNKDWSYfRs9qYxpGAX97hB2X++VWWS71ZVw
	 KwLGOXiGSpAiIoHXJ+KRvOkXiYLUR30SbJLYdqdxpuHSt3oR5E8rnsv0m5JDmWgJ+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
	b=LvIy7lqUBNJsk7IlSvnRBcJMlfHpf16Xl3C2YbkJ7wXCMT9vANunkZaLQs4dhPLUg74z
	 TjMAhFAZ4lqKHZbcYOsJiaUbI60TiMS55UWjQsCRQqLFd11aVeGwQY7ES/38eVq6kv2Z+
	 YIB0xa2lbEYUMW4iMNbkmr4tr7gwREI15hM2ivAyuaHFTbsoBXIh6BPbF3uDWxRR3qf3n
	 /UGJeNkp1mWpk4vdz/DIP2oy5w/IDSfcJ4yAB7xBm34/74pU7CdFb4sM7IejQJJP8Xgh+
	 XsD08CrCWPrubdXJLTKQfGjhjEzRR5plPizLs6WOu3ggHn94oqt9C2TqD0ltMmOAdbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXLiIdhf;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F07606A31F
	for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 19:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXLiIdhf
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so7960572a12.3
        for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 11:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572865; x=1799177665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
        b=gXLiIdhfIYs46L+GYYOu7+ErnL9Bb6O1cE3HZaNp0IIaf+UFchE46/WQ7LO35UtM9B
         izHtr1k+A+hZOa0RsWSSSteLqbJDgqfRhqW3LH4tY58kamTvZRTJDsexbgDF3fFaUJmF
         2J3wp2PI+GW5j/m2PY8hbJzHnCAtjV/sgT+p2SAPeacD4qqW1DOi7SruXDA7YY+SnUZm
         MSJtrZxSoInnPaok9WIR0neiq7JURtcHlvgye/p1Y3R2w3mtHxpAyO2JMUXIYmkqas9o
         rBNdnW8CQd+liJlxkO0P2C0UvJRSLdjeE/6F903ISygWSPsWE+sg+uhTaSkITzBpx/O5
         auzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572865; x=1799177665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubU1PVYiAd3HZXc+7oUeBIAtyLc6dbketurjthn8vuU=;
        b=FECqaWA2S6m7x4E+1oCLZMcKQiv7IJmEVyX7S959tsOawIti52QqKq2EJs1nVOEmtH
         li5uqpYwZIWD2yHmoia4a7BpU/mGiDtTU1gC5e0WDfc8eHvQqZC/rBwClixJaZD9Eplx
         aY94TgQ92BNfDjS1EBgkPtRxRnzli9DvGst8Foa/bIamvz40x+4fyCQQT6fPJeFMwG8S
         befM62DDmEV2ksEs8GJyQX2fS+jGe5aj7ulU2HxPKv3/7dHGeZAvNDBIPZUV/wahylUH
         CUjs8PfGFj6lSDiL4FpdOIZl02zY++MnYxxra5Gk12EG8PgaeMexLH0UNcYtaxZg18Ht
         VKIQ==
X-Forwarded-Encrypted: i=1; AL+hErHVGmoqb/56CqKVNdbnoXQX/PIKWIe/H2w5UieMl9FnMblVNw47+0TItuvKcEB+Nk2oFzrDzNUUpyVM@vger.kernel.org
X-Gm-Message-State: AB4q+uFwx45mXGFNz2NMH2PegFku691xmA8+4MAUCN8HuVakv+XKel0E
	s2Ip0i9GP12alE7uz/AdJJInksu0BZ2NUd6DGpnunm4Bj4N4fLuxjoL9
X-Gm-Gg: AZFdTZeZwD3kMjij0u6tT3+PWdyPDcjJUrNWj2lmZG43tRhTgF3TobdIpcitBVDacVK
	EpMC2/CHURXN6NTjmYHina+V/59aXPTDMZO1LpojpSblpFuK7tM/BslAP0L7Mppqy+P8oBtcFL+
	1Nl0Ph6zzjBjgOMZhgizGCEKy7KGazXEQZ7+wqLGFz3XSNH3be4gmxKovk0jk0NZeqtCmJgQkEQ
	K9A56GP1q7L/q7XNdyCabE5+GQjq578P6kURhNqgMx2K1U73VpOMIqp+vPy40gBoSsYwXVdgCut
	qNKs1CZdB9y6JKu4lv4bSctR4w3BACDZeev9I3Y/w3W0DSClfsQY1COt+e+0OEQMaazgDgC4/wZ
	1MWwm//QM99OdClyPhn2vBfjfLtHGcf/jTxAlT7eUNnIHq5y7DjFzOHdgJAQ+mPhm5/6wlZ79qs
	Zz8vsKQMAe6HONU57ZycbeDCnFMyMMtsUx9RLFGI/yNu9KoQgfS9Ubtl05TB/ob/jMXTZJQbvXs
	UGPPRXTbsIWbDQSwyyil+SQeUB/720exgbxoy5r/LZ6cClLoOQauP/EUnzc/LGlI1gKuJmkraNH
	mu6xBwcuvlIKWjSg5j6YCd2kq2lgc+kEssSgQNel+V09Xrb5EOD3tY0yx1Op8LL/NcxYBxo7L/o
	rmH2uQaRmPvfeRAtTq9ie1bbS/FFoxzFqRkmbFzlaJ6bngyTPlnoqJIUodbDACSpQL4crbZyVaz
	UKZ9Ucv6hxvYG/Htm4wvDSzoJMxGi8x+MnhfVDs95CjQ==
X-Received: by 2002:a05:6402:4445:b0:6c3:ad9d:f3b9 with SMTP id 4fb4d7f45d1cf-6d2fed377bamr11959720a12.11.1798572864446;
        Tue, 29 Dec 2026 11:34:24 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm7575600a12.21.2026.12.29.11.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:34:23 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	davem@davemloft.net,
	andreas@gaisler.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] sparc64, bpf: Do not count a NULL-slot tail call in the JIT
Date: Tue, 29 Dec 2026 22:34:18 +0300
Message-Id: <20261229193418.1130257-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

emit_tail_call() increments the tail call counter and writes it back
before it checks whether the target slot is populated, so a tail call to
an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
checks the limit first but only counts a tail call once the target
program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
increment tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Increment the counter but store it back only once the target program is
known to be non-NULL, so the counter matches the interpreter.  The slot
address and the program are computed in a second temporary register so
the incremented count survives until it is committed after the NULL
check.  The same fix was applied to the s390 JIT in commit e4094d56c559
("s390/bpf: Do not increment tailcall count when prog is NULL") and to
the powerpc64 JIT in commit 521bd39d9d28 ("powerpc64/bpf: do not
increment tailcall count when prog is NULL").

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Compile-tested only (sparc64_defconfig + CONFIG_BPF_JIT, cross-built
with sparc64-linux-gnu-gcc); I do not have a sparc64 environment to run
the differential JIT-vs-interpreter check.  The same NULL-slot tail-call
counter bug, and the equivalent fix, were verified at runtime under QEMU
on the riscv32, mips32 and mips64 BPF JITs.

 arch/sparc/net/bpf_jit_comp_64.c | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index a2172100dba1..e323740cdd1a 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -852,6 +852,7 @@ static void emit_tail_call(struct jit_ctx *ctx)
 	const u8 bpf_array = bpf2sparc[BPF_REG_2];
 	const u8 bpf_index = bpf2sparc[BPF_REG_3];
 	const u8 tmp = bpf2sparc[TMP_REG_1];
+	const u8 tmp2 = bpf2sparc[TMP_REG_2];
 	u32 off;
 
 	ctx->saw_tail_call = true;
@@ -870,25 +871,34 @@ static void emit_tail_call(struct jit_ctx *ctx)
 	emit_branch(BGEU, ctx->idx, ctx->idx + OFFSET2, ctx);
 	emit_nop(ctx);
 
+	/*
+	 * Increment the tail call count, but store it back only once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot does not consume one of MAX_TAIL_CALL_CNT (matching the
+	 * interpreter).  The slot address and the program are computed in a
+	 * second temporary, leaving the incremented count in %tmp until it
+	 * is committed below.
+	 */
 	emit_alu_K(ADD, tmp, 1, ctx);
-	off = BPF_TAILCALL_CNT_SP_OFF;
-	emit(ST32 | IMMED | RS1(SP) | S13(off) | RD(tmp), ctx);
 
-	emit_alu3_K(SLL, bpf_index, 3, tmp, ctx);
-	emit_alu(ADD, bpf_array, tmp, ctx);
+	emit_alu3_K(SLL, bpf_index, 3, tmp2, ctx);
+	emit_alu(ADD, bpf_array, tmp2, ctx);
 	off = offsetof(struct bpf_array, ptrs);
-	emit(LD64 | IMMED | RS1(tmp) | S13(off) | RD(tmp), ctx);
+	emit(LD64 | IMMED | RS1(tmp2) | S13(off) | RD(tmp2), ctx);
 
-	emit_cmpi(tmp, 0, ctx);
-#define OFFSET3 5
+	emit_cmpi(tmp2, 0, ctx);
+#define OFFSET3 6
 	emit_branch(BE, ctx->idx, ctx->idx + OFFSET3, ctx);
 	emit_nop(ctx);
 
+	off = BPF_TAILCALL_CNT_SP_OFF;
+	emit(ST32 | IMMED | RS1(SP) | S13(off) | RD(tmp), ctx);
+
 	off = offsetof(struct bpf_prog, bpf_func);
-	emit(LD64 | IMMED | RS1(tmp) | S13(off) | RD(tmp), ctx);
+	emit(LD64 | IMMED | RS1(tmp2) | S13(off) | RD(tmp2), ctx);
 
 	off = BPF_TAILCALL_PROLOGUE_SKIP;
-	emit(JMPL | IMMED | RS1(tmp) | S13(off) | RD(G0), ctx);
+	emit(JMPL | IMMED | RS1(tmp2) | S13(off) | RD(G0), ctx);
 	emit_nop(ctx);
 }
 
-- 
2.34.1

