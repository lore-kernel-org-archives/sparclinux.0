Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931839;
	b=SSng7davtoH2tZD4+48OE4t0sqUdUfmqhW5HxmA+4ckRimDV7cgxFhjilnP9nYBvboo4
	 LBEfmvsOJ92mJVt1/dzi/HsZFvgUKG6LTg6Ozf7/Ureir+1eDwjY2NGezQozP494jeieo
	 2iV/SVWfQDHRAOI4vCBRaQADiI/CQwd8dPUD7k1BUdH8Gq2AzFiTRFblbtKXYu3ammWQI
	 x4b7mntPBPgHkjhdQOusntr2z4mNSHaWTL9bN6D69uIG/MJmXF2iahl+53z+zm4g8LISm
	 JAKk69/Ov9bVLuw8/nYPxFIGCRjBirGM5aZ8OEd5yXz5hGSaG/Wojn+4CR0ijRe+GKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BVZMerBFOpARqNh2QZIr/M3j7K9uJw3Qqc7CqEPpM9k=;
	b=ISfgxxivFxZe6pykPx1IvkWUK8xR6k1SFDLDycwrR5UdPjBQHIwVWIKqMEsYSFaif+EJ
	 PchxRvMR6AHuZGZgpvzbc/72R1gwt2NM4kF442KQs33tTaTfK7u47xncLht8BUNFVEScG
	 j1edlE1h6vsQlrBWuJ/YOiYn7eo/eu+T7p7QwW2qKCYXtt6NNphmsfMy4su2pC2o7o9WE
	 2r9Q7V6uUf0jOSB2Qzmk1nKoeQaUq4CETTFqUkqRgEFJGh3kPXhAqp+3fP2LeL+1694+X
	 Nv2zUUkzZCuIPqn1yukWXjVLwpkeeDvZ4wRQXt9QZFbTNKKn6RCY9LTuVjLK/pysRUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giQUAoP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6737E606A32F;
	Thu, 10 Dec 2026 19:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giQUAoP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286AD1F0092B;
	Thu, 10 Dec 2026 19:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931839;
	bh=BVZMerBFOpARqNh2QZIr/M3j7K9uJw3Qqc7CqEPpM9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=giQUAoP7fZa+PD7jfJ/kn+K7xQpun9DcFAq0R5D87/RjfFJTZVL7dTeFKflliqsD8
	 XfTqxY0JZMSSPmvF+jwY//Y1hk09oKLDim/hXmQrfpw+uBkpL2rO3aDOtYBzeaC2vZ
	 zvCKamfCGc5TpxPdxfQFBUtA3YRnqfqsyACblAvxyzDFat2IDnHHkGyAkMmwnDR9CO
	 uoQTDjZCXCn63ZtA8t6xfwDVkYRVgdYnwU5fIJGbSLnw1zPOX24RCu6b8qlJY9/eYI
	 g2EbWIo0apMRy+bg7l0zPotJvCIL9ZgEDVmQAd1Rgb48CRTmfyy5e/FtsqHnisbGze
	 SD8UBQ9cnk/ZA==
Message-ID: <sashiko-outbox-261952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on
 standard ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:43:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250: early em485 destroy skips RTS release on failed
  framed TX
--

commit c9fec4d2d82a25f99f515389d8df7be4e4591991
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: enable framed transmit on standard ports

This commit opts standard DesignWare UARTs without platform quirks or
skipped autoconfiguration into framed transmit, capping framed_tx_max at
256 bytes and the port FIFO size.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index a5e893e459593..79c4cbe264ff8 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c

[ ... ]

> @@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
> =20
>  	dw8250_setup_dma_filter(p, data);
> =20
> -	if (!data->skip_autocfg)
> +	if (!data->skip_autocfg) {
>  		dw8250_setup_port(p);
> +		if (!data->pdata || !data->pdata->quirks)
> +			p->framed_tx_max =3D min(p->fifosize, DW_UART_FRAMED_TX_MAX);
> +	}

[Severity: Medium]
Can unbinding a DesignWare UART without hardware RS-485 support leave RTS
stuck asserted after a failed framed transmit?

On ports using software-emulated RS-485, a failed TIOCSERWRITEMSG leaves
port->framed_tx_failed set and RTS asserted until shutdown.  If the device
is removed before last close via dw8250_remove(),
serial8250_unregister_port() frees uart->em485 without deasserting RTS:

drivers/tty/serial/8250/8250_core.c:serial8250_unregister_port() {
	...
	scoped_guard(uart_port_lock_irqsave, &uart->port)
		serial8250_em485_destroy(uart);

	uart_remove_one_port(&serial8250_reg, &uart->port);
	...
}

When uart_remove_one_port() then triggers serial8250_do_shutdown(),
up->em485 is NULL and the framed_tx_failed call to up->rs485_stop_tx() is
skipped.  Because serial8250_set_mctrl() returns early with
SER_RS485_ENABLED set, RTS stays asserted and jams the RS-485 bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D4
