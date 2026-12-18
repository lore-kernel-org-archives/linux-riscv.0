Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A996E606A338
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 06:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ir5E4ZbV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dJ03GaW/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Date:Subject:To:References:
	Mime-Version:Message-Id:Cc:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H6BsmMW5FYwcS2n6TOBhLwjsVINCWskP7VWGube//2U=; b=Ir5E4ZbVQ3xW8t+hMSrSE+Pckb
	L3ejnI4K6vMibGRqIBkGTb8TLJAll9PoxvLRrwdcj8Aqn4Nsvw+Nn5TM7J+ySUkS2IEroOZcyYsTY
	DSuqBusl/3xmALoII1e+QPxxe3xjC0fyOnBtt1Z8awuMkfbgLfxdGPFOAtyWgikS91WllqAQrmQkC
	Ks50vodqPnr0TaKg9TerHRX6/r1H0+5oP7kLkMe0CIxHXVwRmyAZwy5Gs+6kjTRGQxbNe+ZV2Pi21
	t4kSC38+5Li9JWiXcALDLXEe+Opyx7dfCoMWteNp/3v/xwq857Mbu5yBfduTqhzeH1p1/p8KjcTCn
	Q39mpfUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRTx-00000001Knn-1os1;
	Fri, 18 Dec 2026 06:30:21 +0000
Received: from va-1-112.ptr.blmpb.com ([209.127.230.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRTp-00000001Klp-0zWU
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 06:30:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797575402; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vhmR3wDKgxlecoCpzC+tCv702YAb9GPWQtMInpyKXU4=;
 b=dJ03GaW/eEPTbtGHtDNtDqmYafuNDUsBILSeMbQFzJNXmkeE4562YfaVZfUuk1H9LJ/nru
 DLnDaChtWfXQe4R4ABPkPRkUwCR7/Rvhk+/+MwK6pGB9uxAt5yZnFAYTXDarakbXLynHTd
 I52hR133U0Wd47KDfx1XEuMagdvfuuZd2Amq25Xw5eKCNw3gfD/bXO+h5MQcw8U8FiQno4
 +yhWU/DsZm6P6SLVsijphMjZFnWJN2PK20KsG4Tqic9X30LvI6ojqYMa97GfhxJ9QQS7Op
 fWn5kMHqbgyQ9pwfU1UfhGkj6P+q3LPPfGCp0kpKAV1LKbUOe9E19Rb+P1K4XQ==
From: "Rui Qi" <qirui.001@bytedance.com>
X-Lms-Return-Path: <lba+26b24d2e7+3d424f+lists.infradead.org+qirui.001@bytedance.com>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
User-Agent: Mozilla Thunderbird
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	"Catalin Marinas" <catalin.marinas@arm.com>, 
	"Will Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H . Peter Anvin" <hpa@zytor.com>, "Tony Luck" <tony.luck@intel.com>, 
	"Hanjun Guo" <guohanjun@huawei.com>, 
	"Mauro Carvalho Chehab" <mchehab@kernel.org>, 
	"Shuai Xue" <xueshuai@linux.alibaba.com>, "Len Brown" <lenb@kernel.org>, 
	"Chengwen Feng" <fengchengwen@huawei.com>, 
	"Jonathan Cameron" <jic23@kernel.org>, 
	"Punit Agrawal" <punit.agrawal@oss.qualcomm.com>, 
	"Osama Abdelkader" <osama.abdelkader@gmail.com>, 
	"mrigendrachaubey" <mrigendra.chaubey@gmail.com>, 
	"Peixin Xie" <peixin.xie@linux.spacemit.com>, 
	"Vivian Wang" <wangruikang@iscas.ac.cn>, 
	"Lorenzo Pieralisi" <lpieralisi@kernel.org>, 
	"Ricardo Neri" <ricardo.neri-calderon@linux.intel.com>, 
	"Dexuan Cui" <dexuan@kernel.org>, "Dave Jiang" <dave.jiang@intel.com>, 
	"Fabio M . De Francesco" <fabio.m.de.francesco@linux.intel.com>, 
	"Breno Leitao" <leitao@debian.org>, 
	"Terry Bowman" <terry.bowman@amd.com>, "Dan Williams" <djbw@kernel.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-acpi@vger.kernel.org>
Message-Id: <76d3673e-5ead-4c8d-82a3-f73ea2a71aea@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261022115218.1937861-1-qirui.001@bytedance.com> <20261212000604.1124127-1-rathodpriyank@google.com>
To: "Priyank Rathod" <rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: GHES: Cache EFI memory attributes
Date: Fri, 18 Dec 2026 14:29:22 +0800
In-Reply-To: <20261212000604.1124127-1-rathodpriyank@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_223013_465644_95DE97FD 
X-CRM114-Status: UNSURE (   8.92  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 8:06 AM, Priyank Rathod wrote:
> initializing `*end = 0` on lookup failure would keep the helper contract
> clean for callers

Hi Priyank,

On the riscv hunk: correct, arch_apei_get_mem_attribute() is not
upstream on riscv yet; it comes from a separate "RISC-V: Enable ACPI
APEI support" series still in flight. The core of this patch
(arm64 + x86 + ghes.c) is self-contained on mainline, so v2 drops the
riscv hunk here and folds the 2-arg definition into that riscv series
instead.

On *end on lookup failure: agreed the helper should always write *end so
callers need not special-case "was it written". But 0 is the wrong
value. On a failed EFI lookup the function still returns a usable
prot (the PROT_DEVICE_nGnRnE fallthrough on arm64) and
ghes_copy_tofrom_phys()
applies it to the current kernel page, so *end = 0 ("prot valid nowhere")
contradicts that. The loop consumes one kernel page per fixmap and
re-queries
at each page boundary, so bounding *end at the current page end is the
maximal
value that never carries the cached prot into the next page.

v2 will set

*end = (addr & PAGE_MASK) + PAGE_SIZE;

on the arm64 failure path, which is correct on all page sizes and lets
the "if (prot_end <= paddr) prot_end = paddr + PAGE_SIZE;" fallback in
ghes_copy_tofrom_phys() be dropped entirely. x86 and riscv already
write *end unconditionally, so only arm64 changes.

Rui Qi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
