Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583835;
	b=T8Qx2E2QBTIeZc4Ll2M1WITsl2WNO8rK7/TPTvcO4uMJzGchcIInIZEUPCRJ0jzRUnHo
	 fEj7m/AQju5R0W9iTPV0Vcp22eXC1iUuFHo23+1rEmFpStxMFS9ozk+qy0nTmcZ8ELL4D
	 VxDnx0ba4BHdnq62+awcn710ND7HFy9P6Cohzb/RwOuuk82ZuzDQWKOglK0xsglUkkriJ
	 dYJzxTJewTxAsGgCsWp952Vd9195I3nNnZnfwVNybLT5tehwjKEAofw04dDCpbJ/pIEpY
	 FKJ87esFVoNwDJV0KKdEdgWFt2xaiq2gMGp5RT0LTxvgWdIeMnDbtA5F2Fp9BpPm3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
	b=3wDwLn3ARiaShdNYckDouzv3uaBaJy6hWag4o+DIveoih3czdCq8YKqkI4qp7qUcVWu9
	 MHZuRwUS2p0T4FhclrCF3RMD6w0w8u4BgN4WbULe2VAsOUamT7ypR3J8adTPoilIeVjtk
	 oNucZwclpjdkZYIZCCH0xzE7CK+GOrMJWC9oknPMY9dspn1hTojIilOpPZxboFC8ooOrg
	 YUN9ETahks8kBdeznKiebfbHgAA4js5gysSGK6EBm656bEngbxNJBwXTHs4sjz7AmKqf4
	 0fHTue3n3g3UbutpBjIvQycGVb/yuXMrMEJJFcL54iSvREPvHFNP+jtg+qI5kFcD6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vbc/GcbW";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774B9606A682
	for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 22:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vbc/GcbW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so883041666b.3
        for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 14:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583834; x=1799188634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=Vbc/GcbWX3jwIXjijZoOtchoIVbk5T2jRLwyLtPfKiF8WNFI6oGo4GBiJ+bUwH4vLA
         OicMAq4c2UiECSp0WgGsLXMxu1htAZjqHXnBCNJkKawCWm58sTfs/Z+P6AenGdDeNOQR
         IvDBPkfPM5PoJHn4YmLPDjOx4Vtu+5uDsSYm3jungj6pVvHOc/CYT36fk/XYzs8KtH2A
         HvGl/KpHQrQf0WXNM6MOxKFSBSCyQdb1Ijrk8lc1AYwQWFp1GjlUyMhk9jHAax4HbIz/
         0qYgRyaQEi82pz9eCx9O+lgWsmkGcwB8FhYsMWOiv3RtaGXj2lPsK3NP5kRbAC31cuV9
         XEnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583834; x=1799188634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=fwLsNG395NrCczlbXxCwEkHeZZs2V9IiygEXb7n76sCZelm5CaDgUk4xndpl0HoJoV
         R8NskE+IKqXU0t+DH6po7WB6gB7SSmz1cnRipGFohS88PQIl2JBLAS0uhp0w2mXnCb6V
         MxDN73nclaXrR+9JusG/OL8DwX6FeqzWYBjmj6HiBGcmYaiPi6sfxjIrzyc+tXC7+fdu
         lBmvzKJXLBvxPZnVRlbD/ytqAG/3HFvyHmY4aPrV2JKosE025H9QAsnlZRgS/fKYwDvO
         71PiFaF3qP4aPP9zxAxcrDnnko6mTk+XOMlLPaxSBDl6c+pZJvv7/NCh1rM00rGpf65K
         cfgA==
X-Forwarded-Encrypted: i=1; AL+hErGWTcB1frSJGJymPEyWfecIqXB2EzSTEtlOeMx6emSYjUjobkrrMYaQh2O/rqXD/yz42lvFvKic9ivv@vger.kernel.org
X-Gm-Message-State: AB4q+uGEN6WyvDfdZqMMk4Ziw9Ins1Vo2cuTSwYQH5lawFvDEdyvcuMY
	MZelWBlugqs1lH1SPR+9o4+XlWpP4w2v22s35KV3EQ5OXH1rWT6qPaC/
X-Gm-Gg: AZFdTZeH3zgpnNJzwftCl8UBk7DD8cJqHbQG6M3ydyHC6hCJbXLw1svIttifISHwXeh
	hjp2PePCkqpouTopD4mh+nwjh1UZbNSkggvAGO8srB3wEU6SfFt8P2KzEXklkFeXOvtFK+ePpCN
	ByXVkBrjeFFZKOHfyYf15LIFjkWM50uDtQnVh+USTd6JZZKvLYxdksIaanahvoSLb8TeEvGES5x
	f9guOu8w3+a7dc5QuwGAuJqRCeLMqNkS2OJOcDSG0rGnhle1HQW8zwopUsHkVS8s95ErKs+4Fph
	IXDnTocYMbUboeadwgZfdjwSbT6OhfUBlEdwiNyQlvpfyCtU3/5YWioXORgMPf9kOFsoRTRqQfs
	IyCljYn7VW7phLoAv0NKsgD+3ExqJ2/0LxgRfk5hF/I8CmCrVTMDyaze05xpsBZPhE/UcHbWbja
	P6DWT/XT0Ft8Zd8pHYS1mCiY0JG+CDsOG9hny+J+Lk6aZCg2/mhpDNtrAKRzG5HdQmhrGZovTxE
	Z3i5DnsfZ+hzlpxIzCjWBsf5iv/z91CKJWZjv3ZGOiGwoihaDIuQvz/gTud7gEC1J7ElWvh1RrI
	Ik+arVhnJpRAPKHV5M71eFqZZb3zPAYUsEnDw6QxlpYze9/qqeZXkzWq5YTVlf8bMZSKMZyOPs6
	ybeNTje4W6jnzMndR3f0B6besnvbsVDt4QqqMlSVvK3MBv/q8KHMdoPOfvCEsAt1+1IJz22kDSq
	PkkbsUgaM44gDGMQ4Ef8PHc0SCIun0DcEuF2eonlI6AQ==
X-Received: by 2002:a17:907:dac:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c59ea5fd90bmr1391379366b.2.1798583833624;
        Tue, 29 Dec 2026 14:37:13 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:12 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, sparc64: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:36:56 +0300
Message-Id: <20261229223656.1655556-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223656.1655556-1-utkuerol71@gmail.com>
References: <20261229223656.1655556-1-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The sparc64 JIT compares the whole register
with max_entries, so a tail call with a valid index and a non-zero high
word falls through instead of reaching the target. An out-of-bounds access
is not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index c8760ab98fcc..359578f83cd3 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -856,6 +856,9 @@ static void emit_tail_call(struct jit_ctx *ctx)
 
 	ctx->saw_tail_call = true;
 
+	/* The index is a u32 */
+	emit_alu3_K(SRL, bpf_index, 0, bpf_index, ctx);
+
 	off = offsetof(struct bpf_array, map.max_entries);
 	emit(LD32 | IMMED | RS1(bpf_array) | S13(off) | RD(tmp), ctx);
 	emit_cmp(bpf_index, tmp, ctx);
-- 
2.34.1

