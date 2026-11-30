Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909B5606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+JsFMEc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7WGJdJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XoXtvv1+1+O5ptxlVik0pSJ6NQp4DPLCqnVmnnz2N+Q=; b=W+JsFMEc0sbfrzRe6bq7KfvoLb
	dmqghSyB83t86VsndEppWdhtEWJehB6BJH1c8ycaRS7UJaTDC+pavj2bJfADKYcObQJicrWoD8a5a
	br6Btuf+5NAb5iEabF+nyoGchLFkPnT6cq5f/uRc4BglmewqhnrCWaYXyAFGvSmemAFAItFuhTpQ6
	M4VZ7exSoh8gHCwUlQfkD0+COfx9uIHM3NHxVNnq6fEaoBKlqZYQMr5X3rRc6/Bs/u72EgJTh2l6D
	yEKNEJffaD/u3GU1F980t/j+zzp22bKCtg2RNuIHtqYnsvInTw5SmLhQbdXLxQ2fq3b9Bl1OkOkLd
	mGakbYPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwxH-00000003nok-3t92;
	Mon, 30 Nov 2026 08:41:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwxG-00000003noG-32it
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 08:41:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2ABE9443B3;
	Mon, 30 Nov 2026 08:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323471F00896;
	Mon, 30 Nov 2026 08:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028105;
	bh=qzu3XvtTZPAb69lyt9XsRPeDHMnxmBTBGqn/lVK+uuI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z7WGJdJGnO5PlX3+GM3vhEMUeM+8juSoL44SJcnGzoR56Q03AYE3bkE2rYapjWCJB
	 cbYRXHgSS2bvbJq+jOcwrIm7GDlNAd0hPBDpX0zocSmePWJVf2MY2ndc6mS4+ktEJ0
	 +kVarLQeP1/unmlP89oL5rZI9jvohQrUF5TPOOSxVV5G0sv/Qe++yDme6muI9dMw/e
	 rE5W3eC2WgpC2U3M56uhmB3UtaUXqsjJap8uv34nWK+WgDmOTvaafXFgFCjNxi4HPc
	 Qmb0qL8v1an05paviYxnF+8rGWz+7F8vJESn2gBcb1ZAsXxs2no9o0cEVyV7+a/WJt
	 N2E0EozJvLcQQ==
Message-ID: <aff70838-6d58-4f05-9019-a98662f8914f@kernel.org>
Date: Mon, 30 Nov 2026 09:41:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] riscv: defconfig: drop the removed NFS_V4_1 option
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-2-a1499084d8bc@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 13:40, Guodong Xu wrote:
> Commit 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
> removed NFS_V4_1 and made NFS v4.1 an always enabled part of NFS_V4,
> which the defconfig enables. The entry has no effect.
> 
> Vincent Mailhol posted this removal for all architectures in March
> 2026 [1].
> 
> The resulting .config does not change.
> 
> Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-3-8eecb7fdd24d@kernel.org [1]
> Co-developed-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Signed-off-by: Vincent Mailhol (Arm) <mailhol@kernel.org>
> Acked-by: Paul Walmsley <pjw@kernel.org> # arch/riscv
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Acked-by: Vincent Mailhol (Arm) <mailhol@kernel.org>


Yours sincerely,
Vincent Mailhol


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
