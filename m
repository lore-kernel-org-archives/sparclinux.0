Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168228;
	b=shdFUo0EBZ4BJYaAGSTqSDoXo1QEIAmfaKtS0FKnoIfcTC3GDzMTCpI9bY0By1nlkH/C
	 00za9NaUfhhycyJqdepZ2l82Pm9i7hrF9zGk8A+RdAoeDYjDJ0+hyKuIbTWD0FLt8Nqy6
	 sil/v2kHQHf/OzvlgyJNAcHRto8X66TT0WlCJLjxNhPFe3sWCtWWH1eVasVQTAW6Pfhm2
	 UpPa1O8xpRDnGjMc+4mofgulKvwZGxBwmsNVttsqNpCHKico4JBUUdl2biVbKdF8ytxgu
	 rojp1Z/ExeakHVYRb9bLD6bwRgsZfLKbY2R0LHiG7eLlNAesaiBOYHOKfowbDSeL7zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+qpvaUbU7LbuzCZNBEvVrgTV1EsZ1C+4I6u26mi0kHc=;
	b=nPwNXghBd96bTVxjCcr7JVBCbx71PXXEe+z4I3llTWLq3aV0MgG8dZ+S78ogwXhosBW9
	 zd+rKVWyz2E3f1CR0xQlQQdzu9nd8/OWvfgylxIFQXOEQ/51H/larM/gc6UZazYtqJNTv
	 kCZEWX3AFDp9q3aHRQXDIl+IkdiYQ2s3i+20XkVxhppZpVSve9PuNvWNqdNbyegb+nsYU
	 8K0Pt5jjTuw/obnieVJbta2y1ktIfUu4Peh5hyALWJP10jt8gCCNa69M9wyUG32oeiGvF
	 xFMVlHLujoC3QDEmFxcMrcUJzLayO/Q9BXkAUOpJtrpY+XsuoEyEqdjzEXc5fFj40cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD28606A699;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C780B1F00936;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168228;
	bh=+qpvaUbU7LbuzCZNBEvVrgTV1EsZ1C+4I6u26mi0kHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiNuzVEj3zwIbjjg949r1CyN0Oct4Fzel234TSCpyHNrcgJPxINCBw3boMdL77Oas
	 TnbluMFwtmT1HsLpjF3q9qVsyTUJLuo7EObITBV50+ZswXwpuyJ/O/LHEzrCdCHR7H
	 fL3xDTsT5OA+GpcBAB/5ts4ZbKl0h2a0IuZcc/hfIScfkdCfvV25B1fJOTN5MHXE4P
	 uub1vmi/MLr/ABSu6TCoeidfCE9mJy+K4r3pN0v8CplhHlgIMplCM/kVK55hL3NLwN
	 xmQr5vfV/u1ACzEnD/CoxsnnMmt1GG5mpgijh6BYuKtwLd4rOrMT2JtKaXzcO0UDxB
	 D9tElq6DikSVw==
From: Will Deacon <will@kernel.org>
To: Shuah Khan <shuah@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	=?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Ricardo=20B=2E=20Marli=C3=A8re?= <rbm@suse.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] selftests: report per-suite build results without failing the build
Date: Sun, 13 Dec 2026 13:22:48 +0000
Message-ID: <179710071553.2790638.16874321939438298354.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014200115.1363363-1-sashal@kernel.org>
References: <20261014200115.1363363-1-sashal@kernel.org>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 14 Oct 2026 16:01:08 -0400, Sasha Levin wrote:
> Building the selftests succeeds as long as one target builds, so that a
> single broken suite does not cost CI systems the coverage of all the
> others. Commit cad6f32665cb ("selftests: Deescalate error reporting")
> restored that policy after commit 7e47389142b8 ("selftests: Preserve
> subtarget failures in all/install") had made any failure fatal. The
> other side of the policy is that make cannot say which suites failed,
> and CI systems fall back to guessing from the installed files, which
> misses suites that installed their scripts but failed to compile and
> flags suites that legitimately install nothing.
> 
> [...]

Applied the arm64 Makefile fix to arm64 (for-next/selftests), thanks!

[4/7] kselftest/arm64: keep building and installing after a subdirectory fails
      https://git.kernel.org/arm64/c/e2f9b1b9efc2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
