Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583833;
	b=Nl/iCXHuFmz2K+Nr+v1RuEwODG2LSXO7shfm+FoFo3vCcDl5OopL0L8I+7NXTLfih73q
	 NJ6GlG9rURCndVVjTotymW0XITVf9YFkKFgVn4jL8p1hCoCxSGFWfSCotHWPrjFKUGIOF
	 5oFCj7f86D1cbZua6mOxvjwMdyiKCIHjhTPEhPonnDqST3sAXPEAp083lqmmrrMcys/cL
	 2YiWWOKLdd9bcTRJPWMVfPv9Q8HZYQSJfC7l6GbJl6g97anYTUWM3CWYVfgllNrsIRMzG
	 3DNWfKUqrUWPVSAfeUNTsaDu0Ehv1f83zp9yocbDBw7yvEWV6sPQzhk3e1sgZdItoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
	b=eyE/Jam/mVngojAh/Dj1IlY25z5hTbNZ8QTs+NBxQRSCjYkUgLEEIeT7UalEQALF0U1E
	 pM6XhnYHIqpOTuUIyBc+p9DMFEYVdk+7b2yh/vV6NE0WBDVK4L5hz+hpy5qmvaqowGm8+
	 mwouS8eLg1XFk4gQrQWWIkAMpQxSr40gWgCK2AX3nII7BNsLhLOMOwE4US+iRKsy1LEiX
	 yyeTQkki06/1p102KOn8ZmxRTjz6FNt9jWjxFSUOkams8T0fyJbkMWZ52OP98whv/36aa
	 sND9Cvzuntoq9FMPu1LIF1vrf2PWnzq7zliRpEtOftxDxXjWsjBhwGzfbgqefqSiEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240F0606A685
	for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 22:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240F0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so861177466b.0
        for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 14:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583830; x=1799188630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=ISps4Ify8LCiOzpQO8735+UDJpbUHnZpXnACLEjMZ7oUQDX1DtuyApd2qNbiWzByE8
         teJ756VZMn4qJ5zEydNy2FeZYEODLf0yPbQ4MTUNev6wtCBDFnocEhab8rdLAXy9/JVs
         q8DRShyW3M4qmVe9Nn0wUHaMr0ne4l7iRYd0kUEWcytHbMu7wtn1lW17QRkZsUnWGuwE
         lA+DDA+OmF4qyOmFnHNxgGxpZTIL1GzxbWiKyihGdAqvwE7N5/2ow/bpP9oViTAhk9jp
         1NimjOxMpbpGQnI/GjtyzC7FB0QcdOCIQixCoqpogZaCtK6xiN21nYT6CHpu57XO69NT
         vOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583830; x=1799188630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=Lj1r9pNDRH0f/w66FGImglFE5zrZgxNMsyvEtG5qwyjPH/lZ4knqPp2mFNJ+WSSczV
         5LFNoZ2Ho5rAs/HEK/GisBrbB26YuKbV2FeCF5jx5xtg50zNo3ins2shGoASTT3wUdrL
         Ewn8fWKKwHb1CGHABe7HcP5mlJK0pGmq4ms7ck/1MRJq67BJw9wmjNEYmyLDPv7GO8IA
         1eQl5z5VfdXWHWaYzuH2N4jj10vqE3PznuDVzpj1CureE6PPsT3jt6eUdpFIQ+Jn95rw
         NuL2keOeIHXkUng7vLpIkAAfLuEE2ip3Jqck6AiK0YOjFaG6ueRMUzRwLLg9lKIRzx4x
         bSfw==
X-Forwarded-Encrypted: i=1; AL+hErGRkgWmDMmco2mW0eaziaPBVA7hh9J9+ttQMhwrLIt+eQwr/Pg0niq2R/fWm3ev9ikv+agg99jP4vw4@vger.kernel.org
X-Gm-Message-State: AB4q+uFDebq11wMhtXFnebNTwt1ydx4e2iUO1KKziMOZj/3rWjLobFjc
	4RQI8YxcAAS3gTvVpRSMPk3MAaZcW5j7RO3Nex3NoRQJCPtJVD6znGAG
X-Gm-Gg: AZFdTZcIhfjjVKmM9vhPuRoMpKl4CgNR5MQ47Ade8gIVm1UmQRTSE+rUwi14Ug5jVcA
	mlHIb3r3RFyIdkCF/Yl2baSu5970wjfTp9Tth9djPfVnYfk+6sMso/HHSA3L5npX2kdPVcwbJzm
	yQCPshqooKMqstfPdSusLf0aTy1XIS5aCUv02QdA17f1sgVcL3X47aHt7114/06HZrvxXUvyUYW
	NENCtXKF40JS789C/tEMCV8u/yGTs1NqoODljH4SBbq4/bjKU7fqDJDXYDuKdnHs0cqnSWavc2Y
	zb5emKr/gV3TgxEY/QuEGqfQVSJxByi1P5Z2Hrhcz3+dh7czjWqoPYqgATi8Y3CUtlg0FQXmLTd
	THoDy9sNHlVERd3hlDyXc15eA00oL8J+r/Ewtw7kOEQeF6YUnMO7s8JZksSE/i/xnl0Vg0Y3Pta
	TM/uUq/288KBeRc6mxyL7OBr8flK0oUACFyRgf4XCDtbvR6YuNLI+hYQEKDJhMZuIbmGt9QYZVy
	EUDzO0wFJt5satg8egg71HvAMZL0+t1Acac8Pnn0q0eZZnYgWIL6K0z8eOjzEz7qkKqoMpZIvB6
	VJzNkpqmmMqxANUZZmc5t8LPK2bhamLqsmEdLFv1VWoZ6AYsyZKiKw+jJD9IpsNIsnr4rD2b/zB
	1owHT4XCBIIdRh93/6HcmlY2TfMOW6tAiSLXI1kZSp44ABZNyW0QM7AFZQabWstV7OEFAAfzbcb
	VwdstNcFu4V0Eea91IGaOpVOB5rI58jeqcJqxLleFi
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr1386913266b.9.1798583830480;
        Tue, 29 Dec 2026 14:37:10 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:09 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, sparc64: Sign extend the immediate of a 64-bit store
Date: Wed, 30 Dec 2026 01:36:55 +0300
Message-Id: <20261229223656.1655556-2-utkuerol71@gmail.com>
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

BPF_ST | BPF_MEM | BPF_DW stores its immediate sign extended to 64 bits.
The JIT loads it with emit_loadimm(), which zero extends any constant that
does not fit into 13 bits. Storing 0x80000001 writes 0x0000000080000001
instead of 0xffffffff80000001.

Use emit_loadimm_sext(). The narrower stores ignore the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: 90 test cases gave a different result
than the interpreter before, and none after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index a2172100dba1..c8760ab98fcc 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -1308,7 +1308,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 			ctx->saw_frame_pointer = true;
 
 		ctx->tmp_2_used = true;
-		emit_loadimm(imm, tmp2, ctx);
+		emit_loadimm_sext(imm, tmp2, ctx);
 
 		switch (BPF_SIZE(code)) {
 		case BPF_W:
-- 
2.34.1

