Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB78F606A689
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cMz0b/xj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnaIqKI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bNlM0crl+A7pO6V46zROxebXnfS5ZNSlia/rzwaf+9c=; b=cMz0b/xjXOs+fYyPTvYFYcyxeu
	YhlohJsICImC8x85fDK/yi/FpQ9ptbKlfavmQFzpnA3o34dn8HY0oqAHF82i/QzKxVpYgSPLf8SEC
	Ji2H1BqUmC5SqYtl08b6GyO5I8P/2ydABj2bWgd87u28I6ZRiiyIGFeS3Sh2iv5KBk+MBlwUlU6u5
	oKx1MBwogEJsl8r+O/t4Wsc5r7IYkdRzy9zkzQ67765bSs3miouu3hdUSC7XpW+rHdniZUGIMaGA8
	pxIPCSllDI8bYR4Q2Ai/iTgnj3NvQXTntrp0mWMR68AYePC2y0uY8b4xSMapXuYuxJYLnrzWEwtay
	EVLPigOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVEL-00000000l49-1yA3;
	Fri, 04 Dec 2026 15:29:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVE5-00000000l0n-0wjH;
	Fri, 04 Dec 2026 15:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 986F562F36;
	Fri,  4 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398172;
	b=OkBnJPSDhwN8FafvJo6P6Ne2cauF8d2HuxRLR1HMvo7kmBxaiSuwT7QireR+mUcF8FQW
	 Ji2dJCTCqatYjfxAD+YgFskq+tvVuompy7MW0zh9vMqRQWgPxBWhxjZC+jaGUdtXelL2c
	 3Kz2zY4QSRkGN6NXRCJ4VRII5izHFH5Ck1254Dann+646aY4kLvsrdTGrIhd+d7y+K2PJ
	 sL7QM8wACnvJCjb1bYrsJ5jOBwMz2vLYEy3TB0x/BpvbPOkMLARJLWjn8XVguPe8aixWt
	 1QGPDEQkkzBwhvjwAUtyzXfgQWA1S734BREfY4OTQZmv3JsJhpldrkUrlxlb0EFm60w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dHGGbO0bS+cvShc3Qe+dATCj5lJeFudSkf08zHArh+E=;
	b=xYniEvaI0FoBZN+xog6PqGBZ6Dm3arvPOifI15AQ3/2QMiz6RSuOTjfSFBJNc/0uSFRJ
	 vB469UyqX15491xpuazD6yeLxNRP9HIS5QCgrckbMsrCWUFOMy9BpOtl90knhBrR0wCiy
	 g0sWi76l5nmy845/pVYd38hV6oaq4Fm1Zv1U/rbVaexr9PZSC/l/LZJucw21R95uONV3z
	 ZsH58OeCBkUOjOskWOGc+zzBCiFrxW0D36w3MavRZ8gqDNmNyJx2JIZ2emhzDge92gfi+
	 kxVboxfX8/DGedY8SFu4s6RQMj2k6NN/FydbMdrLZ5+kJ5XTvvNIRfGyPZkisL/D3zA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CCBA1F00A02;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398172;
	bh=dHGGbO0bS+cvShc3Qe+dATCj5lJeFudSkf08zHArh+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TnaIqKI+0v26SxDq+x7KEE9T/8nf8bMNR5NR+VN/Qeajb06WtCymt7EyMeTW2seZ0
	 GhSHxLNvipw5x/TyZh7DiFBNu/uEVlfGxhgtnyutBcxIt1Q7qXckxdFy2lbQhOkM9y
	 NPoNfEMqYdWzAb8M9lx2qRRtphO8XMywouu8JAK37svYDd4f9VUn7GO6RG1NlBCW+m
	 K8SlvTzOFOikw0ITHcELh6ogTi2luAeK7tQKJhL1W7qShQDPclHOlfRAqRkG6nUEyp
	 o8DoeHu0/YK+8hFFxPDb74OqDALdS3WlB8PtvGccsiZeaUwSUnxUU6+8h2rRIC0Qu4
	 1p0AiHQOBygqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF71E4DBA2;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:31 +0000
Subject: [PATCH 3/5] arm64: Use reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-iomem-ev5-v1-3-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=2674;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=wTVZ8mn2+I+dGyG7mNqMXicenXUd8TdyqBwUKlp2qC4=;
 b=rb8YSdAz/weMwfh6Bglo62e8BqB7u4l1sQDeIKFEdkcm68RihGu2OZAJy7wjY3+Kip5yzLCnJ
 ff49Dza6mLpDsUx4JDgzVsHf9dXCcBoMcakGYiV2B0xmBWfTtFOQyL8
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

reserve_memblock_reserved_regions() adds a "reserved" child under each
standard memory resource for every memblock.reserved range it overlaps,
and each insertion walks the parent's child list from its head, so n
ranges cost O(n^2). After a kexec with Kexec HandOver (KHO) that
preserves many separate pages, for example memfd or vmalloc memory
preserved through the Live Update Orchestrator, there are thousands of
such ranges, and on a host that is live updated this way the initcall
adds directly to the time the guests are paused.

Use reserve_memblock_reserved_resources(), which does the same under one
hold of resource_lock and with a hint per memory resource, so the
insertions cost O(n). The resulting resource tree is unchanged.

Measured in a 96-vCPU KVM guest on a Graviton4 host, standing in for a
large host, in the kernel booted by a KHO kexec, with lib/test_kho.c
changed locally to preserve order-0 pages with a free page between each
(the stock test preserves large folios that merge into a few ranges).
The time is the gap between the initcall_debug "calling" and "returned"
lines for reserve_memblock_reserved_regions(), min-max over the boots:

    ranges   before           after           boots
    3223     11.9-12.3 ms     0.17-0.18 ms    5

/proc/iomem is unchanged except for ranges that also move between two
boots of the same kernel.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 arch/arm64/kernel/setup.c | 24 ++----------------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/arch/arm64/kernel/setup.c b/arch/arm64/kernel/setup.c
index a707deba6ae7..af16e68ab0f9 100644
--- a/arch/arm64/kernel/setup.c
+++ b/arch/arm64/kernel/setup.c
@@ -245,28 +245,8 @@ static void __init request_standard_resources(void)
 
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
-			reserve_region_with_split(mem, start, end, "reserved");
-		}
-	}
-
+	reserve_memblock_reserved_resources(standard_resources,
+					    num_standard_resources, "reserved");
 	return 0;
 }
 arch_initcall(reserve_memblock_reserved_regions);

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
