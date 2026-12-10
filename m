Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931414;
	b=eutvFe+R2iWCkRt2FWmdxRUH9chXqBDMJ4JJesDNT8PFzGGR3+yLhuJJjRsTH17V9Pdv
	 tikgqUjg5Twav/PN6xllWer8SksDEC/ukHqMNVvgQRG1YQDhYuA5MxBSvTEsb+cnWGf9p
	 VOJq9idsp+wfrTtGC0UJmRCO1y7y8yqXOEi+PqZLswvflplty7v/KyAhn6Hibv7bToyBN
	 Xjrq9qTXgxyOWCxNAut9uc04MhrDlp1hiR7DHv/eKQVRm7MX8LBDWsQSbh52b4ro42xt5
	 W8aPkGWUiwVk5ZgMk0wBI1/SiiUk1Q26igAhymppIY0hMTpg7iB3JTc9ycMhoykA3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FYuVNEcmi53oBWwuQHFf8JH+MufV+DGuYGj0Ordm6uQ=;
	b=3q0E0z8ThCbAisSWGjzbWqDW68cII6frE1+ZRCyHB6/qYcjeJ4nlC5lYJS5TFogbJr7V
	 FGRuU/+oZ8V4aDZzixm19qxAdVQnFe31jVRk8czfTtHCYr3OLtu6JSLb/1sKE+48MIrxc
	 Fggv3rbTLhQ7RNYxX+lC5X5FllCW+wRdFOeyI6qGG3VvA6LS49LrCHwTFM8OlAtFAKYZq
	 l0nl8i+/+fb4xcyag4DNqk/mSQrzkh6Bhu4QISLj1iSU8AarWTfQ7qQVkWj0LxD8xwYS9
	 pX8dxoNir5T6/lB56Qa1rquizbvvlXD6V3eHmFCm9hulcd6DcJl0pxbOObRxtuJiYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KhE/cKF3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68439606A329;
	Thu, 10 Dec 2026 19:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhE/cKF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF1D1F00A15;
	Thu, 10 Dec 2026 19:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931414;
	bh=FYuVNEcmi53oBWwuQHFf8JH+MufV+DGuYGj0Ordm6uQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KhE/cKF3Bm5syvGbTDLVx82uQGC9yxq1kc1r6Z2BvbgV36HqkERtmT7H/alHaojQf
	 NLHix5AW7fBzyg5t3kJhWrmEStxXgVEET3bPnE+vmjx+6OcKMrUUUyDRuKBtqlO8e8
	 xUpKGw58u9P7Usq3ujxw+g9/dkAPWQ5Cj0OnUwQH2Et6P11C/QKnhK8THK5j7b3K/w
	 qgTShlztjBiUEmZTeFHOlmcPs97cAYF/t+VJzkxgQRgy+Zl7je93oKa1wsZZOMsujc
	 4LQQusu0Ya70VTnlA7XCGlelYPnxP/tKTlQDzaUiUgKzWnjPs63W5HKIgUI4TuSogJ
	 N1hR8QmsdcB4g==
Message-ID: <sashiko-outbox-261934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] uapi: serial: define framed transmit message
 ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:36:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] uapi: serial: SERIAL_MSG_CAP_RS485 uses _BITUL(0) for 64-bit
  flags field
--

commit 928bbbadfa7fdaf702ff504b5af69e69069759ad
Author: James Hilliard <james.hilliard1@gmail.com>

uapi: serial: define framed transmit message ioctls

This commit adds the TIOCGSERMSGCAPS and TIOCSERWRITEMSG ioctls along with
their structures and capability flag for framed serial transmit messages.

> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc283..309a91ea73c78 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,46 @@ struct serial_iso7816 {
>  	__u32	reserved[5];
>  };
> =20
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +/* serial_ioc_message_caps.flags */
> +#define SERIAL_MSG_CAP_RS485	_BITUL(0)

[Severity: Low]
Should SERIAL_MSG_CAP_RS485 use _BITULL(0) instead of _BITUL(0)?

struct serial_ioc_message_caps.flags is __aligned_u64, while _BITUL(0)
is a 32-bit unsigned long on 32-bit architectures.  A mask like
caps.flags & ~SERIAL_MSG_CAP_RS485 zero-extends the 32-bit complement
and silently drops bits 32..63.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D1
