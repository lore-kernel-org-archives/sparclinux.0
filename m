Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897220;
	b=wVKe37lWPiQQvy+IyIZKZpk1FZPVMiLnPRb9yWqXxPEsUYPQsxHahdb06q41wULy0fl8
	 Lle2foRpk0ZtbZC8kdcVq6huqSO8Y20GBomyfebmB9mmWUtnmMldseX7b/l/vXWzFKt4d
	 P0gnxw1RAcg1p6ttxvI4Mqp29ffHlUTbphQfD9T64SmsO8gyIZT4O8cL4efy+DXbC6t6R
	 iK6yXHHjOp2pxL5D5/LJGU+XG9euaPTNNNbSTRAVB4OPd2S0r/Ak2+jIKwArZjUVGgpMG
	 jY86h7DJaKn/mfKe6IVX+vQfarnO+lxmNttC/ZaaufBPdFCN987/QfDvTWnGo8B0Ypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897220;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZxihYBPV228/RPEOBM5w1Xtn8PSagTH6iA7gPQQCubM=;
	b=ijRVHxsVnP4v/BfFAnpiuFA4SOLMfq3TljfhOsXQY2Ce9+tujN+zQNrNKyM35v5BlADg
	 P/QOwEx8H2YIk8uYipIniYBAZRyrv3yD7+WsM0+59UAX5mIcRBLU46iUDwGsIIMcjSiYE
	 poOB7BLp9ispIQWxNIWJMQKZKhabPX66dvn70XLAowoIlpegszSKsJ9xknyl3pg8tXIKJ
	 zhO63+sI9pozggiKyO/aD0yg2JFMdHF2jFSqLR61yAYvUtwnR0SMro22Noytv3PKhNrc9
	 1JkVtR9h1IT8Z3fQ4VnjU+7/uZQPtBidKeKacH1oVc+uxLXhTsHa8TEEvLwUO/KyH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbsZvPHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604D0606A31A;
	Mon, 21 Dec 2026 23:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbsZvPHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC031F000D9;
	Mon, 21 Dec 2026 23:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897220;
	bh=ZxihYBPV228/RPEOBM5w1Xtn8PSagTH6iA7gPQQCubM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=XbsZvPHdONHGD3/TEbfwSzCTXYKwpql3m6l5+heQJsEmoyMI/LjdeDD5+NdYqkyye
	 uflIwA7fh4VV97NajvzMXmqQTNjQCLJ+r1O4S1YMuJWzsngIjC9wygmJMQhrtFy3Cy
	 yvNMQx6S52jU6KIIXqttZkMz691EYyZcF17h8VIf6TjkQ+vSa5O0vV6CClGUbcGr0f
	 M9ni+KAVQjl4FneKVdQOQQsMfVuud9Wu00zZAxmQMz+wQn1FGfnijo8rKaqcG+Fk0i
	 gO7W5ODRXIJbJGt0GfvwVhGM6Ytak9lbpMHa9+O7SQ3lqCmPfnog+2Ljkhvj6awxMx
	 Q+LdFvbynOxUg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32D1A3808236;
	Mon, 21 Dec 2026 23:53:40 +0000 (UTC)
Subject: Re: [GIT PULL] sparc updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <a3d6f90c-c6b1-4e6e-a112-9853387110e6@gaisler.com>
References: <a3d6f90c-c6b1-4e6e-a112-9853387110e6@gaisler.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <a3d6f90c-c6b1-4e6e-a112-9853387110e6@gaisler.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.git tags/sparc-for-7.5-tag1
X-PR-Tracked-Commit-Id: c95443b98771a74c6689f5e7bbc56794fe95f550
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 19389f58b3b6266ac375bacdcf161bdc30e49777
Message-Id: <179789721870.470419.1910690701782182914.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:38 +0000
To: Andreas Larsson <andreas@gaisler.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, David Miller <davem@davemloft.net>, sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 12:39:24 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.git tags/sparc-for-7.5-tag1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/19389f58b3b6266ac375bacdcf161bdc30e49777

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
