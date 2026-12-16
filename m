Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797395545;
	b=rGnV8OCkzoNVgjWxy78CEHk3U9NBalHvWpYFndvIyZ/fWHA/zakJNbe28KTopOR06Kp2
	 5YUXyLE0RVhtqREdQRXL1gyEhmWr4SYQLNx4auhlZK9/EO8Gzmgg7tmWV7G8Raa0Y5ZJ4
	 wRpI/2F8SkemOfw3V7KqhQE/7HQ1GFRuKPaulziV1O4RxUMZM9StWsCkp/CVSa4r7sbIR
	 gXgOTuoywQz0LTYe8lKJsXYIDPyfSD43mkjQ5mfj9x6KE3muRFXugtOWqn5unMMmbvAS+
	 o5Rfkc7kOKySTPWqevngPE+ESeqGaciqKx3bIzgaRKDCrJn0mAj2myMf5LkibR3qbOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
	b=IsDmOpPX4FSGi3H4l3AxtMa4JDOS9jzK8OzXhKaYzSJWi9xLKn8uRtTVgiCdyL+sRs10
	 42HQWJECuNOL8Eh+2A4AyZhcIY3vGhNSudgXf0uzPALiuzbW/b4ZS6iD5SafhHfCRnmLr
	 LN0+hz5cEdMRkijtN1BOjOIls38JhXgda88QdGKl4mSmTwYPxaAM0WULI236Bwqh3GEEM
	 6EtJJULwQ70v/LWW4IfnKYClAGwBrzpltVj2PGkW2SJ9oma6QRved1TbZjM1U2dQ1x2bv
	 etHrMY1U0j6aGg2pibwvXR+OkR6zR7zUYpD/C+YtKSlGfkc8K+nSx5R7ZlTPrii476w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CBE606A31F
	for <sparclinux@vger.kernel.org>; Wed, 16 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so167442985a.1
        for <sparclinux@vger.kernel.org>; Tue, 15 Dec 2026 20:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395544; cv=none;
        d=google.com; s=arc-20260327;
        b=lXUmEE3NhgUTFC8Q3TFPlNf9pf4GzLuC2bkACBu1dxiJ2EynWf5eefpBm5uK5QKdT7
         Xullhd/A6mDCaQtmZ1sOlhXR5ivgeXs21r1uwpKXxmBf/Gyv0woWHHhgNrmSrL2veWxN
         eHgIQasB+3z2zi7MUcIXy2sAQAXLJVHMnka8rC1IE9FnV/M8hAHkHc+0Wi86QfZwGmA9
         pFy1oUAmcRVpKPdWZkLJzA4yZDC3vsxcVhkSSOVfvD7NIbK0GuBKOt21Yfn75qTCBMFf
         BK2oQhazElrUAqaux7E9CWg+KjOgoLRWw5f9+DpgE++jBuq7brEj3KAaQJeVE4BgjrpA
         Dk+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        fh=akwjFYreylOz5k8j2KdR9pRDLgd7RHg6xMU9L8HFolI=;
        b=RDO/+FkseAzBNN8ustLo6dGzMYxRWeE0pJ5Q8h0g51xIpJZ5wlV6/7wiWfOw4YtXz3
         0012xRfKE3N3v4/pqtIkmZnhe3ZW2eEH3/d2s4Ps6dJ1Alz4kZxnguojdABEHtCVyHxA
         +dmZvd/w1U+ZRLzx3fc9Lu+qwcxk7NGqqE0KiskZktQcLAaT5UpK6gOi8KYot/+YP9e0
         ZVp6wSqRGgulMsv+dbv1MbTn73Oil48AfuvCkUL8WAEEOWpe7TBLT4rOWUbhl9QuC8bD
         hcxjzOniAGfor7E8FnVFtrhwT5hQrtcVNLzfSB+6GsTJFv4Bu35364kvl/A58fdHyVK6
         ohHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395544; x=1798000344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=mi3rXQKJlQP9QrVlPrg/xVBYdI+uQrNp+I94SGmn9N96ef+C02KAY5UxvzPtvnXB/o
         gxUgp3hY1rK4oUHEuj3D8aPOKZ/FqqhFP7TFj/5557zVGFbQGxSswhbFTMqLsEmF7YWn
         I4rgdrka0jrZNuSHXZGBTAmnXEE46dZgg3jSyQMJfNPJ1BNbt0a1pM7KmJO6DNV22P6b
         GdRZ6szhbtv5mt06cTxCrhWVU85SqHQ/esMUJFqg/jC/9XUUFdiyNLKc3/n7uEk48cAV
         vaVYBICXOsi82xMAlbBuHfJ7ESofcr5vtHWTLV+4ahwwhjiWRLkJnNWjWAI2YFQXerq7
         RyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395544; x=1798000344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=MT44jDg97uJeBxqW3QTIM5isSvNqdU6yZpV3cAfMXsFdiXyAux97bbisrzJ4+WqpZk
         0/+oYuLTUfF5lwVOt86vHjQjCy0iAohcK+dR33t6VaZSyKvEutG1J0KOsugwY8YCaJEd
         mZ/hW8sRtI/P5InpgDEwv8bEY1JMUNVvGXFH7sJ41fjtyvL1uCi1y3qRxqylTIWHfySa
         ESXyeXCEiQeYO+WCP6KV7uTEczZ5szkp8U3nNWossVy06RfxyDqy3Q7V93eSUvvOcB0G
         zUEs7KoQt4/oGXyO6KQ0KmxoyOVOBv8b7us8FgWgTwxQ0J+0HcWo8s8tHa/dIFj57oMZ
         13+g==
