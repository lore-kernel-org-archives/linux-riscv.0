Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACCD606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=htiFYRN6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=cCQHkcjL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5DRaaPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lpYSPOkl8tmPSTdqUpFPVO44QLw7Dy7CWIZwOK4D56Y=; b=htiFYRN6QjlQYyLEwin/h7EKKc
	JJO/TBzrsfKifd5/gX4s0KxA7mL/YygGyLBafZGDT4nC1cmsTdMo37B5bZ5NE+3fbY/IkA95/KlwK
	hXmHFz/N8ooE/7P5q6GQu5cOXB6GwQQVy9rZJFTU7oDvz33zAcqCxobJlEDise1sRpOQtGZhh1fUm
	dJ9JUulp1nW5NLj1/rJocJ2aFoPpH0ZMovjUGOkNa1sjaTnXdICyh1hcKSBwI8e7d5DFC9ve6Dr5D
	u5yx0c1h0RNOzD8KngAaleOYb6m76ZjSTaV9lXiKSOrRP4Q9NB7j/FJZ1HaeR/Mf6sc9Q8TFNtv5P
	CxDrTPaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIZ-000000082JA-0ov2;
	Tue, 08 Dec 2026 02:51:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIX-000000082FA-1DJm
	for linux-riscv@bombadil.infradead.org;
	Tue, 08 Dec 2026 02:51:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=; b=cCQHkcjLlZvcvBOTEtQKbFXKFq
	//RnpsUC0o/iQ3Gk/BACHlkXIyX/48eewLxsyc1geXS1jXPlR8/Jb0TXrAhJXGN5I7lfRWmAKZU9O
	/vgv7TX2yJ7VKUohKJr2PUPVmptiqaxoKmnsirIXa4bwk08lpqndgMtzhCfgvwWsFjcfR+xKIr593
	tTNFoDsiPnjMC1Da0TJdhKTqaRLvFzIl8hd0fiUIbX3830/OFDXtJk4GhPz8W+oKDVHnROd/YtFV/
	1sUuWq7+KPCUDah6E9kTT38CinuEX9t4cH3GSOxY7YfrHWT7SYtFqBP5nb+IH/9U/QGU+6mF08mZd
	IWolIciw==;
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIQ-0000000H2r7-16lY
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:19 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so689325a91.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 18:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=E5DRaaPinGwHAAEqQO6dl1kYLS/nf8RPkytmqAv+kkKdNzsIUG6Y6YIYPSWM2Ff+SR
         WsklDeQN1auiaf8svP42DAHTspfHY3ig5qboPLSsgnf0IIq5F5sc6hNSsr2qt3QaFAoq
         k9XSbLiGSbcKzFi+FkS2+ARkwl05KSTKSbE9X53eX1UHOo3/wssZwf4BESIaHeyAdJOf
         xAoP8Ebgx2to9YEBEr7mTw9VCP3xrxJcShKxqkScpprWXLbfXKs3OzvbQKbu9oZZAT1y
         u2WC0FOuHkyktY6H8F1NHcky7EdIZSFDA22bnaRD9bRvZDOkaEvjS/vuX4YwnjQXZ7dU
         VGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=UNNq5GmPPtPYu7lk/jm1XIIqaJFqPO+53A5dGZ/DLfhp15diNBz4G9OSdY0H53Aj02
         42T8ZZfdYq+NbjsBXFED+4iAhdQNHvvirU1GZ+PiIE7BYCVPQzi9hERbkjPDWvVZQW3o
         xdmtweqmCHTDZ0+7WYqorWNrGVrPZbUEkO2e3GNloZBlcZ64ubbwppkrdicvJEZQsuLo
         mh99FtzznhaONl3KYuKS2ZzeDtFgDMTv+2m9scYtFRdVIlNQok1ngpWE3sDhSyvHFPmj
         ay0Xtm3cTWAZucs6s5M+5bvcUmCeclvaUH93znwcejpraqpMJ2VTrjIF13eg+/DsyKUx
         oZzA==
X-Forwarded-Encrypted: i=1; AL+hErFWQHDEGFkbA1SOZa1hPmCjI83qcmgQAQpacRJ4wn2TpeF9LV3YxuXj/D8/MVLM9hH+FRwCdQQkjksbVQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8ZJ+/xWnELf/mua0BQA93/Mw5a1pRR84lJ/5+6c72cpccvJZT
	KrblwMb0zFmHhP9riuovPLv1ek++ugEnO8zOyQ8Qi1HsqPap/MH018yG
X-Gm-Gg: AZFdTZfANeMqt6Fdtb0mUfi3Z6tqm/Dya8L8/4l0dF4Ssm/6keH99079pLX+JrfXzOz
	eYt1ogkD0sjo6O19c33IpXHnCOWOibnT0mw91jPasyRmcYdyxQRGHKr1nPnqrJhTqqC/8wjl2W8
	ziJArj6KYLG6LkNd2ejgjdFnZKhS2vehxH1B3RfK//ugxvWLOkhbAka8kn7FZ+ekWK3g3BDq+do
	Gf/E0i+djQ/oJ9y1vo+EURq48JpnTk4McZNb/1LnTN4vWBP118GY6Wa0LdYN6W4Ns+Dn5khjjdF
	MV19qRTJ/55NYerc0OZNXXfMV9+mYrAwsazZDM0AlOe96v7eqB4jxtvaey8okJt4KADWi0Jeb1P
	B8ma/p1JUW+9ZRs7mbnExRV2hS+hqrE0Ni7Axxf8gqaNL7LoiKAViYmvRFZjxfx/T95uYxiRfzx
	xM2OTykFcw8n2pd08u7VqHKN1/bv6MUWGuKqwwK/kAybP/gI7hR0ID+cEWmv1Iv209mciJljhfa
	dMDV1ylnN+vFyaNhle0u7bp9dhFglD7oEgioPJMnOOyiP/UPC/i1X+IvXtRVgiY/O9koRmaj8IJ
	CkzvqJ7UJqtWkp5Li50e0mqmZ3kzznfRMWf756iWGA==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025116_811175_A0DBFB13 
X-CRM114-Status: GOOD (  12.01  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
