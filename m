Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C607B606A6B5
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KxiCnI8D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=po57uCjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YoAASZEfIQS39fqOB5ottiWZu6v1aY+9OHuf5hOHMFQ=; b=KxiCnI8D+aiRogGIat2RGoCHR7
	LCYXHjzE3xhzACLRYF2X+XEZrPDGg8vSXohggC4CJFeN6WYwaNZJz9puuId/M66OZPEkSeBa2FLVR
	YnB+j/LjQBMUY2fCz39KBor6+f3hufe85LBnztE+ibqDejTkfNzN6/jafW9aUkuydxh5oq4/6apiL
	irRN5eN7iIKvT1PSiTJ/7ujAYzM4c+DiKShOAHnytwYuOEtEkbHFU4IQZY2SdKoIxd+AwRJieRJTq
	dr+cDOoJA06vBfh6E9uwKk/hXaA52iSUs/heCdPLnh5eAsijEN3glS8nwDe2Jln7yuTUt8NCJi6aw
	sDomtUSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBu-00000006Mi1-3dx9;
	Sun, 20 Dec 2026 14:47:14 +0000
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBm-00000006MZn-3nrL;
	Sun, 20 Dec 2026 14:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778017; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=afXCJDG6h8SMCXVZpBJBOoj1b2M5fnwp5Nc92djwIrE=;
	b=po57uCjErwUz6lhJAGm4dClWJa57wf4Rb/8aLtQqmICifNlzdsliOe9G1JcL3tuuBU+SVUmt1e+iCAVIBPbb9NnMrBl3MqujlCY+U9vjAqhXlIsfuUqw8eUAKVjYWq1qjZUtp9zjjD+NZVsxZknghUzo2l9yw+QjEH7dir1/uhk=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi63_1797778014;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi63_1797778014 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:46:55 +0800
From: fangyu.yu@linux.alibaba.com
To: anup@brainfault.org,
	atish.patra@linux.dev,
	andrew.jones@linux.dev,
	pbonzini@redhat.com,
	seanjc@google.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/7] RISC-V: KVM: Migrate SBI PMU hardware counter state
Date: Sun, 20 Dec 2026 22:46:27 +0800
Message-Id: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064707_180019_B45F2604 
X-CRM114-Status: UNSURE (   6.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fangyu Yu <fangyu.yu@linux.alibaba.com>

A guest can migrate with perf events open. On arm64 and x86, KVM
already lets userspace save and restore guest PMU counter values and
event selectors during migration.

On RISC-V, KVM owns the counter bindings and the address of the SBI PMU
snapshot page. The VMM currently has no way to transfer either to the
destination.

In a Linux guest running perf stat, migration completed but the next
counter read trapped as an illegal instruction in
riscv_pmu_ctr_read_csr(). A guest that had only registered a snapshot
page also lost that registration. Registering the same page again on
the destination made the next snapshot succeed.

Design notes
============

* Expose one GLOBAL register per vCPU and one COUNTER(i) per hardware
  counter through ONE_REG. With the source vCPU stopped, the VMM reads
  GLOBAL to find counters with a binding or a nonzero value. Stopping
  a counter with SBI_PMU_STOP_FLAG_RESET releases the binding but
  preserves the count. A zero event index lets KVM restore that count
  without allocating a perf event. GLOBAL also carries the snapshot
  GPA and the started and overflow masks. SIP carries the pending PMU
  interrupt.

* On the destination, the VMM restores guest RAM and stages the counter
  records on a vCPU that has never run. Writing GLOBAL from the thread
  that will run the vCPU lets KVM validate the complete set and create
  its perf events before installing them. If this fails, the previously
  installed PMU state remains intact.

* Both ends must expose the same virtual counter layout. The ABI covers
  standard hardware and cache events. For raw events, the VMM must also
  ensure that every eligible hart interprets the selectors and filters
  consistently. A bound SBI firmware event makes saving GLOBAL return
  -EOPNOTSUPP, even when the counter is stopped.

The series is based on Linux 7.4-rc7 plus mainline changes through
d74658b96e25.

Testing
=======

I tested round-trip migration on an RV64 L1 host running under QEMU
TCG. Both L2 QEMU processes used KVM and the modified QEMU branch [1]
with -cpu host,debug=off,x-kvm-pmu-state-migration=on.

The guest collected 72 consecutive samples in each configuration,
with one vCPU (aia=none) and four vCPUs (aia=aplic-imsic). I also
verified that stopped counters retained their values across migration
and that RESET preserved the count until CLEAR_VALUE was requested.

get-reg-list --config=sbi-pmu and sbi_pmu_test passed with both 18
and 31 hardware counters.

[1] https://github.com/fangyu0809/qemu/tree/riscv-kvm-vpmu-migration-rfc

---
LLM-based coding assistants were used for code exploration,
implementation, patch review, test execution, and drafting/editing
commit messages and this cover letter. I reviewed and finalized all
resulting code and text.

Fangyu Yu (7):
  RISC-V: KVM: Track auto-started PMU counters
  RISC-V: KVM: Separate PMU event allocation from installation
  RISC-V: KVM: Support larger SBI state registers in ONE_REG
  RISC-V: KVM: Implement ONE_REG for SBI PMU hardware state
  RISC-V: KVM: Support migration of raw SBI PMU events
  KVM: riscv: selftests: Add SBI PMU state to get-reg-list test
  KVM: riscv: selftests: Test SBI PMU state save and restore

 Documentation/virt/kvm/api.rst                |  83 ++++
 arch/riscv/include/asm/kvm_vcpu_pmu.h         |   9 +-
 arch/riscv/include/asm/kvm_vcpu_sbi.h         |   2 +
 arch/riscv/include/uapi/asm/kvm.h             |  35 ++
 arch/riscv/kvm/vcpu.c                         |   7 +-
 arch/riscv/kvm/vcpu_pmu.c                     | 380 ++++++++++++++++--
 arch/riscv/kvm/vcpu_sbi.c                     |  73 +---
 arch/riscv/kvm/vcpu_sbi_pmu.c                 |  30 ++
 .../selftests/kvm/riscv/get-reg-list.c        |  31 +-
 .../selftests/kvm/riscv/sbi_pmu_test.c        | 120 +++++-
 10 files changed, 674 insertions(+), 96 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
