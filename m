Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590061;
	b=EjinTZUtbyHsDD5nlyMEsnW14LO9EsOWzftgPI0a2U/Ey2wi9d0L6QkJ54CblKpPB+p3
	 gNnYP0F8m7okTAGqi8olfyqj3TLAEqORnmzesBLbxzbFFbq10eoDGnzRuOYYNR07rLpTN
	 BNicXJ0g5dfJVY6xdeuWmwDPYfzCwvY9oTdZ73kVkPU2DrZ5xoQToL5b4b4r++twT69NL
	 7t5wCv+uxHuXBOTaL10CWrJanYep4B2kcmBwffl8JyqOc10rs0wsOslEscM3sUwYVyNHe
	 P7PHuWwvaXqpkeLniX4pJLwZ1P6QQw9IzVYfh1jTD+nSsu3+BuwwZgg4Oj/kHZI7zFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGBf2lNZgKG3gZTQTUQtRf6jOK0xRoASo+WPeNY2lgQ=;
	b=nooAI1cugfUZFdcJb041puCib8BHcy6Iqq/vV8DdPygM8+3ZrrkMO763GqvllZI6RH97
	 hN3ykn3gxT6fdZMM1XBY5WjlfFxdsbudmV9fjSQ5/p0rpKKaCLN/as+U0dwZjkaLahQ42
	 Hxh0tYPXtrZ/X8gBANOoPUSDgjOTbaILh4zjvTID/2F+lNiCEV29bcZ+r1Wut4Zd1okNU
	 BDM/dUyMgTb6XXOHIvJ3TUWAYiX19ufzF/IQCSPK7xjjNujVSvsv4T83JyT3gCo5UdVsn
	 XTR5wqchn1G6jMW3AoCIPHG44n9kMKtcUdYHJHfVxasCNLyaimi06bM4pCFSObOYG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpCgeS2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC6606A32D;
	Fri, 18 Dec 2026 10:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpCgeS2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB93C1F000D9;
	Fri, 18 Dec 2026 10:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590061;
	bh=WGBf2lNZgKG3gZTQTUQtRf6jOK0xRoASo+WPeNY2lgQ=;
	h=From:To:Cc:Subject:Date;
	b=bpCgeS2oqvsiCOrThwDvEUCxOnQ7kEJ9gSQGyqN58RlkFATNOAC8ES0aF1tP74x3V
	 rq8uRTU1eCdnn/HbEXTomk1dyZk8Zvst4bgtoWxVaLCSgPDXbpTRoQi1M+ewYGcKY7
	 q6o4f+WrAIfagjevFvkyXVJBRY5Ry1M7G+z3rNUtDWdF+tLFFuGnDEMIGzt4NhK0sX
	 7eIwhjrB2NnyO5uFkozZGVAn1zb8ArGGOGf9Kjv0eePenkCf3Eu+7l/DIr7imWxjQQ
	 3NuBjbrNLccHC4wkiNRI+pii+HZbkmA7lMUTTSB+Mnl0XQ6vG1T8M9JcOp9iRmvNMq
	 gAsdRCRf5NlUw==
From: Imre Kaloz <kaloz@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH RESEND] math-emu: fix wrong word index in _FP_FRAC_CLZ_4
Date: Fri, 18 Dec 2026 11:34:16 +0100
Message-ID: <20261218103416.32068-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

_FP_FRAC_CLZ_4 picks a word by testing X##_f[3], X##_f[2] and X##_f[1]
in turn and counts the leading zeros of the first non-zero one. The
X##_f[1] branch passes X##_f[2] to __FP_CLZ, a word already known to be
zero, so the result is 3 * _FP_W_TYPE_SIZE - 1 whatever X##_f[1] holds.

Normalizing a quad then shifts by up to a word too much whenever the
leading set bit falls in word 1. sparc traps every quad operation to
do_mathemu(), so hex floats parsed by strtod() and scanf() in ordinary
user code come back wrong.

With this, the affected float-parse tests pass on a SPARCstation 20.
The wrong index has been there since 2.1.97.

Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
RESEND: no reply to the original posting [1] on 2026-09-27 or to a
ping on 2026-11-02. include/math-emu has no MAINTAINERS entry, so
this goes To: Arnd this time.

[1] https://lore.kernel.org/all/20260927005630.8202-1-kaloz@kernel.org/

- _FP_FRAC_CLZ_4 is the generic 4-word helper in include/math-emu/op-4.h,
  which is why LKML is on Cc.
- The checkpatch error "space required after that ','" is the
  surrounding soft-fp idiom: every neighboring line in op-4.h is
  written __FP_CLZ(R,X##_f[N]).
- No Fixes: tag: this has been broken since 2.1.97, before the git
  history. checkpatch asks for one to go with the stable@ Cc, but
  there is no commit to name.

 include/math-emu/op-4.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/math-emu/op-4.h b/include/math-emu/op-4.h
index ba226f8237a6..429c8f5cbf8a 100644
--- a/include/math-emu/op-4.h
+++ b/include/math-emu/op-4.h
@@ -170,7 +170,7 @@
     }					\
     else if (X##_f[1])			\
     {					\
-	__FP_CLZ(R,X##_f[2]);		\
+	__FP_CLZ(R,X##_f[1]);		\
 	R += _FP_W_TYPE_SIZE*2;		\
     }					\
     else				\

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.47.3

