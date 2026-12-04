Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54B5606A686
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=POuMAK/i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im1km7gx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FGxMk1p5Up+epCGVhhOQhIJItSDLglQRawpCXyO02+I=; b=POuMAK/imKbwbfVtsXuI82Na5k
	+c8FinXCKtxY1OVinBRgSepQ9qHnafHPO4ZZE+19FLXJUk48sASmITKvPYAjSJziPg+pGZcUyG0AB
	2yLwW5Hx6UnkPdd8rS5aRZlgiyH/oFATbJ3VD7kjpaOmr7fS0M/G9q9VyE9AWjoHXIOFrLzkGI1m9
	BQ1wMFxQa1louKW1JFMJTmqIg3+iWnu3w7FoveLyi6s6GOYS2dB4MAlpSnk4VNZFXv4gsSMXtE9gi
	txkoi0lSh4H+Bt6ViYtty1VppIOGtrbu4udG8U09enRfZbjTfv5FEOVf7qbXxSrtCqhMiDQ5ZSKmD
	EeItVXCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVEP-00000000l6R-0y4o;
	Fri, 04 Dec 2026 15:29:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVE3-00000000l0k-3bGS;
	Fri, 04 Dec 2026 15:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35D9144E6F;
	Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398171;
	b=NA1fXKRzxChiV0uWNwOLTwx4S3+AVb9xvVUxRSjgssavNutnQfZB4QJUq0/DaATwzDGj
	 MxRrHWXARPw56oP6Kiptgv9Q19ysubTzj2kZpbd7u8nS52G/PAC9Ww2kMy2Q/5ZvIFrtj
	 mZeoB42/4gMdB+03TR0vG4wLltNypafySY3/rlxivd5csZPcq0GBPfwz+phvDrDj+Kf5v
	 kuPYO0rk0Q94s0lJ10IeYD4CCA8PGmm79/VYvcRR1uaJVqUDV+6urU9HxVXwiySflMRSX
	 K6Fb6bUT/KXL1KXkCb9BKO4bjdaiGSrDnnThU43y8XHmENDoLSAibymzQjX4aCggDbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FFdWH/wgc9zmPGytn72S/rI1ljseJUTNvq+4+b/QB8M=;
	b=wCGV0IGKxPX392cn3ShohoSq4COQo06w6WL19DTvh9C3oUSxjRuGQIRMeyDK4aug/yrR
	 weVRhO3cC8Qj7q1Gq0bZRZXQE+ztrMMDNfnC6/cSTA8Dp18a9I8XZhpgplR//Hx8Ez/Rs
	 ivKcyX8FIwPXtUo0KSSCzNk9kH8k1588utJBmjJTcEXbPD8KWbu9IlboqWOdxYMwF80Ut
	 EM3wZtGgyIzss0GtFOrkqhtPLHUggUSAqJ2Md6JVB64TZviy8BZ9TZILwORm6emOEQRcI
	 jv2Q1SvstsE66kCEVZBVHBg/J77cTLwaO5XBUb87pIrPiJx7TkujXUAkkqGHCXQ71lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D014A1F00935;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398171;
	bh=FFdWH/wgc9zmPGytn72S/rI1ljseJUTNvq+4+b/QB8M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Im1km7gxtx/du7adX8AEiRcQsJ6JgfHJ+v4fK0Htse9NyjLN/yA78zSX2Mj9Te2BF
	 dmnuQjNJLeWagk2H+Gg3CNTo9a1ovROZ1mkmUy//6ZOobF7/UWRihyIcjZKnoEcdpe
	 rhvuMUzHU7e6X6Fn+yipWykPPaEXALvGoXrIRQBDNugGAkLCMU/U0cd0FxNhTxCmLQ
	 iS9L89uZt4Pw0KbLMO7S0LnvjV7vN0cPSLZhgEX30n9OXyOxw75h/IFSw7hxIdHj1D
	 TYEqHCfPBvZKGCHYWwo2Hoh4yocexOu43+rp/SN9P1oBlPiVN3ZI1CHushYQopdSSu
	 OjXpTfVoBlIAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E57E4DB99;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Date: Fri, 04 Dec 2026 15:29:29 +0000
