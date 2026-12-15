Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A047B606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E7heJgiP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i4puuvgS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xuS7v+LzCj0jNTwUIzlMWW3HX4lZ8olcZmLCLjannZU=; b=E7heJgiPuiEuDDj1ThYvpFjO/i
	ia72YXBdsgTjpJ7CU5sUbe8AYMACJu8tE5BLNK7ueuGnvhK4RdEcCz2XoV/+kR1zK5kELj+KjLisT
	jkVfSUcI/Uz45Z6fg3gBCzNOIudVdTi2GdTA9GVmVdG93FhoXlCqwWTbmAWXXTuD5A76HEDsz7P9+
	wKtmztFq65SKoG+a5j5uuTujWgqL3slnaB8BhC9EnkUV95oac/dL7DzuLsmGLj+JVBZYi/0zmoQjs
	nv+epu8gS3Q/wbD2hGyIbnum6+RpvGGOE6Lxe8ZlOig1iLgREC3eFG7XF5qcVFg+WEW4CHCx2tH6X
	Me5Zu5iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRLc-0000000AQAM-39Fu;
	Tue, 15 Dec 2026 12:09:36 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRLZ-0000000AQ83-05Xr
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 12:09:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W7
	D65Bfh0pPtPB4ojoHycPuwUoieltvsIuRVp2zIxe0=; b=i4puuvgSAmZ+UrW56Z
	g6yNOLS9bydPEsnn1Ui4kZQoPaBAbsgm7sheuEE+ngOJgptrzOpzBpAnOt2w3us2
	m5PAnNMFwHOl4NmZynMYcvNwg3souWpAtEDMd0ZR5WzN4EPdiei0xHGAV4ho5ibJ
	9i0jszrxm9ZBCjlA2DZCjZBHA=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD331bALSFri0eJPA--.8413S3;
	Tue, 15 Dec 2026 20:08:45 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [RFC PATCH 1/2] kgdb: Give debugger I-cache flushes their own interface
Date: Tue, 15 Dec 2026 20:08:28 +0800
Message-ID: <20261215120829.744277-2-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215120829.744277-1-evers_chen@163.com>
References: <20261215120829.744277-1-evers_chen@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD331bALSFri0eJPA--.8413S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFW5GF4UKr17Cw4fuF17ZFb_yoW5tFy5pr
	9rCr1vgr48Xr1DJ3s7JF17Cry3A3s5KayxKa93Aa4Fka1YqF1fX3sIg34Sqr1jvrW5Kay0
	9FyY9rWFgF1DJrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zExhL7UUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6w2hq2shLc1evQAA3l
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040933_589279_2F8A01F7 
X-CRM114-Status: GOOD (  12.75  )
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

KGDB flushes instruction caches when updating software breakpoints or
handling GDB memory writes. RISC-V also flushes the temporary breakpoint
used to emulate single stepping.

Route these calls through kgdb_flush_icache_range(). Keep the existing
flush_icache_range() implementation by default. This gives architectures
a way to coordinate debugger writes without changing cache maintenance
for callers outside KGDB.

Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
 arch/riscv/kernel/kgdb.c  |    4 ++--
 include/linux/kgdb.h      |    7 +++++++
 kernel/debug/debug_core.c |    2 +-
 kernel/debug/gdbstub.c    |    2 +-
 4 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/kgdb.c b/arch/riscv/kernel/kgdb.c
index 0bf629204c76a45d34cdf0c3d45f1b4856996663..3f672b41db7b568a5a6d2123196b93145fe8061f 100644
--- a/arch/riscv/kernel/kgdb.c
+++ b/arch/riscv/kernel/kgdb.c
@@ -139,7 +139,7 @@ static int do_single_step(struct pt_regs *regs)
 				   BREAK_INSTR_SIZE);
 	/* Flush and return */
 	if (!error) {
-		flush_icache_range(addr, addr + BREAK_INSTR_SIZE);
+		kgdb_flush_icache_range(addr, addr + BREAK_INSTR_SIZE);
 		kgdb_single_step = 1;
 		atomic_set(&kgdb_cpu_doing_single_step,
 			   raw_smp_processor_id());
@@ -156,7 +156,7 @@ static void undo_single_step(struct pt_regs *regs)
 	if (stepped_opcode != 0) {
 		copy_to_kernel_nofault((void *)stepped_address,
 				   (void *)&stepped_opcode, BREAK_INSTR_SIZE);
-		flush_icache_range(stepped_address,
+		kgdb_flush_icache_range(stepped_address,
 				   stepped_address + BREAK_INSTR_SIZE);
 	}
 	stepped_address = 0;
diff --git a/include/linux/kgdb.h b/include/linux/kgdb.h
index 6c46591a2eac0ae7dc52635a6bcab2042aa69530..5d2907daecf799c43c171ce1937954526afbec7b 100644
--- a/include/linux/kgdb.h
+++ b/include/linux/kgdb.h
@@ -22,6 +22,13 @@
 #ifdef CONFIG_KGDB
 struct pt_regs;
 
+/* Keep debugger text updates separate from ordinary cache maintenance. */
+#ifdef KGDB_ARCH_RESUME_ICACHE
+void kgdb_flush_icache_range(unsigned long start, unsigned long end);
+#else
+#define kgdb_flush_icache_range flush_icache_range
+#endif
+
 /**
  *	kgdb_skipexception - (optional) exit kgdb_handle_exception early
  *	@exception: Exception vector number
diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
index 1c9bc705c32cfeb620ee82d3958373cd8c74fe9b..02e6940c30530c350bff1fd51942e59a492d3bb3 100644
--- a/kernel/debug/debug_core.c
+++ b/kernel/debug/debug_core.c
@@ -283,7 +283,7 @@ static void kgdb_flush_swbreak_addr(unsigned long addr)
 		return;
 
 	/* Force flush instruction cache if it was outside the mm */
-	flush_icache_range(addr, addr + BREAK_INSTR_SIZE);
+	kgdb_flush_icache_range(addr, addr + BREAK_INSTR_SIZE);
 }
 NOKPROBE_SYMBOL(kgdb_flush_swbreak_addr);
 
diff --git a/kernel/debug/gdbstub.c b/kernel/debug/gdbstub.c
index fc6a7a8c1f6e7aaf7ba41b68d510dba62912121a..291953e3193ecba3214e9820b67ab488d09bb2a3 100644
--- a/kernel/debug/gdbstub.c
+++ b/kernel/debug/gdbstub.c
@@ -411,7 +411,7 @@ static int write_mem_msg(int binary)
 		if (err)
 			return err;
 		if (CACHE_FLUSH_IS_SAFE)
-			flush_icache_range(addr, addr + length);
+			kgdb_flush_icache_range(addr, addr + length);
 		return 0;
 	}
 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
