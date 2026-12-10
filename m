Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A86F606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 03:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/sMnjBs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=K7NAPz/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Cc:To:Subject:Mime-Version:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2BOfJfZ/06xxNAXy+fV3fJtdmyHneyq+FlqBc8hoThQ=; b=X/sMnjBsmLHF8yjO9a1BC57CbE
	6GTaezb4TmYBNiYVCAzMpONu9NavOwPthlqGDElwCF6VHY3ylpM/LJ4XHXnQIamPlEO0QCwK+m+xx
	KXVvoCQHz9TCV8dWCSjoHNih7NjVTvipc4GTbws4qARaGTuUghAzWuYFqTZn8SnIA7LIidPib1bpR
	tHs/LMUay/XKvp9vQUNK7ufsjugmm/J6/A1CrouEgczsrUGqYb0YwjNUFOne1gf/6kO9uHxmTH9MX
	xz4Q4MIk5UCuAovFZo04WnlRCmijPLclmR2voQ/Cw8hKYo+xeHZPVkrVdxx7WvkiCDWSnKoAACy8T
	Y2TRD1fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUp2-0000000Dn4h-0uV4;
	Thu, 10 Dec 2026 03:27:56 +0000
Received: from va-2-115.ptr.blmpb.com ([209.127.231.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUoy-0000000Dn47-03Mj
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 03:27:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796873262; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=62GN4Psaj/B9SLeniYuRPF512awwlUlFiML4FAfQ2Ws=;
 b=K7NAPz/ArKnz+1seb/rhvlJ5XN9lLxHp/Kh2Fr4Uw1Xmfnwmy7A82XU+3HKqML2uK+/it8
 JEK9hmFyYGJJHYQ8CSzLWC/tHM9A2IxBc0QKRBTQ3Jk+tifUCsZUEEQH4nE1PiM3e0+DBy
 MbOfzzI3gwNaKa/+JcNlw+mjpKAeMutUVte0IfrXVkv5nJe0LZeaoby7239yueoqHVq6t2
 OxwJjtMJHzVVuMQYSYAp/lBjuQxC2dHNFsnpRAS8noG66zECeWIM9eDOAX3MPm/C4X6cuh
 H7HNn7NoyaGukGMjaokpflQ3eMPgWzJJzVIZa0qS+lUBpuC2jh9CrhA7Ra9NqA==
From: "Rui Qi" <qirui.001@bytedance.com>
Date: Thu, 10 Dec 2026 11:27:27 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: [PATCH] riscv: uaccess: Align the clear_user word loop to 32 bytes
X-Lms-Return-Path: <lba+26b1a1c2c+ef71d5+lists.infradead.org+qirui.001@bytedance.com>
To: "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>
Cc: "Alexandre Ghiti" <alex@ghiti.fr>, "Andy Chiu" <tchiu@tenstorrent.com>, 
	<linux-riscv@lists.infradead.org>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
Message-Id: <20261210032726.33036-2-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.52.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192752_430742_CB17634B 
X-CRM114-Status: UNSURE (   5.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The word-at-a-time loop in __clear_user is hot in /dev/zero reads and
preads. Changes in preceding kernel text can move this short loop across
instruction-fetch boundaries and cause PH2001 performance regressions
without changing the clearing code.

Align the loop entry to 32 bytes to keep the store, pointer update and
back-edge branch within an aligned 32-byte region. This reduces
instruction-fetch boundary sensitivity. PH2001 testing shows that the
affected read/pread performance regressions no longer reproduce with this
alignment.

Place the directive before label 1 so that the loop back edge and
byte-alignment path jump directly to the store, without executing alignment
padding on every iteration. The clearing operations and exception fixup
semantics remain unchanged.

Signed-off-by: Rui Qi <qirui.001@bytedance.com>
---
 arch/riscv/lib/uaccess.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/lib/uaccess.S b/arch/riscv/lib/uaccess.S
index ad1457e789fb..ed970c914941 100644
--- a/arch/riscv/lib/uaccess.S
+++ b/arch/riscv/lib/uaccess.S
@@ -241,6 +241,7 @@ SYM_FUNC_START(__clear_user)
 	 */
 	bgeu t0, t1, 2f
 	bltu a0, t0, 4f
+	.balign 32
 1:
 	fixup REG_S, zero, (a0), 11f
 	addi a0, a0, SZREG

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.52.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
