Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932308;
	b=0H2O4nPUwZIgTWdUKXnZz4DlDMSNFKouYayPUcni/BeUfvDZVHMWe7rXCtUM5wBiTtp0
	 2Dqo1NZTcDQvgqa5QnCKW6cyvyYxOp7KpEslzfflb6Sco5HzUj3tHIvkqq16lhbkFK7ZC
	 RpO5nZFoeRq7Gw+ov32/fqpH3yAMYuXifJfvNMjtczJEcZhfOnKMcUbUibJOMBXoAtpF7
	 8e5x4meV927klrSGRyi+VS0tdfs02vbWGWpYDJBMyvbco0IZfqs3EMJGPV2jLP139JK7J
	 a/+nNe9tYHk7G4njo7wNhkeVsNgFWXBFJcs6XRqlr2z0TI+v3SD4ZC72p3yPrJ2bHHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k+Y1nVxhs7uOQQrBY1beUbGaM/BnkCiIMIG2KvM7i9Q=;
	b=KxY+3NO6d6MPrcHEU3dgzf9JO2oBj5M1sMpWgwLDUH7epyS3h+e8FRPR4sulNT970EiB
	 Z6kgeflUtzrv9IOT4zmOwengdH37P5MV/GhTBhLDk9Zby00bmcRa3H3APVDbva8a2didu
	 uC/PUOaHXN/0QKgqJ40FcHB3JSbP53iH7ZIclAWNpivyL59XaEpl6db43Efw8Dl1kFN+o
	 xWRkCBgCak4rArYnZw34xiJ8Yo4wHWuKNp3Xv69pgpk59dVJJ0fntvyw26OfGnTfksoSp
	 FaqlogxVzImjipUwj61Kn8jCCVKwr2Z1bKsy7zt19s0lH+dI5/aoJjQGnhNvGD+V1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqiDKDN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABED606A31A;
	Thu, 10 Dec 2026 19:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqiDKDN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4111F00A07;
	Thu, 10 Dec 2026 19:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932308;
	bh=k+Y1nVxhs7uOQQrBY1beUbGaM/BnkCiIMIG2KvM7i9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqiDKDN3whjUVqANStkwFw4JH3hV5aQdVnjf+Ahgg1TeLxd4r4NSUgsjX4WCXMJZr
	 I8hyQwAzBaeVSVgzyMKHYZSjcF2brOIJ7F2YgKFu1gRgw3Huccx7nONlfPDrh5Ub90
	 06eHwv2KU0DCGxBejMXkQVLo0/ORalbJsxy7OX+nyay4RNFvADXR0NevTWMDUWsO6e
	 P2FxEr/B3hh1NYU+AsAIpT5BF/Z7zMPtvIo1dPcC/lczDLGddCCRyH7oyLGeay6cR/
	 zkWd8d3u3UUMtG1gTH2vM9QQytG9rVznvp62RkR+tunBw0gTas6XMDDFv/HM6AMMyR
	 LUXUxwKIS0RCw==
Message-ID: <sashiko-outbox-261964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit
 execution
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:51:47 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] serial: core: prepare_frame() runs without finish_frame()
  when RS-485 is off
- [Medium] serial: core: uart_framed_run() returns non-EIO after setting
  TTY_IO_ERROR
- [Medium] serial: core: uart_get_framed_caps() advertises caps on
  console or dead ports
- [Medium] serial: core: fixed 100 ms TEMT slack prematurely wedges
  framed TX ports
- [Medium] serial: core: concurrent write() bypasses TTY_IO_ERROR after
  framed TX failure
- [Medium] serial: core: holding TTY and port locks across framed TX
  waits
- [Low] serial: core: redundant RS-485 boundary clamp to ktime_get() in
  framed send
--

commit 0d40b1f68087f8ed47161d4a3c2070a9b2dce56c
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: add atomic framed transmit execution

This commit adds the TIOCGSERMSGCAPS and TIOCSERWRITEMSG ioctls to serial
core to execute groups of indivisible UART frames separated by wire-idle
intervals. It also adds driver hooks in struct uart_ops for framed transmit
and RS-485 direction bracketing, and exports tty_write_lock() and
tty_write_unlock().

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 98c78e2c7e875..a95b9cc0a9add 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -1057,6 +1079,577 @@ static int uart_set_info_user(struct tty_struct *=
tty, struct serial_struct *ss)

