Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200364;
	b=Tn6yEbU2/sMSVRXOfsqp6mJbn4OMsWaKTgfIFssnGKNRv+W+Pnj3PjaWRStJ4vrXpThm
	 QhEcDeV6NHUtUklbcivHZVE2yBAGdegWPQ2I4iqyi2eD5K67MuKQo/k4nh/92SGTt8X5F
	 7CbGPAa1GnWoi+2qsrVYRe069BC7yM0UatjleGp2T2CMkwKLccD2cmtZiCyOKQmcqNZAd
	 ebUtWBI3SFNt2L/YQ/RD4yPonmsp39ghDInL9z7f5yC3ZI/1Qevb4j3n7H6xOL8mzpaLd
	 TWmxcHxJYfdU7iY7KzSQkrzbTqWoYAEE21ngXzq+EMuZLNLkPCp4dcpxnWVLqmaCAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200364;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=vIQX+2dJqXstN/jJofeQwtpBWb8BFIY3JXLWXb4cA5s=;
	b=B3sumCpqOJeQsPf6Zhle/n+lN5d+7Qk+OnMeJaGZ/mwj3ETGMzuoISKka6d+CeqvgHBi
	 sv2Ya4PGHS19ujroTcM1ouZ2QXqjKilp/aVe8/OLSJ5EnBgZNx8AiehQi2Hxq5gjdt5ZW
	 T9JVJXlJRXYMhGvelJEEnsu/G4kKLtIAGeUcmdYhk1+5GoARXnd4yjxd+y+uDepxxopfs
	 DghUddWOc3yJF+wYwnZCRn7wtMBEhRAUrRxvvD0dklAYZ7Fdh8YCG04KwWEebOLp0fY7C
	 l5Ss3gym9iUpV1tbrENCPRTXEyTywJQC1NoOM9Jo9t4W2lOw2FYWpqj/rF5qCDBVDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VlApEkTu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z5rTajmt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VlApEkTu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z5rTajmt;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8494F606A31A;
	Wed,  2 Dec 2026 08:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8494F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VlApEkTu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z5rTajmt;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VlApEkTu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z5rTajmt
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8F10A222D6;
	Wed,  2 Dec 2026 08:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200361; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vIQX+2dJqXstN/jJofeQwtpBWb8BFIY3JXLWXb4cA5s=;
	b=VlApEkTuKxXVL9/hV2g/ZHyvUIhOi3tUAxvyn5if8VcR9N+nXdfmD4/0P8ivk2zal3mVHA
	SAAHn8uQbgfF3Y65ns380Wxt+o/X+C4nE+BDxJdROgi+sOyb4MhoP9V4gK4qE10EtixYHp
	xeLEhWJWusGeBdyYjPN1luofBsAJu5Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200361;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vIQX+2dJqXstN/jJofeQwtpBWb8BFIY3JXLWXb4cA5s=;
	b=Z5rTajmtGXTCNoYqko/m8sBTNxGceKaMCaa/PVLClNED9CR5jSdRpZK4fsNMOxqQSxKXNC
	Sb6+hAYqdulJZODw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=VlApEkTu;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Z5rTajmt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200361; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vIQX+2dJqXstN/jJofeQwtpBWb8BFIY3JXLWXb4cA5s=;
	b=VlApEkTuKxXVL9/hV2g/ZHyvUIhOi3tUAxvyn5if8VcR9N+nXdfmD4/0P8ivk2zal3mVHA
	SAAHn8uQbgfF3Y65ns380Wxt+o/X+C4nE+BDxJdROgi+sOyb4MhoP9V4gK4qE10EtixYHp
	xeLEhWJWusGeBdyYjPN1luofBsAJu5Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200361;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vIQX+2dJqXstN/jJofeQwtpBWb8BFIY3JXLWXb4cA5s=;
	b=Z5rTajmtGXTCNoYqko/m8sBTNxGceKaMCaa/PVLClNED9CR5jSdRpZK4fsNMOxqQSxKXNC
	Sb6+hAYqdulJZODw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3294913505;
	Wed,  2 Dec 2026 08:32:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LywHAanXD2sRcQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:32:41 +0000
Date: Wed, 02 Dec 2026 09:32:40 +0100
Message-ID: <87v75cxetz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Stian Halseth <stian@itx.no>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: sparc: cs4231: Require an integer number of periods
In-Reply-To: <20261201211514.1063429-1-stian@itx.no>
References: <20261201211514.1063429-1-stian@itx.no>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 8F10A222D6

On Tue, 01 Dec 2026 22:15:14 +0100,
Stian Halseth wrote:
> 
> The DMA engine is fed one period at a time. snd_cs4231_advance_dma()
> wraps after runtime->periods periods. Nothing requires the buffer to
> be a whole number of periods. When it is not, the DMA ring ends before
> the buffer does. The frames in the tail are never played. On capture,
> the tail is never filled.
> 
> Any application that sets its own buffer and period sizes can hit
> this. Buffer and period times can also round to such sizes. A minimal
> case:
> 
>   aplay -D hw:0 -t raw -f S16_BE -c 2 -r 48000 \
>         --buffer-size=8192 --period-size=2016 /dev/zero
> 
> The DMA wraps after 8064 frames, but ALSA counts each wrap as a full
> pass of 8192 frames. On a Sun Ultra 5, hw_ptr in the substream's proc
> status advances 48781 frames/s, against 48020 with 2048-frame periods.
> With music the skipped frames are heard as distortion. This was found
> with Audacious, which picks such sizes by default on this card.
> 
> Add the integer periods constraint, as other drivers that program DMA
> per period do.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Closes: https://github.com/sparclinux/issues/issues/134
> Cc: stable@vger.kernel.org
> Signed-off-by: Stian Halseth <stian@itx.no>

Applied to for-next branch.  Thanks.


Takashi
