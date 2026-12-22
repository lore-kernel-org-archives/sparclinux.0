Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902460;
	b=SKlV0gCy997iVBZUukGnhqcEDSoC57VUUM7G+B4hpxZNvn7ZRMh3aovanGBE7BlK8uiO
	 LqTpaIj1szvUqjW0e59dlg7QZVAzoIYXmdVpzrkwNGSpLbOOAEJfreEcPH14KHhFpDN4t
	 k11fc7naQRs3/YxfeiZVmFUWFrT/mmrliyDMcsGGyVe3KsJDZPCs5rmjr+CLa3GZ0WwGQ
	 pMSro1apAnaOs0dbvwgCRoKOQKQDB7d9nBYaHOo7cpVNWODxYCgGjitQ5JE9JSEsBHILJ
	 vwth0+7Wy0XCuvZrhKqBpJy8GQf6+G5W2HU+zj+vncCtOFtTVBui/CIFClNLszlMH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902460;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dR4Lke6589ALATVFN/if+gDmS3v3tk0UzbxUzPU0v1w=;
	b=5mLZolFDn/+HELQqzzpjDG++Dvz+zrf5mvcP2ZLBEjoje0tVhE75CfEHhgoE2ZGfLiaA
	 swb2+oan8+UATMFQNKwDFjvETKXuRn06FwtSkgtlOPEw1voeqfGiVEm5aqNqX6+j8VJ3T
	 A2xVhMFQILkGmCZzziSJP+K2mIfRi/PSIXR7SeHMo6EOTAf2ogQPT2ndJA2FsgTZninbq
	 EcuFxSxhLIrLGv3ybF5yj3qeBf/uVFQ2p3oclafSVIPe2SdgCYvXoMrdIOehgmF9z7STB
	 6g02nsdFvBSSZPIMWLoKh6A7hHlVkpqOb2WNrxIgIiGK/pJhJTZOh7PybnVk72lbJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mpUrBgSz;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C99606A334;
	Tue, 22 Dec 2026 01:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C99606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mpUrBgSz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797902460; x=1829438460;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dR4Lke6589ALATVFN/if+gDmS3v3tk0UzbxUzPU0v1w=;
  b=mpUrBgSzQtsjrsViudzP4sENCMfb5j84FoN08kcq/bGsTqNcXEO+XzYe
   eMuFkbwpvzie6fzCpylFcScOux2ug0PnuIX3Yz1dJUwug+M+EK6T6TqAr
   Dvl2ixCj+F8lw63bpmofI4SxbG3VgnCxuSp3ZYkDw3k2fzvPanxkOP0c0
   klT5xdU9OE3ir77aSaU678kIXBMzi1OGeDaELmpb3L7hjaSqbr6bJXa9H
   3N8oT54FZgO5ahDed3pa+kQRf3G1/LPtPHzKjKe93lMRMFDlFfw29Mpc6
   kVzV8PyRvCfzcq5ivQJeQuN/1H8h5/fs6MMrt9J/MIAxkzij81vmydG9S
   g==;
X-CSE-ConnectionGUID: V5mtNvTlTPaOEh/yGCZ5fg==
X-CSE-MsgGUID: 34o+Guj6SRixJETlp3amKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7139671"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7139671"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:20:59 -0800
X-CSE-ConnectionGUID: OXxgK5BQTJyzryanen9t5A==
X-CSE-MsgGUID: 3vUsne0gTj+HC4sEFYi3GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19129039"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 21 Dec 2026 17:20:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfoYh-000000000bf-0gOI;
	Tue, 22 Dec 2026 01:20:55 +0000
Date: Tue, 22 Dec 2026 02:20:49 +0100
From: kernel test robot <lkp@intel.com>
To: Jan Engelhardt <jengelh@inai.de>, sparclinux@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org, glaubitz@physik.fu-berlin.de,
	stian@itx.no, davem@davemloft.net, unixpro1970@gmail.com,
	andreas@gaisler.com
Subject: Re: [PATCH v4] sparc: populate sysfs cache topology information on
 sun4v
Message-ID: <20261222022016.mXIQdaZK-lkp@intel.com>
References: <20261221153658.13967-1-jengelh@inai.de>
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221153658.13967-1-jengelh@inai.de>

Hi Jan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on v7.4]
[also build test WARNING on linus/master next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jan-Engelhardt/sparc-populate-sysfs-cache-topology-information-on-sun4v/20261221-163548
base:   v7.4
patch link:    https://lore.kernel.org/r/20261221153658.13967-1-jengelh%40inai.de
patch subject: [PATCH v4] sparc: populate sysfs cache topology information on sun4v
config: sparc64-defconfig (https://download.01.org/0day-ci/archive/20261222/20261222022016.mXIQdaZK-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222022016.mXIQdaZK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222022016.mXIQdaZK-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: arch/sparc/kernel/mdesc.c:1246 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * Return the MDESC node for a "cpu" object whose "id" property
   Warning: arch/sparc/kernel/mdesc.c:1261 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * Obtain the properties of a given MDESC cache object node and fill in the
   Warning: arch/sparc/kernel/mdesc.c:1302 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * Populate the sharedness bitmap of a given struct cacheinfo by walking up the
   Warning: arch/sparc/kernel/mdesc.c:1344 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * For a given MDESC "cache" object node, copy properties, and recursively
   Warning: arch/sparc/kernel/mdesc.c:1403 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * For a given Linux CPU @cpuid (hardware strand), find the corresponding "cpu"

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
