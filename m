Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164496;
	b=teyQQnnA3kBBZcNFwCDQZXF8dW4XvoX9F84VeK5T/RWE3gwy+g2VkitIDiLUKwj6kKWj
	 +M1E17bOC6fR4XBdJnA8m3+a8LKY7rXaDHTzwfjjmyfzUvyXemgSzpX9MSdhVbomSGT4P
	 5ybf4nnZqHoY6Ge/k3Vtl2BLVocWiaEvAIVrq2X/v1x+ZsC5R3EoagI+3RpjozB3NW8yF
	 FkNi0zAGdXhYpJt/KE7geQRi7GkLGHwxZJcAMeEHzoZBtnYGaDIHFYG11AGV9UsraBhHY
	 HfC/NsE3Hgc8CJWqXcI2EfNW3WlSxP5E42YjK3nIHpFnT+ZqAdPcY8ujSkckx/bUgMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
	b=JfKkZBviwhmfTwIBypOE1bYkdD8CDW67qqC2YpzUeX4fTh5KWjqMCM8XvMKOcL8/wn6b
	 OZGwZTZcnjyIVKt00nzCnuzWlvIgC78OdU58fqEUTtzJ3dTMrIFCEeKjOMRfTUAzgmuca
	 40qh5NLGjZcfLsv2jLXCRIYbFXAXxP+p+/zzD0NIYGxuwGRYTPhDQiEfSDPr7B4LPw+wF
	 3BljWY4aXGHHMMBzXbZ1EF/0HTluqdWoD/0ffAgiGa3loLCPdG9YzMfwj7F0QifbliT+7
	 YyKNHDlheVTAxeEvrhACsYWhFYCvhG9ri2CqlGRUmTut6ZTNCse7INFLq8rM4OYD7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6fMoGSW;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD034606A699
	for <sparclinux@vger.kernel.org>; Sun, 13 Dec 2026 12:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD034606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6fMoGSW
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso1007065a12.2
        for <sparclinux@vger.kernel.org>; Sun, 13 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164494; x=1797769294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
        b=k6fMoGSW01UcLhOUXNvVC9fxtTAUZhhyvJWvHkKbE8dg2D9tMr9JMpIs+he8xpZpIv
         gcyhZa5hzhGLmmnVnGWctmScKty6ECIx9M3Qb4W/TtslWdYrc6PTlNcLSuNIBt+rbn4/
         PAefM1rrgSC6UKippDatgvZ+d0UuP8Mw0Xncnjtfn2l+uXxD8lQZEpp+pf8R6lOLCfpC
         bU6Ce4BL1WOHd7DPbwwd0IYrFULCWunyf2TMVbj3ONMlw93Cku4mqn2ATnWIFjDpDQKO
         qw/L8IejLBu2L7iylWUBxyqz32za2DgGzG5WyyyWEuHIUQDMIGrECjCK4Q25r45PCyX+
         qoYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164494; x=1797769294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCFXGEuhsI+I+FEr/fE3vtFXwLZ7N/WA+h6TbxkOgOw=;
        b=mkeJd71NnY+Z4O9E/5EV0WKY0t6EXnK1uwjaIPT5PGaNvSiOztANjQKvvBAFHDiB2r
         e5JPkCj7MCFHQJ2lsNRAWLNfdxOIwhRBVdHW1owTGm9i11F2pmY4omm/PyWnlQpfthMe
         4TdCYPeFLYUAjPi2loPlptMJ8WxaMcULBfY4n2TTPgI1HV19/8CqK0+NjbUSRLf40VvR
         32/Ry1WeY8LWVke9RRV8xT5wVVnGZxylOeU2IdZYfl0+uLOJD/kxboyMQ7HoCzm4Q6rj
         1uUkZ8VMaPaqB31Wbc4qgvLTh2QHEdGWnzyLono2VpqbvIaukKpj6vjDoyydqJ5Q1KFG
         4jGw==
