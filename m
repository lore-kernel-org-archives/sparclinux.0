Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868514;
	b=fNZjPh35m94Yw22foWUhrl6ke2LK+vbA0PpO3U08Vlr0tZXCLGoCXY8gl/5I3tNXt5A7
	 LFPZbTd/WEVLZHcguIDd73hQZc++Gj4OfPhmfSuPhbSCgY3gYzY/5tsZC1PcfEvSKzB72
	 CSZj7pl2kz8ZcrQEorWzPcN8iQ7dFrlpMId03t+9o6k/SQHDYSdgNWMDwTptPEZh733JF
	 QECUPTFv82cNvUdPPZDPIR7oX/IH8aQoltnvV/rYZbsqQbK0ijvQ9cevfk3JeObCsYnfg
	 9JXF/qN58w0Xuyz6GHR/PPruWRX4EkmcVA1ZGncYsZqvK0B9zmr1Y0MGyq9Q9TSvkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6CfNc0uVJ0YQUUVhZg2B05I988DiwzP610QGK/B6BVQ=;
	b=f/R7eoxvFZGkvjvw6tmRTxb6+DQu4vGCzUDzoAWsBtUqHjq/C6vJ25wkj4KKPDLdhr1q
	 iBJk8OAy+MHpBWZwriFh4W8uQZKc0ALU28mF1/3Ft23BZJ2uFJbh2GuoenSGFyc+YPgyQ
	 1Y+j4K/12cbb99nH0EER9M4KuA5V2BVcyxegpA4n8WvLxfKi39FsawaJctpDV30KWuAUn
	 4N6r81lpUHInqxMbwT0kAV56TUbsLU0DIFcM7wxkIq6IEkwME8LfqNzoPl3kVYnD2lYb8
	 x0wWf0cPLbqUXsGL3Uv6kxeWeclev3F8MGRDWr0zAf0sdtgfgKHoUZ5rd7hqWkxZd4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAhpoYho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E00D606A336
	for <sparclinux@vger.kernel.org>; Mon, 21 Dec 2026 15:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAhpoYho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34241F000DC;
	Mon, 21 Dec 2026 15:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868513;
	bh=6CfNc0uVJ0YQUUVhZg2B05I988DiwzP610QGK/B6BVQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UAhpoYho6TDwRj9HzD4IiJ1sYDzNJ0rRRwdoZXIyFCqqewmj7VuWRE9Mhru9IsK9o
	 l9yEe7pjeQpRJ2Aqg+0pba4e7wn6njcMNEkAkGhGjKrTAPN2YKJkGTmADV/MdYVDFS
	 xsvXjpMJcPwhY4e+PM5fUfVtvlixi1Gv1NInW+XJEUwvjMqMub8tl39y4ShryfI+al
	 EsYi3hBjHl/q9Xy0s2E22xNi5vImYO1dN8PcQEcfrbWClV9ZbHFHfe2jCHKrxGApNH
	 hyKr9AX3xoYSX5DLEb0mZbBhji5Xs1gzDr/kCUsn/uDdBSLxyL11+EZAr1B0kK/Atl
	 0YcdkQMqSIO7g==
Message-ID: <sashiko-outbox-281901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] sparc: populate sysfs cache topology information on
 sun4v
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Engelhardt" <jengelh@inai.de>, sparclinux@vger.kernel.org
In-Reply-To: <20261221153658.13967-1-jengelh@inai.de>
References: <20261221153658.13967-1-jengelh@inai.de>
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
Date: Mon, 21 Dec 2026 15:55:13 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] sparc: mdesc_cache_walk() resets num_leaves on fill pass
  causing -ELOOP
- [High] sparc: C99 declarations in mdesc.c break gnu89 kernel
  compilation
- [High] sparc: undefined cmp_int() and C99 declarations break build
- [Medium] sparc: mdesc_cache_walk() error path leaves fw_token and
  unsorted leaves
- [Medium] sparc: mdesc_cache_set_shared() desynchronizes sibling
  shared_cpu_map
- [Medium] sparc: mdesc_cache_walk() misses direct cache arcs and
  exec_unit nodes
- [Medium] sparc: mdesc_cache_walk() breaks !CONFIG_SMP on non-zero boot
  CPU ID
- [Medium] sparc: TOCTOU race with mdesc_update() leaks bogus fw_token
  on error
- [Medium] sparc: O(N*M) MDESC scans and unmemoized cache DAG walks per
  CPU
