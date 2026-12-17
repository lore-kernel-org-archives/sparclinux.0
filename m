Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540604;
	b=DF8ajWmg5ovh6O44Y7VdHmge+YZ9MRN5E2H5c4EDs+yoS8+jd4tLtOKHpVT2TG+xmWx3
	 +uq6bmkQKUSnsn6oqdiXuapbxA29JPaAxkD5eAU6WJaESRJDYxWqSVWcgx05o/wiHsdDI
	 0XCIE2OJVirTXTNCfvujwsmZhXman3H08oV+tAYheBNKIosjd06bGWFjXW/GSe49D+lZM
	 /EViKyegSTq+MWQB4qspFITcxr14zErGpo9sBiKD6gV1J3sy3K6VpGoMtOrbSor8dxBmF
	 dvQyJkfLM2I0c24QdtYJWmCRxnp7rh+YvwApqNft5IIHSW/qqqM3iKj6LGgK5qLtRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540604;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=;
	b=thXLa86yr2RQjuJF8YLNlSEr96OBoG7mQOk/Wcto+yHAZRs682STos+yf5wl1p9r7zbm
	 TqhmZgoyENKcOcvvPND4v5wgADGe2nDKqlLT92t6gtScl5zuDju9ZGiWiE0QrfUEWPfRd
	 tVrtrUNqjD6sdh/GYX41w6IHFXRrBKSrMrRlA26QJEQgMQZ/hSRsQORY9qzA6HboVC2Gs
	 R3dZ6Eqw+znbO/lKVuq5suvBDGqP62MqqHW8Z/o07P2a0lxVMI8maRvl2Htr3nu9WU+pl
	 w4ZgY4Rqblr4CUA/ES/nFP0tubg1beUJNKFDYXwZ32KDJEwBDnEio419hYjHJ+9Us2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Pz4aVjrg;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D5C606A32D
	for <sparclinux@vger.kernel.org>; Thu, 17 Dec 2026 20:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Pz4aVjrg
DKIM2-Signature:  i=1; m=1; t=1797540601;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PHNwYXJjbGludXhAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:W8xO/W2Fu+C3PAvT0Egkn7+VpEW2
   TQfM2rmqeS6rcTkTAa4qK6FUpo4x1VgHtfsHPqUXuOMzJTPC1YQdQiYUgjkHujIESYhjQ/bNJvt
   SxjXXtsl+somHOrLmiJeCbiPtGcucrbFV0/vD05ko7bH4PQWkitkYYHeRv7/E33lbY7unLVDhto
   ZURHdhJq5Mkj2DpsJjQacEgNELcYOdFao0KMS2FOeoIAoKJNtuWmy8531ln49Uh6y4cOSt6pNYx
   XgMUkGwjv/NeIhD6pwO/7Pr3FQrAKcTK4nEzwu1I73LixizdgkFIe02byiyL+Ur+rSgUwB1nm81
   mMATxt0zTx4Klw==;
Message-Instance:  m=1;
 h=sha256:
   g1+2keY3P9FV5V/ZMgMHPJ59HOQFd1l799305sz52yU=:
   dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=,
  sha512:
   8vPpn/47qgMVrDgpTX4EVsA6QR8wUp7A/jzAxtRpFzOoR5tRTWkXAYNrUdZtc3Hafs23ul5WtNvCwK2A2+H6PA==:
   1/mEh4j9OoQRKxXPBgt7atFQyNDA0XYB3MyJZ2CZk1GJm+QCaGct80rhefRx2Fdyxy+J57MDnW2xKkd/2xtcyQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797540575; x=1798145375; i=deller@gmx.de;
	bh=dZ4H4E2mSMt9Hp/CmK4E/IpI/WHoznr8nFN/rqUSoXc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Pz4aVjrgOAzjZJ7cMRbwVXXiLpugB1SOM/aSSNAdJQIZZXa90bP3NRIgCr7wXKvk
	 DNe+5J5qAfhimMI3qSnGMEDFrWqylnFbOjATZMyaXb6eSI/3+78gQ9y7XauFQCh5z
	 BYPKk24VB7ZissjfBuRfrNWkMhr6HtF///Uuc3V6LPYXztfgeoLE8KQFVfZf7/zvx
	 Tr5Iff9SQx67DHoi9njfcfpzmHU+y20rD+wLGSV1ek9CZQSkgmXw/p4H1LbxcRj8x
	 nu7L/yS6vXaoytcJhnXXCRP8fTYQeOy5EcHI/2aUWVebWBpyCXmJ93FKYLr0HObQx
	 M9xDbCtpu2T9xhSBIw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MuDbx-1yWX3q2K6P-012cMX; Thu, 17
 Dec 2026 21:49:35 +0100
Message-ID: <45019d62-c862-4057-8c69-972f5fb615f8@gmx.de>
Date: Thu, 17 Dec 2026 21:49:33 +0100
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
To: David Laight <david.laight.linux@gmail.com>,
 Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, TAKANO Mitsuhiro
 <takano32@gmail.com>, linux-mips@vger.kernel.org
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org> <20261217131210.0c2167de@pumpkin>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261217131210.0c2167de@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:iRQG2PqB/Y64lIdEiyAfuBMwbh7GAtrORaCnoXL0up2lDT4CNnj
 4OEkI/nHo6K7a+vYIRxRcEsG64CICifbREeTpboop1oY2/X7zA+ld8LMSJZmGwojuFPdcUr
 4RMSQbkCDW1CUt6dU1Xd4bY7jWVSwSJQbXl5A11CfeZPjgmoz0aS5sbFH/cvTaYwiqTL0kq
 iQp8pYPHjrwWxqLOONbMw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:LPVjMNl/ld8=;OZpOUgpZmC/7ZK+p0NwoG7v6ekk
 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

On 12/17/26 14:12, David Laight wrote:
> On Wed, 16 Dec 2026 22:30:54 +0100
> Helge Deller <deller@kernel.org> wrote:
>=20
>> From: Helge Deller <deller@gmx.de>
>>
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [the 64-bit time entries] is
>> in the wrong place."
>>
>> This is wrong and does not reflect the reality.
>> Most big endian architectures in the tree have an own copy of this stru=
ct and
>> store the 64-bit value at the correct place (high/low layout).
>>
>> Drop this wrong statement.
>> In addition, add the implementation for 32-bit big-endian targets, so t=
hat
>> upcoming patches can drop the architecture-specific headers and switch =
to this
>> generic header instead.
>>
>> Note that this patch does not affect 64-bit architectures since they co=
ntinue
>> to use the 64-bit "long" entries.
>=20
> Does that mean there is some 'really horrid (tm)' code for compat calls?
Yes, sadly.
The reason why I came up with this patch series is, because I stumbled upo=
n
this weird code when enhancing qemu's linux-user emulation for 32-bit big =
endian
targets (on an x86-64 host). Getting this right with all targets is quite =
hard.
sashiko-bot provided me with very good feedback though.

Helge