Subject: [PATCH 1/5] resource: add reserve_memblock_reserved_resources()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-iomem-ev5-v1-1-ccf26a176cf6@amazon.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=8430;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=6MTb9Xf/lxjZ/653tiKijwdt0mng9gtH8Td3A/cfxyw=;
 b=oY6mUXbrRK2ahyxr9NU/JBcKMgjtXma0zitdYoS+pRAzekMhdoMFsBi9FCn8GBDBsx3Nuxxet
 dwNgiG8SlHGDcbtHLkO/Ewxot5qpPI/vJ3LzHsHwvqdpqhmKQO4pvaO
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

arm64, riscv and LoongArch each have a reserve_memblock_reserved_regions()
initcall that mirrors memblock.reserved into /proc/iomem: under every
standard memory resource, it adds a child for each reserved range that
overlaps it, with reserve_region_with_split(). The three copies are the
same apart from the name of the children, "reserved" on arm64 and
"Reserved" on the other two. Each insertion walks the parent's child
list from its head, so n reserved ranges cost O(n^2).

Add one helper for the three architectures. It takes resource_lock once
for the whole array of memory resources and, for each of them, walks
memblock.reserved with a hint, so that each insertion resumes at the
child inserted or hit last instead of at the head of the list, and stops
at the first range past the end of the resource. The insertions then
cost O(n) for n ranges. The array may be in any order; riscv builds it
in descending address order. The helper lives in kernel/resource.c
rather than mm/memblock.c because it needs resource_lock and the
internal insertion code.

Holding resource_lock across the whole walk, instead of once per range
as reserve_region_with_split() does, adds no new constraint:
__reserve_region_with_split() runs under that lock in either case and
already allocates with GFP_ATOMIC, nothing in the walk sleeps, and the
helper runs once at arch_initcall, where the whole walk takes about
0.2 ms for 3200 ranges.

__request_resource() becomes a wrapper around __request_resource_hint(),
which can start the walk at a given child: children are sorted and do
not overlap, so the children it skips all end below the new range, and
the tree is unchanged. __reserve_region_with_split() passes the hint
through; existing callers pass NULL.

The architecture loops also skipped a memory resource unless
memblock_is_region_reserved() reported an overlap. For resources whose
start and end + 1 are page aligned, as on all three architectures, a
reserved range overlaps one exactly when its page-rounded copy does, so
the helper does without that check. It skips resources that are inverted
or whose size wraps to zero, such as the [0, ~0] resource arm64 builds
when less than a page of memory remains at physical address 0.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
 include/linux/ioport.h |  2 ++
 kernel/resource.c      | 92 +++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f7930b3dfd0a..377f2f7808e3 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -248,6 +248,8 @@ void release_child_resources(struct resource *new);
 extern void reserve_region_with_split(struct resource *root,
 			     resource_size_t start, resource_size_t end,
 			     const char *name);
+void reserve_memblock_reserved_resources(struct resource *res, unsigned int nr,
+					 const char *name);
 extern struct resource *insert_resource_conflict(struct resource *parent, struct resource *new);
 extern int insert_resource(struct resource *parent, struct resource *new);
 extern void insert_resource_expand_to_fit(struct resource *root, struct resource *new);
diff --git a/kernel/resource.c b/kernel/resource.c
index 0c315c917fbb..2b274f30fbde 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -13,6 +13,7 @@
 #include <linux/export.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
+#include <linux/memblock.h>
 #include <linux/init.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -185,8 +186,18 @@ static struct resource *alloc_resource(gfp_t flags)
 	return kzalloc_obj(struct resource, flags);
 }
 
