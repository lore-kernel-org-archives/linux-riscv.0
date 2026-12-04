Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E5B606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QatlZ+D1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=FEsiDDWb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooSmauxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r4djlohKtuqXQDoRjA0XCtX6FNsiGYbBAAhjQTPjfrg=; b=QatlZ+D1ruoulslRf1FIqVHcAg
	Swbxl8Sd/Y+TmevSPGg5k9YS2PKLzz82pD9RPV9Js0vW61YsKiAR64UhYN4HyNgNZKp3CJJYbMQlV
	GsmmtwgvmOAi9wr750FB9R/zweGXI/VV+9DxDPU4jWQWenv/TahKSzolaYrE/tidilO4tkEtV+3LI
	r1KPFz13p3b1ipOY6bZRhpSYfSTqkLWIvwHW+C+oqz7ToBZJHssJxEjxguHtl/Nom/ceYdpPDocnH
	BlvZNiDle13bV0xkzUfisAv/TSeEDpsLs73cbrs3T7KT0+r/zJPO4niuEQEbCVY+jf0gYp0YsiwSF
	6nnnAt0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJw-00000000OGS-2F3g;
	Fri, 04 Dec 2026 13:27:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJk-00000000OC9-4AzO
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 13:27:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=; b=FEsiDDWbVDOSk/86QOmTnzNFk5
	Bh9mArERhyJ+LuvFnmhY3ji9HDpWX3wSW/3wRP5wgOCCC/Td9vjHarClLUogPYbunf2FHJwDqZ7/r
	KS1yUs3/ptuc0tYdYLyFw9aZk3ddwXqJC9eGnGtcv1PdDqwkPOCHzUjT7O4RJdTsRhMn1Sp5h1rhW
	OWM559NDke9m0d9s0Kc23n/RHAq1vNfPpZPEIewYSUe3sDo8RDSb9pZ5QTiFBdIy8es6/HyZ5OoU9
	7pJb/h1AXcW2KyhPUWb9NTXd4RRGtNjqmWmINYnuT3yh3PksH6pP5OEvcuMAYylRtuOJY7LgiNoCD
	/tqOlJXA==;
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJi-0000000ERFv-1aYW
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:27:15 +0000
Received: by mail-pj2-x04.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so204100a91.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 05:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390831; x=1796995631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=ooSmauxcef4WTTnerf4IC0ERehvGFiADkOVX1SakGC0wbCiQJSKEGysqFl6dhjcxhq
         Z34txpTXxEvINsWTGHIWsxMlWV4LBzPDi8ZcA9i0+t5Ur/7DVF//IiR2AkxPSsIkxX7v
         mPs0pZz/D/zXjy1J1ehZM0rY9X2Wg58U6/n19ObQ17jBM1qkSDQ+xUjzQDr83bAOpMdT
         3/0EHMqX764ad0Kwn5/cLeoNrcaj0ArPnm9R/nL2LObdgjDfJecB17xnGABsPpN6VAHe
         Me2mBnBQ78VX+yw9TcCCvdZldWbO/zfamiFohyNZBXx0cUBX4NFrsyn7CORmvWlTkCHD
         UIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390831; x=1796995631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=T6IifRe/HxxA7LmNP2rlVudxhcPdzKqAeMMohxcO2NdW6Y3dwZ0Up8ms0neqzphzLE
         wKt+zpQCO2DlCszBAJshOE1wk7yJf0/C70j8WORImfv0BwMG9WEnM0tI91orot76jMZJ
         oRpM+CBj9ril9btnmb3n7bEhm+GuwH7/Ujq98xzm9OGV4DTOlbYVLa6bH2aJ0fEkZ37S
         Dt8/Q5hRbk6wOyKKcX8U4qhVGLccKAWUrzTG4P9DnyeyVNjhd5XBgWZlnoWh2Kz46NFt
         O49wWBCVli7ZtLwcQWHo1AGz68jrxJRmHzuEak4iYOBpjduj8I8qaAjpP9meQ2XQ3yfn
         szCg==
X-Forwarded-Encrypted: i=1; AL+hErFGl9F7rKdKKzQrhRaOQBKRoiqKJR7bAXtvtON2pOZ/P68sQaP3U761aH2J4tyBe1ptpDz/MqSxNZXDsQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGok4sq7r6mszRIrxkGe6vsXOSaLwtIYKgCwBPh+63pTmgvbCfb
	YhQhfNumD10fzxmXfyD9QUXOgKmjEvAyt00swQsm/E3EgVJdDxsg8FJG
