Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281780;
	b=VgiVtWNxRFhwEMV+vFtDJ3+bpQWALlyjhqIXVXYoDqQ86r5iaVO18pSfVtqTvQUvZHb9
	 49XgURa8taKRB6lzY+MwHm8mo2lFqfa9WTYc09kkgy8Db8bmC4Q4x4EqW9UkgoqIejb6o
	 2JaFZ05CwIuwpp4nmjiraNRSOf09qWHlSB3XrdwDdEx2Y/8dF4kb4LnGiWuJ7ffl9qmRX
	 SRCAjmHmaz4hj/g48BQLkw0skLLWEcVRchAby88vwV/Tng42xZcVZFc3TMiEUBog9LCBN
	 wN9lweF1X68WYZ5Z3FutGlzFezMhV8RiGuxM+NpA8hC3vo21810iPDIAUCP6YLjtLkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EGfCdfXFNDu2y8+SvmQc6Cxyb4ifyJenZMknt5LGUxs=;
	b=hmIUp1axjytZZVXgvFN2cV4l2hUZpbG5XyXh3oqw3OjxwtCfuMryJ/1qIBuAZsn4sYND
	 2JlSjdl6Ex9Gl8u+zftQdBpPVXeFp/dc9wRHdYUZ3O66VJZOsj2kfYy32bC8FyMV1OXqv
	 h+5n/avsBXPvNHpgFUcO37GMzhLxGMZ8ffg/1akzIRlOJob4NlYKukOHcHcVka6fJyjWb
	 cLg0k1hqGOL5mlwyXTpRO5+WGdlolLUNMeBsEFN++iQ53IXCl83dtKWqcS38Acwlw8yHT
	 fZlUPYlAtQXaDLK0/pXZUVR4T5cQ5/95RqWr25V94jDN+fqEz37/bC6Sg+O6gCNf3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdLWUf9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8EC606A32D
	for <sparclinux@vger.kernel.org>; Thu,  3 Dec 2026 07:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdLWUf9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EFF11F0089A;
	Thu,  3 Dec 2026 07:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281780;
	bh=EGfCdfXFNDu2y8+SvmQc6Cxyb4ifyJenZMknt5LGUxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DdLWUf9UoxTRHqJIaRDW8eI1X1qPidrEIqbiw5hrWY2N1VUEdyYxfNguRCMb3nfia
	 Nhuo3NAeJkkgNUVXAA831wvuCBlN2n1yfdSGCvCc/gPb4COlkj/ozczAoWJW1bdmoM
	 YxtUPnFyJXiVGIRB57cZaqlXzhxqLKAGCgCqTrUYXj8lncFYC1nj/crQ0d10lJQmkT
	 zBiEOKpkWhj+5jXzPgqjvh3vRW79SBSHkXIcwSNres8JbcBGTW8Bd9pj1+T1boXlha
	 FpDJim2TNGCO5KXD/YVqC7AOOjloXP5UmGGovoXlv+uhD7B8H0H9gDjeAbCMfbMuWg
	 q7QyDGrgoLd1g==
Message-ID: <sashiko-outbox-247266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 1/2] af_unix: Add SO_MAX_DGRAM_QLEN for
 per-socket datagram queue length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261202-af-unix-dgram-qlen-v1-1-043723f83d6d@brar.si>
References: <20261202-af-unix-dgram-qlen-v1-0-043723f83d6d@brar.si>
 <20261202-af-unix-dgram-qlen-v1-1-043723f83d6d@brar.si>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:09:39 +0000
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] af_unix: non-atomic sk_max_ack_backlog update in
  unix_setsockopt()
--

commit 823d8b4920f03f27df72c9003c7366a3f59c5428
Author: Ishu Brar <patches@brar.si>

af_unix: Add SO_MAX_DGRAM_QLEN for per-socket datagram queue length

This commit adds the SO_MAX_DGRAM_QLEN socket option to configure the
datagram receive queue length (sk_max_ack_backlog) per AF_UNIX SOCK_DGRAM
socket and wakes waiting senders when the limit is raised.

Link: https://github.com/uapi-group/kernel-features
Link: https://github.com/systemd/systemd/issues/45144

> diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
> index 53a5553bfb667..2afa958c8e2ba 100644
> --- a/net/unix/af_unix.c
> +++ b/net/unix/af_unix.c
[ ... ]
> @@ -988,6 +990,29 @@ static int unix_setsockopt(struct socket *sock, int =
level, int optname,
>  		WRITE_ONCE(u->scm_rights_notrunc, val);
>  		break;
> =20
> +	case SO_MAX_DGRAM_QLEN: {
> +		struct net *net =3D sock_net(sk);
> +		u32 old;
> +
> +		if (sk->sk_type !=3D SOCK_DGRAM)
> +			return -ENOPROTOOPT;
> +
> +		if (val < 0)
> +			return -EINVAL;
> +
> +		if (val > READ_ONCE(net->unx.sysctl_max_dgram_qlen) &&
> +		    !sockopt_ns_capable(net->user_ns, CAP_NET_ADMIN))
> +			return -EPERM;
> +
> +		old =3D READ_ONCE(sk->sk_max_ack_backlog);
> +		WRITE_ONCE(sk->sk_max_ack_backlog, val);
> +
> +		/* Raising frees slots without a read: wake all senders. */
> +		if (val > old)
> +			wake_up_interruptible_all(&u->peer_wait);
> +		break;
> +	}
> +
>  	default:
>  		return -ENOPROTOOPT;
>  	}

[Severity: Medium]
Can concurrent SO_MAX_DGRAM_QLEN updates miss the wakeup on u->peer_wait?

unix_setsockopt() runs without holding a socket lock.  If sk_max_ack_backlog
starts at 10 with 5 datagrams queued, a lowering call can take effect
between another call's READ_ONCE() and WRITE_ONCE():

CPU0                                  CPU1
unix_setsockopt(..., val =3D 8)
  old =3D READ_ONCE(sk_max_ack_backlog)
  /* old =3D=3D 10 */
                                      unix_setsockopt(..., val =3D 2)
                                        WRITE_ONCE(sk_max_ack_backlog, 2)
                                      unix_dgram_sendmsg()
                                        /* qlen 5 > 2: sleeps on peer_wait =
*/
  WRITE_ONCE(sk_max_ack_backlog, 8)
  if (val > old) /* 8 > 10 is false */
    /* wakeup skipped */              <-- sender remains blocked

The queue limit ends at 8 with only 5 datagrams queued, leaving the sender
stalled in sendmsg() or poll() with slots available.  Using xchg() to
update sk->sk_max_ack_backlog or serializing under unix_state_lock(sk)
(as unix_listen() does) would ensure old reflects the value actually
replaced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-af-unix-dg=
ram-qlen-v1-0-043723f83d6d@brar.si?part=3D1
