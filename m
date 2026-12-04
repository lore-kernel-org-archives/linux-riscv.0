Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C6D606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17IH4tCo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZreWCF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DXHpXuoYsWE2+R0xK8EnWYoWRcU8eLXGlPfeQpCpLWQ=; b=17IH4tCogfr2bfe3OqRSiD+zOe
	rTgM4d+TqdCZylFViEsoSK4JShzM6f4L6gElWHooRNTd0xcVvG/LJ65EAZyzfdhalg4qtRcBj4KN9
	YvfGGVLKdTAUx3j5ZHAn9UUPGU8hKhejfkzG16JB1VEb+pju399GafWBmRUHHLf52/sv2nH6olujX
	uc9Z3cgSlYSQfoOq22/CVNV6e9TjItLRdpIpPvp68CTpufPjdM1Pn9yAUpJCt/LXvxYMelQ0yru56
	HN61aonC4jw6kwX++PebnBPK2PpRj/0WTEQxN0prRcQ4dAy+hf0DL9ShVOICWLqKAcyKIGIWsVe+u
	w1ualv1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVEO-00000000l61-3Vui;
	Fri, 04 Dec 2026 15:29:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVE3-00000000l0j-37bD;
	Fri, 04 Dec 2026 15:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E65D56293A;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398170;
	b=i+5LXAqsIoVuBd6yHX6TBwguCX30m/RxtbCrYpbiqL+R2WWuH9d0bpgPLnQBE4XG4jc/
	 cNQcPGjshbVoXQBH+z3rLLDg/29YbjC3EBcGPu+NKrKgFU7KKMSlGry7RWyp1vck9SQlp
	 wuWojeniyL6ilDLRHsdNIBEkSiA4yZ9fA2p02pjgc+DcaaMODN1AAF0SUEjsPOh/8WFOg
	 8GdhEcXGn7uRisByXTkr/gFpSPSDjGqz4FWBh/QWpQxv90sbA1jVCOhvWKkmyGjt8fsm4
	 3Y5SuWhoMa/sEXi64TBQp6H6AeRt5QWkv++GhKqulvVhe035xZIxe7jiVS1mODwAKTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398170;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	b=BIK5mG2/02PUtHRG9C6VLtc2zBZWVnUnHFJJoeq/eCxtdPTu80KiCd2uUb39R0GPZjd+
	 Rduglin5QeU4moJCGkR6wR4qaxpSR6DErNydM72UO0fePEzlqoAN78XQgzkWdz5E/WY6P
	 1fvC5dt6HxcpM7+KW31cezI6oESr92EP6mB0TxsYhQ25lt2bwIahIckIoMjW81fetYQUz
	 dKS3cnsaiFQdqEVR93pXIzzY+mvRlcZrTTLVN0W2RAbKvyHQP6Gq9lOMQMlgTPPeqW2qd
	 SEAmlqWvA42GYJ/RHKNARBVLiP50AxJxCCiKX7caMgLsQTe1leh6AD2aNpa+D8/V3BA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1991F00933;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398170;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kZreWCF8FmAmjdZsRAZCxVr2xf14MWcbZlXtHN8Am4AJtCKkLDqZByFr0hikhbH0A
	 Vj/o6AFB1VCJ7D+laHFyxr8Ia/tyN+h0JhWs74YY/PK9/5SdQrPomgxSxevTCplbok
	 EeN+XR6vmwQu2w9t41KhQDt0FfkeQV2TvZgw9QDy39rI1yg4OH1pm/G5Yrd/RheNDZ
	 ejO6GxvMtadZaAZGuhdnZMIxX28AAhDIK3ZBjX3UL8ROSQ9oGW34H+hMWvn5eP2aYs
	 jh+H3r0b9wJZ9xwcSudg+6GaA4DZok2FKOh7Vmspmv55UJsp1FNaTFEAuFEH6gVNwn
	 znvSmUhRX/IMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FC164DB9A;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Subject: [PATCH 0/5] Mirror reserved memblock regions in linear time
