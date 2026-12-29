Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B22606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sr+/qZll;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=K1qNJAsC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W+Mp3aFofT2VA7e7knEoqNfLXntXnC4exh8M2jIBXpg=; b=sr+/qZllrIOOyeocDHCCTnGDTM
	bI7t6ZpPQBXZ5V1kmukWKB0AkMvWsDvLQDB22Z8jC0KyEKIhd2YlyZQR7RGjb65RToNhsldZZsfYd
	ZI83UTYCquZPrykG9r+QuTeefw4KhPcmPjxGLHc5VvMfPAxtDX2l0tDyPjN+4KmVsDrOxYaBXwQ6T
	TYGwSrSxMwxnU6hkKk6UZOHxF8jeupqmjZhqH281acOAaYEwt2BQ0EHi9S3tKaIlZvhd+7Ep5GL3I
	x53p3aVChrtHXtyxOKOlG9qYcfXgoB02pOFkmnsmuvia4zhyUneao6n85dVu5TghYSq0wI0I4szCl
	wb0e+u3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZn-00000003jOJ-0Dgd;
	Tue, 29 Dec 2026 09:33:03 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZj-00000003jMq-498l;
	Tue, 29 Dec 2026 09:33:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536774; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=BwayxgowzsaXn23T8IhAGrRT3nR9/xBb/X9tknqHaQY=;
	b=K1qNJAsCkiUa5THCD8NipdgRWy/gZIY4322L07P2yRlSbmMSXGpq8IflXCcFnp0ViK56wEvl1nJeTSdbSgU51RtMUVHcusPs+GzKvYYrBkA6hS9zQ18ze4SoQFBpvZqNCBXhDAOhRjzk3Q0yi2+Vc6ieVTJNUsEBVf6aigN+/L8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fhr_1798536771;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fhr_1798536771 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:53 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 0/3] riscv: mm: Use the non-leaf G bit for shared kernel mappings
Date: Tue, 29 Dec 2026 17:32:46 +0800
Message-Id: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_013300_191964_28C53B26 
X-CRM114-Status: UNSURE (   8.07  )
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Global non-leaf PTEs and two-stage translation
==============================================

The RISC-V Privileged Architecture defines a global mapping as one
that exists in all address spaces. Setting G in a non-leaf PTE makes
every mapping below it global [1]. Clearing G in a descendant cannot
override that property.

Linux already marks the leaf PTEs for the linear map and kernel
image global. This allows hardware to reuse cached leaf translations
across ASIDs. When the requested leaf translation is not cached, the
walker may still need to traverse the intermediate page tables after
an ASID switch.

Marking shared non-leaf PTEs global allows the walker to reuse cached
page table pointers across ASIDs and skip the corresponding levels
of the walk.

With two-stage translation, accesses to VS-stage page tables are
subject to G-stage address translation [2]. A walker that reuses
global VS-stage pointers across guest ASIDs within the same VMID
can skip intermediate VS-stage PTE reads. Each skipped read may
also avoid a G-stage page table walk.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html
[2] https://docs.riscv.org/reference/isa/v20260120/priv/hypervisor.html

Changes to the linear map and kernel image
==========================================

The linear map and kernel image are shared across process address
spaces. Reusing their page table pointers can shorten walks for both
kernel data accesses and instruction fetches.

Patch 1 adds CONFIG_RISCV_NONLEAF_G as an opt-in feature for RV64
kernels with an MMU.

Patch 2 sets G on new table pointers at each level only if their
entire range lies within the linear map and below the KASAN shadow.

Patch 3 sets G only on the pointer to the kernel image's PMD table,
since higher levels can also cover the KASAN shadow.

---
LLM-based coding assistants were used for code exploration,
implementation, patch review, test execution, and drafting/editing
commit messages and this cover letter. I reviewed and finalized all
resulting code and text.

Fangyu Yu (XuanTie) (3):
  riscv: mm: Add an option for global non-leaf kernel PTEs
  riscv: mm: Mark shared linear map table pointers global
  riscv: mm: Mark the PMD table pointer for the kernel image global

 arch/riscv/Kconfig               |  11 ++++
 arch/riscv/mm/init.c             | 103 ++++++++++++++++++-------------
 arch/riscv/mm/pageattr.c         |  10 ++-
 arch/riscv/mm/pgtable-internal.h |  49 +++++++++++++++
 4 files changed, 129 insertions(+), 44 deletions(-)
 create mode 100644 arch/riscv/mm/pgtable-internal.h


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