X-Gm-Gg: AZFdTZcJB584x5lt7DH+5uQuD9xp39QPaQHs8pDgD2gwn0lRcMKnMqd+8lvKetlBEqV
	xggWtXYncBLWyGxOK2YzGo3Nm10Vfj1i0JmtrQKk+4dxhF1MKNQGfgItDKE5nSfiEhyvn8U3FKC
	j5FflG25pp3dOMSsfsbfZgUG+6PUCZPSn++U21Edh8NdFFu6p6hDwMqei3d58nHHGnzhAzZ2v8i
	UthEyW1GJp04PmwtdTjrVa22zY69iZjeTuXP3vI+PxqHfOaLCVEamcxsgv0BVdbmtRX/dsAc131
	L8ftn76h3Q6PpEzo3norU8H2MswE9i8uHfJrXjcw1qt0dymOiaCPXHhjU6dK7cQr+DDOYXeqyFH
	SgK+LC02gXYUcTj9bPhuW7PAfETfljdtWfoGsIZHLxvZeejdxYvuoHn0jGkDdtzgP6vCRHg3WwB
	Hn56OdteI0m9MD6rzJWJYVEEhHlpPyuUAyVyRjvuZKdXybypK9blhq8UrYLtlP4q1KHVfzDH/I0
	X0whdQz2euZG+U83FFgmnoCH7WspJtb0Y9R1HkvZuLNm9wXWbimXOcY7dIpuqVHUflZA9KYemya
	Y+YgDGAenRrTNUjzoUJbuOGPC/jbPnxhAQ==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr1601313a91.20.1796390831279;
        Fri, 04 Dec 2026 05:27:11 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm1572585b3a.30.2026.12.04.05.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:10 -0800 (PST)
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
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:49 +0800
Message-Id: <20261204132651.413976-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_132714_317594_EBAA1D04 
X-CRM114-Status: UNSURE (   8.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.8 (/)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bingyu Xian <shanbeeyoo@gmail.com>

This series exposes per-VM G-stage page table and leaf mapping page counts
through the KVM binary stats interface on RISC-V, together with a KVM
selftest validating the counters across mapping, write-protection, huge
page splitting, and memslot removal.

While commit a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table
memory") accounts G-stage page table allocations globally and per cgroup
via NR_SECONDARY_PAGETABLE (SecPageTables), userspace VMMs still cannot
inspect per-VM G-stage page table consumption or leaf mapping sizes
through KVM_GET_STATS_FD because kvm_vm_stats_desc[] on RISC-V currently
exposes only KVM_GENERIC_VM_STATS().

Patch 1 adds per-VM instantaneous counters (pgtable_pages, pages_4k,
pages_2m, pages_1g on RV64; pgtable_pages, pages_4k, pages_4m on RV32) to
struct kvm_vm_stat and kvm_vm_stats_desc[]. All updates happen under
write_lock(&kvm->mmu_lock) (or during PGD initialization), skip local
G-stages marked with KVM_GSTAGE_FLAGS_LOCAL, and decrement pgtable_pages
synchronously when page tables are unlinked rather than inside RCU free
callbacks. Matching x86's pages_4k/pages_2m/pages_1g naming also prepares
RISC-V for selftests such as dirty_log_page_splitting_test.

Patch 2 adds tools/testing/selftests/kvm/riscv/gstage_stats_test.c, which
verifies root PGD accounting on empty VMs, 4K pre-faulting, repeated
faulting and dirty-log write-protection without counter drift, 2M THP
mapping and eager page splitting (2M -> 512 x 4K, pgtable_pages +1) when
backed by THP and kvm.eager_page_split is enabled, and memslot removal.

Validation:
- Rebased on riscv_kvm_next (ffdc855900a8).
- RV64 full kernel Image + arch/riscv/kvm/kvm.ko (W=1): 0 errors, 0 warnings.
- RV32 rv32_defconfig + CONFIG_KVM=m (W=1 on vm.o/gstage.o/mmu.o): 0 errors,
  0 warnings.
- QEMU 10.0.2 (rv64,h=true,sstc=true) L1 KVM runtime test:
  * kvm_binary_stats_test 2 2: 2/2 pass
  * riscv/gstage_stats_test: 2/2 pass (4k_mapping_and_unmap and
    2m_thp_and_dirty_log_split), 0 kernel warnings.

Thanks,
Bingyu

Bingyu.Xian (2):
  RISC-V: KVM: Expose G-stage page table and mapping stats
  KVM: selftests: riscv: Add G-stage binary stats test

 arch/riscv/include/asm/kvm_host.h             |   8 +
 arch/riscv/kvm/gstage.c                       |  60 ++++++-
 arch/riscv/kvm/mmu.c                          |   2 +
 arch/riscv/kvm/vm.c                           |  10 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 6 files changed, 234 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c


base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.34.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
