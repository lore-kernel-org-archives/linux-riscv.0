Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C005F60A3813
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LWDK8xH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FLx/71g3Xq5h0kOBZy9Yw3TgDsrZAtQM3PEtWhRTaH0=; b=LWDK8xH3XiOvVCqkiLJoFIkSvg
	mR8MF+Sac3nWaLo/w4PvMSzZd5UD+lu1HfZOE0MDOpfhnjp6otMavO9RqHb9IuJ+hj0k3IS/qkk5e
	deZn0eLOH36dEWjK51BrYzf6rnYrP0lxtv1ONMoaunpWYPIomDVjewAgjcmDPyp1Njjk7XctS39Jc
	5pMMkjqzRubIF5qqRnxib4tyvEfdSZo1gPWc2e+7Zp+cz1Iwc6JCoqaDfHKjWnDwjCTJ/a2qogZKN
	FGB7lNnkCDpZMQQG0rJ/1rmBsktkgoMfXLR5atPb8+8E2E9RtYbu290gGuBNv8TqZbG0H2drsiKYr
	eQaTntbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayJ-0000000ESHV-2PsF;
	Thu, 10 Dec 2026 10:01:55 +0000
Received: from atcsqr.andestech.com ([220.128.198.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayC-0000000ES8I-3xzP
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:01:51 +0000
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0dFq065760
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:39 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:39 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:39 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 00/16] riscv: andes: make the LLC driver and cache errata generic
Date: Thu, 10 Dec 2026 17:59:52 +0800
Message-ID: <20261210100008.3628967-1-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BAA0dFq065760
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020149_285250_AB7FA01B 
X-CRM114-Status: GOOD (  17.91  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mina has handed this series over to me during her long vacation, so I
am sending v3. Her patches keep her as the author, and she stays the
maintainer of the driver.

This series turns the AX45MP L2 cache driver into a driver for the last
level cache (LLC) of Andes cores in general, and lets the Andes cache
errata run on all Andes SoCs. RZ/Five behaves as before.

The Allwinner V821 needs this series, as its A27L2 core has neither
IOCP nor Zicbom.

Each patch builds without warnings with W=1 for RV64 (defconfig with
RZ/Five enabled) and RV32 (rv32_defconfig with the driver enabled).

I prepared v3 with the help of the Claude AI coding assistant.

v3:
- drop the A27L2 CPU compatible, it has been applied
- drop the binding patches and the andestech,llcache compatible, other
  Andes cores can use andestech,ax45mp-cache as their fallback since
  their LLC has the same programming interface
- drop the ANDES_LLCACHE and CACHEMAINT_FOR_DMA selects from
  ARCH_R9A07G043, ERRATA_ANDES_CMO selects them now
- explain in the commit message why non-coherent DMA is marked as
  supported on every Andes core without Zicbom
- update the riscv_cbom_block_size comment in the errata in the patch
  that gives the value its meaning
- probe the errata through an errata list with generic names, so the
  next erratum needs no rename
- check for RZ/Five with of_machine_is_compatible() only, instead of the
  AX45MP marchid, mimpid and ARCH_R9A07G043
- patch 4: use the ANDES_CSR_ prefix, as linux/soc/andes/irq.h does
- patch 10: don't report a missing LLC node as an error on platforms
  that don't need the driver, warn when the errata needs the CCTL ops
  but no LLC node is available, and name the riscv_cbom_block_size
  marker with helpers in include/linux/soc/andes/cache.h
- patch 11: don't register the cache ops when a hart has no CCTL
  registers
- patch 12: add linux-riscv and include/linux/soc/andes/cache.h to the
  MAINTAINERS entry

v2: https://lore.kernel.org/all/20261113071143.1446167-1-minachou@andestech.com/
v1: https://lore.kernel.org/all/20260330102724.1012470-1-minachou@andestech.com/

Mina Hui-Min Chou (16):
  cache: ax45mp_cache: use __initconst for ax45mp_cmo_ops
  cache: ax45mp_cache: rename AX45MP-specific identifiers to generic
    ANDES
  cache: ax45mp_cache: rename L2 identifiers to LLC
  cache: ax45mp_cache: add shared header for Andes CSRs
  cache: ax45mp_cache: standardize macro naming for LLC and L1D
    registers
  cache: ax45mp_cache: rename ax45mp_cache.c to andes_llcache.c
  cache: andes_llcache: clean up cache inv/wback functions
  cache: andes_llcache: use u32 and fix the cache-line-size error
    message
  cache: andes_llcache: write the full physical address for CCTL
  cache: andes_llcache: register cache ops only when the errata needs
    them
  cache: andes_llcache: use the hart ID to index the CCTL registers
  MAINTAINERS: Add maintainer for Andes cache driver
  riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes SoCs
  riscv: errata: andes: generalize cache errata for Andes cores
  riscv: errata: andes: probe errata through an errata list
  riscv: errata: andes: limit the IOCP workaround to RZ/Five

 MAINTAINERS                                  |   9 +
 arch/riscv/Kconfig.errata                    |   6 +-
 arch/riscv/errata/andes/errata.c             |  90 ++++++--
 arch/riscv/include/asm/errata_list_vendors.h |   2 +-
 drivers/cache/Kconfig                        |   9 +-
 drivers/cache/Makefile                       |   2 +-
 drivers/cache/andes_llcache.c                | 227 +++++++++++++++++++
 drivers/cache/ax45mp_cache.c                 | 217 ------------------
 drivers/soc/renesas/Kconfig                  |   2 -
 include/linux/soc/andes/cache.h              |  27 +++
 include/linux/soc/andes/csr.h                |  12 +
 11 files changed, 360 insertions(+), 243 deletions(-)
 create mode 100644 drivers/cache/andes_llcache.c
 delete mode 100644 drivers/cache/ax45mp_cache.c
 create mode 100644 include/linux/soc/andes/cache.h
 create mode 100644 include/linux/soc/andes/csr.h


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