- [Medium] sparc: un-deduplicated DAG counting over-allocates cacheinfo
  arrays
- [Low] sparc: malformed kernel-doc comments trigger W=3D1 build warnings
- [Low] sparc: large struct cacheinfo on stack in cache_leaf_swap()
--

commit 7bc56dfe8d72705a8dc6d3b94c358cef6a52f34b
Author: Jan Engelhardt <jengelh@inai.de>

sparc: populate sysfs cache topology information on sun4v

This commit implements init_cache_level() and populate_cache_leaves() for
sun4v by walking Machine Description (MDESC) cpu, exec-unit, and cache nodes
to populate generic sysfs cacheinfo entries and shared_cpu_map bitmasks.

> diff --git a/arch/sparc/kernel/mdesc.c b/arch/sparc/kernel/mdesc.c
> index 8e645ddac58e2..e0092cc25be93 100644
> --- a/arch/sparc/kernel/mdesc.c
> +++ b/arch/sparc/kernel/mdesc.c

[ ... ]

> @@ -1243,6 +1244,220 @@ void mdesc_fill_in_cpu_data(cpumask_t *mask)
>  	smp_fill_in_sib_core_maps();
>  }
> =20
> +/**
> + * Return the MDESC node for a "cpu" object whose "id" property
> + * matches @cpuid.
> + */

