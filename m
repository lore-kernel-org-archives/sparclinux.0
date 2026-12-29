Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583829;
	b=J+1v64N1PvBkztr0A1lqKCCp8im1uBjq4TcvEugHoOJU9AUrxnX9o8QAkBl4B2ob7PeD
	 K8dJyrdoiP8ldWV0pgnL6Q96T43ujVbRYy4i57CfU2uiIkE3EWZY9xMfmyFihiWh6SPOd
	 XHiwnuBZXOPSSYaBmu1iYPLJsWN8QfN7XeSAmzVXOS7tIkBCC0aYZ9va48vr0F7Ux3vCC
	 3gI1uD+nT9u7p9inXJC/zDicXoqbyAfXlvHmHW1UH9zPQC5MQNIzP8IjI2U0VsBT3Me05
	 1q6/nBXhnjPsL7U36nKBz8HK34R6ZN3HK7U517AVmGMG3fy8Ham407nCHZ1ba3B6Ftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
	b=DR3L5I79D5nnqDVqRU30H/EsgrVMAiA2B1IaDRObIz2EzTw2RlAQq+jdq0jDwR7IB9Mq
	 wtt9UqNQGAhHrf7pESxxIRcDZ+ykQy8uPzBeGIRocEitc2iqUi8puZ+hjh/s9aqUhb+KV
	 zyP/uASCpuxtYOnaPaANU6S0dxot3OSSroPBgWDylHlkic98yCdXjQrZD695/bFd6t1RR
	 wirQjdiuvy7LLfR3ZtaO1WvkPnLsDxh3lKPy2kwoFznPS0l8lAuyFw5s1gmHJHbGKDbAV
	 X+lAnapnybkHj+54GWXVHCoL4+1yX6kUtg1ePela/v4sVqyTPtmAXwEpC+OU8ZdnajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgMu3jq9;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A814606A31F
	for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 22:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A814606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgMu3jq9
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559e9bf774so836307466b.2
        for <sparclinux@vger.kernel.org>; Tue, 29 Dec 2026 14:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583827; x=1799188627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
        b=fgMu3jq9ceI7xDBRSWUyg4nak11kV3h5lWJYmDbl74TGpR7kh72ceB68g7uN5mk99U
         6nOwvzePV0FA2Su9dVmKiPDFYZRMo54LwgNYOAMGZLJSg00BZowlAK1YmbbUca+s6pdF
         pH4yZToW57sIUDe4VwI+5An1+f9raBUUskumgSB+R5Ux3qk/xgA/j4SwRlPwGrjCsgnl
         1FLW1bweOWNJKQ2XaLP/R0xZmPLNnvxcl5ZYeISR14Nj1vGtcgHILiEcT5EnHD5GLrH4
         zEcigTm7Q3g4WaO00w/j5ggHzrJXeU/tiid71sfLVgrMTJMvX6RIyubWPOGSuDs6ecbN
         hoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583827; x=1799188627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
        b=ENIKQqiB9k2QpWg7plx6w73JBkRb2/1PZtlJSVFrh0MUCnYMzllk03W90BLcpj1Lfa
         RyUp9htnfrtU2n/K4VpZN4qgCTiZA/3Y+byE5tdXteZVYDQ2tXX9CcIKcmrgw+SGyk5U
         RtIezm+962qduyeNF5EFQyz0xWh8rpMpE+f+iE8JzZN0tXb83LQeXwRYTB4eFKnATNd8
         hbp2+/pgg0BoyDZqtph8/8Q/BoGqi8ItIT3WAqXo42p9UvSa1H+wWfeuCtDNuJCMAz/2
         TgB7OrTr4ctnHt5qFhoPxpbb8x25qfPdNnRzB1PEd/GqIG0fjPRwe3fdozJCdt5I5nYh
         3i5A==
X-Forwarded-Encrypted: i=1; AL+hErEOmZW7IMAfJQ3I2Zrtx8CFkcjNojDYTA3uPOJ81feGuALjgnLMDAddFmQX1KnLk+6CO2BCy36lLRoD@vger.kernel.org
X-Gm-Message-State: AB4q+uHnbIRQDrsvU1x+u6Hlu01aka6i+pV5zkIrIOEgQHuxs7yrKhPq
	XGA+WXh2UIC0wr6nugZ9wgW1qITNzbxXi2C1ORof3uj1l0KReBDiifit
X-Gm-Gg: AZFdTZdVgYpCiDR2IqBVm+VhPHXnHJDS2cptEtHfwl6v3wG55K3bEsHIQ/NFsChxMkI
	U4lys4PHZnqfk+CSmezznO0qbbQlerBrQiR/HVFGQlj6ycd3fzPnudn2z1jaV+pVv6dJn3Aoyar
	tcVPvTG6XnkjOFfOS99qBi1GBU3sJPIBCkIhts26vllEzLQ7fLqdDziCmyC1SuKKjBQv6MKOLiG
	asN40s7qFHBlFAk5hXJfeh+uqs5UpE+zyVWzLAzOIyOkHsC59q8YoJEtpspK0VRNkVefEjP9j+O
	ok1cNI2mc2ZYYzOGGcV88Nmfz4bV2w3vASmMkhEN1gr4ZGQtCirwHo6dTL0VAPMaKAxFTGz7WxH
	eu34sAZbBb1MU1QR/kslNeMAtjGVYY72AADZ/LaKq3Z+iDgC3fejt/EC0ajkQqQRnZSKjpaJUrR
	qyPrw6pFi+ZS+zHp0+Nmb/FOBKcnRjgRNc7ZlZFEVBcU3TZsHhmtY1SMMqOQyaKhcNS2ZC9vkrk
	sYL8ig49g+5emLt7aq9yDHuY/hcAenBzRlsSY7IUkXMxsja55YuIRDD1fUns8oisORQZ9GSldqn
	Ixji+8BavaKYuGio3TnkcqdGvWFCe3LPQf2RjbTwUqUrld6yVh1JEsVRr+PgNd57VyAl26r5p/F
	MUxdvtGuiw9xXAtRtGdXB6/jIUI7zXek0D6511fSztDt06EcFMgZocZ67oqEdAsNQRSorSrRwCs
	IlIJI10o/uVz0/sX0MRAHwV5k/wfxdzGAHeKax/Mha
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c59ea5e313emr1674085966b.4.1798583827360;
        Tue, 29 Dec 2026 14:37:07 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:06 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, sparc64: Fix two JIT miscompilations
Date: Wed, 30 Dec 2026 01:36:54 +0300
Message-Id: <20261229223656.1655556-1-utkuerol71@gmail.com>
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

Two independent fixes for the sparc64 BPF JIT, found by differential testing
of the JIT against the interpreter under QEMU:

 - Patch 1: the immediate of a 64-bit store is zero extended instead of
   sign extended.
 - Patch 2: the tail call index is compared as 64 bits although it is a
   u32, so a valid index with a non-zero high word is not taken. No
   out-of-bounds access is possible.

Patch 2 touches the same function as "sparc64, bpf: Do not count a NULL-slot
tail call in the JIT", which I sent on 2026-12-29. The two apply in either
order.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