Date: Fri, 04 Dec 2026 15:29:28 +0000
Message-Id: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAFjcEmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3SQT3cz83NRc3dQyU12jVBMTC+NEkxQjSwMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loArggzW3AAAAA=
X-Change-ID: 20261204-b4-iomem-ev5-2e4483a4d290
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=3875;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=svH8/wD22SrHCW0AVXzMogzpwaxGKIdvvIKPGnmX2pM=;
 b=5XNt4lqnoQ9sKf2u8cx5S/GcTj1utWmr6GrzWoTZxnqXebXjOtNNdUNjx2HmdTtkemxehUNZI
 /Ktskth/dbtDrnu3HTxTjZpCdpZKDPewOiOiQry4PUFo9X1TKv7836+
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

arm64, riscv and LoongArch each mirror memblock.reserved into
/proc/iomem at arch_initcall time with reserve_region_with_split(), once
per reserved range. Every insertion walks the parent's child list from
its head, so n ranges cost O(n^2). x86 is not affected: it reports the
e820 map in /proc/iomem, not memblock.reserved.

This matters once there are many reserved ranges, as in the kernel
booted by a kexec with Kexec HandOver (KHO). KHO reserves every
preserved folio separately, and memory preserved through the Live Update
Orchestrator, such as memfd/shmem folios or vmalloc pages, is scattered,
so the ranges do not merge. A host that preserves guest memory through
LUO ends up with about 3200 reserved ranges after each kexec, and this
initcall then takes 12 ms, which adds directly to the time the guests
are paused during a live update.

Patch 1 adds reserve_memblock_reserved_resources(), one helper for the
three architectures. It holds resource_lock once for the whole array of
memory resources and walks memblock.reserved for each of them with a
hint, so each insertion resumes at the child inserted or hit last: n
ranges cost O(n) insertions instead of O(n^2). The children it skips all
end below the new range, so the tree is identical. Patch 2 adds KUnit
cases that build the same tree with and without the hint, and compare
the helper with the old loop on a memblock table of their own. Patches
3-5 switch the architectures over. /proc/iomem is unchanged; dropping or
merging the KHO ranges there would be a visible change and can be
discussed separately.

The series is based on mm-new as of 2026-12-01. Patches 3-5 depend on
patch 1, so I'd suggest it goes through Andrew's tree (mm-nonmm), with
acks from the arch maintainers.

Measured in a 96-vCPU KVM guest on a Graviton4 host, standing in for a
large host, in the kernel booted by a KHO kexec. To get disjoint
reserved ranges, lib/test_kho.c was changed locally to preserve order-0
pages at fixed addresses with a free page between each (the stock test
preserves large folios that merge into a few ranges); that change is not
part of the series. The time is the gap between the initcall_debug
"calling" and "returned" lines for reserve_memblock_reserved_regions(),
min-max over the boots:

    ranges   before           after           boots
    3223     11.9-12.3 ms     0.17-0.18 ms    5

/proc/iomem with and without the series is unchanged except for ranges
that also move between two boots of the same kernel.

Testing: the KUnit cases pass under UML and under arm64 QEMU with 4K,
16K and 64K pages. arm64 and x86_64 defconfig kernels build with no W=1
warnings in the touched files. riscv and LoongArch defconfig kernels
boot in QEMU with an unchanged /proc/iomem apart from the kernel image
size; those boots have few reserved ranges, so they only show that
nothing regressed.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
Ayubjon Qosimov (5):
      resource: add reserve_memblock_reserved_resources()
      resource, kunit: add test cases for reserve_memblock_reserved_resources()
      arm64: Use reserve_memblock_reserved_resources()
      riscv: use reserve_memblock_reserved_resources()
      LoongArch: Use reserve_memblock_reserved_resources()

 arch/arm64/kernel/setup.c     |  24 +---
 arch/loongarch/kernel/setup.c |  24 +---
 arch/riscv/kernel/setup.c     |  24 +---
 include/linux/ioport.h        |   2 +
 kernel/resource.c             |  96 +++++++++++++++-
 kernel/resource_internal.h    |  18 +++
 kernel/resource_kunit.c       | 254 ++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 370 insertions(+), 72 deletions(-)
---
base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
change-id: 20261204-b4-iomem-ev5-2e4483a4d290

Best regards,
--  
Ayubjon Qosimov <ayubjon@amazon.de>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
