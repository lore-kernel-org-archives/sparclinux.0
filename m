Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456664;
	b=hqCmXgpUAkofxnlYefNhPd6uH/0qfYlS0QmMk5BgoKg+bA1lnicYueEi5k39thbpw9ji
	 EV3cLX1oJEBTvwvSck9lPYbx1ROrUTauN6nALs014FKXWFIDfcV2EHnMu3A73/Gxo6DKn
	 N6zSLkDf3bXCT4x188owF0+Cp7YE5iDgu42H9+FMod/B19yd/EYWo3BtToFKjMqeIb4pW
	 Lyox+Qmud4t1EN+X6aOgOIuiseuy2zA7atamY/uXFZUe/1TaQPY9/MEWSm2d3b4Ay/uvl
	 jNCeo8YrXl9ILSz5OUgblyUsvr3hzIE9SbLUkniQwG9mXF/Vqe3ISx5nyJPs2jzY9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=QEWEsnBehL2L8ESsho5LbOHLbx91DySCm3QSB1Tqiqg=;
	b=M3TJPBGcn9d1ji2Bitgp4XhQV3TvEmb1uJlo/gx97U6dB96KxbaP7OsaOYQEZO0SfLLu
	 5g5OrEiU3HNK0U45UKqxqbDMiFMynX8w8DxENhw+FURQaLl2IPDRdV4+6A5mgo95XJYoM
	 W7oPtwts4eVEyWVm890nClSpnzy5PX0wUgXDIUGLd5RymivTOoeBqCitk9cuke3OrFooo
	 FKXEkn59ElZ5iPdPVnzAF5iAN/0HDqmmOOS8blv8TKt+FQdMH99Q9tzw8QELsRLDMxl2F
	 Na2KM3gbGZonOYjGQJ44+fPvewoH1Ne9gi9egdBESd5i4NzZJmUt2E2wG5h5XuOZpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TglH9Pi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5498606A338;
	Wed, 16 Dec 2026 21:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TglH9Pi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1C61F00936;
	Wed, 16 Dec 2026 21:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456664;
	bh=QEWEsnBehL2L8ESsho5LbOHLbx91DySCm3QSB1Tqiqg=;
	h=From:To:Cc:Subject:Date;
	b=TglH9Pi6ZU3AdGutWFcnGpP1aFlxP1FR65WETUW5vIkRXmGLHmolqp+bH8/JCu8PZ
	 od4o47kICXsjtvXxOF2pCPQDIPX+d12QRgfGsSvf40cArANXnqyVJfViJ2XnRGySwM
	 6gykG0JhkCQQ53mhS1MsCCvHui+UNF2s0GVA4urTeQaMuqzbpur9XLdD1vE2KyTZyo
	 n/LgF+L0IU7FxYOv0Rx2waPNSxluYDXEga9VW8qjsx7lDckUrdTnTZvdKqOT32SrqL
	 94dcYh2KZxQ1wERqesllyiL8/fUUzsCPsg+PtOPHjje6nwdplSv8oJ9YdOjgb7zlPa
	 F78xsLir3NPqA==
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>,
	linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	linux-mips@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH v2 0/6] Drop architecture-specific msgbuf.h header files
Date: Wed, 16 Dec 2026 22:30:53 +0100
Message-ID: <20261216213059.23508-1-deller@kernel.org>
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

v2: (based on feedback Arnd Bergmann <arnd@arndb.de>)
- drop "defined(__BIG_ENDIAN)" as it breaks existing BE targets that use the
  low/high layout
- add comment that powerpc uses high/low layout for both big-endian and
  little-endian userland
- rephrase commit message in patch #1

Helge Deller (6):
  uapi: Fix struct msqid64_ds for big-endian architectures
  parisc: Use generic uapi/asm/msgbuf.h header file
  xtensa: Use generic uapi/asm/msgbuf.h header file
  sparc: Use generic uapi/asm/msgbuf.h header file
  powerpc: Use generic uapi/asm/msgbuf.h header file
  mips: Use generic uapi/asm/msgbuf.h header file

 arch/mips/include/uapi/asm/msgbuf.h    | 68 --------------------------
 arch/parisc/include/uapi/asm/msgbuf.h  | 40 ---------------
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------
 arch/sparc/include/uapi/asm/msgbuf.h   | 37 --------------
 arch/xtensa/include/uapi/asm/msgbuf.h  | 50 -------------------
 include/uapi/asm-generic/msgbuf.h      | 17 +++++--
 6 files changed, 12 insertions(+), 236 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0