[Severity: Low]
This comment and the other five /** comment blocks added by this patch
(above mdesc_cache_fill(), mdesc_cache_set_shared(), mdesc_cache_record(),
mdesc_cache_walk(), and init_cache_level() in prom_common.c) trigger
scripts/kernel-doc warnings on W=3D1 builds because they lack kernel-doc
function headers and parameter descriptions.  The init_cache_level() comment
also repeats "from from".  Using plain /* openers avoids the W=3D1 warnings.

> +static u64 mdesc_find_cpu(struct mdesc_handle *mdh, int cpuid)
> +{
> +	u64 iter;
> +	mdesc_for_each_node_by_name(mdh, iter, "cpu") {
> +		const u64 *id =3D mdesc_get_property(mdh, iter, "id", NULL);
> +		if (id !=3D NULL && *id =3D=3D cpuid)
> +			return iter;
> +	}
> +	return MDESC_NODE_NULL;
> +}

[Severity: Medium]
Can this scale poorly during boot on large sun4v systems?

cacheinfo_sysfs_init() runs detect_cache_attributes() for every online CPU,
and each CPU calls mdesc_find_cpu() twice, linearly scanning the MDESC from
node 0 for O(N * M) work across N strands and M MDESC nodes.

In addition, mdesc_cache_record() does not return early when seen_cache() is
true (nor deduplicate on the counting pass), and mdesc_cache_set_shared()
recursively walks backward cache arcs without visited-node tracking for eve=
ry
sharing CPU.  On systems with hundreds to 4096 strands this performs millio=
ns
of redundant MDESC scans during boot.

[ ... ]

> +			if (strcmp(tg_name, "cpu") !=3D 0)
> +				continue;
> +			const u64 *id =3D mdesc_get_property(mdh, cpu_node, "id", NULL);
> +			if (id =3D=3D NULL)
> +				continue;
> +			if (id !=3D NULL && *id < maxcpus)
> +				cpumask_set_cpu(*id, &leaf->shared_cpu_map);

[Severity: Medium]
Does this desynchronize shared_cpu_map across sibling CPUs during CPU
hotplug or when booting with offline CPUs?

When a CPU is offlined, cache_shared_cpu_map_remove() clears it from every
online sibling's shared_cpu_map.  When that CPU is brought back online,
mdesc_cache_set_shared() sets bits in the local CPU's shared_cpu_map for all
possible MDESC CPUs without filtering by cpu_online(), and never sets the
re-onlined CPU back into already-online siblings' shared_cpu_map.

Because mdesc_cache_record() sets cc->cpu_map_populated =3D true, generic
cache_shared_cpu_map_setup() returns early and skips the bidirectional upda=
te,
leaving online siblings permanently missing the re-onlined CPU.  Note also
that mdesc_cache_record() checks *leaf_count >=3D cc->num_leaves before
seen_cache() and still recurses into child arcs on already-seen nodes.

[ ... ]

> +	} else {
> +		++cc->num_leaves;
> +		if (cc->num_levels < *level)
> +			cc->num_levels =3D *level;
> +	}
> +
> +	mdesc_for_each_arc(iter, mdh, cache_node, MDESC_ARC_TYPE_FWD) {

[Severity: Medium]
Does counting every DAG path without deduplication permanently over-allocate
each CPU's cacheinfo array?

When multiple exec-unit or L1i/L1d paths converge on shared L2 and L3 cache=
s,
init_cache_level() counts every path into cc->num_leaves, which
detect_cache_attributes() passes to kcalloc().  mdesc_cache_walk() later
lowers cc->num_leaves to the deduplicated count without shrinking
cc->info_list.

With default SPARC64 CONFIG_NR_CPUS=3D4096, sizeof(struct cacheinfo) is 576
bytes, so DAG path inflation pushes per-CPU allocations from kmalloc-4k into
order-1 kmalloc-16k slabs and wastes tens of megabytes on large systems.

[ ... ]

> +int mdesc_cache_walk(unsigned int cpuid, bool fill_it)
> +{
> +	unsigned int leaf_count =3D 0;
> +	struct mdesc_handle *mdh =3D mdesc_grab();
> +	u64 cpu_node, eu_arc;
> +	int ret =3D 0;

[Severity: Medium]
Can an asynchronous MDESC update between init_cache_level() and
populate_cache_leaves() trigger a crash on teardown or stale leaf counts?

init_cache_level() and populate_cache_leaves() each call mdesc_grab()
separately without serializing against kldomd's md_update_data() ->
mdesc_update():

CPU0                              kldomd
detect_cache_attributes()
  init_cache_level()
    mdesc_grab() -> mdh1
    mdesc_release(mdh1)
  kcalloc(num_leaves, ...)
                                  md_update_data()
                                    mdesc_update()  <-- cur_mdesc =3D mdh2
  populate_cache_leaves()
    mdesc_grab() -> mdh2
    mdesc_cache_record()
      leaf->fw_token =3D cache_node
      return -ELOOP               <-- goto out; fw_token left set
  free_cache_attributes()
    of_node_put(fw_token)         <-- invalid pointer dereference

Because of_have_populated_dt() is true on SPARC, cache_shared_cpu_map_remov=
e()
passes the uncleared integer MDESC index in fw_token to of_node_put(), which
dereferences it in kobject_put() when CONFIG_OF_DYNAMIC is enabled.  If the
new MDESC instead has fewer leaves, cc->num_leaves shrinks while
cc->num_levels stays stale and mismatched leaf counts across siblings can
index sib_cpu_ci->info_list out of bounds during removal.

> +	if (mdh =3D=3D NULL)
> +		return -ENOENT;
> +
> +	cpu_node =3D mdesc_find_cpu(mdh, cpuid);

[Severity: Medium]
Does this break !CONFIG_SMP kernels booted on a non-zero physical strand ID?

On !CONFIG_SMP, Linux only has logical CPU 0 (num_possible_cpus() is 1),
while the boot strand's MDESC id property is real_hard_smp_processor_id()
(as handled in fill_in_one_cpu() in this file).  Passing logical cpuid 0 to
mdesc_find_cpu() fails with -ENOENT or walks the wrong strand, and
mdesc_cache_set_shared() checks *id < maxcpus without mapping the boot stra=
nd
ID to logical CPU 0, leaving shared_cpu_map empty.

> +	if (cpu_node =3D=3D MDESC_NODE_NULL) {
> +		mdesc_release(mdh);
> +		return -ENOENT;
> +	}
> +
> +	reset_cacheinfo(cpuid);

[Severity: High]
Does calling reset_cacheinfo(cpuid) unconditionally here break every
populate_cache_leaves() call?

detect_cache_attributes() first calls init_cache_level() to compute
cc->num_leaves, allocates info_list, and then calls populate_cache_leaves()
-> mdesc_cache_walk(cpuid, true).  Zeroing cc->num_leaves on the fill pass
causes mdesc_cache_record()'s (*leaf_count >=3D cc->num_leaves) check to
evaluate 0 >=3D 0 on the first cache node and immediately fail with -ELOOP.
reset_cacheinfo(cpuid) should only run when !fill_it.

> +	mdesc_for_each_arc(eu_arc, mdh, cpu_node, MDESC_ARC_TYPE_FWD) {
> +		u64 cache_arc;
> +		u64 eu_node =3D mdesc_arc_target(mdh, eu_arc);
> +		const char *node_name =3D mdesc_node_name(mdh, eu_node);
> +
> +		if (strcmp(node_name, "exec-unit") !=3D 0)
> +			continue;

[Severity: Medium]
Does hardcoding "exec-unit" here and in mdesc_cache_set_shared() miss sun4v
platforms with direct cpu -> cache arcs or "exec_unit" nodes?

Existing sun4v MDESC code in this file handles both layouts: fill_in_one_cp=
u()
follows direct cpu -> cache forward arcs (such as on UltraSPARC T1) as well=
 as
two-hop arcs, and set_proc_ids() matches both "exec_unit" and "exec-unit".
Skipping those nodes causes cacheinfo discovery to find zero leaves or leave
shared_cpu_map empty on affected systems.

> +		mdesc_for_each_arc(cache_arc, mdh, eu_node, MDESC_ARC_TYPE_FWD) {
> +			u64 cache_node =3D mdesc_arc_target(mdh, cache_arc);
> +			node_name =3D mdesc_node_name(mdh, cache_node);
> +			if (strcmp(node_name, "cache") !=3D 0)
> +				continue;
> +			ret =3D mdesc_cache_record(mdh, cache_node, cpuid,
> +						 &leaf_count, fill_it);
> +			if (ret !=3D 0)
> +				goto out;
> +		}
> +	}

[Severity: Medium]
Can jumping to out: on a mid-walk error crash the kernel or corrupt sibling
cache maps during detect_cache_attributes() cleanup?

If mdesc_cache_record() fails after populating at least one leaf (for examp=
le
when a later cache node lacks a "level" property), jumping to out: skips
clearing the raw integer MDESC node indices stored in leaf->fw_token and
skips reducing cc->num_leaves, while populate_cache_leaves() leaves info_li=
st
unsorted.

detect_cache_attributes() then calls free_cache_attributes() ->
cache_shared_cpu_map_remove(), which passes the non-NULL integer fw_token to
of_node_put() (crashing in kobject_put() when CONFIG_OF_DYNAMIC is enabled)
and indexes online siblings' sorted info_list arrays using the unsorted,
unreduced index.

> +	if (fill_it) {
> +		/* Reduce count to actually populated slots. */
> +		struct cpu_cacheinfo *cc =3D get_cpu_cacheinfo(cpuid);
> +		cc->num_leaves =3D leaf_count;
> +
> +		/* We have the sharedness bitmaps and don't need fw_token. */
> +		for (size_t i =3D 0; i < cc->num_leaves; ++i)
> +			cc->info_list[i].fw_token =3D NULL;
> +	}

