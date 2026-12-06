Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569105;
	b=p6GN4nxRdiiVtdLQ1AhXwK7f2sUn/vmS+xfnvKoNUTELOMJrCcwUzFrRg3mPk8ndl/uy
	 geZAEareHeEPgJVNCkNodYgadf6G9VlOC+JuDIfOnOP5GCWcAznTguxi1ZbWswHTMtXxp
	 iUYF0Fz9OH8hglBea3mKe+wpvNxJCWiEcr4rw4YIea3nMxbIlHs5kcwUlzHTK5WRQtR/C
	 BwHPxFGWYjDudv1v282b/gJJ0RGm5PkF6xk8c6wbloEpZyo3K/zW29DjxRgHz5BiZl4be
	 zwM5QUEy1/Mjdj3kaQ63FkhL6l0uwlrVA04k3MuwvkJfKYpnhl0ITAoXgy8XyZuHJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
	b=r8+D8WM6spoNU9VKp7lFYYdvhHRjo674N/VzHVFGK4CO/T4V5xIHoeguoPCF23hgWx/h
	 YLu6kX6d17c71Iw9MhZMk36Iqsb7txSE6Olfy4ffUY+hrUCAZ7l1OThOfxlR0hXtYTBkT
	 dlKrMx+zHddDmcuwSrEULpbqzRrV++gE3Kh3Z3GpOjFiw8b1giDvIrWEHxVU/UQKhleyo
	 26CujJml7YBnAC6Hmw/Zz6Bsj0mU3bd4dq4qkSWq0sO91uBGhSe0kiZszFbC5rwvzcyWy
	 vjDHmMeef4qBvDhvlYXEvk8adOOqqbzdJvAnRVha8zpRD8cFya2E9XNzxr8uMi/MoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zFbwPI/+";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0687606A330
	for <sparclinux@vger.kernel.org>; Sun,  6 Dec 2026 14:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0687606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFbwPI/+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso22905565e9.1
        for <sparclinux@vger.kernel.org>; Sun, 06 Dec 2026 06:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569103; x=1797173903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=zFbwPI/+TVPiKyCr+Hx+bU34KeatF54r1HT8heNd8HXQxq7Q65UneTW19VSwGsHCLl
         OFrcrezUaabg6cu52QfAPO5KWkdbSNwYGOHhdP/AVsy5kySBcKJ4ewlQfnDuywj3+UHN
         8lm4eYflbdtIFeD9QRTBJr1YWXKPRCBvaZbC0nXEHhgm4lJKxX7yKQPAzWG2ZLxCuDr7
         KVW/5v1hMU0EySeRBQ+/I19Fm7+PCA8U8rJB+mMDOMKT5siy+YXAcZAYP4P1SnrsBLMy
         PaY2/HOR6iLJEdBPwwSms0tOtbMGtZq21C6Y2QQbJlmXg6bslsXkdvpeVp4mbjMMeuZo
         Neew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569103; x=1797173903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=ly6a0o9BdWVsOFFMvY1sr3bosivQkgJFD3rTBoHZ8tMd8FXaT68X6/4WY/piZkbJpM
         ucP2tzXFn1Z/1hJ7+hLUiwklbidK1RJ4fbFPb2w+lcPY00qTin5l8iyoN+9w/RXRIR2+
         a9LKLD8+WMsdsqLRqnMVz2YzOiX0ZeizyhNXCRGF/+/h+YXWdkQfl0ozLYdz/4EuhK3n
         PCU8RQLPiCFSxbVt7UT06W8Nqn29xZYzT6OoJ0AKpIFgsTfG8Kf3OEiLAQeAkBme8hrt
         AOrt4OOLMlTS5XUZthgLVF5x3Cq15rQiw1e2uERGYJjfM4bkpDyEkR9bKAyCzwGFUwVE
         fYuA==
X-Forwarded-Encrypted: i=1; AL+hErEZ3Rzty3Y1/s/iSpkXdhXrlB/S5V8Fn2CCYGtoU1VDE+L3o1CiMwFW7I1qZE+Mu+naoXIeGFgm8NcF@vger.kernel.org
X-Gm-Message-State: APuU4Z+M6PzrEwPWL02fePv/vBHIOHBvsmN83sS9qzJZJDmHGfM0v0X4
	WE1gOIxvV+HtSORuWn6NPAOqE21NFimEToMObfty9EU5ZVYOS9fRS9j1
X-Gm-Gg: AZFdTZdX15KvW1TcTHFB9yQabc02QemC1G0qVbQjTP/9ypMUFl+pAhGS4GDpwG9fEzi
	8xrhH2TxYS6G2I4+5fhQIrm29elIEGtRd3tn0826Uj0fV3MCjhvTTIe9GJ8JCM2ZlG1ev4iIbae
	DxFH0d520KAWofvqU1a24NN+ZTpprTQ7fiI1f66K149i0dK5MJXANuPq4h4hHSBdUVXd3iR74iF
	+GVnfL9DUaTgCFyGeYEMyCwoiDIBY9s6pXBdQ690Wwf3sqf5CWq5FdhesBvput9xhSC7E3jLY7i
	a5n8ylOwCj8xHDvDDvaKaaEXBuGS69pZN74gJVwpIafK35wt6HQoy5t5g1Tl/JCnssXLzcZ9WBR
	yGTY1pxGtY47lUDeEK3HtT0LYYaNMKyfcsYuGSOD1diX459pTMrzfjDrq9iCeQpIJuE8qvH7U5A
	Ogae2k6ebdSeYaq9zCuOC+Q4+9pk+NzOBNakN/gyo2oHn354JNC+pBsjkWkPER1XZR+ejijBcjo
	9znX1l2s3oORtKkjEc61Tp61qg5QopBYqCjr8lCulIX2QjX8qYlhxfP+QOGeqLCzXLlIzq73rRc
	hpUfuRAi8n/xbnwIVuwQExizu+ZFuOfUjDJHFWdHrf8=
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bbeb8e95f1mr161113985e9.25.1796569103326;
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 5/8] serial: sunhv: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:42 +0300
Message-ID: <20261206145751.25751-6-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunhv.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunhv.c b/drivers/tty/serial/sunhv.c
index 35301d6d5bc6..ce5ecdcfbe52 100644
--- a/drivers/tty/serial/sunhv.c
+++ b/drivers/tty/serial/sunhv.c
@@ -9,7 +9,6 @@
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/major.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

