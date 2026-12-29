Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FC8606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2SiAuuO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0rfX5bF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ym1KPfG6H2P3lnS6EO2zNe3q+Qjk1d9uZeQlJkaNJ68=; b=U2SiAuuO1vnVR2jjRkC+zTUQmU
	XB4AuAYJdjOQHF5Bi882IzyI5Mgv1P91s2fRuYenX0Qf+OElDNl2h8kijDb+mlFNP7NNmNNFadINK
	3e1P8XWfAZ/q0wnPAYPLMiiBpM6GqNOnCWPPDPb/kguqGQwNqnYXBn2WPmqCfkRoS+1ey2CKFtIhw
	Z9TS7td3dpbjKSMa6Ptbj6B/+AcJCQLFP9auF3k9xFAHfBRw+sRrq/6vFk+TiQ+1nM3RaSRCzeARV
	AJ/hVDejapO2BODYvs6xwYyERHTK58Y0/40Y2slgBqkiOoyHkipEbLkZM4WOvSpFbFlEaHzv1bTNT
	e7u5xbOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVoC-00000003ueG-27qt;
	Tue, 29 Dec 2026 11:56:04 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVo8-00000003udQ-2Xan
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 11:56:03 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3bc6cb28a75so889315a91.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545359; x=1799150159; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=c0rfX5bFZDLFfJ4peyn+9wkNwcF6ScQidrmbeurr9l4+IETXDW4RKYv1JAlIG2t5+0
         672XXRjcLgZkCvdj150yKkg7G5N+46qG8pA9Y0jmjezWVB2lwKRV4+Dh7yvTESrL5e90
         sblP/VI6/B6M4VxNAyWxTFjS9+jspNsFaQ39jwVKB0dC9IXMBzOjrrlcQVuLf3bxvK0F
         /qwBc2dsoYRuKtLVUr3MS5ys7wiicOh/uk7J7h7SbwGe1GiCL3rlCUObrIVMGsUa9ylh
         CjL7vT6gd4UwiAHs0WZRD3IOAZkgyjbLAFbaSVLfCQNqHu3riBK3yt+kzVCBNKT2A5K9
         rnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545359; x=1799150159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=y6uGVkCeMIT++xcIDXcdoLVr1hzx6KLSO+zf0Hg1j1YUS/P/Zwx37RLY6l5OIBlO4H
         ef3wK4SodJaA7mkwPN2zT3Tw9GEVs5KScVs2Y7SIo7wK/23FWXsOlWOnMY7Y4wibHWYQ
         ICsWmGCreoaAXThjwZdP14vRJsgQ9CYIIUgcjq8W30ya/IshXhcOGTRTWHxtSsGI5Xoj
         pTwuLp2pfJZci8foFunAtE4BiYTj7PvsJsSz1rOr5JYOuP5FPkorOiabSSbnl72IHB7g
         u5z914wj/YgSdA7d//NlDNXCwTA4CcWsFsDQaftFvgBMJv9ME1IHYq3L5u8Bvd4UKl51
         J4cQ==
X-Forwarded-Encrypted: i=1; AL+hErFep9exxkVardMf7jGqcHI0A36LiUtz8TZ9QZpyh7Yhi2SNezPSQwTJpj4VhCXQ2YpeAQpSHKgDWnpETw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGmHHCw4I5IcMiXRR7TwiGOV6L/QkMoh6eLqB7xaeyynfaLoIBN
	PFIMCa+LF4M7oKyzj9hEdng5CYxMcKZr244kkl8mivt/cBwSjkCzXKbt
