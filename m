Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092518;
	b=p4VqYJ4mGWFu5bNU+4XpyFjNwyiUKM9ujjXTbpzIoPGJ7J0VjRWQIPBVb7AFavN2/K6z
	 MMcNHUck1T2wwzHrfNY9J5J2jkRHori/bHtvda2kuaOLox7A/bcIwFfMn014GUWZZ7GRy
	 yDyIXG7q92R58tOBnDFkJSgbFHKO8Jw1FJzY5041xHJfpEvYsTj84GOlYp8PVuvJLr6H1
	 INgtjOb3mJEltoy54FSmPPpiJFejTDZToQhlNYcOTyVC8QMquaSu9zMee0HhE8ZnOy9cr
	 OWgPsXN2fW8mAsQDb5ewwdnGyZ2g+8ULktg1MrtE4Q81DTBPmtfpquxzCCYCsdEb3zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092518;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+pL3DFJNYiiGwpjcocpHzWuVJJX17NYvZRO8HKuobGE=;
	b=HI/s4zNYziQ70XmM7Bh/+W/XaJJk1uiYZ0Yr5sT9DZFtBfJ7OWXHAbC9LMb+uct45DHC
	 UIplo+2WCZ1RJ9/jJfsI8Lu7CcPobBayQhBaQlfTH966XSbeEwhA8Y2AmiMkqEVbmDJ5Q
	 2z9bW09vUP3Vkdqmq7hEtKEJBmXcENiAQ0EbJb6wszgdCyODSsL8I/TiMPkqHwf+jnSyR
	 GrdiaNZztUgIw9RZzChGq9aOp47eaBTANbdPQesrQsWLfMrVqdtQqdUt9u0sxmqLRnQx7
	 xPPQN99RJ/JYn3UNpM6DS7gqEOoOP9G/LZsjt5GlZxmEhMKcw7DZOUwResKk9i39z8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PaHPSbh8;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 237FD606A31A;
	Sat, 12 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PaHPSbh8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=+pL3D
	FJNYiiGwpjcocpHzWuVJJX17NYvZRO8HKuobGE=; b=PaHPSbh85JbnRxsVfzMDL
	76VVUfXxG+K5SkQWbIi/auaO1Dvhw/bt/MSaDQ4jidMY7lp2Z4s33U5/AXgxHyoD
	7m0fwRjOjQpts1j9EE1ll2kAl4q/1HCo44DLy4kIMvcKbCuisbOKIa+Wnw1wtcuS
	5fgbqgI633AUCeww2DQUhM=
Received: from jbt.. (unknown [59.66.219.171])
	by web1 (Coremail) with SMTP id yAQGZQAnnj6KdB1rz+tuAw--.5675S2;
	Sun, 13 Dec 2026 00:21:35 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net] net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing DMA buffer overwrite
Date: Sun, 13 Dec 2026 00:21:29 +0800
Message-ID: <20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:yAQGZQAnnj6KdB1rz+tuAw--.5675S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWr17uF1kuw13Kw4rAFy8uFg_yoW5Aw13pa
	yYqayFvws3XrWUKan7Jw48CFy3Zan7t3yUWF48t34Fvr1fJr1UuF17KrW3KFnrAr48Wa4Y
	9r4jv398C3WDA37anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	0_Gr1UM2kKe7AKxVWUXVWUAwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0
	x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	WUtVW8ZwCY02Avz4vE14v_JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x0JUeyIUUUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQATDGsceZqxFgACsv

In sunqe, the hardware TX descriptor ring has TX_RING_MAXSIZE (256)
entries indexed modulo 256 via NEXT_TX(), while only TX_RING_SIZE (16)
TX packet buffers (tx_buf[]) are allocated and indexed via
entry & (TX_RING_SIZE - 1). In TX_BUFFS_AVAIL(), the wrapped branch
(tx_old > tx_new) computes tx_old - tx_new - 1, which assumes
TX_RING_MAXSIZE == TX_RING_SIZE and overestimates free buffers by 240.

Once tx_new wraps past 255 with tx_old > tx_new (e.g., tx_old = 250,
tx_new = 9 with 15 descriptors in flight), TX_BUFFS_AVAIL() returns
240 instead of 0. qe_start_xmit() fails to stop the queue and unmask
TX interrupts; subsequent packets alias entry & 15 and
skb_copy_from_linear_data() races with QEC DMA on live tx_buf[] slots
(TXD_OWN set), silently corrupting in-flight frames and potentially
leaking later packet payload onto the wire under an earlier frame's
destination (e.g., entry 10 overwrites tx_buf[10] while qe_txd[250]
is still in flight). The queue is not stopped until 255 descriptors
are in flight; reclaiming even one descriptor then causes
qec_interrupt() to wake the still-full queue and qe_tx_timeout() to
skip the qe_init() reset on a TX hang.

Fix the wrapped branch to subtract TX_RING_MAXSIZE and add
(TX_RING_SIZE - 1), keeping signed arithmetic and preserving
in_flight < TX_RING_SIZE across wraparound.

Found by a formal verification tool under development and confirmed by
code inspection. Validated against unmodified sunqe.c/sunqe.h via an
out-of-tree ARCH=um KUnit test with minimal SBus register shims
reproducing the wraparound overwrite, premature queue wakeup, and
skipped timeout reset. Built sunqe.o with W=1 for ARCH=sparc and
ARCH=sparc64 (CONFIG_SUNQE=m) using GCC 13.3 without warnings; no
physical SPARC SBus hardware is available for runtime testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Checked sibling drivers in drivers/net/ethernet/sun/ (sunbmac, sunhme,
sungem, cassini): all wrap TX descriptor indices modulo their TX
buffer/skb ring size, so none have this mismatch.

AI tools assisted in writing the local KUnit reproducer and
polishing the English commit message; I verified the bug, the
fix, and all test builds myself.

 drivers/net/ethernet/sun/sunqe.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sun/sunqe.h b/drivers/net/ethernet/sun/sunqe.h
index 300631e8ac..6e7e9dc5aa 100644
--- a/drivers/net/ethernet/sun/sunqe.h
+++ b/drivers/net/ethernet/sun/sunqe.h
@@ -299,7 +299,7 @@ struct qe_txd {
 #define TX_BUFFS_AVAIL(qp)                                    \
         (((qp)->tx_old <= (qp)->tx_new) ?                     \
 	  (qp)->tx_old + (TX_RING_SIZE - 1) - (qp)->tx_new :  \
-			    (qp)->tx_old - (qp)->tx_new - 1)
+	  (qp)->tx_old + (TX_RING_SIZE - 1) - TX_RING_MAXSIZE - (qp)->tx_new)
 
 struct qe_init_block {
 	struct qe_rxd qe_rxd[RX_RING_MAXSIZE];
-- 
2.43.0

