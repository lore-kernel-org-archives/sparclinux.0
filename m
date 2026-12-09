Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806868;
	b=OV3G2SGfBtgADe5N5FRR08KUs+rv8SzHJJAc2eyZS84mb16/Y1fP+6EsOlSyP1VBUd+8
	 hQe5IP6XpJXxWNvnAJ+8uIugwE6iLGZmrYzA9oWfC/6BynbIdbkqUtnljYTLVVZ/8loRS
	 XL6Fv7VIVctPoNOoi8zqdcDQpmIrVsM06rxhBsnj+qG1L/RozIVe3YHCudGXGDb4grHHg
	 qBkMGe2Wzv9gTKxDZ/fy0xYUpXssNf2auk4bkdZQuuxmTovvgo1pPNZOe5UGeJk7ukf3V
	 8wc2+TalfW1gHH84ulmN5xb4+/khr67HPq209mpYAHMmaGX2DmOpiV1HnYO9/iKi8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bkRja2JZNW2BiEII1jqowQYcwQE2EDyqfRjZodC9LAk=;
	b=aYR+kM/jCqj5SjEoeKZKklNIdStX71XnERTo7Ec04MitcRTS9CLkqt9vlvSkhs8oFyOg
	 Cdq5YFtySEmvxhe+AO2XBixe64xxX1xbgOZbnWkwqxATZh9RLdM533ak+thaf1puA+LFv
	 gle9ZgobfOXxXqL0ve5BOwOA7YfdSJYvJoy9ApDAU0qtXWPP4Dv92MJ0qRxKXDdYnmLG6
	 YyUZG83qFm8H8bpMIg12dYvkiS7hlu7BMbCUT9QT3w1R4g/1MWYhLPF3iRWshKbb2ahZQ
	 F1obpCYtNUuebUUoZ+93ssEJu4FTVr9rODe+5gr+MkPrxzMfV7jOSPJeta3uRmCqzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eh5lrX4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75195606A32D
	for <sparclinux@vger.kernel.org>; Wed,  9 Dec 2026 09:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eh5lrX4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40CFE1F00A04;
	Wed,  9 Dec 2026 09:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806868;
	bh=bkRja2JZNW2BiEII1jqowQYcwQE2EDyqfRjZodC9LAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eh5lrX4P587XO493cUyOhaUxrAa5sJ7yll5nQQFqa4qLE6+egma/0dOnGlX6pHx+/
	 oznOaUDBMpScn16mflBSH4LEvBOxBAD+Sj8N0Ncs6h+IzgHwheGI605Bc6GHQV+xvf
	 zSJm4M6VUryk64yUBg5JMXphJxi33PTTPFrEZbEa7YRky3Ijuzjil0FQy+QNpoLXVR
	 KPB8bVYSpt332XvXo2cu7AZYqKdb1r9EPr4oEzSZF0fDwCCfvyaC201Yoh9+cXPYgt
	 JQi3vVwQqvi69MvbqwbOD8E3cA9LCO8coyDJGp9PAeUE8x1rSxYHv3GZQCLOBLSt8z
	 Nf8Ke0IgLrwYQ==
Message-ID: <sashiko-outbox-258320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] sparc: Fix leaked platform_device references from
 of_find_device_by_node()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ma Ke" <make_ruc2021@163.com>
Cc: sparclinux@vger.kernel.org
In-Reply-To: <20261209082852.794971-1-make_ruc2021@163.com>
References: <20261209082852.794971-1-make_ruc2021@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:01:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sparc: commit message falsely cites of_address_count() and
  of_device_alloc()
--

commit 26f26a0a91b112d9130806e5edda664a1b24ba5f
Author: Ma Ke <make_ruc2021@163.com>

sparc: Fix leaked platform_device references from of_find_device_by_node()

This commit releases the platform_device references obtained from
of_find_device_by_node() in irq_of_parse_and_map(),
of_address_to_resource(), of_iomap(), and of_propagate_archdata(),
including on out-of-range index paths.

> Release the reference on every path out of the function, including the
> one taken when the index is out of range, which returned while still
> holding it.  of_address_count() probes by calling
> of_address_to_resource() with an increasing index until it fails, and
> of_device_alloc() uses it to size its resource table, so that path is
> walked for every platform device created from the device tree.

[Severity: Low]
Is this description of of_address_count() and of_device_alloc() accurate?

There is no of_address_count() helper in the kernel; of_device_alloc() in
drivers/of/platform.c loops directly over of_address_to_resource().

More importantly, of_device_alloc() is compiled under CONFIG_OF_ADDRESS,
which depends on !SPARC in drivers/of/Kconfig.  sparc creates platform
devices from the device tree via scan_of_devices() and scan_one_device(),
which do not call of_address_to_resource().

Dropping the reference on out-of-range indices is still necessary for
callers that query an out-of-range index, so removing this claim would
keep the commit message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209082852.7949=
71-1-make_ruc2021@163.com?part=3D1
