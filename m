Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584843;
	b=rWNdurzG+f+g7auPukG6gcd2C3MGrMX+DkYvsJxa9pGue06Dyguf5Gbl/fYfmc3qri87
	 Pv0yY9jr7E9bp2RKkH8njG1055NUFxcakx9imArCNz7gNFCyMsZLEKJs+5ziXNcTfZaRI
	 yVR7sML21VgujMksZOQW7MMLWJO66iYm9jXMtteEKTDXfWwEY06/ZSYHvTvq0Toqlgy0l
	 hE8KbGwUaYjFb+F8eYvHYlua+3heRRIqS8iOr494jFxM/86ruBIui172AKj6gQ3+iIsPm
	 aVUavFHUd9Vaw89FKrA+b+qQTum7dtPXNozpASEfcJOE4clmoyLNFGXWhTkTQ9z1KhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3aBTved8mxlLRfJcus4/q0/6giqpg8nc1zBAqHlo87I=;
	b=ZboZ3Ic58TwaZXqvPfdQ/zx04XAF5z/aA5fGX6RNJCTjNXoUsD3TW4VqAqj8AK0es6I3
	 m+a0F5k0r+d527YCytCmski5kq1ZwUUxZ0hTp4eWY8lkILmYHApzVfgJ/GVsUkEk2Yzs8
	 PxZlgesB5tZln3k5ssmxsATBOmtx6KEda+Zk+PUeZ58WQU62W+cA+WeWxF8+XJ2xwZTTR
	 HEAvCB9To7fU2+9lRWkMQrqI+AH9mNaYGxKGTyca8l0ZqMZMscrON4MgqujNP+33dgVz2
	 vUfat4vXmS8dPKNJVCHFRWsHQD/wXWdU3fxc/xXsKZhR3HltIYGjQ3leZ4P3XNay0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IfW7bPEj;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 383F8606A32D;
	Fri, 18 Dec 2026 09:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IfW7bPEj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=3aBTved8mxlLRfJcus4/q0/6giqpg8nc1z
	BAqHlo87I=; b=IfW7bPEjhAx43cfXGPPj6g2xVyx9X/isalDIm3TUboe9jhbrTA
	BZ1zH7uacDRWNqrH28/87MKjhVI2s+a7gzqNiVVJT2TXN916oqA2uJIxSWjsuKOX
	nd+DpLhmgQW0LQrbfr69wsVZ1mRAotj2GAoV7e9M0L4wzlGRKj7pQLMiY=
Received: from jbt.. (unknown [59.66.217.140])
	by web2 (Coremail) with SMTP id yQQGZQA3Zmqe9yRrx5e+AQ--.59122S2;
	Fri, 18 Dec 2026 17:06:53 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: Re: [PATCH net-next v2] net: sunqe: fix TX_BUFFS_AVAIL() wraparound causing DMA buffer overwrite
Date: Fri, 18 Dec 2026 17:06:33 +0800
Message-ID: <20261218090633.205751-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215003634.725555-1-jbt24@mails.tsinghua.edu.cn>
References: <20261215003634.725555-1-jbt24@mails.tsinghua.edu.cn>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yQQGZQA3Zmqe9yRrx5e+AQ--.59122S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtryrZF1fCr47GryfGr43trb_yoW3WrcE9r
	Z3tr42k3ZrXw4rKw1Ikan3Zw4qq3yDAr95Gw4rtF1fKFy8Jr93Grn3uwnIyFWS93y8ua1D
	Jw13Zrs8ZryqvjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbDxFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_GFWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUYPEfUUUU
	U
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgEFDGskY1L63AAAsS

Sorry for the noise, please ignore and drop this patch.

As the netdev Sashiko review on v1 [1] pointed out, qe_set_multicast()
also wakes the TX queue unconditionally without checking
TX_BUFFS_AVAIL(), so live tx_buf[] slots can still be overwritten even
with the macro fix alone. More importantly, echoing Andrew's point on
v1 [2], there are no real-world reports for this legacy 1990s SPARC
driver, and I should not be churning such an old driver without real
hardware for runtime testing or an actual user hitting the issue.

I am withdrawing this patch.

[1] https://lore.kernel.org/r/179744013201.3136.5890978672062863039@kernel.org
[2] https://lore.kernel.org/r/1aac3007-b399-410e-b9be-5c95685dc31a@lunn.ch

pw-bot: rejected