[ ... ]

> +		if (uport->ops->prepare_frame) {
> +			ret =3D uport->ops->prepare_frame(uport);
> +			if (ret)
> +				break;
> +		}

[Severity: Medium]
Can prepare_frame() run without a matching finish_frame() when RS-485 is
disabled?

uart_framed_send() calls uport->ops->prepare_frame() unconditionally, but
uart_framed_finish_frame() returns 0 without calling finish_frame() whenever
SER_RS485_ENABLED is clear. On any driver implementing both hooks, a
TIOCSERWRITEMSG call in non-RS-485 mode invokes prepare_frame() on every
transfer without ever invoking finish_frame() on completion or error
unwinding, leaving per-frame driver state unbalanced. Either gate
prepare_frame() on SER_RS485_ENABLED to match uart_framed_finish_frame(), or
call finish_frame() whenever prepare_frame() ran.

[ ... ]

> +		/* A started frame always reaches its safe boundary before return. */
> +		estimate =3D ktime_add_ns(start ?: ktime_get(), wire_ns);
> +		uart_framed_sleep_until(estimate, false);
> +		ret =3D uart_framed_wait_empty(uport,
> +					     ktime_add_ns(estimate,
> +							  UART_MSG_SLACK_NS),
> +					     UART_FRAMED_COMPLETE);
> +		if (ret) {
> +			*safe_boundary =3D false;
> +			break;
> +		}

[Severity: Medium]
Can this fixed 100 ms TEMT slack prematurely time out valid framed transfers
and wedge the port?

uart_framed_send() ignores the caller's deadline here and waits only
estimate + UART_MSG_SLACK_NS. uart_framed_preflight() does not reject
UPF_SPD_CUST (where uport->frame_time is derived from nominal 38400 baud
instead of custom_divisor), and even with BOTHER integer-divisor rounding on
a long 4 KiB DMA frame, actual wire time can exceed estimate + 100 ms while
deadline still has time left. Timing out sets *safe_boundary =3D false, ski=
ps
uart_framed_finish_frame() (leaving RS-485 direction asserted), and retains
TX ownership with TTY_IO_ERROR until close and reopen. Should the completion
wait respect the remaining deadline (or scale slack with wire_ns) and reject
UPF_SPD_CUST in uart_framed_preflight()?

[ ... ]

> +		if (uport->rs485.flags & SER_RS485_ENABLED)
> +			boundary =3D max(boundary, ktime_get());
> +		uart_framed_sleep_until(boundary, false);

[Severity: Low]
Is clamping boundary to ktime_get() here redundant?

uart_framed_sleep_until() returns 0 immediately when expires <=3D ktime_get=
(),
so raising boundary to ktime_get() has no effect apart from an extra
ktime_get() call on every RS-485 frame.

[ ... ]

