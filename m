Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440133;
	b=MCaNMCNU0TrvJ6v5WQ5F1mCConoEd9Dfn48eRFggV2E9TAviCkRNMBDPuTgL+fn8ysUu
	 RAZYrYqarxooUo6X/dvKkl8g03tUyPR3z0zkA7l6zYzdZhjKxJYEks2/8HfkhhyG7DqIA
	 aYEkUoxbK4e/GEs4XM3HbszfnTlWFuw9TqT8aQL7Awnr81Xq9CAad6DHCpyTqm1aRJJaZ
	 SmM0mc8Sbks8g+gpUYmJwRXQRbCfru7iPoOQaUMrlxO1kCkBEIYKpPTn0+9WDjzU0Dm/g
	 eAYAQSJT3+l0dioWCG8nPx16NDaoMl1g8eCSKuseC81pjidSq3xilXloTkvJbUOE5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440133;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XNL6yjrgNpTGU+HnMxwr0Sjd6ujUkIZEwbuNHQ57AKk=;
	b=IJ4mK+aE5ELF3f1Zs5KMme5SVylPyksdPbpBvLnzlWkPbpNSDnK9T6TjUgXrC6Kuz7ga
	 9Y63z6BkS17Z+Zo2hlj28R2w50O7Xexs6M14AR2DZj7eBwjJkjXYvKjWs9yW7pFd6XQ6z
	 yDzI9SugrTGMYxZXifHiLpDCXrhpPZZrmGIt7IKxBoSQOn1S18MCqK/kGVnlCwvz80iJg
	 ncxKLXsASjsniGdSHPfUn+077Ec9suQsgOOn48vcMM0yNWmXMhd4+tbHrn4uRT4PHiwqP
	 7r9GPoQ2lPYWB3y+7z6BonO3eoQYHwXQxzVxlCJ1xiePPmY+sio8njGutx9r1vbwg8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqYLRRwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A87A606A320;
	Wed, 16 Dec 2026 16:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqYLRRwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EDE91F00936;
	Wed, 16 Dec 2026 16:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440133;
	bh=XNL6yjrgNpTGU+HnMxwr0Sjd6ujUkIZEwbuNHQ57AKk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZqYLRRwd32r2D77bTKj9kqV/Kuw5d80SNoElXuWSjyqg071vGCuf27MdU25UPY9CX
	 nfgBSDrxfeq3sRk9LR6I4My9IzW1jMKppLYACr3+yziTehZrx8+p/ExD4tGA4EhJ7x
	 00l2THb6PtgPVfiy4G/FSPCoQ0/ZosFd+QNCVxPvgI29PRG5mMBxAwONkK5mSZw84D
	 qlsDC8InWHm05wzal0F1PulwKoiCEFAhYpezPmAIvMf+Kv/wop4ooZHJBrpduhAew6
	 +WTE8J8lvJCaOfrLyKKfnWf8reuOus1hhQ5dX8mfWvSfjs/LByy73qNPUUSZpIBJrm
	 3FnOe9BMpURJg==
Subject: Re: [PATCH net] net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing
 DMA buffer overwrite
From: netdev-bot+sashiko@kernel.org
To: jbt24@mails.tsinghua.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 andreas@gaisler.com, sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 16:55:32 +0000
Message-ID: <179744013201.3136.5890978672062863039@kernel.org>
In-Reply-To: <20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn>
References: <20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Live tx_buf[] slots can still be overwritten after this fix,
  because qe_set_multicast() wakes the TX queue without checking whether…

Pre-existing issues:
- [Medium] qe_tx_timeout() in drivers/net/ethernet/sun/sunqe.c ignores
  the return value of qe_init(qep, 1) (line 566) and always calls…
- [Low] Stale comment in qe_start_xmit()
  (drivers/net/ethernet/sun/sunqe.c, line 610).

--

net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing DMA buffer overwrite

This commit fixes the wrapped branch of TX_BUFFS_AVAIL() in sunqe.h. The
256-entry descriptor ring has only 16 TX buffers behind it, and the macro
now accounts for that. Before the fix, the macro overestimated free
buffers by 240 once tx_new wrapped, so qe_start_xmit() could overwrite
tx_buf[] slots the QEC still owned.

