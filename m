Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31835606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 11:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q0NqDUhc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0rKd13P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZoxV6Z5nZWG5r/KuD1ki+BTvGdK59LOWCivLL9QUJ4w=; b=q0NqDUhcZs5ZGI3VJnffmUwhj1
	oOvqHJSUz+EyYLjC3wKHFLiSWBOlL9DEawVKaWhHYbekBy51JuhhGB8XxotUatT3i+A9FNx/6kM5r
	59XG6KceexwFXhpz08veS7PKn2s1iiZbBM3ns+Br5JWO5uTkQMyuP+ZQD2gxkZO8qkXrIWW9cUUEL
	wm0JbxDpRiMcdCogHbNIB5xhKL8bz2haEquf9EE/ja1Pah3MFYxUyXUrZZPgQR94wsy0zT0jzDKs4
	uUuWDdOpvlPXjz+OtT8k8HP1aZx+i8pxnIlxq624NyQJ6SsioCX6IYg2PbMDLDhKEFK48A5OwLFkK
	dfaQZP2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVAG-00000003p03-0xMC;
	Tue, 29 Dec 2026 11:14:48 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVAD-00000003ozT-49ln
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 11:14:47 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f76bb5e893so51417565ad.2
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542885; x=1799147685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=v0rKd13PnaTALOI1wIOJjOcDD/fiI03HhT6qc6RTOzZK7KdhoUwR/+Diwd+tynWTis
         RwAHMvsU4h0lp4fqOdPtCNxOWybpsNn4TMtFhjtnyvtuMLvtcgml5A7DAWbtXcjXYNk5
         giMrEsy/TO60wjKkmi8nmPCNu3rD0M2mhS7u7SyoWKHyHh4dQrXZEkThxeXqCYyAPnd1
         UjuLHkmRXyMZLRv+yC5VYf6Xt3dwU/fYE92rc4PKb+PMXG/lu3HNubZ3IPxRaTtiNWgC
         RGpYfhhxRxNejEZA79nPYVgvQGAumgEwQAzaCpMZRoHJEjt+3rG9iCHS04ccyTIMKtvX
         mD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542885; x=1799147685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=IMyfQEQB+YZpV2ml0o442Yxd3uOdKZPSr4r3mNLbBQFKK4+4XY7vk2//ftKjXm5OF8
         tToZeIfKf5JmhSbanewhaWSzo/LOgSrrQvkCNVNJiKOEAed5nKEQ1fe0fXGQ/XIxDwTc
         mlbJYNmMTZUMRLtH3556UOBopgbfEK+KS8ilsi84/6y9vMhsr1iuVmqBmHl4IaJe+OH0
         QQNMCUuk/ib0jtlbZM2qinjAqjmRN09aWeUg2rTQ596rEsZOJwuF3KjoxChmwaeFOTmC
         6YKyQ0+64/PagWYi7EOfXmEiPMzHsfXlI9Sdr9VPi9RGyJy5ue+UBKU5WDHM/5ffwZuY
         pQkA==
X-Forwarded-Encrypted: i=1; AL+hErEWgyZn+0AR/x/sloWJbkfbbaR886O/vP2+Xsba9X2Hm/JK9Eb/+shc8/wuY0g7RW12XmCOglod3YQqOw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHyBfNCFPS5u0qY1THLFoxd3s9KJI5GO/zCyE/PdVbBk6MEd/44
	HiwEYfwrytdeW3QXGGkDfLvQJlk2nJ/m4ncWN4CdA0Y4YuyRLiba9bC5
