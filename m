Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F356606A68C
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 02:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/RHQf/m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmAAAwgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=epEzWiPki8YmqkgokFPbMUady3yCyAtBnavBOKEeh2o=; b=x/RHQf/mys3PHuqua4KT371H28
	Ps1Zz9zGKzomY3nRlfbJtkRGD1aqPAgZ8IV0SuIe6iNVvsY8MWdZb1xzmsRM0yawbSFNGw+mc7L9U
	qFmbcipaoB8OytiRno3G9v6o+Fr3DLj5DSKrjUiBr5JrKGa6Nj3LvdqHvC3J1VURbakO0w6Pxhmjf
	dRuYupAohGFxh/v7K6400esa+a8nzvxRDVZ93SnJGD15GNqhmbQkZJUnCoUxWQznBhrgHQsqzzZgQ
	Q0ytMgyZRxKNy7WPfYVAMTKF8vRrE7AJXLRwnCUUXgX863EXy/suoCOqL1KT+foHmF+QsY8RIgX1+
	PoJj/OyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjSeB-00000000qFE-28Vu;
	Fri, 01 Jan 2027 02:45:39 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjSe8-00000000qEq-1bDD
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 02:45:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798771536; x=1830307536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yPcL+Q+tojrBKRqlFzv+cJfC5NLTNcRXSEnQq9mV0AY=;
  b=DmAAAwggH+Jo/vMA/Jfxg9F8LZIfPDw+IKFbVWq/23WIC7EA3WfoBxhw
   pEQ/wRGg6cybzH+qUJ/ufgvrqoy826p6qiOOv+gmeQYaxm/WK5DYSFmVF
   +QfdYu7k5eITMDS6o9Wg8h0Jt3z0HRUVnXpACpsA2uepQCaOijbrAFbzO
   jt9MpXU0J06/W9LhkJ8SfT2GFcIraLU/sz5wDb+V/8aSfoRj1DmQ79NFe
   3KSP/NHDTlhIhW3FvGpkuCLaNIZS+n7sxzYlm7gKeBDH23Mze/gePensT
   M9jWrQyAViCi6duOT5DAxcuXA+cMJPa3Y9KK1apBPHy7DTiZxawUBe8nm
   A==;
X-CSE-ConnectionGUID: 29AKFAaWQSSqTAXSM98Xxg==
X-CSE-MsgGUID: D9YVrkCoSSWQOh07ml6SIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7704026"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7704026"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:45:35 -0800
X-CSE-ConnectionGUID: n2UydWVvTaaQ0a50B3Q4rw==
X-CSE-MsgGUID: ooUMmgusSn+lJEOqtnbj6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20860845"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 18:45:32 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSe2-000000000ln-1E3l;
	Fri, 01 Jan 2027 02:45:30 +0000
Date: Fri, 1 Jan 2027 03:44:47 +0100
From: kernel test robot <lkp@intel.com>
To: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Drew Fustini <fustini@kernel.org>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>
Cc: oe-kbuild-all@lists.linux.dev, Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
Message-ID: <20270101033826.bgoWnVZl-lkp@intel.com>
References: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_184536_496456_3A44AFB2 
X-CRM114-Status: UNSURE (   9.64  )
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
config: riscv-randconfig-2002-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101033826.bgoWnVZl-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101033826.bgoWnVZl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101033826.bgoWnVZl-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   arch/riscv/kernel/cpufeature.c: In function 'riscv_ext_ssqosid_validate':
>> arch/riscv/kernel/cpufeature.c:392:25: error: expected ':' before '_ASM_EXTABLE'
     392 |  asm goto("1: csrr t0, " __stringify(CSR_SRMCFG) "\n"
         |                         ^
         |                         :
     393 |    "2: csrw " __stringify(CSR_SRMCFG) ", t0\n"
     394 |    _ASM_EXTABLE(1b, %l[fault])
         |    ~~~~~~~~~~~~          
>> arch/riscv/kernel/cpufeature.c:394:17: error: invalid suffix "b" on integer constant
     394 |    _ASM_EXTABLE(1b, %l[fault])
         |                 ^~
>> arch/riscv/kernel/cpufeature.c:395:17: error: invalid suffix "b" on integer constant
     395 |    _ASM_EXTABLE(2b, %l[fault])
         |                 ^~
>> arch/riscv/kernel/cpufeature.c:399:1: warning: label 'fault' defined but not used [-Wunused-label]
     399 | fault:
         | ^~~~~


vim +392 arch/riscv/kernel/cpufeature.c

   387	
   388	static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
   389					      const unsigned long *isa_bitmap)
   390	{
   391		/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
 > 392		asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
   393			 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
 > 394			 _ASM_EXTABLE(1b, %l[fault])
   395			 _ASM_EXTABLE(2b, %l[fault])
   396			 : : : "t0" : fault);
   397	
   398		return 0;
 > 399	fault:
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
