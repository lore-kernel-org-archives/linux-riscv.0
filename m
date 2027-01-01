Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4BF606A31F
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 02:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FSv3Jewd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N90y+Lmn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xOWYS0YmI2SOFy3wb+nEd29+TytQ89E4GWTjU6psVr8=; b=FSv3JewdGwSSoz2ID2E3CYhu0+
	7Sk4zZ47UUtYe/bLW3W/CkEGNnPFtjg8Fc+dSJd+ZUkBx8JTi/nPQITpb2MN/K573UGh/wxQsQign
	GAJv7fL3l2jGC7mLY51PXe/9cYv4w+DFa1MZqJBnn8pSo9jF6qUKugBQvD2N3s+sRsUi28DcpXA1V
	izQfcO8ndzaYpS5Td9siBmeA4fRYKXNvcmNTiSH/8ZRlxJxVmaenN9q8heKoqauJDwfBvsV4vJsy4
	lNLGk2rtr5URRJRe3BtLuJXuNQfPxtdm9aysilBYByih9BaN/1sIOHw4AWD+WbufDALlhoOpfq/ln
	UoANqnvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjSAB-00000000pct-1D9h;
	Fri, 01 Jan 2027 02:14:39 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjSA8-00000000pca-0oZs
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 02:14:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798769676; x=1830305676;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=M8hVGfbYh/OZ3G6K9VJCEwyOPlKUdmTWZcBepa9KMc0=;
  b=N90y+LmnEjXrfy7nY6Nut2CwN3UScDNlpw/cUKpbo/vsNJ/WJ7qPcg3Z
   VLnKr8lNffwb1Sf1xg+mQyF44C/YL9zKmb/nO/byc5U/uHhB4/xj+NH1D
   Vug4bwNIUlrwzHO3btNykoOxz2Dn695miVoSq2XxTFwF5diFm77WzjiHO
   JZ4gD1LGhpbsKfwP/GJ0ddSSZ8lK3ACFRW7YmfOlHVnUTd83bhbKXh3AQ
   ToMlZcIFKk25CXjPGVMceYbKAT6qf7InchLn/qLkJoqWyTPMShuz93fHh
   g6gBRs92tbDmo5mL20giqQWWe7w6q3F/9Fbtcl1z72lDDbbn5fnj5p4CX
   A==;
X-CSE-ConnectionGUID: Z5Gb3079QiO+KD1CPBuvJA==
X-CSE-MsgGUID: O6OA3Ut8SHmHpPW22ZlF4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7594396"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7594396"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:14:35 -0800
X-CSE-ConnectionGUID: wpQrYCJuRVSsUnsSiKdc4A==
X-CSE-MsgGUID: dlglcaUGRTqIGjPIc2ycrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21326559"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 18:14:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSA2-000000000lX-0Brn;
	Fri, 01 Jan 2027 02:14:30 +0000
Date: Fri, 1 Jan 2027 03:13:50 +0100
From: kernel test robot <lkp@intel.com>
To: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Drew Fustini <fustini@kernel.org>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
Message-ID: <20270101030348.fTpuIGNI-lkp@intel.com>
References: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_181436_275154_FA0B43A0 
X-CRM114-Status: UNSURE (   9.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Han,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Han-Gao-via-B4-Relay/riscv-cpufeature-Disable-Ssqosid-when-srmcfg-is-not-accessible/20261231-233009
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261231-riscv-ssqosid-probe-v1-1-0de6118995a2%40iscas.ac.cn
patch subject: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not accessible
config: riscv-randconfig-2007-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101030348.fTpuIGNI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 485b3a68b5d0ba37f4ac754eb6e55f1223025ddb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101030348.fTpuIGNI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101030348.fTpuIGNI-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kernel/cpufeature.c:394:4: error: expected ':'
     394 |                  _ASM_EXTABLE(1b, %l[fault])
         |                  ^
   1 error generated.


vim +394 arch/riscv/kernel/cpufeature.c

   387	
   388	static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
   389					      const unsigned long *isa_bitmap)
   390	{
   391		/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
   392		asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
   393			 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
 > 394			 _ASM_EXTABLE(1b, %l[fault])
   395			 _ASM_EXTABLE(2b, %l[fault])
   396			 : : : "t0" : fault);
   397	
   398		return 0;
   399	fault:
   400		pr_warn_once("Ssqosid detected in ISA string, disabling as srmcfg is not accessible\n");
   401		return -EINVAL;
   402	}
   403	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
