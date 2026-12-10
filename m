Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932319;
	b=eOrZxIWL++6ocxRsMqQDTP0xxBSlaYoAv1Hn0tr/t+SoXc4jCma5+v4v4htXcn16dMH6
	 aYeH1nlU98dpvOKOWTO+1SFsn99Ac7/zShD8tSKMM4ELWDmnXY9kLlAGP8HsOQCx3Uxw7
	 7BIRr+3O2KMJs/4j8IehRl5ku/dWbDB33NNFLPZY6pbaQPFgkpQA7sJrCTKMsuio6m/e5
	 iHRUWU10bS8wLcEOZCuHpMgcZGllyF42P5D1nwQWmNxKqIEmu9AfiCRp+5kTSuweGoCMl
	 bpDYzmEgCCvQk/ZxzpqAbu+agAjZWMc4OHMdEYNVs0CsNDpCqvUlN7RvzGVfN3mGfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fb982smkZijwiXeEQmoSsJTgPlTUkjJyXRqGY00LygY=;
	b=T920nxoCPf94LGNBznw5NUBdaqKF+HtEbC8aAUpVSfk0QyFGhuJWOsb7KYf5O4ctMG3B
	 pvXcyQ5Zk3Ae4XcfWPwLr7yvl/VcTubIWqAfT9eo2mPwj1B2T2od2XABvlIHi/5s+fxD5
	 dL+3wGoidBrLYrULVCrjpvyFOJiTXyj+FHVmLETOzDQMgcEtSp15BoL2MlBUW2XFzgj/G
	 KhkszSkhAJbWnXhrQycJUaZneAHyCvbJ9mNiXiwYAlFK7DHyGxjPgrqdTKL3YU4E+QRFw
	 mRMnQHtBR0XIVUUunNk9OYcgGvAKUZ8VoGDBpAv2wDxlQr5v6JeRRLO1NuPqdmqdLOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2K88Are;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42379606A31A;
	Thu, 10 Dec 2026 19:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2K88Are
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD711F00A04;
	Thu, 10 Dec 2026 19:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932318;
	bh=fb982smkZijwiXeEQmoSsJTgPlTUkjJyXRqGY00LygY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2K88Are3FJ2zDQw6CVjr9kfRyoNZAVmJcvMzg6teNLw93TGP9qIix7fivkWqs/TF
	 PP73iLfJoMEgd8vbcuu5Uyv5NygCzsJ+k2z0L7ZDEvn/myEYnmp1NBmiVnPG7D7M/p
	 PtaXW40s7u/R4Ojm1bkBbqAOsMOWmzCt6o0hgzHMjNIiU/LumwJLuuUiiAqVPDlRJc
	 Ur0loW8n6SQvuHzrvBD7vl8ybA5t3X+p5ALFjrjMh5tw7IgH8PEKsJZlovLF1wW5je
	 Tg4TNLW0Kjb5NOYL/v8Kzun2DAV3hptoVn8zXJeumM4Bsj5E6LIhHdfcBLPreWObhA
	 VfQhfUJ8loSGg==
Message-ID: <sashiko-outbox-261965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] serial: 8250: implement contiguous framed
 transmit
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-3-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-3-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:51:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: 8250: em485 destroyed before shutdown skips
  framed_tx_failed RTS stop
- [Medium] serial: 8250: RX FIFO error ISR flushes TX FIFO during framed
  transmit
--

commit d2b4d5c54224dc29d5504cbb39cd092b920e3a23
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250: implement contiguous framed transmit

This commit implements contiguous framed transmit operations for 8250
ports, guarding ordinary TX paths and backup polling while framed TX is
active and serializing port unregistration against framed writes.

> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/825=
0/8250_core.c
> index f79306d2f5581..2eba25e02603e 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c

[ ... ]

> @@ -941,10 +954,14 @@ void serial8250_unregister_port(struct uart_8250_po=
rt *uart)
>  {
>  	guard(mutex)(&serial_mutex);
> =20
> -	if (uart->em485) {
> -		guard(uart_port_lock_irqsave)(&uart->port);
> -		serial8250_em485_destroy(uart);
> +	/* Finish any framed message before removing its direction control. */
> +	if (uart->port.state) {
> +		guard(mutex)(&uart->port.state->port.mutex);
> +		scoped_guard(uart_port_lock_irqsave, &uart->port)
> +			uart->port.framed_tx_max =3D 0;
>  	}
> +	scoped_guard(uart_port_lock_irqsave, &uart->port)
> +		serial8250_em485_destroy(uart);
> =20
>  	uart_remove_one_port(&serial8250_reg, &uart->port);
>  	uart->gpios =3D NULL;

[Severity: Medium]
Can calling serial8250_em485_destroy() before uart_remove_one_port()
leave RTS stuck asserted after a failed framed transmit?

If a framed write times out while the tty is still open,
port->framed_tx_failed is set with RTS still asserted.  Unregistering
the port before close calls serial8250_em485_destroy(), freeing
uart->em485 and setting it to NULL without calling rs485_stop_tx().

When uart_remove_one_port() then runs serial8250_do_shutdown(),
serial8250_set_mctrl() returns early because SER_RS485_ENABLED is set,
and the framed_tx_failed check sees up->em485 =3D=3D NULL and skips
rs485_stop_tx(), leaving RTS stuck driving the RS-485 bus.

Stopping TX before destroying em485, or destroying em485 after
uart_remove_one_port(), would avoid this.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 462441237a90b..5ea4384824714 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c

[ ... ]

> +static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
> +				  size_t len, ktime_t *start)
> +{
> +	struct uart_8250_port *up =3D up_to_u8250p(port);
> +	unsigned int limit =3D serial8250_frame_limit(port);
> +	size_t i;
> +
> +	if (!limit)
> +		return -EOPNOTSUPP;
> +	if (!len || len > limit)
> +		return -EMSGSIZE;
> +	if (port->x_char || !uart_lsr_tx_empty(serial_lsr_in(up)))
> +		return -EBUSY;
> +
> +	serial_out(up, UART_TX, buf[0]);
> +	*start =3D ktime_get();
> +	for (i =3D 1; i < len; i++)
> +		serial_out(up, UART_TX, buf[i]);
> +	port->icount.tx +=3D len;
> +
> +	return 0;
> +}

[Severity: Medium]
Can an RX FIFO error interrupt flush the TX FIFO while a framed write is
in flight?

After serial8250_write_frame() loads the TX FIFO and returns, the caller
waits for TEMT with port->framed_tx_active set while RX interrupts
remain enabled.  If an IRQ observes !(status & UART_LSR_DR) && (status &
UART_LSR_FIFOE):

drivers/tty/serial/8250/8250_port.c:serial8250_handle_irq_locked() {
    ...
	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
		serial8250_clear_and_reinit_fifos(up);
    ...
}

serial8250_clear_and_reinit_fifos() calls serial8250_clear_fifos(),
which writes UART_FCR_CLEAR_XMIT and clears UART_FCR.  That discards the
unsent framed bytes from the TX FIFO, silently truncating the frame and
causing uart_framed_wait_empty() to report premature completion.

Clearing only UART_FCR_CLEAR_RCVR when port->framed_tx_active is set
would preserve the in-flight TX FIFO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D3
