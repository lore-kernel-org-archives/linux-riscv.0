Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0973A606A33A
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 15:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bruZnfqY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=TH8OXkJf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-Id:Subject:Cc:Mime-Version
	:From:To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3+SNFOHhEJa5Ky4QPcpsEovPoRAUr+0oJ1ZJbkBRk5Y=; b=bruZnfqYcy3G+utd9piUEonJEK
	YpRD2VoBS6jUjVvaUj+DlRgYTuQzreReh90nYkstQWR1JXlkLq6ngcYWontS9Sm1XEUlNLs6rQ+Dr
	YMidH8/uz7ZO8p5edGGqLgeLiNlSDBZC4m6gWSdEBzTkfhf0YpTC3oogyBhPK/J+aYTjmDCb5oRVl
	FuPrOua3Qgz0E9b3I11qHwuHGEYV7MZ31E6yWXAleQvadpp/Uk9C7EVd2PEv0cV2tPjItrgM7jvn8
	ANYIPghe0kSCT0GC5XyH6mnDafpvMneVBtnz4mpnnGlO/mdWl/A8ohNQd80dU/hjb/aj0WgDNR0LA
	JGq8iLFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaIK-000000067hB-3e9W;
	Mon, 07 Dec 2026 15:06:24 +0000
Received: from va-2-38.ptr.blmpb.com ([209.127.231.38])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaIH-000000067fs-1AZf
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 15:06:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796655970; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Zll6MRUMB3C4t4h4HP5u9QQUqz9KoOjFPq+1WowKNeQ=;
 b=TH8OXkJfbAdvjQ3oP4pQ2A0ypsv707Sb1ywkXcuLbMtfS8W1Tl51vkDS1QYtHLqpq7kQMH
 Tnx6P/24k9gzf8ky1xCo30iCuCpZDs5rB4XqqaYuAaLsGRL7kL1syK7B3PS0cHweZ7rMQD
 p6+RnFFA0zNXe1V4ta8XWDAvvKCvsp5WeIJvpOfcmyGFrIH12p2uynLAyKXdbcW9alZhLO
 5CWmitldcjoFdnobsLLZ9pEAXduCidYPWOLHgC60IyKPPUwdAmkxmGRwkqkkJvDRuHWNjF
 2+9Yw2aBvNwwJ2yeMD+SKJuo8I15NOvD1ls+UQsQV3FmcyAOLZpNWzwUiQZ2kA==
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
From: "Yicong Yang" <yang.yicong@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b16cb60+104076+lists.infradead.org+yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
Cc: <conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <cuiyunhui@bytedance.com>, 
	<gaohan@iscas.ac.cn>, <yang.yicong@picoheart.com>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v8 0/4] Add workarounds for Picoheart errata
