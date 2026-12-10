Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=Zp+wjVvTTtI9lRVTb9AMT/dqichuPnJHmr+8YMBLz+hyT/GthEb7fHU5wDoxxjt5+RnB
	 jiNyngzNwuPzA9/QleZKEartSEab11FLjtMktPbtm4VX7ZIJGCLMJXr+PO0jlx2F+hV0i
	 GwgEhz50W6GZfvbFskNrMxg9EneAi+o0n00CzI5VEgXvohh54DwPXRV6bZGyIMLyTB2UR
	 cKEq3OaoQoHLCXPmBnYK5jCQsO3xRNA9jVOmrIUP+j+mwnY2yLmD7Y1iPVF6TFx1RW/n1
	 XAYmnyIH3gLpQKiAx2/tAjGHpqOMsDMOiH77aCPOPpmLj3DWupyhLG6M83aLmOAENqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=IWVdV+HwIICriejMsmXiOJDgrfumY8GdNp65RgokXSUdpQg8uEcqNmKa6W/D8fRFfrrN
	 xYg6Y/0Z8z74pTCuWyz4eBQvX1tqSyxE0GwOGvunMS7h34VKTLE7Fd2KozKea0+/Chzx4
	 ZxhX8CvPEfBz8zQJz4RaQCDtr3Fr9/8XGQywtf+TV52iMtCpq8NpX6eMgx1yHm4sV8rGP
	 4+SKnHjpaGeX7XaKfz7WjCdFW1iS7hCM6bsotrvUVCmW2KHyCUt9flEMg+vMZkX6csDjh
	 DTevn3GKdgb1DK15JCUOiRLgcdI8iFzHm/UaKw/5phDZU0VHHka+Xb1Fkas8XV4OvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFAA60A262E
	for <sparclinux@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFAA60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4d02cee5554so4211fac.3
        for <sparclinux@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=nV5KTvVdA9ufOokhkd0H8crcLkBQmysy2tBnRMSqYdtPNw5NoMW8zo8bBvo8VUEymr
         nbhUHV482e/xm8mUgwCGfKnMkLz4rGYUAY8axpFwSZaj7BWxF1vE2NodOvbemIQwvdfs
         Ix+dzaOc+/um9G/kQoABeLOZ9eu9CVPqvM9g5kr2b8z7ADA+XDyLD21J5NUliEi+IE6F
         VmcTBHVn8m3zdx3XMkDA7HkgYzZtc7bN/fERZeDhrZUCCjTqJxlvqZoJivlvVex7YEro
         jabAZh0Da9YuZyLDPSYL8Wy60PtgeiYso45nRNrxcPsiW8QVGu9eBRmJQ0zicYw09GkB
         l5Fw==
X-Forwarded-Encrypted: i=1; AL+hErGItPmNU35UlnVGWsDTYu0byy+O+Am4Tr8V47WH8vgUgpzdHmJDfa4wzZjXRu3uaLFJcybpa6coskZc@vger.kernel.org
X-Gm-Message-State: APuU4Z/czLuR3yPGknQx8kWcZSLcx97MV0YlP94QVvDzTIjWi53AhNyH
	g7j87F3zyH8SDW7LkgoplOnp+Vnxb9PnRTOyf9gBs1U2qRE7YPM6R6gg
X-Gm-Gg: AZFdTZcrHN99Z1ICst7jLl8t3t2KrTOGN4CFzD1W/2d3cxZRgdPvj9PF99yfrh9c2fS
	WCkJ6OaCupTwAhoxdeJbuLcuyMfPJ/pAn9LraKQMgVJUldCo85c9jOKmv0WyZwiwRGJZBOKp1sL
	6d1yEZN/kBZbQembG1jZFPgQYJgxDkibC6cP2F+9Ll9KontyKg9t1QpWXWikMWTIQ0H80Hy688s
	fpFcicYEX3oL1pZDj7PAYSselhY5ZOMfnT8JE0G0gg3vIolMfrOC+3raMYA+8D3hgGbBc9lok8p
	7jsDV/+eypwtyRkuJ9RCPNE2bNz+JLjyocWyQyBBIuOuyBjih2dHQuHimVnGpVA7rRlhq6HA56H
	IPHDjofq2G1BCoehlSrvBKgp5PGw03iRwpXImMpl6Svz/Yzk0vdHQV12ehnz/wQ3EGf+0Cbpw/V
	BKw8hV68MgwvEHIocb0dUnl9xtTfJzRfTAQXhtKZ8J7bW3exU5V2cWwJmf3SKmUwgyu0jkLjkey
	BmRMNPP9dFHf4679UjCC/9636LpkVl9+V1RJtNNtz4P7jtkvfqk3+NcTb7jhPjMvkCWnX3c0EcR
	5hnkExDwSORu2sZuKIJM0LjJdCKIt182FUJs+tzJagtYiiB62hn2CtSmpSpAkyXbZ6faKBfCd0Y
	3QIDgYM6bUZZGXxsBbc92FVAfTVr5jjP2FUOJUzxnWR7hkU9VK3ZH0sBoK6zcCvr2mf/GUDzp6K
	5sscpMo6dLQmMRKDyrO11JOt6N146w3DXt2xg7s5VvXn77AAd5tlbABx1CQQu2oLpifkiCzE1yc
	xCjXQ==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

