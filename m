Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12347606A332
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 23:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bmVfCCBA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzHa6BNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=52oTAGjRK8/RIVX4S7RJUUQIFNNU1pkMPcxAXOY3VBg=; b=bmVfCCBA730MlOvbalyecP9SLe
	nY+cRAZ5GxP8CtxnUZOOnUgSf6r8FKU71KdiMwZx7yAzEUkyJE0W4xEzGbfDL2szCCBLlptidP1lC
	eXiUXXhEoPapTApHyh2fFK/eNeLPbK5FnBARNR/DpTNE64rleyPkXbMyilqvT8zm0NbaLe2NjPUMx
	Tr+pQOazH7vAn2n6XvEnREr3uOJvzqgEoqXQ2c4D4K/HM1IBrHrrUof/+9kouA7BI5ntFaNKz9mLN
	qQjPv4rpNrLCm8mcUTyf41nc786BqRtCNIlja+qYdWJvX76IMYoyGRaYzaowzCNSyHA5iJ5xJfXQP
	ipJG7gjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehgN-00000003nEe-2gmD;
	Fri, 18 Dec 2026 23:48:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehgL-00000003nEU-3MhZ
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 23:48:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3FA2B40F0F;
	Fri, 18 Dec 2026 23:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11A01F000D9;
	Fri, 18 Dec 2026 23:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637693;
	bh=lYRDydULJ+6GAeyJOE7Aqk2Esh3QOJ591H+H8u0ksYc=;
	h=Date:From:To:cc:Subject;
	b=OzHa6BNjM1Ux176clvq+VmGdDyHvGMfpsJeUMA1418zJGA2S0ABkzf6C8Sykv5lAs
	 fB2iugyfpQQ0h6aCi+vj+b5RFtFqnkAd5/pNzJXUN7eYIeph01z5jsjwswunKGiGsB
	 G0ogT4atQ7ODBbjIIYG4K3oc+6BJiCoeh1vLwpsvFvQ7a8dt+m29rvJpeVHuZA2E9v
	 m87WxY25o8cbMFCgwBG7h9bpIiM4oWhMelZadBn/jNEGrztx8bHPeOiZrNq5nqp7zD
	 iBKp1tKkm1l4RxrNGn9BWzLArjPM+cUBST3KtjMAldKA1WSPp+t0kDcoD71iMufVP6
	 0kCdASGoqBK1g==
Date: Fri, 18 Dec 2026 16:48:08 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: torvalds@linux-foundation.org
cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] RISC-V updates for v7.4-rc8
Message-ID: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linus,

Please pull these two small fixes for late v7.4-rc.  Both align the
RISC-V port's behavior with other architectures.

thanks,


- Paul


The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.4-rc8

for you to fetch changes up to f6288ceeb7ead6bd9f528a9e4c7523ece423cd50:

  riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr() (2026-12-14 21:02:19 -0700)

----------------------------------------------------------------
RISC-V updates for late v7.4-rc

- Fix a potential null pointer dereference in ftrace_graph_ret_addr(),
  which can be called by walk_stackframe()

- Resolve a warning from cppc_read_ffh() by reading the local CPU
  counters directly when IRQs are disabled, rather than attempting
  to call through smp_call_function_single()

----------------------------------------------------------------
Anmeng Zhang (1):
      riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr()

Wang Yechao (1):
      ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads

 arch/riscv/kernel/stacktrace.c |  5 ++++-
 drivers/acpi/riscv/cppc.c      | 28 ++++++++++++++++++++++------
 2 files changed, 26 insertions(+), 7 deletions(-)

