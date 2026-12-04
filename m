Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C51606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 03:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q7amRcbn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gFKes0J4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VKqlco1zIMbySd4IYoX9w1zqPJH+3rVSta46p5BsuiE=; b=Q7amRcbnGzTQgu9Rww6ve2hmi/
	KHV/gy8CMogFG67CUyzO1YLcq+hiO+9Z6Ik/19mufpVE7TlPmT9+kddt2picC12xZq162pPmKRf+K
	gOZkjiM/8ji46qTJZtysPLtgJkAgVZuBsbFDl9sTmBk7P+nxtw2tS3H9nLQQTUC2/i4gKKyvgnRvx
	dwUbubRt2HlWeS7DqXNoKF8TbqGAxk3wgGjOx6ed9b6ZG2OWR2e4vNbC4FAQ9qlgrJS46ALtMwkks
	CWzVVXPx1fLbtj9KICKJRy/i3q7fzeOSPheMIf3vH9GHQhLOoYnn9n4GUqbDfYW7erekRaSkkszHE
	xPWMDDtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK8b-0000000GYBC-20Su;
	Fri, 04 Dec 2026 03:39:09 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK8U-0000000GY9q-1UAb
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 03:39:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ss
	aH2iGulda3qPHJfI5phu20oC5sjCGu0hkenuoP64s=; b=gFKes0J4z6E8UhmjWh
	3yDZ7Pmp4VqXf3ySE7OE7kXSzLG2man1NdWaz331yN3DE0ZamT8jotPduhmGexUS
	wEZW3xJOsMgn28x6kM9tOXaDTb0tqMDafMHCmNnBxqfj3puJHbBRnWfngPmL6OES
	MnkI3Y6iBoJRnQTIHGf1s0GRY=
Received: from 5219-2604 (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P190NRJruBXmLw--.10833S2;
	Fri, 04 Dec 2026 11:37:45 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: palmer@dabbelt.com,
	alex@ghiti.fr
Cc: evers_chen@163.com,
	chenxionggui@lanxincomputing.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	rppt@kernel.org,
	akpm@linux-foundation.org,
	jszhang@kernel.org,
	david@kernel.org,
	wangruikang@iscas.ac.cn,
	muchun.song@linux.dev,
	guoren@kernel.org,
	troy@kernel.org,
	troy.mitchell@linux.dev,
	namcao@linutronix.de,
	cuiyunhui@bytedance.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: mm: Disable GCOV instrumentation in set_satp_mode()
Date: Fri,  4 Dec 2026 03:37:18 +0000
Message-ID: <20261204033718.5858-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3P190NRJruBXmLw--.10833S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1fXFy7GF1DuFWDWFy5twb_yoW5JrWxpF
	W8CanY9FWjqr97KF97C34xurW7A3Wkt343GrWUK34kXw4qyF1Fq3ya9w1Yv34DXrWxua48
	Xa1a9ryfuFWDA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_jg4JUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7AvO2GsSNYvGKwAA3b
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_193902_831640_032D76FD 
X-CRM114-Status: GOOD (  10.69  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
set_satp_mode() with GCOV counter updates.

The function temporarily enables an identity mapping to probe
supported SATP modes. GCOV instrumentation may access counters
outside this temporary mapping while SATP is enabled, causing
a Store/AMO page fault during early boot.

On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
after writing satp. The faulting instruction is an amoadd.d
updating a GCOV counter in set_satp_mode().

Mark set_satp_mode() with __no_profile to prevent GCOV counter
accesses during SATP probing, while preserving GCOV coverage
for the other functions in init.c.

Without this change, QEMU fails during early boot. With this
change, the kernel reaches root filesystem mounting.

The fix was also verified on RISC-V hardware with Linux 7.2.0.

Fixes: e8a62cc26ddf ("riscv: Implement sv48 support")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
Tested-by: Yunhui Cui <cuiyunhui@bytedance.com>
Reviewed-by: Yunhui Cui <cuiyunhui@bytedance.com>
Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Troy Mitchell <troy@kernel.org>
---
Changes in v2:
- Add Fixes tag as suggested by Troy Mitchell.
- Collect Tested-by, Reviewed-by and Acked-by tags.
- No code changes.

v1: https://lore.kernel.org/r/20261119050049.174124-1-evers_chen@163.com/

 arch/riscv/mm/init.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 070ee69eabb3..f1c778a82157 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -833,8 +833,11 @@ static bool __init is_vaddr_valid(unsigned long va)
  * The maximum SATP mode is limited by both the command line and the "mmu-type"
  * property in the device tree, since some platforms may hang if an unsupported
  * SATP mode is attempted.
+ *
+ * GCOV instrumentation must be disabled because the temporary identity
+ * mapping does not cover GCOV counters while probing SATP modes.
  */
-static __init void set_satp_mode(uintptr_t dtb_pa)
+static __init __no_profile void set_satp_mode(uintptr_t dtb_pa)
 {
 	u64 identity_satp, hw_satp;
 	uintptr_t set_satp_mode_pmd = ((unsigned long)set_satp_mode) & PMD_MASK;
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
