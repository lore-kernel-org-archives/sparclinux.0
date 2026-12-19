Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662938;
	b=jFcvQ0kcne2YK05dQdvN+6PLeTPjUIGMUunZt3ePdZl98TirGTG5579uuM2L/ob4NzpU
	 mAauZtA5wWUWcOuyxJkIGcVwbNcjCpIe5nUbMxRBmZpXeDgnxasWyWAGCnbX2uQ6G9/x+
	 oB56Lxy+CQInxIz1yK1uqX33QgQ9IciXMA2OJ12L9gs4MtUdZt+qqBdNx8EbCU+cs6qKq
	 sE37k70d6UgJWeJ1+COaUrvfy1a50WHCECobr/e3FnXFPjuq9n3Nv9x0iJJW02gXShfFI
	 p1NBaskOoQOl8sEPPs8tC7zRxWU4ntjT1VDhtPMV2y2kv1iz3ihafS7jlezo9FS6c9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662938;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9wWzBjqUOYIHaup4e0ic4dO3PfL8NuEXswiT/5tMuyc=;
	b=CeoeXNJoZJ09K4r0TpWxh92LC0H9zC4QWz3sooumwhBZO5oTnmDJvULgUmGxY+XdYy0e
	 B9CXfDdgyoI72UrSzra9AcmEdD+KdJW3bU6mZxKNzA4BZqubARzSzzB0Rt9qOrCNGz0BH
	 u8ZADgrV/MU+OXjOxsS7CK3h9TV+y5qgTw3HO+dflrOm+s+Sm5hoLXaSx1wS+uNDige9/
	 5ObNu4bHM7xsk9oatJt/5/JVQbrnhgp1scPd/F8XPW5ZNI35SphmIcpdxSI13jo58U3C4
	 lpY2z9OnYdow8i12qdDT46Q5D7vfWDvPEdkEZOVIRR4sgqln6763o5iJfPFE8BmcG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmyYmCAE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D0E606A32D;
	Sat, 19 Dec 2026 06:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmyYmCAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4B81F000D9;
	Sat, 19 Dec 2026 06:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662938;
	bh=9wWzBjqUOYIHaup4e0ic4dO3PfL8NuEXswiT/5tMuyc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mmyYmCAEpkzzcVRzGErIGoKEY/S6/UFEWfwosHRws/RkhmPZW0TdTCIvzWMI2zVzb
	 YO2rbRlWovQx4Ns194T4oRxw9jjtrzzEY8dSjmXJaka0umr8e9+Ztmm0UiP1PWqvu7
	 mpjZ85k/jkfJ/k3xZS2pko6SsO3SQCq7B3AuEYkIf5Mg+itK5VjrK3pTebsnB8T+lV
	 AFFGgrnnYcUlW/RnlbZhTiWSqevxIx5/zRby4gNlPGzhowfW5kJtSfZk1bHTOWHZXW
	 C6yauj8H7KzUIOqbf5XVoL6TQae1t0rscFYeeXPaDMZrHRyFAAe17sZQmjSjmz+5D8
	 +UBVh+K3JgDPQ==
Subject: Re: [PATCH net-next v2] net: sunqe: fix TX_BUFFS_AVAIL() wraparound
 causing DMA buffer overwrite
From: netdev-bot+sashiko@kernel.org
To: jbt24@mails.tsinghua.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 andreas@gaisler.com, sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 06:48:57 +0000
Message-ID: <179766293757.3147.14051044531537545325@kernel.org>
In-Reply-To: <20261215003634.725555-1-jbt24@mails.tsinghua.edu.cn>
References: <20261215003634.725555-1-jbt24@mails.tsinghua.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A live tx_buf[] can still be overwritten after this patch.
- [Low] v2 removed the Fixes: and Cc: stable tags and retargeted net-
  next, even though the commit message describes TX data corruption and…

--

net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing DMA buffer overwrite

This patch fixes the wrapped branch of TX_BUFFS_AVAIL() in sunqe.h. The
256-entry descriptor ring is backed by only 16 TX buffers, and the old
macro did not account for that. Once tx_new wrapped, it overestimated
free buffers by 240, so qe_start_xmit() could overwrite tx_buf[] slots
that the QEC still owned.

> Changes in v2:
> - Drop Fixes: and Cc: stable tags and target net-next.

[Severity: Low]
The commit message describes in-flight TX frames being corrupted and
later packet payload going out under an earlier frame's destination.

TX_BUFFS_AVAIL(), NEXT_TX() and TX_RING_SIZE all appear to date back to
the initial import, which would make the tag:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Was it intended that stable and backport tooling will not pick this up
without the Fixes: tag? If a maintainer asked for net-next routing,
please disregard this.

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
With this fix, qe_start_xmit() stops the queue once 15 frames are in
flight. Can the queue still be woken while the ring is full?

qe_set_multicast() is the .ndo_set_rx_mode callback, and it always ends
by waking the queue:

drivers/net/ethernet/sun/sunqe.c:qe_set_multicast() {
    ...
	/* Let us get going again. */
	netif_wake_queue(dev);
}

qe_start_xmit() copies into the buffer before it checks
TX_BUFFS_AVAIL():

drivers/net/ethernet/sun/sunqe.c:qe_start_xmit() {
    ...
	entry = qep->tx_new;

	txbuf = &qbufs->tx_buf[entry & (TX_RING_SIZE - 1)][0];
    ...
	skb_copy_from_linear_data(skb, txbuf, len);
    ...
	if (TX_BUFFS_AVAIL(qep) <= 0) {
		...
		netif_stop_queue(dev);
    ...
}

Consider this sequence while the QEC still owns every posted
descriptor:

1. qe_start_xmit() posts the 15th frame. avail == 0 and the queue
   stops.

2. An rx-mode change (multicast join/leave, promisc or allmulti) runs
   __dev_set_rx_mode()->qe_set_multicast() and wakes the queue.

3. qe_start_xmit() reclaims nothing because TXD_OWN is still set. It
   posts a 16th frame into slot (tx_old - 1) & 15 and stops the queue
   at avail == -1.

4. A second rx-mode change wakes the queue again.

5. The 17th frame uses entry tx_old + 16, whose buffer slot is
   tx_old & 15. qe_txd[tx_old] still has TXD_OWN set and points at that
   buffer, so skb_copy_from_linear_data() overwrites it.

Each further wake adds another in-flight frame. Once tx_new laps
tx_old, the ring accounting is lost completely.

Joining a multicast group with IP_ADD_MEMBERSHIP or IPV6_JOIN_GROUP
does not need any capability, so a local user can trigger these wakes.

The unconditional wake in qe_set_multicast() predates this patch.
However, the commit message says the fix keeps "in_flight <
TX_RING_SIZE across wraparound". Does that still hold when
qe_set_multicast() wakes a full queue?

Should qe_start_xmit() check for free buffers before touching
tx_buf[]? For example:

	if (TX_BUFFS_AVAIL(qep) <= 0) {
		netif_stop_queue(dev);
		spin_unlock_irq(&qep->lock);
		return NETDEV_TX_BUSY;
	}

Or should qe_set_multicast() wake the queue only when TX_BUFFS_AVAIL()
shows free buffers?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215003634.725555-1-jbt24%40mails.tsinghua.edu.cn