Message-Id: <20261207150604.44872-1-yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Date: Mon,  7 Dec 2026 23:06:00 +0800
Received: from G9WYR9K0VW.ramaxel.com ([61.141.241.108]) by smtp.feishu.cn with ESMTPS; Mon, 07 Dec 2026 23:06:07 +0800
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_070621_554941_3B857834 
X-CRM114-Status: GOOD (  13.38  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds an errata framework for Picoheart SoCs and workarounds
the unreliable cbo.clean writeback.

On affected CPUs, use cbo.flush for kernel cache writeback and trap
userspace cbo.clean/cbo.flush instructions to emulate them with cbo.flush.

Patch 1 and 2 do the preparations, factor out the instruction-fetching
helper between fault handlers, add MXR support for execute-only mappings,
and add CBO instruction decoding definitions.

Changes since v7:
- Remove the AMOCAS.Q workaround.
- Handle the page fault of execute-only page during get_insn(), a rare but
  possible case in theory (patch 1/4).
- Refactor the fault handling in CBO emulation (patch 4/4)
  - execute cbo.flush with local IRQs and page fault handling disabled to
    capture the original exception cause
  - reuse the page fault routine to correctly handle the file-backed page
    faults where need to raise the SIGBUS
- Address additional feedback from Sashiko's v7 review.
  https://sashiko.dev/#/patchset/20261202141826.45757-1-yang.yicong%40picoheart.com
Link: https://lore.kernel.org/r/20261202141826.45757-1-yang.yicong@picoheart.com

Changes since v6:
- Rebase on riscv/for-next
- Move override of system_has_cmpxchg128() to errata_list.h to restrict
  this only to vendor codes.
- Refine the commit in PATCH 5/5 for the reason of retaining the Zacas within
  kernel space
Link: https://lore.kernel.org/linux-riscv/20261104075706.73657-1-yang.yicong@picoheart.com/

Changes since v5:
- Rebase on v7.4-rc1 and drop the obsolete RISCV_ALTERNATIVE stuffs
- Use the simpler v4-style get_user() wrapper in __read_insn()
- Add Tested-by tags from Han Gao. Thanks for testing.
Link: https://lore.kernel.org/linux-riscv/20261017083100.40157-1-yang.yicong@picoheart.com/

Changes since v4:
- Rebase on v7.3-rc7.
- Make the CBO erratum depend on MMU.
- Limit MXR enablement to __get_user().
- Restrict Picoheart errata to 64BIT and skip alternative patching during
  RISCV_ALTERNATIVES_EARLY_BOOT.
Link: https://lore.kernel.org/linux-riscv/20260915083305.81913-1-yang.yicong@picoheart.com/

Changes since v3:
- Work around AMOCAS.Q by patching system_has_cmpxchg128().
Link: https://lore.kernel.org/linux-riscv/20260907072149.72031-1-yang.yicong@picoheart.com/

Changes since v2:
- Rebase on v7.3-rc2.
- Merge the MXR fix and get_insn() extraction into one patch.
Link: https://lore.kernel.org/linux-riscv/20260728094627.94975-1-yang.yicong@picoheart.com/

Changes since v1:
- Factor out a common get_insn() for reading userspace instructions.
- Fix instruction fetching from execute-only mappings.
- Apply cleanups and coding-style refinements from review.
Link: https://lore.kernel.org/linux-riscv/20260715084724.26578-1-yang.yicong@picoheart.com/

Yicong Yang (4):
  riscv: Make get_insn public for instruction fault handling
  riscv: insn: Support decoding of CBO instructions
  riscv: errata: Add init framework for picoheart errata
  riscv: errata: picoheart: Add workaround for cbo.clean errata

 arch/riscv/Kconfig.errata                    |  23 ++
 arch/riscv/errata/Makefile                   |   1 +
 arch/riscv/errata/picoheart/Makefile         |  15 ++
 arch/riscv/errata/picoheart/errata.c         | 222 +++++++++++++++++++
 arch/riscv/include/asm/alternative.h         |   3 +
 arch/riscv/include/asm/csr.h                 |   1 +
 arch/riscv/include/asm/errata_list.h         |  23 ++
 arch/riscv/include/asm/errata_list_vendors.h |   4 +
 arch/riscv/include/asm/insn.h                |  63 +++++-
 arch/riscv/include/asm/processor.h           |   2 +-
 arch/riscv/include/asm/vendorid_list.h       |   1 +
 arch/riscv/kernel/alternative.c              |   5 +
 arch/riscv/kernel/asm-offsets.c              |   6 +-
 arch/riscv/kernel/cpufeature.c               |   3 +
 arch/riscv/kernel/entry.S                    |  14 +-
 arch/riscv/kernel/traps.c                    |   4 +
 arch/riscv/kernel/traps_misaligned.c         |  52 -----
 arch/riscv/kernel/vector.c                   |   6 +-
 arch/riscv/mm/fault.c                        |  14 +-
 19 files changed, 389 insertions(+), 73 deletions(-)
 create mode 100644 arch/riscv/errata/picoheart/Makefile
 create mode 100644 arch/riscv/errata/picoheart/errata.c

-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
