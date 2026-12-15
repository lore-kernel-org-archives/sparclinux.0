Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307550;
	b=1EP9GLNsQ0C36WHaBNJsLkv2TX3+88HrJ7iGSsFHf7UOKAnTl7nEOoV5fhyjsG4gy1RA
	 4O0g8Iwb+SWuxqBJBTHGSD2ijugMlAtJMbDYX3yq6e1KGFJnQylSLuUSxmbF+cIeI5Awm
	 lME8FrSF6uDw42Vi2Jpi3eJqZ54IXl8aSp9ezGwc72rvrAvXZyljLpiwaWwuVLjzup17k
	 TMTYggJ0PztupCgG8elbaa74MZtpnIHI34JEZvi6dNBCsER0/jduDGrHqB/vq8Su0BQRi
	 86QDqSrdJfX33FIWOkFRSMZsTjR/eZ5lb4C/0LYD0XUD75jo7rSJFO6cFZqlTxXbHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
	b=Zy7QsvUzsNlt2XGWZptOnvKuX28kaYjKzvA35yf/xZDNp+seIeyfKtXs0hSuTmjplR0/
	 MFxOgVvIZE3FWxQ0c6Rcmnli549R16nsODVF7YMClNWtxyA8iIzu//5/KEJfOIbvY5bXV
	 0b3dnrR3RNp2k5opiWVOIAar9lcBq+lMioa2/z0LiyrRXdkoIFa6AdOqBG5lwyR/U4uQ5
	 NQwDR76dZsaf+ylcml5S2wJmIRNaPGV8nyfFjlzZ91/Ng0Ywlfp6kbbrzDDV7KEsUI7/7
	 frve+9h8U4Jjn1c/FKKXnBYb5MvpTt9K/u7mmSxe60nv3DNQQQvCJWvKH07U7wIVFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUMZBzWB;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A800F606A321
	for <sparclinux@vger.kernel.org>; Tue, 15 Dec 2026 04:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A800F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUMZBzWB
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67c58f18765so271155d50.1
        for <sparclinux@vger.kernel.org>; Mon, 14 Dec 2026 20:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307549; x=1797912349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
        b=SUMZBzWB8VpGrLj819TDKKmm7O8rn3HACBMhsZ9jJACf353cST2aXJYqmSMuhGYuHZ
         0gWoAD+9Tq7dGjxOzwx16eQsJq5bx0fHUE6Qg2d31+EdG3/0/+akm107t8rV7x9yu5Jh
         2IEEMSp9LvtwBHH1358fkZXam4k3y8vDxRG+EPlSJQ4WsAZD+cUI/ZMYCggOAZz0h3Bg
         o5Le7FinjMUavRMDYq1K0vcz/LEhSq8xSA1rwre+Lz7P1MXeUdHy/g5MTK1AvP0Je3MD
         HfbuRmfrqj0xoolrk/K6+mJ+nsKyAvo7YkYf9Klozr1m207oaZ/0q4nHXnJEh6IRD+mU
         omUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307549; x=1797912349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
        b=NgEzqm12XqkzHDXLVe1fXdBkqEfuj6iRbDA9i304vHHwIXduSBxhB9IntOSbgf1BvI
         qzz//tqo9WzRONPd1gBSLXZC9airVbOuTNk9UYiSj90WtxlYkCDHC6sxrGMMUx/X2qDg
         dwHpJ4Lbfhuz4JbkrXD30Iy/GeZXUTsDJUiIZGSLSl01nAhrnozRYIGNdjQXG5pcIO0L
         JR/9IVq1OJDKsaNPU8hwzOvy5/O7hyr+XpqbzbzpaoGNaeq3eZu7CP/Zzv2Z7dOrtWfp
         4cJ1UuRVY+5LpTaq8GNqCYMpEKysAiZN2XsUz03vvxltrVijSA7lQ9v7aVaTwct+EB6w
         QexQ==
X-Gm-Message-State: AB4q+uFR7OVK7W8NRxro73AvgklPYqU9RYoqlFmhH284M4N8Uz2dF1Ut
	9RBLnNwM2AWUe1RqFs84jVH2dfTABrqw85jGeZmmYVEiMQonfm4ZwOVe
