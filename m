Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932437;
	b=TFO7VG5frwwDC5G3p5xCfXjw31w00fjQDeDhG89u78wC8TkKGEhW1VpE5lN2f0BNyNST
	 +J/nC8HhmXtrfi+In2asiJkvwV15Z2NSbT4mcdTFwN4hKrC5yzBDFG0j9vCW3p4DJPO6r
	 YF8WTV7pbA4ofH5r4I7kP53gDWW5A9CaTB5PoTxXtT+WS26X0NPMCF9rnzMUs6LJiJdtG
	 dujEWwWJhtlOJTnlQTlG8y+CT078RVEBryYh/Aupxs6oixDz27kNAkHTuhV0Ruc4UPfbE
	 HQkbNf5cBr22pCgcbyrHgsK0gEBa9qhl1wznjQoikaHO4q4mxG7EYhNY5hJ1LzDsUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OS1vLoZ36mPUGLUP494Kt/9LdWL1RLCWVljUlmkmvac=;
	b=uajNIUI5Mper50AwENT0Cm9KajLAGfgs6A1xSqiBNW2XbfUTpMoizrMsV/0wnCNDRob5
	 jCpvCqs/DLVR+hvVQO8KkqoNvEqxhz7zVBBATY+VoBiSLGE+IZye92/uYpp3J96UUUpnp
	 zr0Mfr8r+87tXkFdfJHXkWeobM/s8pO/pm3I465ZCOPxRxiEKyQzWGzRUqkP3h3c9OYpS
	 3eUw0G7xbUBNdkbNLCj3D+Qv8IYX/A3nbpBDXpAJvyOQHaw33kBBnx4QTC7HXKkBGldkw
	 2bfsrp8hFVBFzPnCEA52fxC35hVK0BFgfgGmuuGkymXRENML8kuvGhSlF7YHLOAOeMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hT4CGB7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65184606A31D;
	Thu, 10 Dec 2026 19:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hT4CGB7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252F51F0092B;
	Thu, 10 Dec 2026 19:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932437;
	bh=OS1vLoZ36mPUGLUP494Kt/9LdWL1RLCWVljUlmkmvac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hT4CGB7Ye7IG3P+IxPouPUy8U+yB+c1VXugbuip76jxn2gBSOfuza+/3+SIXqEIN+
	 el88Xu4rUVYaLpkB4tOxKNQO2denhfXbAmiS1Y9KCWGX0gojgPxr79oYSVpMXm5PSw
	 35BD7LSKGYPLp3njjdnTEH51cPBEHnm5ayBxvRcGX37RXnfLA6+o5YoTrIBWFWiRQJ
	 B2hPM8LlOY2eKvm7b5jgERvoRoGqKG35I8HmgIr8ILq8eRDzI/XZexVLV7fPEJeabM
	 xXSLq27dT44LIZrlZVeCrR22ESPOsgBxK8nkL1X1PIdJL17VAUjOo84yXDI4cXJ9vg
	 lv8rhW5/gEpJA==
Message-ID: <sashiko-outbox-261968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] io_uring: allow device commands to use unbound
 workers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, sparclinux@vger.kernel.org
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-7-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-7-60c1edb6974d@gmail.com>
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
Date: Thu, 10 Dec 2026 19:53:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] io_uring: io_worker_can_run_link() bounces linked file/block
  I/O to unbound
--

commit 37e7c32ab828116aaa6c1b3cca492d511e4073a0
Author: James Hilliard <james.hilliard1@gmail.com>

io_uring: allow device commands to use unbound workers

This commit adds FOP_URING_CMD_UNBOUND so blocking uring commands on
devices can run in the unbound io-wq pool, looks up files late for
linked uring commands, and only runs linked successors inline when they
target the same io-wq worker pool.

> diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
> index 9609ae50dbd7a..717a224ec0566 100644
> --- a/io_uring/io-wq.c
> +++ b/io_uring/io-wq.c
> @@ -193,6 +193,15 @@ static inline struct io_wq_acct *io_wq_get_acct(stru=
ct io_worker *worker)
>  	return worker->acct;
>  }
> =20
> +static bool io_worker_can_run_link(struct io_worker *worker,
> +				   struct io_wq_work *work)
> +{
> +	unsigned int flags =3D atomic_read(&work->flags);
> +
> +	return !__io_wq_is_hashed(flags) &&
> +	       io_work_get_acct(worker->wq, flags) =3D=3D worker->acct;
> +}
> +
>  static void io_worker_ref_put(struct io_wq *wq)
>  {
>  	if (atomic_dec_and_test(&wq->worker_refs))
> @@ -679,9 +688,9 @@ static void io_worker_handle_work(struct io_wq_acct *=
acct,
>  			kcov_remote_stop();
>  			io_assign_current_work(worker, NULL);
> =20
> -			last =3D io_wq_put_work(work, &linked);
> +			last =3D io_wq_put_work(work, &linked, false);
>  			work =3D next_hashed;
> -			if (!work && linked && !io_wq_is_hashed(linked)) {
> +			if (!work && linked && io_worker_can_run_link(worker, linked)) {
>  				work =3D linked;
>  				linked =3D NULL;
>  			}

[ ... ]

> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index d8491f86e4808..9320d3d1d6b1e 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c

[ ... ]

> @@ -1585,7 +1601,8 @@ int io_poll_issue(struct io_kiocb *req, io_tw_token=
_t tw)
>   * hands out the next request of the link then. The caller has to make s=
ure
>   * that cancellations can find the latter before it calls io_wq_free_wor=
k().
>   */
> -bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
> +bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
> +		    bool cancel)
>  {
>  	struct io_kiocb *req =3D container_of(work, struct io_kiocb, work);
>  	struct io_kiocb *nxt =3D NULL;
> @@ -1604,6 +1621,13 @@ bool io_wq_put_work(struct io_wq_work *work, struc=
t io_wq_work **linked)
> =20
>  		mutex_lock(&ctx->uring_lock);
>  		nxt =3D io_req_find_next(req);
> +		/* A predecessor can install the command's fd or fixed file. */
> +		if (nxt && !cancel && !nxt->file && io_is_uring_cmd(nxt)) {
> +			if (io_prep_iowq_file(nxt))
> +				io_prep_async_work_file(nxt);
> +			else
> +				nxt =3D NULL;
> +		}
>  		mutex_unlock(&ctx->uring_lock);
>  	}
>  	if (nxt)

[Severity: Medium]
Does this regress linked regular-file and block-device read/write
requests by bouncing them onto the unbound worker pool?

When a link chain enters io_queue_iowq(), io_prep_async_link() runs
io_prep_async_work_file() on each successor while cur->file is still
NULL.  Because io_issue_defs[] sets unbound_nonreg_file for read and
write opcodes, they get stamped with IO_WQ_WORK_UNBOUND.

When a bounded head request such as IORING_OP_OPENAT completes via
io_req_complete_post(), io_wq_put_work() only resolves the file and
reclassifies nxt when io_is_uring_cmd(nxt) is true.  Linked reads and
writes therefore keep nxt->file NULL and retain IO_WQ_WORK_UNBOUND.

Previously, io_worker_handle_work() ran unhashed successors inline on
the bounded worker.  Now io_worker_can_run_link() rejects the pool
mismatch and bounces them via io_wq_enqueue() to the unbound pool,
bypassing bounded worker limits and adding cross-pool switch overhead.

Should io_wq_put_work() look up the file and reclassify non-splice
linked requests too, clearing IO_WQ_WORK_UNBOUND when the resolved file
is a regular file or block device?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com?part=3D7
