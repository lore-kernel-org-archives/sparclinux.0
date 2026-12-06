Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569116;
	b=frYEzMcjV+ZC6O5k6k+L8Ud41y7JditDQ4GAnPSkgrpDWgsl/N4V3miCeodibxW25tiR
	 CsIn1Dv4SCj+ARnqTbaDenSDgFET6wnyOyg/gd1aCjB/cen489S/t4BcuMRpbsUw3tpCx
	 qoiIeGF7f5Sb9TmGPyAEF7dGwjT475L/lRl+54Uk9omZV8gUh/YZ/UY0m9BnTea7pnCf1
	 UGThCc7bFOmSBFJuOE5oL9MALXoRxg/JywBgCy8Vph31iQyytT0ywzgCmjLz3zX3zaHLQ
	 EvQW05OjcWuiMl8LfnHJiqj3OcGD2Mzm4YEkBIsK4UaD29z8RBZF8CE/laSpGV8r/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
	b=cJB6StcpXFbC07GrnK1PthD1q3zTZB8HVKqSXMzaHws0Yt74ADuzMi7JsZqMjB+ftzw9
	 0rslqTopEKQAzJJRVCac7m7ZOh9TiydtaqhwKMUtXkTxdEzmPYQgpjP+FOg558X23pHII
	 TnUzpUnCZq4I0g2h3esKxB5/ZhdE4ZkFNus2VC84O2prrsUP3+mAsW/3LV1L8skc0WiFl
	 5RXgQCbIchwRVzJ65Y5LzUJnOdwI3tI4lAZVrB+MUdNFiqzFMvzWzlwdyiNdA31HymqSy
	 oesuIG6N6kw0M3I0408xvGKoV+ub/ovEVrcvvCYC8m2O/ROkrwhJ5F3Oe4F4lDnQW3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C83606A321
	for <sparclinux@vger.kernel.org>; Sun,  6 Dec 2026 14:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20538555e9.2
        for <sparclinux@vger.kernel.org>; Sun, 06 Dec 2026 06:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569114; x=1797173914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=E5ksiuZmN6AUiL9w0ZOJa8EyRjgcqwBLtpjBxHohfQcQxqLhr4/XoV0gIb39LJEOnn
         7rruDcpXU77XflHSnyA365cefEmHrC/DCZ96E4cdnzzcx4994adyPxHG/jFlBZ9nKzfx
         KVHGpYYtdEMsmW2+l1Npf7eseowkNOZP6TfUZone/Upcy0WJyOrEvHQrGzRweJOmjgg1
         IzV8F2af+4jfws0A4aLQ6l+AVYQ/HSlYzvtsPxAl3opic6/Og6DIqhRHvPow2Uazbmie
         8DMPWQCo5TKOTxIRxm47vS0mz1NXEHDmpdos8yBiTZgYIQquYGGwa6zY6PwopFrboFgU
         nPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569114; x=1797173914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=tWTXaptvJUagBa4BbhsLV6Y++TQn/qmUxDnrty6vyEEL/N5woyuPbi49cV5u9VI4GD
         OvYKK5EXKVSch595lQXn07COAEQO6kqk1kchaJ9A9+xmPS8zamqRRbdHsDBUGtNgqcL5
         5H5UMU5TBhrZCvxZNRZ2tCBAn7c+vGG+uilSNSxVYp+kgt9wItupCBwNuhu9mxgjabXM
         Ant0E/Pd6xAGlCtOiFiNJGSrh7BSrWhK5BVgHk5KVx4tJPaZ2nzkVQjPSGuePCIgi1Ub
         GiFnwoSHWVXEcXyN/4QrbXV+G+BKqJZYmBc6dZ/w8SSjF72PTj730iX2vlcs9bFeGxpG
         eCyQ==
X-Forwarded-Encrypted: i=1; AL+hErEJJUpCHV4NMVXDgZR1K6C2fR1XiaFK4wKlNND26a1KXkUq13doRJkcnfEPqkMbtXauIHUMBFRIZeuA@vger.kernel.org
X-Gm-Message-State: APuU4Z8C8Ko38Q1AsfcB896iNCKk43if4rgdpVlyMRmuNnM5AbBjXxfF
	whjEbMB6PRyX89IuW3NluqnXSr44zg67Yb1E1nqdR0miruXP+qxOhjWw
X-Gm-Gg: AZFdTZdkFXpjIfC+Yuo2heODzhAmtBIPFGwPBE0YxyDHwdrZlPAC9xkJQ6EEyCtG5d2
	8DRzGijwTkwuiS1OiA3xb8gOWoNwjCWgHQx413rZ9DwPlHfBP2/AF0I1kkO9Kylg1dwFKAAnjVD
	1YDi/eo0HX5w/roOybIKmo+5skRJpIt2szE9S3j793I/bd8GrLICf9mTpXBPPXK11e0+okh2trb
	NfBlDWz/0yzg8oIOQ45LdAAfumSVOfPBLafuDljzMmHg0ZuwUolLnD8BOdFvdFX8PNm5/PQEMoX
	2+/Ob7Gh0fIeSATPVy+79oeZ5C4DXGiU2onRUrcPy7JarJSMmaZ6V10oWrqCvxsaJn5cATxTsNC
	62ym1In1RXGPilEBJoLBo8+P8v+bgnb9qiNQItgEP6C+hPSae7JpIaoZHMOXX3LMKpkoxaRDxhb
	ik9etCmAnsCyzU9IZxcEv7fFO70KdK2fF7u+aa63dSmd3JpMWkjWRfTWjIz+wa4B5RBDm48NRRc
	2bGmJJxSzMXQj7Vc5qUxcWr+N7Xp7/cAAVgeWThVFCCiw9b6TjEeA/qDqTPUyKcl6dB7B9Ga5lP
	MEAdqpZ38MFwSZ2tNOnAYD8Q7dsg+XMQz35TMevKziI=
X-Received: by 2002:a05:600c:1d15:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bbeb8cf8c3mr168178335e9.12.1796569113979;
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 8/8] serial: sunzilog: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:45 +0300
Message-ID: <20261206145751.25751-9-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunzilog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunzilog.c b/drivers/tty/serial/sunzilog.c
index 0551c24c06f5..8807b2864f41 100644
--- a/drivers/tty/serial/sunzilog.c
+++ b/drivers/tty/serial/sunzilog.c
@@ -24,7 +24,6 @@
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
 #include <linux/slab.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

