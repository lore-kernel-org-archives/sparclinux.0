Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932167;
	b=begtyNiswGw5zvWibxwqBFtEVTufd4cBUt7pSw2ubk/1eGAo9mz80lcvAhFZzC6gIohp
	 YemQf3reMMeZ7Od0hYijbkrDa22fpSsBJtBzbkUcw5s5Ex4yGzE09fg7+2dRBl3MC+VJB
	 tdZfnCKh2S+p59x1kU/I2oAQUIirab4UWSfrH7yqNX4MxAdAMofFqZOEY9+RrShDb7Qd4
	 0v3QpxCcTTMg3ZWDRCDtR1ft210tO82w6vostIMavAzatdUXh6Zbg0dt8XUiBviByz3Sv
	 GtQAIUcIFPPQ8ROcgOttX/lWtppMC6yhBuZa7bni2b2DCEq3aZe+dM8uBPJS0+WvhHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C6MwXhDp80DFEm+q1HIu9jNOuy71Wwp/T7GlTQku4vk=;
	b=RA23U3Dd4M17Bqm8OPG61NYa22Hdo6NB0NN3rcflGvbvr5yQK5SEtWO+eM0CC+ZqhMxz
	 6dprhmsM76WLlIbdcUdUNHCsNpUuNdBDAm8TcpojzHTGVo2PSDOFLJI8rCxOW6eiZ73xJ
	 RwjAi5r6h8Xx6dJ5Px+DEVWBEQQ0y7UbbDJ0bcSbEScqiIF6k2uDqG+6Cw7EN7pY3RJPO
	 nlfnfM4qZSlH2Oq8XxQQjpzhtrflSds25gKyqNaey6p+tMHagOkDJtul//VqhUzB4EtmH
	 euaQE9pu5N/LPWo9I9jnqGlWuXuC2waWsPlVvbahQuOmWlm1eXCu9kvLTB2w8bfY3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/riEXFw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09C0606A680;
	Thu, 10 Dec 2026 19:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/riEXFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B801F00A10;
	Thu, 10 Dec 2026 19:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932166;
	bh=C6MwXhDp80DFEm+q1HIu9jNOuy71Wwp/T7GlTQku4vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V/riEXFw+yXr08btqe5gKM6ALSwMIr1/kFXUlPtSri5oJ9MfX3V3Ssdl6btXk21go
	 EHdMBNmxaXkmSFcMwxTGktRvmKsXPs9hBm0B/SfANYaSvcT63hv8Oj4IL8M+pNXmRB
	 n7wF9anSfJ7YAkv6kQXlo00qCE5piVaYmnz+ORYiwynK03SS19z3fKjizoITrd7Pg7
	 dvVEGFZIUihFlDINsAlm6cOwAaIN9N/hKXM2/IXhytwg5Lmkg1yyiHi/MIwcmF0tny
	 tBXxu7zS6uWn1wc0LEsVvIEThZ67QG9EuqpdIM4OP94gY8uxc2TmZmLZTk1kLT0sC1
	 sZeElax4LByOQ==
Message-ID: <sashiko-outbox-261961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] serial: 8250: transmit complete frames with DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-5-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-5-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:49:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] serial: 8250: stale callback_result on recycled DMA descriptors
  wedges TX
- [Medium] serial: 8250: tx DMA pause/resume helpers ignore
  framed_tx_running
--

commit 21c13460e95637f6ca57bf0f0bfd90b637237b77
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: transmit complete frames with DMA

This commit transmits complete framed messages in a single TX DMA
descriptor on ports using generic 8250 TX DMA, using extra mapped space
after the ordinary TTY TX FIFO and synchronizing flushed DMA before
starting a framed transfer.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 6225027ed7b43..739baa40fcde9 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h

[ ... ]

> @@ -392,7 +399,7 @@ static inline bool serial8250_tx_dma_running(struct u=
art_8250_port *p)
>  {
>  	struct uart_8250_dma *dma =3D p->dma;
> =20
> -	return dma && dma->tx_running;
> +	return dma && (dma->tx_running || dma->framed_tx_running);
>  }
> =20
>  static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)

[Severity: Medium]
Should serial8250_tx_dma_pause() and serial8250_tx_dma_resume() also check
dma->framed_tx_running (for example via !serial8250_tx_dma_running(p))?

Both helpers still return early on !dma->tx_running.  If a framed TX DMA
transfer times out in uart_framed_wait_empty(), dma->framed_tx_running
stays true while the port stays open; TIOCSSERIAL (uart_set_info()) does
not reject TTY_IO_ERROR and can reach dw8250_idle_enter().

dw8250_idle_enter() then sees serial8250_tx_dma_running() return true,
calls serial8250_tx_dma_pause() which silently no-ops, and enables
UART_MCR_LOOP and clears FIFOs while TX DMA is still feeding UART_TX,
keeping DW_UART_USR_BUSY asserted and looping framed TX bytes into RX.

[ ... ]

> diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250=
/8250_dma.c
> index 1da605cc86011..417aa788e7f6c 100644
> --- a/drivers/tty/serial/8250/8250_dma.c
> +++ b/drivers/tty/serial/8250/8250_dma.c

[ ... ]

> +int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
> +			    size_t len, ktime_t *start)
> +{

[ ... ]

> +	desc->callback_result =3D serial8250_tx_frame_complete;
> +	desc->callback_param =3D p;
> +	cookie =3D dmaengine_submit(desc);

[Severity: High]
Can mixing desc->callback_result here with desc->callback in
serial8250_tx_dma() wedge TX when a DMA driver recycles descriptors?

Slave DMA drivers such as tegra20-apb-dma (tegra_dma_desc_get()) and
at_xdmac (at_xdmac_init_used_desc()) recycle descriptors without clearing
callback_result.  In dmaengine_desc_callback_invoke(), callback_result
takes precedence over callback.

When an ordinary write() after TIOCSERWRITEMSG reuses that descriptor,
serial8250_tx_frame_complete() runs instead of __dma_tx_complete().
dma->tx_running stays stuck at 1 and uart_xmit_advance() is skipped,
wedging both ordinary and framed TX until flush or close.

Clearing desc->callback_result =3D NULL in serial8250_tx_dma() and
desc->callback =3D NULL here (or using callback_result in both paths) would
avoid the stale callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D5
