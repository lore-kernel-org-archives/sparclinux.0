Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318320;
	b=T7FDEaGTYeoIbyKBuHi8b2to1TuerJShIF7WZk1digb5yNJ3VNJFFnlyXj+cVC6dd5vu
	 QCA+7mwoiPyFXuMsgCYk0EZZS6CtbUtheEcfkEZABZRsgDsKU9N//08sOKghx8ignzcp3
	 SdIBzAg+RytgQn+z+7Jno0zqeX6npOSz3bencZjzhK8SnHp1j9DFt7GSGiwjsLXydfIgf
	 ICRb6ujGa1pr0IabOb3pC7Z1TyriAuL9CaoLlopXoJesarx5SZFAjSB8Bz8Jhtgid2LsB
	 UEhOqNEyOtnzOOYMs2bDSg50iMhejqv4DWdA2d1EBZtJXfWdigO35sJuvxKwUL01nqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
	b=vd3MJLYvBaW9cF+SLhheDKiAS1kSA8G9/5RUT8ptSZGrkoaDlB1b8k23nHx0xfthjWy4
	 X1axGQ+ovaJB7JyQ2kIhT9w6Kwqqve18m3N7ofwxPI8U+wO1WBaZnVghAZ1bfSwPau+GP
	 ZT+rrdlOfltrpipyo+/Pu01p0dUcw6FlCtvJ9BcgXNSdxLav3H/O23mfX9d1k74nyvPxW
	 ic4Dgyr1k2cXGd5orDb7rKz5YknH577pf+zRLLnyht6Z0JkAue0d9If0D3hh1tbf3d80a
	 7+ytuCWv/EQJxLKpcf6k1NnCAdOoSSGev7JHCTbF7axqNELPcVWqEPEL0pfu6+FxjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BlC5ZfiH;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D02606A32F
	for <sparclinux@vger.kernel.org>; Thu,  3 Dec 2026 17:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BlC5ZfiH
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so16688189eec.1
        for <sparclinux@vger.kernel.org>; Thu, 03 Dec 2026 09:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318319; x=1796923119; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=BlC5ZfiHv7vMV45Cd/liGBC8NfvvSZGf1lrFsevyAmxamUkOgXozQlx7VQvI5bSsld
         tiLuDadzFnQIqxlxddaUqgf3wEhNw9va7rzQARdqUwefykPobNqPmBIWTMCTXG8D+8r0
         PD10Vlylzpcvf7/BRS0DWngP8FGWacD3u+Gs3dYdQenQPmg7tqZSRoNgeClj6SEDoBgN
         eIQ3qxdOAGAcWwc/SuoGY/sUG3PphlTxJHoDCQtTpMxL99xn1KUhMsjZBtEpUbffzspl
         gnhSQ17zeXlsGsEytId02WbpL1/ITbpEb9w5qnEJqAswzaoJBm7QQyplr9igldV8BIuo
         BWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318319; x=1796923119;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=ZOzXu3y2vbH8TlWMUX9dreApbSEuIgVfLk9R9h+5W00WM4J6vd8EJt8JGwJpNDYiCu
         2T8R+ePV9tgGSBWfSBK5+vyaDMEibEkn/qc+MsFuoES+Ax8JUS0O6//9ymrvBbUlI75l
         YK0WZrK+DGqjRiPEYq0ug1qH+zAhk3eqQR8ooaVu2w8/pdnL8gngGcGhCgOel79c8S9I
         4JMVoj/bYiYRAV/DMCjGBJbZ7C7wkYTZFSS5s4SHFrtpwqFKQOoFFjDzpNyXnyXkgeiT
         nmR/MrrpKRNAXfSusLszlConqWIUV7lDguehCftcH0iHTuse3GyZ2xZa2fcPDtVFircF
         jVyQ==
X-Forwarded-Encrypted: i=1; AL+hErGKGjq2ZSRcfEO3g2q8YgqoSKosWmEY/SERYsoFO89QjPdCWlEgMCTxdLvbA5jDeCdSQPbY78qv5fgx@vger.kernel.org
X-Gm-Message-State: APuU4Z+q3Ueo+qrRapadw9xQTQ6HEYHPN+m4KuFS87plmK8MeWu3K77v
	4W5+oSNAhB85mK0YLFS30ap6XkBNag+6fMfVvXg/6ZEmnFxveT8QWtO1WPCQ15Yh4qZ3sPrfOQ+
	jkRQP+wu66w==
X-Received: from dlar8.prod.google.com ([2002:a05:701b:21c8:b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ed0b:b0:1ab:faad:cba
 with SMTP id a92af1059eb24-1b5568d53ebmr35067020c88.34.1796318318559; Thu, 03
 Dec 2026 09:18:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:18:16 -0800
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171816.444053-1-irogers@google.com>
Subject: [PATCH] sparc64: Fix missing SYSRQ_ENABLE_DUMP mask on 'y' and 'x'
 sysrq keys
From: Ian Rogers <irogers@google.com>
To: "David S . Miller" <davem@davemloft.net>, Andreas Larsson <andreas@gaisler.com>
Cc: Nathan Chancellor <nathan@kernel.org>, sparclinux@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Both sparc_globalreg_op ('y', global-regs) and sparc_globalpmu_op ('x',
global-pmu) dump diagnostic CPU/PMU register state, similar to MIPS and
LoongArch sysrq_tlbdump_op ('x', SYSRQ_ENABLE_DUMP).

Because .enable_mask was omitted in both struct sysrq_key_op
definitions, it defaulted to 0, preventing 'y' and 'x' from being
enabled via the SYSRQ_ENABLE_DUMP (0x8) bitmask in
/proc/sys/kernel/sysrq.

Found with Clang's require_explicit_initialization attribute on
struct sysrq_key_op.

Fixes: 93dae5b70e7c ("sparc64: Add global register dumping facility.")
Fixes: 916ca14aaf12 ("sparc64: Add global PMU register dumping via sysrq.")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 arch/sparc/kernel/process_64.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/sparc/kernel/process_64.c b/arch/sparc/kernel/process_64.c
index e889da8e4835..295f3d067b94 100644
--- a/arch/sparc/kernel/process_64.c
+++ b/arch/sparc/kernel/process_64.c
@@ -304,6 +304,7 @@ static const struct sysrq_key_op sparc_globalreg_op = {
 	.handler	= sysrq_handle_globreg,
 	.help_msg	= "global-regs(y)",
 	.action_msg	= "Show Global CPU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static void __global_pmu_self(int this_cpu)
@@ -379,6 +380,7 @@ static const struct sysrq_key_op sparc_globalpmu_op = {
 	.handler	= sysrq_handle_globpmu,
 	.help_msg	= "global-pmu(x)",
 	.action_msg	= "Show Global PMU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static int __init sparc_sysrq_init(void)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

