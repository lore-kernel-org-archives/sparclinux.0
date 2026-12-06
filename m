Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569111;
	b=DsbRSkkXvSL0ktBNPfkhjOKt3u66JPnmTippPEezuPcSg8L9dlKnSDzuQpAMktzAg28P
	 6QoC74r+o+Y7ODDOw8/7Dd6V1NH/dU0+9VmVcfo0BdYQZUQtyUpmSLnKV0v2v0D/xfXLW
	 0sE+B40uNd6vFbzu+rnzwbC/8C2/mMblJK0swP2OxrAwf0bwBaJ+T4z6hygM7ZvqWVzCF
	 jwmo9g0Zx1BbBLQUd3g8V8fbGKPuwyWjyJOZlpoRV0YFa0sdLduPg91fO1nvW5Rl2UuSP
	 Z0gYvK8m5sFUd+oLML5jQu0MsmfuD4+J/U3TReIa4b0bSJrpcz7g9slAxUDhTihfwKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
	b=AdywUs8y1623ubVb8hI093bHQyRNK/7ydJOeLN8cQVFz3JBGemxEPcSiV9fMcy+bB0eR
	 E44LhdYqtHz3Rzby6e9bca7IPBH/20ZvZzki+JkciaSZEBgpeYAF/lCdUsLlkr3LLTMic
	 8gI+1OxklacIRri9RO6Ebo73vA1rUMiKEq9h9J1OfSOOmON497cB7M5SxWVo9FQ4NYaVV
	 6mTWnV77LSlDq20UMyEUGMbl/Fb7cK6ShEGYepZnGLIjWlw9fO0k82hL2JBlPhcbG+6SY
	 mWdT/Rmo5qSlt0OBjPUJERMM7wbJx6vLXvRsN4FTcYyv49eVR/e+E7ewgFRd1cb/0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F23A606A322
	for <sparclinux@vger.kernel.org>; Sun,  6 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F23A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1446272f8f.0
        for <sparclinux@vger.kernel.org>; Sun, 06 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569110; x=1797173910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=Kbdexolm1JKOatwCdGxdmUlq7J9fJvpNUHJpxBlYB8YymDvIRZXsQLlFpr32zYyAAO
         LqGYbAGpUpKNZQ/gWbJJTpW7h60NrhbQDeKq9pnyqMO+JUBRXkW+b3b7pPJNA9cPBq75
         YYmAgEFBkzNhM/ckEMgaYt7setJY34uhD1x/9TByZKO26se7kQPoz1sM+KzoqVRAEQQx
         fXudzrPJbYlaqFgFG5dIHA+QqfIotXFhJcdjM2ztMKRYYeW1n3WMkCHqIKbBhotRA3UY
         vPXzUoiTtQg3fcBmegBEpXCt4sODnSWvwoGdxphyGLsj/chbR/f1kDKCfyDMAkOXRLJ4
         jk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569110; x=1797173910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=aTczIjFf9iHQB6DJc8IvzQns7pa4AU0ORPrScHoZHylb004xRdU/Qn7CHjUHfZu6Gh
         27lM8s77qCxxWGqkA6qVkVh5sztHZAMHowBZiFMY/eyBrTFb96TxGqiv1vgKbRS/+L35
         QgzXuKEYhQjZiqsvHsV/h2tdCRsgKBa6wifVeBbjShPVYiZ6t8wIFIdL3p6tKossnc4D
         n74fefQ8ABOzwM7CpGVRTiusz6UIoNYjIdxkR4svllodhKcE5JdZ9W0dVQTlc6qDcrRN
         ViVyVXcBKKF1zmawbOJ/MyfM2l1Zv7ZksaA6xiFEpq+SUR2+MBaNlOrPNK5twnLieIhE
         DyGA==
X-Forwarded-Encrypted: i=1; AL+hErFQyVV/DGjBb4tb5Va4u28Cx2oDQMmfCSzxmbedkAbftLnAlo+KFd4ypv9ysrQJq5xyTcIJQQePYLRg@vger.kernel.org
X-Gm-Message-State: APuU4Z80gBeSEMwi9vNLstHAV+ocrZumdraPtAzCl8XviCBJQFQCdMjb
	y8Xc4yGNlEdHi+Zw0iYswrbAZuTduek3HH/xHmy9UoCnElQ+UyTMKnio
X-Gm-Gg: AZFdTZcwcadvbdzHH5iuiPRYOVfii0mZb8412RgAEsgyWRhKnsVBIeQIGAvPHMAzsro
	eBJeeTR1lVUy4XiwXs6EQMrso5VFYk1Uni480ol01cCNcxJUXgbB7StHrEiN0GBcrGM7EmNKz85
	fwjlQNVBSuUESQOsccQreeab1WgC0NWuWmtCHB1zNJX/sAY3jaWHlH3/KxP8y9LF5ae7kVe+FFj
	8neNvQdH8VeAWHyd87qAMH6roTKWcSSXs3IV8JTBSaMWTMUvU5b6Cd6TC1dWsR6wiITTeQUIL0s
	kgfJ1tzM0tVsn/5e2mkoO5EHMay4gtkN8v09g7jZbD3S4f0VIk4rcVD8ySvKtojhejKefyyGJG5
	3o+iK/ptH0lOVLtCslLiq7sw8T46Rc/0wiPe2rE6AAu7GHCqY+zLqRYJ/buvwQ9MCFDAVKitnbl
	is2jeB7lbLxVPwwnr6tsdi1kPidqIf4seVX3btf+sgecJQin0k7MJj+TdHD8INSqNHeMy8HECQI
	vQ65ncHd8nFwiD4DF6SQGUAYF1x/++XKCbPll7p0657mvxuj0t+92/UmUvU0OszGKGqWc3ZHypj
	eaUPWQBXOdxIda0/bNJQWyWlmMvug13us1vDKpz5Nf8=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr28558595e9.24.1796569109981;
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 7/8] serial: sunsu: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:44 +0300
Message-ID: <20261206145751.25751-8-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunsu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsu.c b/drivers/tty/serial/sunsu.c
index 33e2b11f9d69..e15f36f01ec9 100644
--- a/drivers/tty/serial/sunsu.c
+++ b/drivers/tty/serial/sunsu.c
@@ -26,7 +26,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

