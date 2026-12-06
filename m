Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569109;
	b=d0OZY/6N69HEl01yTSALiHsD2tFHhfUjts0f++DuLE9wshlWg9B1g01v7bYR5PAm+bDj
	 yms5z1VnJue4mirKEP5D+O1nh11nzk9dhtPAl3I16Fc1ssFKrhExb2XOoRh1Z0IV/PpkE
	 GZkRHQ535g4LoYy0LFgAi8foDH3RfEC3b877uJeEWFY6JG6Y1IqIATrF9oG3hmlIKdT7h
	 IJj6atEmLwZZYx09g9GfOp25k3tclnghZpkHwysrTIvp9GCjBRCcNHBvfBN/QIg6i4mtx
	 NNVCOAY3wfypJ4d5vcN/Z04bbpTGOq+pQ3mxt77L5AFFY7nlKMwIV2+OUm7w/RbVNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
	b=q/MUXNIUisL1/TJ96p809p2GDIojKWN1iv/bLZHllyriCp8/Bc5fsgqY2vQ90j5irb1j
	 0E7KX6CLJQx0SzF7cinuOVwTwYMAgiAqaJLliqiJDfeHm+pHPQ5OvmGXlx2rEGselWpUR
	 JFprRo6E8jSJ0U1PifXfoIPj7Z90MznWXKD+xT+UF8SGN6iarZ19cOmtW19++dCXqoGnr
	 yZWkDcsNQawLIE8NhgIqNTd6zVlZuL/XsZ8MbuTU1tiP+xkQRvEaMpKGOBrXir9eh+qeZ
	 yJeD9Lrl4yhrnBb/1fU/PeiZszDJvOPMbHu5ka7bUfCbR8a30Am7KvU81tNHjbAu24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD28606A321
	for <sparclinux@vger.kernel.org>; Sun,  6 Dec 2026 14:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD28606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so25653705e9.3
        for <sparclinux@vger.kernel.org>; Sun, 06 Dec 2026 06:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569107; x=1797173907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=sqiZCPbrY6wkTHxwadMnnfZ64s6sPHSj5Fq7OaXKpeQUvEQxjwT1Xl3rCKWoKdoxrn
         /C7e12Y0m5Td7afHrJB/nGbkatp+WNyI9do+NyDL21c7Ij0gNaf5EhZb6K7X9Cn97gbg
         vhud1F7YF5yCPE0zDiiOsKTBBiDC8rddPI/Qg3zrY1vLY9Wprw8KoL5mRpwBVy+fmZRS
         VPK6azBZCVVg/xPuGN/wR6E+VL3t5vDLtDOfeWiUyYLCqBaUPQLjwQwuL4QLJniwR0sp
         N4/cSM8iBKISmEQdphmTX8LQpe/F6l/TvS4XKnS/sz2c1E70NA912jw8LfiSmYcSX2mz
         giEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569107; x=1797173907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=FWf+lR1l8X5T/r9MyoRquUhszY4SuOw0KU+Xm4wff+iE8NE0I2p/AH/HslIeOMjH7p
         nt+fz/XyGahD4w07kmpndoUWYjSr+LegABlrMTueG308Ft5vnbZQaNK13REndpHeJbWp
         c6n4MalRbttpCbQYA0n4SZoJI1+EXqt3i1sDUQy6/tfIH/H36nBCSG5tSJg4M+FsDEZP
         a83db+amS/S+0E/hBKt4yy9ZPh9lnVNWOp6OVaSOEnsc57GfsHYzEzdFhCjKRK39IyS4
         ExeER7cFjJOxWE3YraXGUDzf/qiMeU+Z1xiy3pdRIMZe/rXhZwkR9FHTqdsPdNhpfGtj
         Grjg==
X-Forwarded-Encrypted: i=1; AL+hErHAb42TOYTIhc98xSaYvp71pr3nXoZzpPudaJIUOaZIpaXaLqvzBN7TT1US0u1rjvGpwQNyYBg/Fdxn@vger.kernel.org
X-Gm-Message-State: APuU4Z9uR9sH6Si4qtwzY76ffOjAMS6GIUHgUydsoB5wNsp9n/qBDcM1
	cSQrU1gIPL33vG71Ky185gLQu/REtQyehNkUGFCKK2DE5DbdZhY8e8Hy
X-Gm-Gg: AZFdTZf5hGmzzoLNyIFtLRUJD4uO04MkClrdfw67bNpB3P+wPcTORzDErAzLhXaobug
	GKBuv84lJ5tmiKXSQC+o7ium2Dp0AXnhmdLlpUZrT7ikLyDJj6f0cMcfU0Xbw/oZmhbW1Nsc+Ap
	glCFXSE+kNjd9RlLIN7nP7mKDDW8kuDDtW027s8mzR3s3RvZsUC+p9lELoNLf7kAfqlpdp8xyaq
	DRsOh6SsWRNtbLAU950sEt6bFRRr7kisHZje6RYSDyahXa84Yp3O0Mfn2ArBft6EHpEwVPrm9BX
	PhFW2CIJ8j6krg9GBHqzG/uE+8hjJBdrOIvm2Rpx8diSKnS88joI3ST1uwB1uw7XScnmabAUUMT
	zUynlvE2aJzwkA0IS20QuMxUmHicsr1Q3f2SDHfFLO/AE+n27Fz7Nfra/rLT89FB+yRNRFSQpJy
	iWfsdYX44o7CV3dQkrOGOrBBJkQntCCLJ55elcGAA78kvNQ+qvFNUHqMPxQ+IZSwviqT7k38XRY
	Qex4IfLOJ9SEi41y8hwaQ/PrjTKCyOk5Vr3J4StxkGzgrvNBe+R/8OK01MyRwaLs5MFblQ7Ntmr
	341ixkXYwo44MQrbrz38rGg54ZQRKNJUGTSjAekPjoq+yW2ZqQHhodzIkvzHrw5i
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bbeb879e24mr154589595e9.13.1796569106928;
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 6/8] serial: sunsab: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:43 +0300
Message-ID: <20261206145751.25751-7-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunsab.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsab.c b/drivers/tty/serial/sunsab.c
index d0a070c23704..2c01cc7aa08f 100644
--- a/drivers/tty/serial/sunsab.c
+++ b/drivers/tty/serial/sunsab.c
@@ -25,7 +25,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

