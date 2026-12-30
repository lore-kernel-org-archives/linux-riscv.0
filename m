Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213CE606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z+ZVSPxX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PtULdTeR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x1BWTBBvW1wh2Ok5DCLIle1zVczSO+abAWmY62cVNRY=; b=Z+ZVSPxXMbEPKHFcO+GQp+Op1i
	SA/5Sh0uM72EGzb2pfZhGPh0jK5+M25UULcluUixKFB9Owd+DmOdqaLpZSYTtX0J73K/3csX6Fhaa
	Y2pJu+EFkELWKBp8BMMzuk1Erz4zk5lCNsl8RGkRjA/T0a/dUrz56bcjqxLpse6MVE6TdeY5AIXVe
	dyac0K+q2ixHErX0QLtt9T5qrb0nPBZRNXXAeQt1+cOZLtDeFDc1n3OF3PtW2CSqxc0SPJ5KOsVoa
	i7z8hMwiAavANqS9sX7C63qfySd3r4Kh06GKUc25OOa0KiS/M6301qdRVYkEEGzxNKz48sSekiOAI
	h/7wEUlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipUD-00000005HXT-2IJ5;
	Wed, 30 Dec 2026 08:56:45 +0000
Received: from out-149.mta1.migadu.com ([2001:41d0:203:375::95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipUB-00000005HWm-2NED
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:56:44 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=DikMFxxPLfoIgi8X+wOaRqaloAGDWZxtTCHZa8W1mWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620999; v=1; x=1799225799;
 b=PtULdTeRKcmvgw5F4Rsx/5VAZPpQJGwK28hm5CzcrRAO+8yhALf/irszEcOxGI67mcyy7F6u
 ZiBHddx2AtLbN0PAcegR90dJSFJjkr6LEudr8SO3Ky1IGp3+EAr2zpD9nQyqLxVmyJjxGcbSanh
 CqeVeTEIv3GuN1yVMFLGn6ic=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2300ddb1185676fd;
	Wed, 30 Dec 2026 08:56:39 +0000
X-Mizu-Trace-ID: 2300ddb1185676fd
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 16:56:21 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 pjw@kernel.org,
 palmer@dabbelt.com,
 aou@eecs.berkeley.edu,
 alex@ghiti.fr,
 anup@brainfault.org,
 David Hildenbrand <david@kernel.org>,
 jszhang@kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 guoren@kernel.org,
 linux-riscv@lists.infradead.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kvm-riscv@lists.infradead.org,
 Yunhui Cui <cuiyunhui@bytedance.com>
Message-Id: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
 <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_005643_742087_2D860E88 
X-CRM114-Status: UNSURE (   8.95  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 29, 2026, at 17:32, Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com> wrote:
> 
> Setting the G bit in a non-leaf PTE makes all mappings below it
> global. A page table walker that caches intermediate entries can
> then reuse the pointer across address space identifiers (ASIDs)
> without first walking down to a global leaf.
> 
> Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
> disabled by default since the benefit depends on how the hardware
> caches intermediate entries.

Do you have any performance data to support this? As a distribution
vendor, it's hard to decide whether to enable a build-time config
tied to specific hardware behavior, since it breaks the generic nature
of a distro kernel.

If the worst case on unsupported hardware is simply no benefit (no
regression or functional issues), why not just enable it by default?
Otherwise, if it can hurt certain implementations, handling it dynamically
at runtime (e.g., via an extension or errata) would be much better
than adding a default-off Kconfig.

Thanks,
Muchun


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
