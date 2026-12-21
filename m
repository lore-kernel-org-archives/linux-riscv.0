Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CE8606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 03:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMTfAMQS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRt2YhH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=elznediijreIWXHDGy8aGmRR8cKq//i24Qpdebr1FH0=; b=pMTfAMQSbQB3eoY2lnQZNHwKBJ
	jlQ0pBogyD6GNcTWgd+Uwl+OCMDmScts4ZnsSfXlZfgByrljZ9xt2FTBZKbXu99G/SdOuHpOlc4AZ
	b8wgyXwOta3zBE3yiBaHLgDCypwUZ48W2A+UcRR+qND7gwQa0zMLwxMxSWHC9uM/PftpOhzIKOuQh
	En8k362yjH17F3hYWzO/S5HIDo4wYv/ZWPBS1vdWt/g1XizLVgBGU+6POk+lTZxhhfC3Ga13ocC4e
	UPS00lesh0y6Rvs4lAcmOXIBcz451vpTUepriAdl8lzd7hu0o0u9bVZdjv9lcvBhwP/oYaKAM9d6n
	ubF4+zbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfTmj-000000077DD-0p1E;
	Mon, 21 Dec 2026 03:10:01 +0000
Received: from mgamail.intel.com ([192.198.163.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfTmg-000000077CG-0btl
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 03:09:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822598; x=1829358598;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sWIHUMYhlmm/UCmbTf2gm4ITxS9Gbpvu/HvI5zkkSVs=;
  b=eRt2YhH3tG3JJ9XZcxp4rrJ/LhIzVU7JYLhw6yilyZDVnDY4w2bcEgxg
   ILoWyIdmKj3d5FAZfeVrEr7DLCdZP3a90iZ8myaNfMC63rf4SJ4bz7ih+
   P911hO/SzUIVNUebSs0Aq+/Kz7RQ/erwWO4cBDN4L37ljmp2iPs1PYhOh
   mUXx9O6hYHKiGsewkKJjuOaGeKuOEhl9VvGBFY7YH/En/UCIt8QuZzBPo
   7qejblbNDQEObDOwx6mVWIbGhNbYBrDRoV9KoRkqYvK3zniyUvJ9cTzXB
   cC3dpZA6XzecljhhCIlPaRkiGI/5GQqKwhBolmSKzu4oAR4kpFlh5KFYw
   w==;
X-CSE-ConnectionGUID: IA9z1GabRsa+TG/+WWXqjw==
X-CSE-MsgGUID: vQwCiKa/QVeTBhjyLXYdqw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="208943"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="208943"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:09:57 -0800
X-CSE-ConnectionGUID: AXxLlKOtQKeafStgh/YHhQ==
X-CSE-MsgGUID: OwA2raZmRaCmcnzDgq06Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18483818"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 19:09:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfTma-000000000JH-24LO;
	Mon, 21 Dec 2026 03:09:52 +0000
Date: Mon, 21 Dec 2026 04:09:04 +0100
From: kernel test robot <lkp@intel.com>
To: Mateusz =?utf-8?Q?Trzesi=C5=84ski?= <matjss3346@gmail.com>,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, alex@ghiti.fr,
	guoren@kernel.org, qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] riscv: errata: use the T-Head cache operations on the
 C908
Message-ID: <20261221040630.gXt5gY02-lkp@intel.com>
References: <20261219133601.1600094-1-matjss3346@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219133601.1600094-1-matjss3346@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_190958_205821_B8BF7D81 
X-CRM114-Status: GOOD (  11.23  )
X-Spam-Score: -3.4 (---)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mateusz,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on v7.4 next-20261218]
[cannot apply to linux-review/Mateusz-Trzesi-ski/riscv-errata-wait-for-cache-operations-on-the-T-Head-C908/20261218-194613]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mateusz-Trzesi-ski/riscv-errata-use-the-T-Head-cache-operations-on-the-C908/20261219-133601
base:   linus/master
patch link:    https://lore.kernel.org/r/20261219133601.1600094-1-matjss3346%40gmail.com
patch subject: [PATCH v2] riscv: errata: use the T-Head cache operations on the C908
config: riscv-randconfig-2001-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221040630.gXt5gY02-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221040630.gXt5gY02-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221040630.gXt5gY02-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/riscv/errata/thead/errata.c:121:14: warning: result of comparison of constant 9223372037007084800 with expression of type 'unsigned long' is always true [-Wtautological-constant-out-of-range-compare]
     121 |         if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
         |             ~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +121 arch/riscv/errata/thead/errata.c

   110	
   111	static bool errata_probe_cmo(unsigned int stage,
   112				     unsigned long arch_id, unsigned long impid)
   113	{
   114		if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
   115			return false;
   116	
   117		/*
   118		 * The C908 also has Zicbom, but a fence does not wait until the data
   119		 * of a cache clean has reached the memory. th.sync.s does.
   120		 */
 > 121		if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
   122			return false;
   123	
   124		if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
   125			return false;
   126	
   127		if (stage == RISCV_ALTERNATIVES_BOOT) {
   128			riscv_cbom_block_size = L1_CACHE_BYTES;
   129			riscv_noncoherent_supported();
   130			riscv_noncoherent_register_cache_ops(&thead_errata_cmo_ops);
   131		}
   132	
   133		return true;
   134	}
   135	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