X-Gm-Gg: AZFdTZe4KOR8OfYcLe31mWWiXI/DG0KyFLlcAmo4Ht9wa8t3HOFybJYKb7fagRxymIs
	vTVOlZ0qCzATJzZEUOE8Dxp+Mm70a+jUgGZ2vmD1wB5H6t3Ydpb7AOfyMe5KqNYq6EFaC+oyH2c
	zXLCeUP89vxbCCTWw9DC+w8jQgHRHx5P6KxCYKllpQ+HXefPOcpm+5dDGfcpWP4cJwU42h/0Thi
	EgbBxsug8GwD+h7D6GsEfIYlQzcGtj+0SD2p3SYxIj86pxk9uBWyzjX3s2akgteu5u6mogtbugI
	RLGdYVPBiCTDnhWIJ0UKjbd3Lr3evW6w5KUPNh9yMddfvZiQVPMj9y4uhvIYVhU+88eUg5/icLw
	Hz9hkU9xnATlaOlE5lyQ9s6nvOm1sx51rQGxoj4Rdo+Aifiwqxr4PRAOV5W44USqGsJl6zbQGzt
	0rQGE1yufb5USi3mlkOJ/WO4CL+XKnlefbTusasJj4qZQUfX8cD7CA3Cwl0WBX8xUjYpNo9T8Is
	qYDDC8Kt3TDmR99oYNHQCG0HKHcK4ad9ZXgTsqKB4NPLcrBtppxiv2YTshJVjdI4IGdKdctR3o7
	cRGaHVHep+MAuCrn140PElpcfZNehMoZt7HH8bl5Jb0h8Oaoa68Rwh50FvSUn/rz1zLgtzbxrqx
	K1bTrXIadqww2BH4xHJmA1mZYX8Vo5GK9LogkWxHKKU0G52RxMqXuUmUAslln+DrNR8flPLkPoM
	vB+dWpIe7lJ9PcheJXyxd65vyt+T4vwHHauceaPFpmyDh+Ip4fT2L5ABpe5d131JqYhR+F5ytEW
	3kKPFIIfMy+I444bJBGbZsqF9aZMJE0weK9lg==
X-Received: by 2002:a05:690e:a46:b0:67d:c50e:5683 with SMTP id 956f58d0204a3-68067e136dbmr3621070d50.33.1797307548766;
        Mon, 14 Dec 2026 20:05:48 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953c5823sm292957d50.19.2026.12.14.20.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:48 -0800 (PST)
From: 0xAtharv <atharva.a.vartak@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com
Cc: sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH] sbus: flash: fix inverted size clamp in flash_mmap()
Date: Mon, 14 Dec 2026 23:05:37 -0500
Message-ID: <20261215040537.166397-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Atharva Vartak <atharva.a.vartak@gmail.com>

flash_mmap() replaces 'size' with the requested length only when the
request is larger than the flash region, so the clamp grows the mapping
instead of limiting it and the remap can run past the flash into
adjacent I/O space.

Use vm_iomap_memory(), which validates the offset and length against
the region.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 drivers/sbus/char/flash.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/sbus/char/flash.c b/drivers/sbus/char/flash.c
index 6524a4a19109..c4d5a7527741 100644
--- a/drivers/sbus/char/flash.c
+++ b/drivers/sbus/char/flash.c
@@ -59,19 +59,9 @@ flash_mmap(struct file *file, struct vm_area_struct *vma)
 	}
 	spin_unlock(&flash_lock);
 
-	if ((vma->vm_pgoff << PAGE_SHIFT) > size)
-		return -ENXIO;
-	addr = vma->vm_pgoff + (addr >> PAGE_SHIFT);
-
-	if (vma->vm_end - (vma->vm_start + (vma->vm_pgoff << PAGE_SHIFT)) > size)
-		size = vma->vm_end - (vma->vm_start + (vma->vm_pgoff << PAGE_SHIFT));
-
 	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
 
-	if (io_remap_pfn_range(vma, vma->vm_start, addr, size, vma->vm_page_prot))
-		return -EAGAIN;
-		
-	return 0;
+	return vm_iomap_memory(vma, addr, size);
 }
 
 static long long

base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
-- 
2.56.1