X-Forwarded-Encrypted: i=1; AL+hErG4ACOAXzYVMf4GMoFBCIoZYQZ3g4tS7WyWy+g8RLUtb4pvZyN3jgWlKZmLVP+feo5PLHWk/PJBD5Zr@vger.kernel.org
X-Gm-Message-State: AB4q+uGcd7yYG4JceDT+4B/qeFp+V6X+GxbIMTE6410rV72/GvObfwee
	6IiG6dc5KIEn6L/Xp/YgOW7rWY6cQk+/9EWURXkgwZH1fbiqh8on6fxR
X-Gm-Gg: AZFdTZcU6RR+Q7hKLYFsCKvNmmSkeRKTLTPOyrNPoyXFdMXON907GsU3BMb4BhMbVm4
	YEXEJIVqcPzcj7KcI4fPxN7kyFxixavEUenOEh1wh2Fz0J/o0GkNdAg1CHM1zrL6RzzsEs8Ejx8
	zkqvFPt0n4hZ4e0sYnCzkJ2T9WKXXc4tAFEjlcyUZJ9d1MVnHe8jTH6hn+AYBXF08XpLq+PVrmh
	j8+oGuHe3A4tKZ9KHN7Cym6yNMfz3eUxRjVNHCCb5V4svOCyxrogA5ln8Wd1mvqmctUuDXWdusD
	KS3aAbeyZed9jKAf+cr9kpYWyfXlzCbqtP7q+927W/tgghz4Djn7Wndr9+ZvxmkKctAT5v7h2Qa
	C5wv4VTAHJjsltv+vFvKAb2qq6mri4Zeqb84c+2095LScejda/Fulw7yWiY+6wQ1feLIGUPmiiC
	0CIQSFwyPwLpB2g0pr+8aAGfwFmQyqWgJskzjCk/asvDtEcpQA9ANGsSJbqTmLPGnqpHp9l1KgO
	rAErmbf+UvM55uV0i9PzICtjbCn9HGR4GrwE43U10dxqcL0D7nZS7DQkCkH+EHKbkWv9Oetp5Uv
	BPCNSF+7r2I7lwAeOb97NDYuKwdH32veBHR+qJpGfLZ2YCYi3J8+QeLkiO87lhsBrWdndFXrQ8b
	oDFMztLz1sJkh59iqlg==
X-Received: by 2002:a05:6402:274c:b0:6bc:ab23:9866 with SMTP id 4fb4d7f45d1cf-6c3c75110e9mr1756670a12.41.1797164494039;
        Sun, 13 Dec 2026 04:21:34 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f6d5sm958279a12.24.2026.12.13.04.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:21:33 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com
Cc: sam@ravnborg.org,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linmag7@gmail.com
Subject: [PATCH] sparc32: pass the trap registers to sun4m_nmi()
Date: Sun, 13 Dec 2026 13:21:23 +0100
Message-ID: <20261213122129.2744904-1-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The trap entry calls sun4m_nmi() with a stale %o0 on UP and the CPU
number times four on SMP. Pass the saved pt_regs in the call's delay
slot so show_regs() can report the original asynchronous memory error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
Build-tested on sun4m UP and SMP and on LEON SMP. On sun4m, the
disassembly shows the trap-frame address being passed in the delay
slot on both UP and SMP. I have not triggered a sun4m memory-error NMI.

 arch/sparc/kernel/entry.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sparc/kernel/entry.S b/arch/sparc/kernel/entry.S
index a0c444ea1107..5844e1093ce6 100644
--- a/arch/sparc/kernel/entry.S
+++ b/arch/sparc/kernel/entry.S
@@ -749,7 +749,7 @@ sun4m_nmi_error:
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
 	call	sun4m_nmi
-	 nop
+	 add	%sp, STACKFRAME_SZ, %o0
 	st	%l4, [%l5 + 0x08]	! sun4m_irq_global->mask_clear=0x80000000
 	WRITE_PAUSE
 	ld	[%l5 + 0x00], %g0	! sun4m_irq_global->pending

base-commit: c95443b98771a74c6689f5e7bbc56794fe95f550
-- 
2.43.0

