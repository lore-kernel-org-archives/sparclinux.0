Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598859;
	b=ur5xXVN7phofAgezlSmbzpi2vXON6UjPxhPJxv0cb9BQ9Zv2UgqN5ksI0MgOeOFyJNAj
	 uX/WO0jB1egp0Zm/I4lFaktiIcN2saOGw37EOBZ8y/uy/Z7JTTEzEdTv7jJtf5uQ9vk69
	 Go98mtbWsnGbmQhFlHb4r2ad7NQuiSl035YjNZ/knr24DSpbCWvQjgVlpRUfPKCgafi8/
	 Cl/Id9PDLWY3lGTeMoQq8WpO5HAXlG+0q5JXY1CDSElhuxRiVPAacnB16rpqlb1kNvd5j
	 jwtwLM9FzlU6vlJQY96yFzg+W5Bp6BAtLKydc6UXBzo7rz9zb4RAI9o+M3SAXcn4tKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=t+ryPJD3liR7wCUo5UyhnNt2/Pl2vcrWNUNH8j7rfy0=;
	b=YMuEzPt9NW2IaF/Ot7dzMINvbS2hqrxvt1oal/ELxEgqss46otG7rh0T1nAJWQbzRCYi
	 7qOZGfkSCQxu2p3tTYNOAtUMhIw21kH1+Jsf/pUq7ddajZW/Sx7YbV+kfXMUbsr/qldgb
	 1QxkVH3zVs0gXKkjF5rGpNeME9rr2g2rlPP77GG+R4w/Gp9BQ8Z0CC4K3qyERKjBbmNcF
	 9LzCwQDTZy5qVThjJzJDmcGZtIyuNO2lURO2fZTzhlEMFRDGsbY9GMfJkkDkmdeM68qFG
	 r5ISbnRzjZNmDh/DtniZSu8NUgNTdFX7sEp2zmz2bKtPuOJnQwnFdu82pUsZbuOhpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc0jgs2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B9D606A69B;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc0jgs2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9EA1F000DB;
	Fri, 18 Dec 2026 13:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598859;
	bh=t+ryPJD3liR7wCUo5UyhnNt2/Pl2vcrWNUNH8j7rfy0=;
	h=From:To:Cc:Subject:Date;
	b=dc0jgs2ziU4uBjefPs5QBQ44z1Vxtay01v6u+CceMIUlHNwFh+mu8HajvpIyTJsW8
	 ZDZCj9dkbuXyoSMwsnkFCmgq6ERH24rNuW7RfQPGOJ1IJG3wDAYilwvQoKIhS6zUtJ
	 8si3PER9ueb2rjHOQCdIVfOpDitspw7Oqux8IniK+aKTIzUF4YNLX5jORtJtPmJDKV
	 GSo5wqVthhSravXm+0nRVrkkYlfZZBCB5vwZioZEko6QtrLxXJAB5//kEGwkyGOVMc
	 1N88aGOpoOdFPB6X5UgKKDXR78fWsW4xVfF5Ff2SJgCNVPXM9UZlYyvZti9titeuSu
	 nJt6UtGhwu4+Q==
From: Helge Deller <deller@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	sparclinux@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	Max Filippov <jcmvbkbc@gmail.com>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v5 0/7] Drop architecture-specific msgbuf.h header files
Date: Fri, 18 Dec 2026 14:00:47 +0100
Message-ID: <20261218130054.3105-1-deller@kernel.org>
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
Patch #1 fixes the generic header to support all 32- and 64-bit
architectures.
All other patches drop the architecture specifc headers, so that
all architectures then use the generic header going forward.

v5: (based on analysis from sashiko-bot)
- Drop defined(__mips64) check, which lets MIPS n64 use __BITS_PER_LONG == 64
  while MIPS n32 falls through to the paired 32-bit branches that match struct
  compat_msqid64_ds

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
 include/uapi/asm-generic/msgbuf.h      | 55 ++++++++++++---------
 7 files changed, 33 insertions(+), 288 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0