X-Forwarded-Encrypted: i=1; AL+hErFamHQyEdhitFT2OVfoG8tKoPcj/8EKGO3+aOEKyHZpfitLxQ2uFZKXEGasqnBw2PIaeB+UEFT0Yuw0@vger.kernel.org
X-Gm-Message-State: AB4q+uH4tOGeuZS7MeEUeLliHyGbB577VdwC/ZjvGB/Oyx735oUTBmpI
	yQZkxIys5CgrCixM8xL1cg2vJaLbeOgFm9M0hnrBkMMTnj109GshoyKlgV0V+gVMe+sGgvQATiw
	wW9M0v4DvS/5RcZ//4OQo0/vycJ9zGQU=
X-Gm-Gg: AZFdTZclZnRzfYREHqjb9Byzy4w+wbph2Qrja4AT3nfNzdewtpfvnbKZcp6LFi9JBs0
	LSnzFeTRQWUjENFmuL0xfOSRW5lZ8yJOyjp5TMH5p0VPpnumEqjO6RLJ82QzKEUf/ewPH/IIMt1
	TM3dPQrhuI/C6PcPxsZf6od7eLV0/hNO/Uj+yNMoX/aeug5YcTL41tmh6epDf8UWEq+XtdTCYfK
	VCZE2cRtGTysAAm7dCUJCF2nAHHIxt/lh0apnSaIKoMC4TQs5g2N/qhX+qOiGkcA5sEfaMSyp6D
	aKf3q3kikG+iI3HiiUIW/ThPl2P2X4WxQ0qpwxGmv3LB9VsXDTgoFZI8YLJK0Q7YUAmsagRTo0t
	kxW5jlq1h3FRu0y1j8XGA/ddoeCQZSUhKAtKp1dNC1N43K0Bp8L0zHbIFSsJI6J+uIOrzc+MESh
	5jhfnVZEv7z7IAWv7IKAuoTDXdxedp+cB/AwDQtD0QXzcqZpBns7Y1G1WzAR4HUQQk4zjJtGFiE
	81Q
X-Received: by 2002:a05:620a:4555:b0:93f:309a:ba5 with SMTP id
 af79cd13be357-94d4924aae6mr293779585a.47.1797395543612; Tue, 15 Dec 2026
 20:32:23 -0800 (PST)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-2-deller@kernel.org>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:32:12 -0800
X-Gm-Features: Aa3M54opUf-hyIXmyc4DR-HJ4kkNgukHaa3crb2MZy25ESURkyH8qGZxXGTV4_8
Message-ID: <CAMo8BfJ7AO9JYe3uG+D1tSebuq5TSd7jCytH39fkSzvvROOoKA@mail.gmail.com>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, Arnd Bergmann <arnd@arndb.de>, 
	TAKANO Mitsuhiro <takano32@gmail.com>, Andreas Schwab <schwab@linux-m68k.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, 
	sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct =
and
> stores the 64-bit value at the correct place, which is that the higher ha=
lf is
> stored first at the lower address.
>
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so tha=
t
> upcoming patches can drop the architecture-specific headers and switch to=
 this
> generic header instead.
>
> Note that this patch does not affect 64-bit architectures since they cont=
inue
> to use the 64-bit "long" entries.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
