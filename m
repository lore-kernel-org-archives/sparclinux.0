Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285480;
	b=yUhrB3V7nD5Wz5rR0Ua2jFNjFNC7P82ADoStToVli2cOc1eCuC/Tw/xbXcM/SkORJ/pL
	 xDAhDif0GHuLnSFXGgt5Zx2dDLYWlr2kf5aGCr+B3HdNfgQ8uL7BxH7F0+lQMnYXnuV2b
	 aVrYBdseejr92jo/7JRP0soVHSwmVkcdzA8nQrygPnBeOh7sYx5oVjbzEMZySzmCh9GfP
	 gvHUHp74PVqH8OoDUVuDx+U/bJRAUa1IeOUCPdkb0l8rmD006X3xGeFXNiWUbW6nWVCv8
	 DJxg90Fk4VDoHf7THRCrX10rHmutpUunLC92wD6DJheP+/CIkRfZKfBjc2PgHZAvkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285480;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7qSl1L2R/Y61rx7yusPz9xohdiUuqXmkxO4Sd0HlviM=;
	b=QaKD3W8LU+VdkIaojQWnoXbWc20LlkdCplBGSBtDTAiIXdwsYtz7gI1/Yfg+6EQ5Wzhf
	 WllrJCJk8iW05W6FjZMd7AtGi1+BLI3KWLOO0mmDIRNyOB0lhHM6fyAjSWX6jQ1IAXc8M
	 iKxQHnA/ww3j4RKn961pJgBgATDd8kXm8sM1bfuKBldici3lFciiR42YeLRc9/ZxQ1NaP
	 AUwIlTS7BQE8+pXnASco6uMc7FJYJOk8tFHz2Bpbjes8Dk4hmNiKQkYyEMBPfhqzY1jFv
	 Sye49QnVAG7pNaYzaMr0cX4bij5Cume8Tsc5K7ShHvCZtROMYxXnYxrCTZ3Tvajz7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=UWOJvPKu;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22536606A31D;
	Mon, 14 Dec 2026 21:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22536606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=UWOJvPKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=7qSl1L2R/Y61rx7yusPz9xohdiUuqXmkxO4Sd0HlviM=; b=UWOJvPKus9lt6/ACAsjzanuMiI
	qPC4e2H9x2mFIbgxYeMGkbJngiU8kchO5lI6Y8PTtxqY6fPnBMDeoxkUZx9h7rzKvR8r05zNCwlVa
	q0ZZ17W4R8nbHffjYI7HrnaFdeukOe5pUO7YdzVfP/e15fUaxU2F75/1nhT8XRiJzx90=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdE3I-005ASO-SM; Mon, 14 Dec 2026 22:57:48 +0100
Date: Mon, 14 Dec 2026 22:57:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing
 DMA buffer overwrite
Message-ID: <1aac3007-b399-410e-b9be-5c95685dc31a@lunn.ch>
References: <20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212162129.788304-1-jbt24@mails.tsinghua.edu.cn>

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

Does this bother anybody? If it did, don't you think somebody would of
reported it by now?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html


    Andrew

---
pw-bot: cr
