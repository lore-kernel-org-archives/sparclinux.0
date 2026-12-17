Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539991;
	b=pXkegTbOdLXUpi80/y97gglkSfp4QI6m1dYmsESdMiuEX8Zrz08xlTRecYrGMFCrQmnj
	 i3TUZioVTQ3xtgjIxxEH9FdiQCWhQTBnlnZLCBRh47l/A2mMYl+QfYfsmwXG7Us83xO3c
	 Ku0nDZ7ahk4fRsAlCVrn2O7yTRc1K1yaxnjU/5lkv2PcA2O4KYnHYqbbazzeegHzhtfaO
	 XKYw9YZKM/NSUd8UlYEF/QUQNDiMMyAddakTILT+8rVy7/HoRjHYE8tAcPONGIxz0eio/
	 MP3J8OGMMf5tRkiBERH5FJrcmwjmGQqL/uaJBaZP+FuYohtzzd5nzf0RJYNZE1Thrsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=VFEXc8H03VVgvXBzugQuXirWW8HLvjFK4eRienzAruE=;
	b=h+BeIeAyq5sTo6iVwcS9VNtN+oRM/05qL8WsEBA0Trftj7eNJECE3DTSfNH0e23MI1Iu
	 Uo0PbxNA2c/gCKWDP8jYl6pfFq6HDmHO1e9tpaCFM0ZmahGYExfjvuGSjMbGKL0W5alQf
	 YNNJEB6oCs8ErQw3/Db5MQML7lJhjAREckylAV5DOybGocaE7/2q1G6PMDJgAtLSmEyWA
	 dHhM6dbwsRDSiAwLWrVGKSJeBAbur392M8/bo4/mGtr1S2QcZb26hYSsva5+wZarkw25T
	 EwHGDLwKqHQbV1XcOIOJU+9VRDcehwKulnVR7LR392q/P2VJ+zHrYGSZcTNJmb50Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lRtYR/SI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE0A606A31D;
	Thu, 17 Dec 2026 20:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRtYR/SI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919101F000D9;
	Thu, 17 Dec 2026 20:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539991;
	bh=VFEXc8H03VVgvXBzugQuXirWW8HLvjFK4eRienzAruE=;
	h=From:To:Cc:Subject:Date;
	b=lRtYR/SIIpeey8rtSviZ38n7pK/5fVLQOEsBnq97yfdpEbcSUwyZAcUAP9VT5JkgW
	 qDzXzxGovO9sZukGNpzRlI5S0crhshiATpGUSRB0mNXu434PNlWUz6sl/P/L52/tSq
	 KN8M08to31JX9h/4/Dc7bNoA8mkPMifA0wMRvnVPgsEpEl1Rjrb0bfEa97z1Wz5PuY
	 icWpTsssWIfDk7sKGGky0w2BDCTpNOaGLxrxJYX+s7GrU6Xph/dy7m3y2wVdd6O2J8
	 kTBJ3FF2/1U5Pxi1CzxR0yTS0O3dYyF+ytYl+ML1b7hsURHO2Gu6Xr+7M9m9aDd56E
	 JLxn8T1Nbr/3g==
From: Helge Deller <deller@kernel.org>
To: Max Filippov <jcmvbkbc@gmail.com>,
	linux-kernel@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andreas Schwab <schwab@linux-m68k.org>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v4 0/7] Drop architecture-specific msgbuf.h header files
Date: Thu, 17 Dec 2026 21:39:39 +0100
Message-ID: <20261217203946.4540-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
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

From: Helge Deller <deller@gmx.de>

The msgbuf.h header file holds the msqid64_ds struct.
Fix the generic header to support 32-bit big endian architectures
which then allows to drop the architecture-specifc headers.

v4: (feedback by Thomas Weißschuh <linux@weissschuh.net>)
- integrate all x86 variants, specifically x32 which uses
  the same 64-bit layout as x86-64. Drop x86 header.

v3: (feedback by sashiko-bot)
- add defined(__mips64) to handle MIPS n32 target
- mention big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
  sh-be, and arc-be which use the low/high layout

v2: (feedback by Arnd Bergmann <arnd@arndb.de>)
- drop "defined(__BIG_ENDIAN)" as it breaks existing BE targets that use the
  low/high layout
- add comment that powerpc uses high/low layout for both big-endian and
  little-endian userland
- rephrase commit message in patch #1

Helge Deller (7):
  uapi: Fix struct msqid64_ds for big-endian architectures
  parisc: Use generic uapi/asm/msgbuf.h header file
  xtensa: Use generic uapi/asm/msgbuf.h header file
  sparc: Use generic uapi/asm/msgbuf.h header file
  powerpc: Use generic uapi/asm/msgbuf.h header file
  mips: Use generic uapi/asm/msgbuf.h header file
  x86: Use generic uapi/asm/msgbuf.h header file

 arch/mips/include/uapi/asm/msgbuf.h    | 68 --------------------------
 arch/parisc/include/uapi/asm/msgbuf.h  | 40 ---------------
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------
 arch/sparc/include/uapi/asm/msgbuf.h   | 37 --------------
 arch/x86/include/uapi/asm/msgbuf.h     | 35 -------------
 arch/xtensa/include/uapi/asm/msgbuf.h  | 50 -------------------
 include/uapi/asm-generic/msgbuf.h      | 57 ++++++++++++---------
 7 files changed, 35 insertions(+), 288 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0

