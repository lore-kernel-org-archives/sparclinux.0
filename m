Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609823;
	b=q1jyxwh7sfIZUgHwmMwKCs/g8O1wbEVJ+Qd+0I0aSXUlpDE+SCm7upNv8UtawNJrJjjn
	 FM7+Czitb62XIy7AIoZY2vGqMx4VHrp18F7uZEXY+DQ1R4GdS1MocgTUe5fRJzXZg97Wa
	 Ff3qzAqq8Rq3h0Wkcp5SMF2PtQ1Ocag/cJ+vVvxCliS7IVuMV7Af0c8XkkJeDlhke+Pk0
	 aMSnjUOzehIU1oRquqT5vMRIXt92N789WkHNsu4a9kH3GhzclAZA07ryURAHMCWEkbIHr
	 C5/dSfUQRiCDysolZVLoAXDxB7MBrFy22YloN4+zImbxHOHCzVD164XIPNggCp7S+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
	b=ema5UW7miVu8hJOZr8mnhHJbS2LmfiEEYQbumGwB1++11X5tRaq5KHW7wHS/xsaAKXWt
	 gm3fKuEzeAQQjCbdkDfvpGpuJAH2EmiPoIZDQM2U4IJJfsNiWyu+m+YAw1y92YInygzxo
	 8Z1S0hIdmwdTM8+F50aAwS/jXm5vYleXIFZGbcVjGyXtt18r1f/7t32kMAMg94kNDcodD
	 g7y7wa5pwO9BSZ7a24EcykQMtLdRJMC0yyKmYZcCivnkQSubk4ntWu3W4CxS3HIodzSwI
	 kCnUweukxEy/lMmas7vEzKRIikYLK+JKm1DR59mZskwJYtAlwKYxnYm1mKWKp4vZBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EA1606A686
	for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EA1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef833b28so678522a12.0
        for <sparclinux@vger.kernel.org>; Fri, 18 Dec 2026 08:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609822; x=1798214622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=uWWvxnqvTozXwZB0vCT7u2EamlwDJDGLjAeXPZ3/JZ6ojHY0LAauoxiqY6lCQbH5R7
         FNXnNiLzejbQO7VlGPCGdBnEMTjOzaVzFOCduOXv6BWsSN4BX1lQe0BeH4Ue79IDIQ9V
         VxFMh7mWSYFRLkVwziRyY2rC7N/T1QaPGqys7qqzyeXz/0itdcF1SECCf+6Ej/mnx6tt
         xgQc51lHdyW/0It7Whx+vNOOW1x/EzlyshbF3e0CmajSEmfMt8I5NNUvfU/b5UVkrQan
         Z3nEvf6RkVYhHmBNDOsL7oG7LokOqM2DrkbTdsuADAYZPbn4IN54XL5+wCXqAPBjGzGB
         FbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609822; x=1798214622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=00xBR0x/Ywj0AqVolIfE7+EaY80/vQ+oo5psMSZpqxkwmLmRAFuAo2rKHolnUe6UtY
         /yGj9Jc0kpiLOPoUHHxYog1Jtvs6yr2C/eJHrbefjHByeZ3+A6+wCaBcY4dLw6PL1Y2F
         DIVLca7yVXc2p9VLwEVlklnlKpIytFeNBhPoP4Or/W2PocuEdA3JXrj7C6Pfhz2XQzpk
         GTv1YZU9DUDbP5+Gixc/UkTGZWt/tShjdoa0vQzZwrb4TyluKKI4Fed5uTjDGP0BhVQ4
         U5YkRMa+59Gto5Dt/SMnyWdCch6TweqSP6ZeMxmDHYaBotRhUmxGmX0NydKVXYgPp5/9
         PuYQ==
X-Forwarded-Encrypted: i=1; AL+hErFaId0f5jxl0m00mMdpOFKFgF6wyg6QYxE1bVE9VuNDSAbB343O82lpJWhYtKoCi5Wg8e2WmfVD4hZo@vger.kernel.org
X-Gm-Message-State: AB4q+uHEuy4aVWlO6pvN7z327ORhF/B6T6VMb4ZYIjY/T9dlkxk8Q+Ve
	sgg8JX4xvCqiIxSQRStsdU/tzjyughGMDTl5Hta+lyogCKLriLSSCB7m
X-Gm-Gg: AZFdTZfTcW+nCGI6j0l/NmoUa6Iu7j6Xh1P38abm+UTwrHDHLB2rhjtSEfuB2k9unQD
	dT3SVWB6VoTnOUxLd0vUNCEbR5gLgWgTSuc8hKMKjn4D1qgUTKlk3Z3t/OpFCjq7M8UQgYXitii
	icUaZ0mC8KsCxLLUCv1Pp/z/pyZ0+xOmtw6jBi1pKe1HaBi3BwWnSmg0vbr3dEPnjZDBMwTviSi
	s9tZ5e4cc+a71mUq6T1ize39RJdQUsGKOSaE2lHF1nwzmyHqJo0NZqlfQ7Z+yk9NBbXMfBsOBoK
	ohiZ9eaockJOrBaUr4veD3S2W3U27iP2kVz1So62uQ+V1PtHEtIWpKdzX3yEYua9pDT44HSME9s
	KT+yR9GJvIYCrVeT8I+wmo8Ir9oj7gCfpoWJWJ316qZzf/8NSOnOMOn9KLtoe4uerrLCogCiJPJ
	XQkvKTf+UXZbpfhMkC6zkBt3AQrkVIGzp6ympqkcOId0LAUBQ1gwfYDBLNk4QQ4hUP5gzz8Tv6s
	VMfTEGm8ZyOOuxWntLjSH8gR8RJlj10vShKAvXY3oUOjORcwfy3lBW66STb+kluX+E7vevVgzrJ
	vB9ueXx3InKGrwi7cuTSIgrwndftitVg9RIuUh1sgXNH2Oo7WAzJXYgizQg=
X-Received: by 2002:a05:6a00:94fb:b0:8e2:37a3:6bcc with SMTP id d2e1a72fcca58-8f210f00aadmr5132939b3a.53.1797609821714;
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f23ae86f76sm1268046b3a.57.2026.12.18.08.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
From: l1za0.sec@gmail.com
To: davem@davemloft.net,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: yiyang13@huawei.com,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tty: vcc: release machine description on allocation failure
Date: Sat, 19 Dec 2026 00:03:28 +0800
Message-Id: <20261218160328.3859305-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

vcc_probe() holds a machine description reference while looking up the
port's domain name. If kstrdup() fails, the error path unregisters the
TTY but never releases that reference. As a result, the old machine
description can remain allocated after an update.

Release the reference before jumping to the cleanup path, as the other
error paths after mdesc_grab() already do.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/tty/vcc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
index 9adb533..49c03ae 100644
--- a/drivers/tty/vcc.c
+++ b/drivers/tty/vcc.c
@@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	port->domain = kstrdup(domain, GFP_KERNEL);
 	if (!port->domain) {
 		rv = -ENOMEM;
+		mdesc_release(hp);
 		goto unreg_tty;
 	}
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
