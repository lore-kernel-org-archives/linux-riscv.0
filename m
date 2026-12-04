Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D546A606A330
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GutORzrQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Letjtm3b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GMJxtbRQisOT2AKMfIrX0l6gIBVInB2wcHfSFcvlfJ8=; b=GutORzrQH09zQpkuaILCRyVQsb
	qbpekesi/11XAiedJFPoTJPlKm7wTsP+WlU4/LaZi8eA6qw9p9v9PubJPHODNwm+QNIZ4LQzvMNYB
	BZ9lhNYpcyIocJld1LHfVsx324uqpxw5DTW0e0Ks7uYTcOrdCm+ppRpJmFKQ4eAwSrgbgTvQuQGuw
	ugrcgjRsJpWtUxEDi35Pwq21Zccz3quRezMicd/o3qYeKoZPgGXn2LOUrdg4IQVSm9vGyfRV8xsAP
	1fj83ugxFrHA7vTeEz44Ng4CALVlVWJ7Kqmqg/XKGKef28Wf22BDD8dNaL+Ih7+G6QtSc5fxPOgrW
	VfO58v4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVEP-00000000l65-0IS5;
	Fri, 04 Dec 2026 15:29:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVE4-00000000l0l-45KZ;
	Fri, 04 Dec 2026 15:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B9E16292F;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=2uMg9OdOCI+h0FeLcf1yDsbtKK0huTuFJk/QK3xxThJnVCpMFNj4wk+JfpA+Z/4fgThe
	 YziW0PsJRp/BGZa74jVHghI58VRRqsOgt6FtfRXUDT6v/JnzGp5i5MFjj4sxvYGTJ0MyT
	 ZST3MnJSo9ndYe3nKevxMBsm4kMm1farTSGRHQPSD+GFwEhb/YAv6D02Gz6yU9uk+dP/q
	 b4sOqFs35nf9sMpVLtE33E7N71d6T22vG55NCawBbizaStb0uLXpT5FpChfAse2rRZdfe
	 yfvK/vIFwljmm8FqVzPvwljKL7MLV8+P4caRtgljMizeuWsj0gOfWdvAsyyfgYnkODw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGNp3NIX0lWvnZk/n/3WDzB17xyESDKNVn1CIWRz3z8=;
	b=cdBKtPl5/odjMKeffgqZ7vssi+bvPhA2dJZTGsdKDSaqhGVmz+Me8Nu8WX7Y6mP1MFf/
	 DY6MIThHT0xFvhGspLOZ3q7UezJ2yaBLlsAmqdyK4BK5jHDin4oRI96/D/K97F2BOAC6k
	 eig/0tPZnKu/g/uusvPaZPJ0iBkag9sEHO17bbdEciMl5BbQ+2eAqwlXu1KrRU3aNBg+6
	 GwnNcOmw87HJHKbFqsBsJvHm58RVfuO2B3SKdGrXuF2NU+SStHVswumMFmv/FMplaAPdo
	 Nc4rL3runjTnfAXfAn8FTVgIk6v5ZAaNsY3+amFAPGXNBl3qHVYnQTJF+HYzvA4UwXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 565AA1F0093B;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=KGNp3NIX0lWvnZk/n/3WDzB17xyESDKNVn1CIWRz3z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Letjtm3boLGjBCE+LBual65W15a/I0aqN4fT6X3Rw9hglsnB/3iNkH/b33qAhrX+W
	 cjR7nvJ9JAvRuXTmvIDWdf2HBJLu6nCedeP7RL1Q2zgw9HLVf5qMZRMr4Vhj549lra
	 j8uDMwG6u4h0M+FEmYcvlU+vGvfXC2GMmqjWFjRSth+btVxvmLle4yiFlTuxmEzrQI
	 4CgLhd39r4kfBLo7vDa4KoVbYryd4ganMknxvrzvt1cENPKkGA51zNhDqfTKD1ivHT
	 Nixr7IlwjXRIXS0BKgSePp/6fZtlY276QT2ocDG9OITNv9hIybakozP1m1r218yNVr
	 GVJgGn27Zfe+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6EE84DBA6;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:32 +0000
Subject: [PATCH 4/5] riscv: use reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-iomem-ev5-v1-4-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=1709;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=55aukWoODBQBeCpZx4vQTHN+qmB/SUlt7ISL7aP+6wU=;
 b=/K6gMTVW5mHm/KFQswJKK28eQnRKgw/e39lNZpHGRpuN/6+Zn7LrPt0sm1BeMy6BCOBjQm6Gx
 QJuDmwuRIDlAfVQ7FKU8ebBeiHAIGOMSA7vQQN8R17jKkbjqAznTkw6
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
name of the children. Use the helper instead. riscv does not support
Kexec HandOver, so this only removes a duplicate loop: /proc/iomem is
unchanged.

riscv selects ARCH_KEEP_MEMBLOCK only with ACPI or KEXEC. Without it,
this initcall already ran after memblock_discard(); that does not change
here.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/riscv/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index d79f99b86033..10e585759864 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -226,28 +226,8 @@ static void __init init_resources(void)
 
 static int __init reserve_memblock_reserved_regions(void)
 {
-	u64 i, j;
-
-	for (i = 0; i < num_standard_resources; i++) {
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
