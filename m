Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295017;
	b=UFkS9KfqQGTGC16ONHS2DBPCmKdeRfBuxYs5yIkFO1w0yDkNzGaRuqSQ8YLQ2rOHPhTz
	 XJ86mpFnZNeZtyowtCE5f6HVFBjSdX87nGYqt44CegEAWYYvIWctLzcvugZKFu6x2DBmz
	 1JxVvdpNAg2absWSnWRv8kM6Aay1ajzBzH9IzIRA5OWxxiTNU2Xng7D4WxRFGMDeJ3YJE
	 r6e2W4TEYIcIeSIQtV/1EP/e6Q07pm1bankDxvRbDVNKRhYm3MPNBtMkfhZvqhTRX9l/U
	 luV+oGMQ891X6C5VTLcJPyWHne52+lNTZkMoD/dneHgVs5QnURPAO9XjQj3/l6ZspMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295017;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/QuRBKJZzdp4sOL60ybTf2vEWCG6Caw0o0FXot6DrOI=;
	b=M71c/I1f16E2DdvGnkZAGWrMj1GscHj5XSIeCAHMzyIcw3yOXRvtOEggqP9498Qx8yhL
	 2lrdRR159LSpqgiCUd0b9zzyXvB0W6Jei83HFFnEi8rbApSIA2O7PZDfMuK3z6vWA1WZ9
	 J5xO4f+1Nl2pioEsuGBGNK3t5Thj+9wpjtW8AjxNbw2Ddd+eRrzw8bV8DeLGA24hx8kpr
	 XcQjtdY2RphWIwfG5Hcy7trGpQt6kwegGrBKc/LuzdMu8tzI0wfcVmFH2h2ewszuDlZ4T
	 dBbUaG70PN3xwh8bZkP/bc5/JY23nJ8beT6DX9q7UcCquYSMZabIAU/29e7HuxeUiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WhoIfAbG;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12DC8606A31D;
	Tue, 15 Dec 2026 00:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WhoIfAbG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=/QuRB
	KJZzdp4sOL60ybTf2vEWCG6Caw0o0FXot6DrOI=; b=WhoIfAbGSgodTBTF8ZJ5j
	jAShcN6/qgwoFRsGY110dTvDDBRQweQGZ6iro6h4ZEfJCv4yEY05RJywAOIxClxp
	ZreezdrVxPpZeROSjtmx5NXVj1V5XJ022y/PDYMcr3a+55Y9lgPAq75OLXsy57Qo
	jYc52h5vk4ct/kI/K+DZLk=
Received: from jbt.. (unknown [59.66.223.33])
	by web2 (Coremail) with SMTP id yQQGZQA3YWWTiyBr87SvAQ--.38000S2;
	Tue, 15 Dec 2026 08:36:41 +0800 (CST)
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
Subject: [PATCH net-next v2] net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing DMA buffer overwrite
Date: Tue, 15 Dec 2026 08:36:34 +0800
Message-ID: <20261215003634.725555-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQA3YWWTiyBr87SvAQ--.38000S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWr17uF1kuw13Kw4rAFy8uFg_yoW5Cw18pa
	yYqayFvws3JryUKan5Aw48CFy3Zan7t34UWF48t34Fvr1fJF18ZF17KrW5KFnrZr48Wa4Y
	9F40v398C3WDA37anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2kKe7AKxVWUXVWUAwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0
	x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	WUtVW8ZwCY02Avz4vE14v_twCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU
	0xZFpf9x0JU2385UUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQEBDGsfrIni+wADsG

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

Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Changes in v2:
- Drop Fixes: and Cc: stable tags and target net-next.
- No code changes.

v1: https://lore.kernel.org/netdev/20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn/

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

