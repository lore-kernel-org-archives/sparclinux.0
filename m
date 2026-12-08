Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758340;
	b=Jb/d89xgOPXPdEZc83dtAiN86GNB4RFS5dYEfXvZD2XfNPkmvPTnJMAR8GAQFdbRB2w0
	 pP4pO0EZ5iVVJuCMIek7y8SVRVoqXHQqzl/H5FaHduvAFv1364P1HrgbS8Ti+H9MzDEGn
	 uPdmMh/s5gXSO9f/1liLn2qC+PQWfgMxpFhGec77Ar+PbjemNGnnMa3+lh6XHL/TBtLHc
	 l17XnR0X/JdYHJ55Xr0J1QU4l2ZFPU1xU6ukZn6+uuSVHJJIo/9ORfb9CpjtZVyHoE37x
	 2jFKdUMhFXzdygN1vn339WlwV+9+LiSJE6S2CxrJhEq6ZhFYaX8WRTyYbfdmme/bbMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758340;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=EP/BO/2X9u7Bg7zLVEUgg2Hzl2yIXV07KLbRQdUQvds=;
	b=G8dVCmtEHZrgfS9/pzhIF+En2NV0X6DVdYaTEpEmFlu5bhIyQ3ipw70R8X1STmW4gbHK
	 +WnIzjTiS/iGmFPyh95DN9YiAUYTwVil9S10bC2piIGmHJc/zt2ZMFfwt0jPLuETF4eiN
	 0esGOqXw4qQ2dK7qCtK5wbqmCb2jbJhU8keX6teKGteszQyh0fkddCL57WGXsEHZyqe8m
	 Sb9h8oIjiOUXWZjd1BnR9mUzJx2r2LS/52a3KCrJcOCR+idKrzZw8xSpPm+SkBseV+7u2
	 7Z4pzE49xGCAbzl1ZILBFpbAsrnvVaKkBuyWLC2XNJPtMB/vd24In9SX4CETEP2Peow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=pOamHVgK;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72CF606A32F;
	Tue,  8 Dec 2026 19:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=pOamHVgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=EP/BO/2X9u7Bg7zLVEUgg2Hzl2yIXV07KLbRQdUQvds=; t=1796758339; x=2112118339; 
	b=pOamHVgKzFn3BwwSTgjJan8bsUwp+Pl8Z+srhgxCIOR9QXGK4LFWw4+LBhGx+k4rndfx4xWNYma
	fIDiN2IVsZbPgkvAaut91wQNd8AMcICuUrYCiL7zqsHFSOkCW31/YsKkf26tbS30K7DgaFZ87dgji
	Uk2N3WPw/C571j4c7k0q5Pd7/mqxNA2hxmGpuyqd3wohvGP+/bUDs42YpdM0xZJWOmbv0EEPlWhVW
	6wxmc3wTftREFV8wlGSdB0erPtWAE3IYKxgstOZT3ZAraVtnu/eWoxhvN88ve8MbwjXUYCjVs3sQQ
	MeiVFFsz3eWMe6DkdOOGWC8vErgvxehN4D/A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0v9-00000003cRA-2VBy;
	Tue, 08 Dec 2026 20:32:15 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:36 -0300
Subject: [PATCH v11 12/16] syscalls: Avoid matching substrings in the ABI
 parsing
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
Message-Id: <20261208-tonyk-syscall_table-v11-12-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

Currently, the abi parsing for grep will match substrings. For instance, an
ABI called `abc` will match also the ABI called `abcde`. Use the space
limiter to match a complete word and avoid matching substrings.

While here, threat the return of grep command to avoid the script exiting
earlier and being able to do the cleanup.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Change in v11:
- Fix mathing all lines when ABI is not listed
---
 scripts/syscallhdr.sh | 5 ++++-
 scripts/syscalltbl.sh | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
index f2d670f45ec8..838acd4e8bb3 100755
--- a/scripts/syscallhdr.sh
+++ b/scripts/syscallhdr.sh
@@ -77,6 +77,9 @@ fi
 infile="$1"
 outfile="$2"
 
+# regex for matching abis in the syscall table
+entry_re="^[0-9A-Fa-fXx]+[[:space:]]+(${abis:-[^[:space:]]+})[[:space:]]+"
+
 guard=_UAPI_ASM_$(basename "$outfile" |
 	sed -e 'y/abcdefghijklmnopqrstuvwxyz/ABCDEFGHIJKLMNOPQRSTUVWXYZ/' \
 	-e 's/[^A-Z0-9_]/_/g' -e 's/__/_/g')
@@ -109,7 +112,7 @@ gen_hdr() {
 	tmpfile=$(mktemp)
 	offset_nr=$2
 
-	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
+	grep -E "$entry_re" "$input" >"$tmpfile" || [ $? -eq 1 ]
 	while read nr abi name native compat; do
 
 		if [ -n "$offset_nr" ]; then
diff --git a/scripts/syscalltbl.sh b/scripts/syscalltbl.sh
index 1e9cac32c02d..419b9c44f0aa 100755
--- a/scripts/syscalltbl.sh
+++ b/scripts/syscalltbl.sh
@@ -62,6 +62,9 @@ fi
 infile="$1"
 outfile="$2"
 
+# regex for matching abis in the syscall table
+entry_re="^[0-9A-Fa-fXx]+[[:space:]]+(${abis:-[^[:space:]]+})[[:space:]]+"
+
 nxt=0
 
 # gen_tbl(infile, offset_nr)
@@ -70,7 +73,7 @@ gen_tbl() {
 	tmpfile=$(mktemp)
 	offset_nr=$2
 
-	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
+	grep -E "$entry_re" "$input" >"$tmpfile" || [ $? -eq 1 ]
 	while read nr abi name native compat noreturn; do
 
                 if [ -n "$offset_nr" ]; then

-- 
2.56.1

