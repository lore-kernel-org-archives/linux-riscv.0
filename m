Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5031606A33B
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2fvTG5cE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxhugjnO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1Feue+Phr1gZDICnOFkJ7WRz0SJLqblksmCpuNb2cs=; b=2fvTG5cE+BgYSHQ1tG4i/FFDR7
	BTiWeV/x21+1PS5E9+UEbHh5tn05vNAsvAgvxQxM2fxbpxcV5w+BR55Xj2dlPig1CDDzkL43hqeId
	iWD6crudm7frRx44QqG8xzJ0Pry3ow3AsESyTK3o4TSqga0DbqN850ny96GhJ83DrB2+s9Kn9dy1F
	mzK0xrly9MPByFs12ue1R0HNM/py1sqyIj8NdpzPASpEUSvo70YyJr6vg2Rq2ZZs/7Qk79yqLOaV3
	kBIlW4VYtCJX/QBnrBrGOOf0WoL0/XHfCTzZ5ghshGKPg6ReyYhNNiZAOPbwlw6RgB8pNQkL+Y8zH
	/WAMkxRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVEP-00000000l6X-1Tif;
	Fri, 04 Dec 2026 15:29:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVE4-00000000l0m-40Xg;
	Fri, 04 Dec 2026 15:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6813762C9A;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=M8hBs1ljQLMCGg6KFAVw3WHwEDmM+Ue2G3LEFANV7vxN2k7dcLOd0TG5Fg5Xj/G+HFhE
	 VjYjwjPINMY8Vd5sWv9KBcfjgiAEhCbG9Q9vxtUB4gayNwO82fVRdXGWyJCpqsi7dfmfA
	 Ai1HAcA34d7prgoBtZsgiiBFKgbPgZ9X3F1zfCVc2j51s/+fkmEH3O15RioODbPsbYNB6
	 JDkrOJnyBfAvTqLy034o0qfoHqzBHl5gMa8RmmTiu8x0eoGYFj+YbGzW4BAxZS3bN/F7A
	 hR4Bu+3MKhOufwoxxWV5ACGkOHziCObDLvL5BjbBALNNPuvONvgGbz5mV3GcU5zBL5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	b=Co/6Av0wXBysLLspCkPh7yPRgorAd21vh371kWR6xjyvLWX4Dk45+zDGYtlIKHZBWkj9
	 H7MJlSaj6EYXQm64+uW4sWbC4aeakdydSB4KrAnWmjON4ne2NiX4aDWSf2zqGihRTkpAo
	 DVbJkItz7QUQw6nea50vxLZX/cb1+FpPKlKhs6MAadyagagxqYHnJ2yoJS4Vtqjn90Mzi
	 Lks4CZp6mYdhqYqGGwynjMWstPNGzZaNUH0gsLSjPQOQpo+p4XLD93Oy7hQQNReTi7Hgk
	 vWCJ7Xkd+fv3B+kRoc/YMw+WkVYSDOreBnplytM3hydP1lGhNst+E5i+qLJGUf4/QYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D5881F00A05;
	Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=hoFlmrsjRPfUj5Cn2epRTjGZYJ/qjQQKTCaTXHmnac0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IxhugjnOiDOU9O7HIuk0k1B7Sk03XYIu5SrrfEXMFdSBqKru/P8nOh80UlmX8/cq0
	 HxmNnLDduVubcDoGQmiRK+6mF9hDsorALwyrYmjp5LPGVYw2TNPpTzhNx3s8nuKvzx
	 duZcj/+3kaz4EQLrpbitFAoyGZb+SX9LbSpu2ywEtOptapYhH3xSg3JSttE4B/tyyR
	 R4J44fb0xPQhYHPIp2Tr24pcH6Xg+gRzpDGqljpPE/eOlld+4Xg1RdWgCQ5BIK42Pc
	 6BCkIegwZeOdi3Ygll/XgNVStTfaXddW28S4oI+xuQ/UbzIXjhcAIXxk09aSa8HX2L
	 o+Rv3ZAzh6W2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B67F4DBA9;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:33 +0000
Subject: [PATCH 5/5] LoongArch: Use reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-iomem-ev5-v1-5-ccf26a176cf6@amazon.de>
References: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
In-Reply-To: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=1578;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=YcQFsL/rC/aWy4VcyYmEK3672r/kppKcX2XYFpogiHU=;
 b=PLGgoQZPnxpIZhf53VsVBCDcxXYHfU34QYXG2FrziDTzesYfhJZFm8U/YtJV4mxGhvB6YRC20
 PRxE1nHKxuICVoQYqpWHjweAx5Q1IHiBVvd35+SLtxNY+RFmVf2U8xi
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: ayubjon@amazon.de
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ayubjon Qosimov <ayubjon@amazon.de>

reserve_memblock_reserved_regions() is a copy of what
reserve_memblock_reserved_resources() now does, with "Reserved" as the
name of the children. Use the helper instead. LoongArch does not support
Kexec HandOver, so this only removes a duplicate loop: /proc/iomem is
unchanged.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/loongarch/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/loongarch/kernel/setup.c b/arch/loongarch/kernel/setup.c
index 6fa4a22a58fd..6e80384dfb0b 100644
--- a/arch/loongarch/kernel/setup.c
+++ b/arch/loongarch/kernel/setup.c
@@ -542,28 +542,8 @@ arch_initcall(arch_reserve_pio_range);
 
 static int __init reserve_memblock_reserved_regions(void)
 {
-	u64 i, j;
-
-	for (i = 0; i < num_standard_resources; ++i) {
-		struct resource *mem = &standard_resources[i];
-		phys_addr_t r_start, r_end, mem_size = resource_size(mem);
-
-		if (!memblock_is_region_reserved(mem->start, mem_size))
-			continue;
-
-		for_each_reserved_mem_range(j, &r_start, &r_end) {
-			resource_size_t start, end;
-
-			start = max(PFN_PHYS(PFN_DOWN(r_start)), mem->start);
-			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, mem->end);
-
-			if (start > mem->end || end < mem->start)
-				continue;
-
-			reserve_region_with_split(mem, start, end, "Reserved");
-		}
-	}
-
+	reserve_memblock_reserved_resources(standard_resources,
+					    num_standard_resources, "Reserved");
 	return 0;
 }
 arch_initcall(reserve_memblock_reserved_regions);

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