> +static int uart_get_framed_caps(struct tty_struct *tty, void __user *use=
r)
> +{

[ ... ]

> +	scoped_guard(mutex, &state->port.mutex) {
> +		uport =3D uart_port_check(state);
> +		if (!uport || tty_io_error(tty))
> +			return -EIO;
> +		scoped_guard(uart_port_lock_irqsave, uport)
> +			caps.max_frame_bytes =3D uart_framed_limit(uport);
> +		if (!caps.max_frame_bytes)
> +			return -EOPNOTSUPP;

[Severity: Medium]
Should uart_get_framed_caps() reject registered console ports and
uninitialized, suspended, or dead ports to match uart_framed_preflight()?

On a registered serial console, TIOCGSERMSGCAPS reports non-zero
max_frame_bytes even though TIOCSERWRITEMSG unconditionally fails with
-EOPNOTSUPP, breaking applications that probe capabilities to decide whether
to use framed transmit. It also omits the tty_port_initialized(), port_dev,
suspended, and UPF_DEAD checks from uart_framed_preflight().

[ ... ]

> +static int uart_framed_run(struct tty_struct *tty,
> +			   struct uart_framed_message *message)
> +{
> +	struct uart_state *state =3D tty->driver_data;
> +	struct uart_port *uport;
> +	int ret;
> +
> +	ACQUIRE(rwsem_read_intr, termios)(&tty->termios_rwsem);
> +	if (ACQUIRE_ERR(rwsem_read_intr, &termios))
> +		return -ERESTARTSYS;
> +	ACQUIRE(mutex_intr, port_lock)(&state->port.mutex);
> +	if (ACQUIRE_ERR(mutex_intr, &port_lock))
> +		return -ERESTARTSYS;

[Severity: Medium]
Does holding tty->termios_rwsem and state->port.mutex across the entire
uart_framed_execute() wait stall RX, hangup, and port removal for up to
~2.1 s?

While tty->termios_rwsem is held for reading, any queued writer such as
TIOCINQ or TCSETS stalls n_tty_receive_buf_common() under rwsem writer
fairness, risking flip-buffer overflow on high-baud full-duplex ports.
Holding state->port.mutex also blocks uart_hangup() on system_wq,
uart_suspend_port(), and serial_core_unregister_port() (which holds global
port_mutex across serial_core_remove_one_port()).

In addition, uart_framed_write() acquires tty->ldisc_sem before blocking on
tty_write_lock() without checking TTY_HUPPING, TTY_LDISC_CHANGING, or
tty_hung_up_p(). Stacking multiple callers causes tty_set_ldisc() to fail
with -EBUSY after 5 * HZ and delays tty_ldisc_hangup() while queued callers
keep transmitting sequentially across hangup.

[ ... ]

> +	ret =3D uart_framed_execute(uport, message);
> +	if (READ_ONCE(uport->framed_tx_failed))
> +		set_bit(TTY_IO_ERROR, &tty->flags);
> +	return ret;
> +}

[Severity: Medium]
Should uart_framed_run() return -EIO when uport->framed_tx_failed is set?

When uart_framed_wait_empty(..., UART_FRAMED_COMPLETE) times out after
write_frame() (or uart_framed_finish_frame() returns a non-EIO error),
TTY_IO_ERROR is set and TX ownership is retained until close and reopen, but
ret is returned unchanged (-ETIMEDOUT or the hook error) rather than -EIO as
stated in the commit message. If that happens on the first transfer
(completed_transfers =3D=3D 0), userspace cannot distinguish a clean
pre-submission timeout from an unrecoverable failure that poisoned the TTY.

> +static int uart_framed_write(struct tty_struct *tty,
> +			     struct uart_framed_message *message)
> +{
> +	struct tty_ldisc *ld;
> +	int ret;
> +
> +	ld =3D tty_ldisc_ref_wait(tty);
> +	if (!ld)
> +		return -EIO;
> +	if (ld->ops->num !=3D N_TTY) {
> +		tty_ldisc_deref(ld);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	ret =3D tty_write_lock(tty, false);
> +	if (!ret) {
> +		ret =3D uart_framed_run(tty, message);
> +		tty_write_unlock(tty);
> +	}
> +	tty_ldisc_deref(ld);
> +
> +	return ret;
> +}

[Severity: Medium]
Can a concurrent write() blocked on tty_write_lock() bypass TTY_IO_ERROR
after a framed TX failure?

CPU0                              CPU1
uart_framed_write()
  tty_write_lock(tty, false)
  uart_framed_run()
                                  file_tty_write()
                                    tty_io_error(tty) -> false
                                    iterate_tty_write()
                                      tty_write_lock()  [blocks]
    uart_framed_execute() fails
    uport->framed_tx_failed =3D true
    set_bit(TTY_IO_ERROR, ...)
  tty_write_unlock(tty)
                                      ... -> n_tty_write()
                                        uart_write()  <-- enqueues into
                                                          stopped port

Neither iterate_tty_write(), n_tty_write(), nor uart_write()/uart_put_char()
re-checks tty_io_error(tty) or port->framed_tx_failed, while
framed_tx_active remains true so __uart_start() is a no-op. A write that
fits in xmit_fifo falsely reports success and is silently lost, and a larger
blocking write sleeps indefinitely in wait_woken() while holding
tty->atomic_write_lock because no TX interrupt will ever drain xmit_fifo.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D2