[Severity: High]
Does this C99 for-loop declaration break compilation of mdesc.c?

The top-level Makefile compiles with -std=3Dgnu89 and
-Wdeclaration-after-statement, so both this loop-initial declaration and the
mid-block "const u64 *id" declaration in mdesc_cache_set_shared() fail the
build on SPARC64.

> diff --git a/arch/sparc/kernel/prom_common.c b/arch/sparc/kernel/prom_com=
mon.c
> index c9ec70888a394..137d84b89e483 100644
> --- a/arch/sparc/kernel/prom_common.c
> +++ b/arch/sparc/kernel/prom_common.c

[ ... ]

> +static int cache_leaf_compare(const void *va, const void *vb)
> +{
> +	const struct cacheinfo *a =3D va, *b =3D vb;
> +	int r =3D cmp_int(a->level, b->level);
> +	return r !=3D 0 ? r : cmp_int(a->type, b->type);
> +}

[Severity: High]
Is cmp_int() defined anywhere in the kernel headers?

prom_common.c is built unconditionally for both SPARC32 and SPARC64, and
cmp_int() does not exist in the kernel tree.  With
-Werror=3Dimplicit-function-declaration and arch/sparc/kernel/Makefile's
-Werror (which also turns the -Wdeclaration-after-statement in mdesc.c into=
 a
hard error alongside -std=3Dgnu89), every SPARC build fails to compile.

> +static void cache_leaf_swap(void *va, void *vb, int size)
> +{
> +	struct cacheinfo c;
> +	memcpy(&c, va, size);
> +	memcpy(va, vb, size);
> +	memcpy(vb, &c, size);
> +}

[Severity: Low]
Can sort() be called with NULL for swap_func instead of keeping this helper?

struct cacheinfo embeds cpumask_t by value (~576 bytes at SPARC64's default
CONFIG_NR_CPUS=3D4096), putting a large buffer on the kernel stack here.
Passing NULL lets lib/sort.c use its built-in in-place 64-bit word swapper
with constant stack space and no indirect call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153658.1396=
7-1-jengelh@inai.de?part=3D1
