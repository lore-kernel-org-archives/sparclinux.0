Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895528;
	b=u7QLz9UioEdnc3orncB5Hh4cJjmPp8ZWUiEXP6fpJGBPzQyeOHCSwfLCYu4+z72PFVp0
	 KhYTABfJihgjAFgJJaD34uMz3U/Qo8/weKRgKmuOeAFzUcINd2s/NRBZ8PJVovD9u9rYa
	 05t4a1aS1W+DJtVvqJt9dzevCuKzbjAUxjKpJZ0fmXOZkytcB+LjSsfb/shV/v6BO1Jvb
	 RTVfz6mey7a4ICNwOJjGpTET5CAB/tDURzWGRP4CEBFq//Ulsdg/BJlBQAQ0L1bhJafSE
	 9YILSfwK1kb159r7/NUTM70XTHAsuTNkol59eiTJJFnvL+G2v7+jiocOmWEmI9Y/g8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895528;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=dX7m1VlvkdG4x2goPRFqYSXgdC1T3iOkL+MlOauvao0=;
	b=xDCFGni7ciaH+gY8SULUAb1WbgQb0tTwCnNFU37tkJJ/sh8JX5iKQnbSHLSLvwTBhZbZ
	 llhR25IWJI8aey1iHNwejVJLe4cCSOocUW+mrAlZt43fFO5Nmuwf/b1Lcf5y7db4SyzGJ
	 jDHIwEnc5oeuXfLk9DUMWp6yM1PTgX17ZK3oscViLjvununwfiC6Jl3p9KyRvvg3Pet8U
	 CACEM6GIudoJg8huMnWAZOly8YggpQTpGrGTXP1wKjAZfXiOcrSdYTYbWKFbj0YYhazEj
	 FMzJHw50u0BTgoGs9vC8QX0xunw8vbUnIValutyLx8n9dnQFqYJOHIgpq5x5QydePoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F+qRUhhe;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC95606A31A;
	Thu, 10 Dec 2026 09:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F+qRUhhe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dX
	7m1VlvkdG4x2goPRFqYSXgdC1T3iOkL+MlOauvao0=; b=F+qRUhheknAPcacGTT
	OWjehNJPerQ6uItsW2PeVzIwZwbQaUTEoLD6SvstqA/UKvL0i84r1phrfwzhIlyi
	+FT4BA0zA65Gg+/djNpEuM/YR04eQCrTVkQ0Dw1ZdWJgrG0lDJcJRxUiy0bnyCDT
	xSs4hwBnZos0AxncBTOgCNvJ4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDX_7wDcxpr85LuNA--.33186S2;
	Thu, 10 Dec 2026 17:38:12 +0800 (CST)
From: Jiahao Li <lijiahao1@kylinos.cn>
To: davem@davemloft.net,
	andreas@gaisler.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiahao Li <lijiahao1@kylinos.cn>
Subject: [PATCH v1] openpromfs: fix out-of-bounds read in property_show
Date: Thu, 10 Dec 2026 17:37:45 +0800
Message-Id: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDX_7wDcxpr85LuNA--.33186S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykJrW5Wr1fuF4rXFW7twb_yoW8XF18pF
	Z3KFyjgr4DCF1ktF4kZF1v93sYka92yF4DCF1kJw1UXa13Wryjqr17tryjv3WI9FW8KrWY
	vw4Y9FyxCw47CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j86pPUUUUU=
Sender: lijiahao202609@163.com
X-CM-SenderInfo: 5olmxthkdrjiiswqmqqrwthudrp/xtbC6QQ-HGsacwQ6HgAA3s

is_string() only checks that each byte within prop->length is printable
ASCII or an internal NUL; it does not require the buffer to be
NUL-terminated.  When a device tree property value is not
NUL-terminated, strlen(pval) and the following "%s" in seq_printf()
scan past the end of prop->value, leaking kernel heap data to
userspace via read() on /proc/openprom/<node>/<property> (or oopsing
if the walk crosses into an unmapped page).

Fix it by bounding the string walk: use strnlen(pval, len) instead of
strlen(), and replace "%s" with "%.*s" plus the resulting length so
that neither operation can read beyond prop->length.  NUL-terminated
properties are printed exactly as before; a non-terminated buffer is
printed up to its last byte and the loop then terminates.

Fixes: 3d824a46b721 ("[OPENPROMFS]: Rewrite using in-kernel device tree and seq_file.")
Signed-off-by: Jiahao Li <lijiahao1@kylinos.cn>
---
 fs/openpromfs/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/openpromfs/inode.c b/fs/openpromfs/inode.c
index fb8d84bdedfb..bb8b28c28425 100644
--- a/fs/openpromfs/inode.c
+++ b/fs/openpromfs/inode.c
@@ -75,9 +75,9 @@ static int property_show(struct seq_file *f, void *v)
 
 	if (is_string(pval, len)) {
 		while (len > 0) {
-			int n = strlen(pval);
+			int n = strnlen(pval, len);
 
-			seq_printf(f, "%s", (char *) pval);
+			seq_printf(f, "%.*s", n, (char *) pval);
 
 			/* Skip over the NULL byte too.  */
 			pval += n + 1;
-- 
2.25.1