X-Gm-Gg: AZFdTZdctV8Y7Hx6pJH08hNAKL4ubYRBqMFVOTtc5i4UB+1G7kBqYd1HvgWC1n1lI9g
	V+CMuW7aKgWBqmyCQSkHQSYXF3EjA5heE3fS79ndBNhsNzFRS1nPZldiQyrlEKVxTISSkwg+W+d
	SCvlB/AaIJAisdRp5UXwKV3UitUc6XDf2s9ImxUVoCyoJrmJCRc7sL0uI0iaxXuIk+VPO4HG/UA
	NZDQNKK8Th9ZTY4l7RZxLeq15JMUQD0nDQhB+zKZnsKPa6FxaF1XGV43DAe672K/v+4WpZFzZiN
	oR36SdqRB2k7unTEt1zVnP0nScaxwIDXyeD1ydRYGI22FKinuqpaadiEEUG+D8xQisrg0YPhCZ4
	Zy9ajy/1fh1d/iMGlUFRTlWRTgm9ex6vH7q/iTi5d3w8Ok3WQnH9K6HMcgynA1sfSFLdgEa82c2
	1yhtvca3pjfQTovLZU/xvH2exKd26vT4xHpGtssxnB5q62ZUv/Dzkupi0P8N9PFdWmbM0qb6ddC
	8ZpgqI8YEyy6ByZ8r84Dfvnulkka70DQHCtdpD2I9knO+4jqD0GmtazU+MFxbahQ+phyeRkEgpU
	KghcfyNlXl42XeT1etzqlwvj3f7EBFq/QekF8arEoVbQLBWz9XaX6mkRbsAy0RmG
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f7e33c77efmr89570005ad.32.1798542885018;
        Tue, 29 Dec 2026 03:14:45 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm86716675ad.22.2026.12.29.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:14:44 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Naveen N Rao <naveen@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	davem@davemloft.net,
	Mike Rapoport <rppt@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] riscv: kprobes: call set_memory_rox() for kprobe insn page
Date: Tue, 29 Dec 2026 19:14:41 +0800
Message-ID: <20261229111441.7479-1-lty2wxm@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_031446_032368_1CBAB13B 
X-CRM114-Status: GOOD (  12.68  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RISC-V, commit 4d7b321a9ce0 ("riscv: extend execmem_params for
generated code allocations") dropped the arch-specific alloc_insn_page()
and relies on the generic execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE).

When CONFIG_STRICT_MODULE_RWX is enabled, EXECMEM_KPROBES allocates a
vmalloc page with PAGE_KERNEL_READ_EXEC, but __vmalloc_node_range() only
sets permissions on the vmalloc mapping and does not update the linear
mapping alias of the underlying physical page. On riscv64 (7.4-rc6),
registering a kprobe using an XOL slot (e.g. vfs_read+0x10) adds a 4K
RX vmalloc PTE in /sys/kernel/debug/kernel_page_tables while leaving the
corresponding linear mapping entry untouched and writable (RW).

This leaves a writable direct-map alias to an executable kprobe
instruction page, breaking W^X enforcement. arm64 fixed the same issue
in commit 195a1b7d8388 ("arm64: kprobes: call set_memory_rox() for
kprobe page") and commit 0ec364c0c95f ("arm64: kprobes: check the return
value of set_memory_rox()").

Override alloc_insn_page() on CONFIG_MMU to call set_memory_rox() when
CONFIG_STRICT_MODULE_RWX is enabled, preserving the behavior of
commit bdc46e507b59 ("riscv: mm: make EXECMEM_KPROBES writable without
CONFIG_STRICT_MODULE_RWX") when CONFIG_STRICT_MODULE_RWX is disabled, so
that __set_memory() splits and updates the linear mapping alias
accordingly. Check the return value of set_memory_rox() and free the
page on failure.

Fixes: 4d7b321a9ce0 ("riscv: extend execmem_params for generated code allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Tianyu Li <lty2wxm@gmail.com>
---
 arch/riscv/kernel/probes/kprobes.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..27d448d46409 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -2,7 +2,9 @@
 
 #define pr_fmt(fmt) "kprobes: " fmt
 
+#include <linux/execmem.h>
 #include <linux/kprobes.h>
+#include <linux/set_memory.h>
 #include <linux/extable.h>
 #include <linux/slab.h>
 #include <linux/stop_machine.h>
@@ -19,6 +21,23 @@
 DEFINE_PER_CPU(struct kprobe *, current_kprobe) = NULL;
 DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 
+#ifdef CONFIG_MMU
+void *alloc_insn_page(void)
+{
+	void *addr;
+
+	addr = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
+	if (!addr)
+		return NULL;
+	if (IS_ENABLED(CONFIG_STRICT_MODULE_RWX) &&
+	    set_memory_rox((unsigned long)addr, 1)) {
+		execmem_free(addr);
+		return NULL;
+	}
+	return addr;
+}
+#endif
+
 static void __kprobes
 post_kprobe_handler(struct kprobe *, struct kprobe_ctlblk *, struct pt_regs *);
 
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