X-Gm-Gg: AZFdTZdmnDaIn421zq2l6qa3dy6hKRMr0zHc7bHbu+Z3PC6J0Lqs+2GPmFITRCTJ+tV
	QW6UCeCcqugsI5wmEICeYfaNp6jvSD5g9UCnQDbIZ8hlNT7f9W8lwGxsb0abrYp5p1to/gCBE1F
	VFgr7mFL55HnfFoNA0gV/XMAipljLJcY93TrJLNkjIGp6lioKxYOMmQRFdhJXGi+nufpZDYxsVf
	QbfkXIBxaTo+vNs0eZCx4pyL5UIe/4YSXKhtm5qMBvD4rYr+Qa5kuuwo84BBuPBNBtGrR9P9I14
	s29I3j2ZbOamxke/aGUJj5HczdhtW9zi48r3R4LZBt1MsFsnw0sg2oKlfXw3BFhR/vnkIRA5Xvq
	x8+kng9ALAqMT3HCpNUhrZPoX0VPzTJZoicHOXtsBCrp5nbWj76OnWX3cQVEGEZ0vdhXDHAXk+d
	bvGuycuWx/oiaTW2EwMkrrA19EblKzkVjgMmNdU4IQBTx7jztY7qsqrP9Hcn2C3YavFADUNAxtw
	DtIprr3aydKfIZ0kMwntAivtroZsFN2SHBu57owJLcfdOgJHzSybxv1TbcHO3TzyFO0dPNWpu5H
	nNlW0jqiWWCrsLkXjAqMHwxjL+W0NQfFn+2lyppM1lHSSIJrq+KNZA==
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr13746460a91.31.1798545359355;
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:67e1:5400:6ff:fef9:5e78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm27037237a91.2.2026.12.29.03.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Free G-stage split page cache when dirty logging ends
Date: Tue, 29 Dec 2026 19:55:44 +0800
Message-Id: <20261229115544.53313-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_035600_641587_63D0B918 
X-CRM114-Status: UNSURE (   9.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently kvm->arch.pgd_split_page_cache (up to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE = 32 pre-allocated 4K pages plus its
object pointer array per VM) is topped up during eager huge-page
splitting under dirty logging, but is only released in
kvm_arch_destroy_vm(). After dirty logging is disabled (for example,
following a cancelled or completed snapshot/migration pass), those
cached pages remain pinned for the rest of the VM's lifetime.

Release kvm->arch.pgd_split_page_cache in
kvm_arch_commit_memory_region() once kvm->nr_memslots_dirty_logging
reaches zero (matching arm64's split_page_cache cleanup while keeping
the cache warm if other memslots still have dirty logging enabled).

Concurrency is guaranteed by kvm->slots_lock: kvm_commit_memory_region()
updates nr_memslots_dirty_logging and invokes
kvm_arch_commit_memory_region() under slots_lock, and every caller of
mmu_split_huge_pages() (mmu_split_memory_region() and
kvm_arch_mmu_enable_log_dirty_pt_masked() via GET/CLEAR_DIRTY_LOG or
dirty-ring reset) holds slots_lock across the entire split and top-up
loop. kvm_mmu_free_memory_cache() preserves gfp_zero (__GFP_ZERO) and
resets objects/capacity so subsequent dirty-logging passes top up
cleanly, and remains idempotent at VM teardown.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
Tested on RV64 QEMU virt (-cpu rv64,h=true,sstc=true) with repeated
2M THP dirty-logging enable/split/disable/re-enable cycles and multi-slot
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 (KVM_CLEAR_DIRTY_LOG) toggling and
memslot deletion; verified RV64 and RV32 W=1 builds.

 arch/riscv/kvm/mmu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6b7fd567d..bbe1d30f4 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -253,6 +253,14 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 		if (READ_ONCE(eager_page_split))
 			mmu_split_memory_region(kvm, new->id);
+	} else if (!atomic_read(&kvm->nr_memslots_dirty_logging)) {
+		/*
+		 * Release any leftover pages in the eager split cache once no
+		 * memslot has dirty logging enabled, rather than keeping them
+		 * allocated until VM teardown. All users of
+		 * pgd_split_page_cache are serialized by kvm->slots_lock.
+		 */
+		kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
 	}
 }
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.34.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
