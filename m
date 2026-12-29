Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573912;
	b=S/5s7upoHiO90Z3XCNMHx3VvVnUpKAoHxp68hcp2NJPCD57I2aQ1ai6g2FOeBacjDp9T
	 NBfq9caIj7lUgXcv0CkOdxyybS8xgNRUA+xiHv0Sz6wSz3clavem7pn7u/8cZNzdsxmEp
	 rdWMTG/NVF/aZsEccNbP4SLrH6zv64Y+7dvvzA74b6iWgTMkcukK8nMAESzCG99nSFCMe
	 gDHwAr5lpPl34cz9PLgAKdjRAtwoaRo6ovOHElNckYAg9k7zwweLebQLrPc4+LinYqWGn
	 pD1e/9BN9/UWSawhxn4az1ppRGufuDxSg9guKX0KiK7MrNG/ZScZWN/aWugEpieYe8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
	b=QYvqk8Zgqj2Y8SHzywIag1T9H5U0eaLObflJaNlKTtTgeWOuCM9Wg5JD/5hq5elkE+DM
	 O484pbn057XFqsYtUhe3b7+tGEA21PpI3/sYWaapV47wkqlUGYUC2IpAfDhiEPe7Cz9LK
	 /Tc0VJAE7fCHaD78TX89AiL7hPuv/AzDJrycCNqzBD8KIG3bFyjNWYSd8vQseTcVfZkU0
	 jrOlyTRUJQFCK8/6F1aYFGYp2QZvBpM1Jd6dicFKfpjeN9AAPmJINrBXk62hJG1dW6k9+
	 adAw9i32yMK6dbtgXVi7Y1NeKqRUK2DP38TRy3F5wM/Kbp63RMGLbqmdmCCxTclEbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GmQD6qb/";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38B6606A335
	for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 19:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmQD6qb/
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so7950713a12.2
        for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 11:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573910; x=1799178710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
        b=GmQD6qb/w3UmJJZwrkCXdf4jh96OcsSDLuqJokzWKMDQqhYaFMIS/cu/bkKU52+hfO
         FN9RqsC0Ndb8otMcgHKQvG117wVChrx9ikQOS0G9VduU8G8QiPByeUm2oYaeCNqaJ8uh
         c468gEDoPtXF2ziksyq4wnrIg5xLiA31IMnqnYsZb6fL7j0uux2+iTSCoGPrYbM3AL4q
         l6w6bLtZ+xoK556Yk4fxnSSL9TBhJr98kInZdS71SepUbqNvSmFCKIvKIFbEMcCtrWJi
         wy09pcFKWhLgqPCCRjMV7tMu477YfTEvMwPsPE+Hyw64gFu3Zfug5aqnp3rfOjOj19CC
         GZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573910; x=1799178710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fc87qDMCNN/rgJXcf86LBsLCL+42jvvP87/G8QNw5+g=;
        b=1GgseLomQ5ALEbVIBs5DAJDNXdH6v2C7XMQz3lnjzqeWEqmQe9gv3eW+YDBCOXTU9I
         JLOzp2RH5tJ9+3JtUhZheFrfghRkiZxTVwfv232HvuYMNwSCV5uPZvIXWjJ6Gx0+mplO
         lrkfWID9EDOAKgy2N/DG03ShIzHure4mFqECzjyZIia05lib+lBm6W5REPMvquP9rjAf
         RqVwsj8X+a+9jdclrOFor0jp6IFOmnmNk15ejvnyRqedboaPAtVSidrn7wLEYRYDFaqB
         k5rnA1bvNlONTwzk080iX27XQTkC/BAxJf9h9puWb6py3hQi2GGeVEEPmxBUiKIBKdkN
         Y0Ww==
X-Forwarded-Encrypted: i=1; AL+hErGm0lRqGI6cMWJBKl+Bv82MsDcYL16GtT9cn1VeGhnnvfZKk0Ia4X3t+SYoUcEPUUX1l++wYgfFoJ1D@vger.kernel.org
X-Gm-Message-State: AB4q+uH8O/ngUgB1fVxwgR68oeT1Fd+rNlCc20C0WfqTHxOPJATaDmZr
	gPimKjUkJWh3uRj27BKc3J0OLZNLBqHB3aiOaHxt5xnhcJ9WzjCOEhPR
X-Gm-Gg: AZFdTZeNQEY8Le+8GZiWn27OWZ83kFkPzLKCpRxMc+AyUMiEV/Kf81x/IDRwFKKm1Ns
	lkwcZ2q2BevuPCt76DDvuHthvom63jAGM0L2/yEVcVIyqtomF3IN7Zyi/NL9yqYo03+qdHfrZIP
	Gi90L/IRyG2fkTpp8HfFfLGjkm3LOtjqMEyz6tt6aOaLInlacLcM0Fr7f13XRxj66+mhqIKgC7t
	1G6dGiwifD7X4UQS/khSvtry/D+xpmoQuKZy3i/Q+ZRwDBX0muG25U23haG8eERkPfOa8328ZfE
	qxF+BZH/AKRhqJOoSBL/Dem+X/j4o5iXoCDnkkBY4LT3buFUR116VufDUwQ9wzjk6chOlCNV+lO
	4pxZxtIpaXI7kqtYdkavP98PovDFzTVFqiLArf5PQ7/8ntvLDSdflu+y7uY67GkCVGkR5U6XGK7
	kS418wC+Osep03bcIDC60GQor3K38RMepSPXrv+N3HOyKJtAmm/8tSli2dQgDm8uNSJOSyC9iup
	N62MBvbIQBAt5L+6ImMVBETNWo/SkYOiJA4e+/iErgu3MjY2eY1XQC2JgzgcQ+GgtHvT0Afhuyi
	JWCsZRHokyGcmOFUPj7YiDvTe5+AKjgVu26HHVX3pqo4lmSFpn0ARjDAObNEkgKizWlHJuw7lVy
	dLYWWtvQ7pFGffPtPOonL/MGH3C6SsvqOAJXIxNp31KTye4Mspu84QFfe9J7zCdp2JGTBjDU49d
	HYJHIh+tzKnDxWJdzNvN28gQAow4OHi+NY5fuzNmmV
X-Received: by 2002:a05:6402:2747:b0:6d5:e968:e11e with SMTP id 4fb4d7f45d1cf-6d5e968e2d1mr7846348a12.16.1798573909662;
        Tue, 29 Dec 2026 11:51:49 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm6578157a12.10.2026.12.29.11.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:51:48 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: Re: [PATCH bpf] sparc64, bpf: Do not count a NULL-slot tail call in the JIT
Date: Tue, 29 Dec 2026 22:51:41 +0300
Message-Id: <20261229195141.1153618-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229193418.1130257-1-utkuerol71@gmail.com>
References: <20261229193418.1130257-1-utkuerol71@gmail.com>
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

The note in the patch said it was only compile-tested.  I have since run
it under qemu-system-sparc64 (sun4u, sparc64_defconfig with modules
disabled), comparing the JIT against the interpreter with
BPF_PROG_TEST_RUN, three boots each with and without the patch:

  33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xcc, fixed JIT 0xcc

An out-of-range index does not leak the counter either:

  33 out-of-range tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xcc, fixed JIT 0xcc

0xcc is the return value of the tail call target; 0xb2 means that the
tail call was refused and the caller fell through.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on the interpreter and on the JIT with and without the patch, so
the limit itself is unchanged.

The patch itself is unchanged.

This is emulation only; I have not tested it on real hardware.  The test
programs are available on request.

Utku