vmlinux size differences in bytes (from b6a9fa34ce41):
  text   data   bss     dec    hex  filename                             
   +72   +152     .    +224    +e0  vmlinux.defconfig.gcc-16             
   +56   +120     .    +176    +b0  vmlinux.nosmp_defconfig.gcc-16       
     .    +96     .     +96    +60  vmlinux.rv32_defconfig.gcc-16        
     .    +96     .     +96    +60  vmlinux.rv32_nosmp_defconfig.gcc-16  
    +8      .     .      +8     +8  vmlinux.nommu_virt_defconfig.gcc-16  
   +72   +152     .    +224    +e0  vmlinux.defconfig.gcc-15             
   +56   +120     .    +176    +b0  vmlinux.nosmp_defconfig.gcc-15       
    +8   +128     .    +136    +88  vmlinux.rv32_defconfig.gcc-15        
    +8   +128     .    +136    +88  vmlinux.rv32_nosmp_defconfig.gcc-15  
     .      .     .       .      .  vmlinux.nommu_virt_defconfig.gcc-15  
   +64   +152     .    +216    +d8  vmlinux.defconfig.gcc-14             
   +48   +120     .    +168    +a8  vmlinux.nosmp_defconfig.gcc-14       
     .   +128     .    +128    +80  vmlinux.rv32_defconfig.gcc-14        
    +8    +96     .    +104    +68  vmlinux.rv32_nosmp_defconfig.gcc-14  
     .    +64     .     +64    +40  vmlinux.nommu_virt_defconfig.gcc-14  
  +216   +128     .    +344   +158  vmlinux.defconfig.clang-20           
  +200   +160     .    +360   +168  vmlinux.nosmp_defconfig.clang-20     
   +16   +128     .    +144    +90  vmlinux.rv32_defconfig.clang-20      
   +16   +128     .    +144    +90  vmlinux.rv32_nosmp_defconfig.clang-20
    +8    +64     .     +72    +48  vmlinux.nommu_virt_defconfig.clang-20
  +216   +160     .    +376   +178  vmlinux.defconfig.clang-19           
  +200   +160     .    +360   +168  vmlinux.nosmp_defconfig.clang-19     
   +24   +128     .    +152    +98  vmlinux.rv32_defconfig.clang-19      
   +24    +96     .    +120    +78  vmlinux.rv32_nosmp_defconfig.clang-19
    +8    +64     .     +72    +48  vmlinux.nommu_virt_defconfig.clang-19
   +64   +152     .    +216    +d8  vmlinux.defconfig.gcc-13             
   +48   +120     .    +168    +a8  vmlinux.nosmp_defconfig.gcc-13       
     .   +128     .    +128    +80  vmlinux.rv32_defconfig.gcc-13        
    +8    +96     .    +104    +68  vmlinux.rv32_nosmp_defconfig.gcc-13  
    +8    +64     .     +72    +48  vmlinux.nommu_virt_defconfig.gcc-13  
  +208   +128     .    +336   +150  vmlinux.defconfig.clang-18           
  +200   +128     .    +328   +148  vmlinux.nosmp_defconfig.clang-18     
   +24   +128     .    +152    +98  vmlinux.rv32_defconfig.clang-18      
   +24    +96     .    +120    +78  vmlinux.rv32_nosmp_defconfig.clang-18
    +8      .     .      +8     +8  vmlinux.nommu_virt_defconfig.clang-18
   +64   +120     .    +184    +b8  vmlinux.defconfig.gcc-12             
   +48   +184     .    +232    +e8  vmlinux.nosmp_defconfig.gcc-12       
     .    +96     .     +96    +60  vmlinux.rv32_defconfig.gcc-12        
     .    +96     .     +96    +60  vmlinux.rv32_nosmp_defconfig.gcc-12  
     .      .     .       .      .  vmlinux.nommu_virt_defconfig.gcc-12  
  +200   +160     .    +360   +168  vmlinux.defconfig.clang-17           
  +184   +160     .    +344   +158  vmlinux.nosmp_defconfig.clang-17     
   +24   +128     .    +152    +98  vmlinux.rv32_defconfig.clang-17      
   +24    +96     .    +120    +78  vmlinux.rv32_nosmp_defconfig.clang-17
    +8      .     .      +8     +8  vmlinux.nommu_virt_defconfig.clang-17
   +80   +152     .    +232    +e8  vmlinux.defconfig.gcc-11             
   +64   +184     .    +248    +f8  vmlinux.nosmp_defconfig.gcc-11       
    +8   +128     .    +136    +88  vmlinux.rv32_defconfig.gcc-11        
    +8   +128     .    +136    +88  vmlinux.rv32_nosmp_defconfig.gcc-11  
    +8    +64     .     +72    +48  vmlinux.nommu_virt_defconfig.gcc-11  
     .      .     .       .      .  vmlinux.allnoconfig.gcc-15           
+50960  +4184  +128  +55272  +d7e8  vmlinux.allmodconfig.gcc-15          
     .      .     .       .      .  vmlinux.allnoconfig.clang-19         
  +304   +248     .    +552   +228  vmlinux.allmodconfig.clang-19        

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