-/* Return the conflict entry if you can't request it */
-static struct resource * __request_resource(struct resource *root, struct resource *new)
+/*
+ * Return the conflict entry if you can't request it.
+ *
+ * @hint, if not NULL, points to NULL or to a child of @root.  If that child
+ * starts at or below @new, the walk starts there: every child before it ends
+ * below @new.  *@hint is then set to @new, or to a conflict that starts at or
+ * below @new, so ascending insertions visit each child once.  The caller
+ * holds resource_lock.
+ */
+static struct resource *__request_resource_hint(struct resource *root,
+						struct resource *new,
+						struct resource **hint)
 {
 	resource_size_t start = new->start;
 	resource_size_t end = new->end;
@@ -199,21 +210,36 @@ static struct resource * __request_resource(struct resource *root, struct resour
 	if (end > root->end)
 		return root;
 	p = &root->child;
+	if (hint && *hint && (*hint)->start <= start) {
+		if ((*hint)->end >= start)
+			return *hint;
+		p = &(*hint)->sibling;
+	}
 	for (;;) {
 		tmp = *p;
 		if (!tmp || tmp->start > end) {
 			new->sibling = tmp;
 			*p = new;
 			new->parent = root;
+			if (hint)
+				*hint = new;
 			return NULL;
 		}
 		p = &tmp->sibling;
 		if (tmp->end < start)
 			continue;
+		if (hint && tmp->start <= start)
+			*hint = tmp;
 		return tmp;
 	}
 }
 
+static struct resource *__request_resource(struct resource *root,
+					   struct resource *new)
+{
+	return __request_resource_hint(root, new, NULL);
+}
+
 static int __release_resource(struct resource *old, bool release_child)
 {
 	struct resource *tmp, **p, *chd;
@@ -1142,9 +1168,11 @@ int adjust_resource(struct resource *res, resource_size_t start,
 }
 EXPORT_SYMBOL(adjust_resource);
 
+/* Called with resource_lock held; @hint is passed to __request_resource_hint(). */
 static void __init
 __reserve_region_with_split(struct resource *root, resource_size_t start,
-			    resource_size_t end, const char *name)
+			    resource_size_t end, const char *name,
+			    struct resource **hint)
 {
 	struct resource *parent = root;
 	struct resource *conflict;
@@ -1163,7 +1191,7 @@ __reserve_region_with_split(struct resource *root, resource_size_t start,
 
 	while (1) {
 
-		conflict = __request_resource(parent, res);
+		conflict = __request_resource_hint(parent, res, hint);
 		if (!conflict) {
 			if (!next_res)
 				break;
@@ -1228,10 +1256,64 @@ reserve_region_with_split(struct resource *root, resource_size_t start,
 		dump_stack();
 	}
 	if (!abort)
-		__reserve_region_with_split(root, start, end, name);
+		__reserve_region_with_split(root, start, end, name, NULL);
+	write_unlock(&resource_lock);
+}
+
+/* reserve_memblock_reserved_resources() on the ranges of @type. */
+static void __init __reserve_memblock_resources(struct memblock_type *type,
+						struct resource *res,
+						unsigned int nr,
+						const char *name)
+{
+	phys_addr_t r_start, r_end;
+	unsigned int k;
+	u64 i;
+
+	write_lock(&resource_lock);
+	for (k = 0; k < nr; k++) {
+		struct resource *mem = &res[k], *hint = NULL;
+
+		if (mem->start > mem->end || !resource_size(mem))
+			continue;
+
+		__for_each_mem_range(i, type, NULL, NUMA_NO_NODE, MEMBLOCK_NONE,
+				     &r_start, &r_end, NULL) {
+			resource_size_t start, end;
+
+			start = max(PFN_PHYS(PFN_DOWN(r_start)), mem->start);
+			end = min(PFN_PHYS(PFN_UP(r_end)) - 1, mem->end);
+			if (start > mem->end)
+				break;
+			if (end < mem->start)
+				continue;
+			__reserve_region_with_split(mem, start, end, name, &hint);
+		}
+	}
 	write_unlock(&resource_lock);
 }
 
+/**
+ * reserve_memblock_reserved_resources - show reserved memory in /proc/iomem
+ * @res: memory resources whose start and end + 1 are page aligned, in any
+ *	 order
+ * @nr: number of entries in @res
+ * @name: name of the resources to add
+ *
+ * Under each resource in @res, add a busy child named @name for each range
+ * of memblock.reserved that overlaps it, rounded out to whole pages, as
+ * reserve_region_with_split() does.  Resources that are inverted or whose
+ * size wraps to zero are skipped.  Call it from an initcall at boot; it
+ * takes resource_lock.  Without CONFIG_ARCH_KEEP_MEMBLOCK, memblock.reserved
+ * may already be freed by then.
+ */
+void __init reserve_memblock_reserved_resources(struct resource *res,
+						unsigned int nr,
+						const char *name)
+{
+	__reserve_memblock_resources(&memblock.reserved, res, nr, name);
+}
+
 /**
  * resource_alignment - calculate resource's alignment
  * @res: resource pointer

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