> diff --git a/drivers/net/ethernet/sun/sunqe.h b/drivers/net/ethernet/sun/sunqe.h
> index 300631e8ac0db..6e7e9dc5aa616 100644
> --- a/drivers/net/ethernet/sun/sunqe.h
> +++ b/drivers/net/ethernet/sun/sunqe.h
> @@ -299,7 +299,7 @@ struct qe_txd {
>  #define TX_BUFFS_AVAIL(qp)                                    \
>          (((qp)->tx_old <= (qp)->tx_new) ?                     \
>  	  (qp)->tx_old + (TX_RING_SIZE - 1) - (qp)->tx_new :  \
> -			    (qp)->tx_old - (qp)->tx_new - 1)
> +	  (qp)->tx_old + (TX_RING_SIZE - 1) - TX_RING_MAXSIZE - (qp)->tx_new)

[Severity: High]
The new macro arithmetic looks right. Does it fully keep in_flight below
TX_RING_SIZE, as the commit message says?

qe_start_xmit() does not check TX_BUFFS_AVAIL() before it writes into the
buffer, so a stopped queue is the only thing protecting tx_buf[]:

drivers/net/ethernet/sun/sunqe.c:qe_start_xmit() {
    ...
	qe_tx_reclaim(qep);

	len = skb->len;
	entry = qep->tx_new;

	txbuf = &qbufs->tx_buf[entry & (TX_RING_SIZE - 1)][0];
    ...
	skb_copy_from_linear_data(skb, txbuf, len);
    ...
}

qe_set_multicast() is the driver's ndo_set_rx_mode. It wakes the queue
every time and never checks TX_BUFFS_AVAIL():

drivers/net/ethernet/sun/sunqe.c:qe_set_multicast() {
	/* Lock out others. */
	netif_stop_queue(dev);
    ...
	/* Let us get going again. */
	netif_wake_queue(dev);
}

It runs under netif_addr_lock_bh() only, not under qep->lock or the TX
lock. An unprivileged user can reach it by joining or leaving a
multicast group:

IP_ADD_MEMBERSHIP
  igmp_group_added()
    ip_mc_filter_add()
      dev_mc_add()
        __dev_mc_add()
          __dev_set_rx_mode()
            qe_set_multicast()

With the patched macro, qe_start_xmit() stops the queue at 15 frames in
flight. If a multicast change wakes it, one more frame brings in_flight
to 16 and TX_BUFFS_AVAIL() drops to -1.

If a second wake comes while the ring is still full, the next frame gets
entry = tx_old + 16, so entry & 15 == tx_old & 15.

Can skb_copy_from_linear_data() then overwrite the tx_buf[] slot of
qe_txd[tx_old], which still has TXD_OWN set?

This looks like the same live buffer overwrite the commit message
describes. Could qe_start_xmit() also stop the queue and return
NETDEV_TX_BUSY when TX_BUFFS_AVAIL(qep) <= 0 under qep->lock? Another
option is to have qe_set_multicast() wake the queue only when buffers
are free.

[Severity: Medium]
This is a pre-existing issue, but qe_tx_timeout() can also wake the queue
while the ring is still full:

drivers/net/ethernet/sun/sunqe.c:qe_tx_timeout() {
    ...
	printk(KERN_ERR "%s: transmit timed out, resetting\n", dev->name);
	qe_init(qep, 1);

out:
	netif_wake_queue(dev);
}

If qe_stop() fails, qe_init() returns -EAGAIN before qe_init_rings()
runs:

drivers/net/ethernet/sun/sunqe.c:qe_init() {
    ...
	/* Shut it up. */
	if (qe_stop(qep))
		return -EAGAIN;
    ...
}

qe_stop() fails when the MACE or QEC reset bit does not clear in time.
In that case tx_old and tx_new still describe a full ring.

qe_start_xmit() has no availability check. Can each timeout with a
failed reset let one more frame in, until the write to tx_buf[entry & 15]
lands on a slot whose descriptor still has TXD_OWN set?

This only happens after a hardware reset failure. The code does not
show whether the QEC is still doing DMA at that point.

[Severity: Low]
This isn't a bug introduced by this patch, but the comment in
qe_start_xmit() doesn't match what qec_interrupt() does:

	if (TX_BUFFS_AVAIL(qep) <= 0) {
		/* Halt the net queue and enable tx interrupts.
		 * When the tx queue empties the tx irq handler
		 * will wake up the queue and return us back to
		 * the lazy tx reclaim scheme.
		 */

qec_interrupt() wakes the queue as soon as one buffer is reclaimed, not
when the ring is empty:

				if (TX_BUFFS_AVAIL(qep) > 0) {
					/* Wake net queue and return to
					 * lazy tx reclaim.
					 */
					netif_wake_queue(qep->dev);

Could the comment be updated to match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212162129.788304-1-jbt24%40mails.tsinghua.edu.cn
