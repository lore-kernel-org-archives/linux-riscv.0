Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F83606A33C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1ixCMC0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVMktVBt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XzQGcIj2p2I5IdYGrr1t1ZxJRoYlZHv39xJ4D6XFMRw=; b=f1ixCMC0waGTSzw/6CgPecH3/6
	+nI0SvcePGSibBwPNEXwk5/iKJqZuNoi/lZhYMPkccVXSeLtBFjKlajGQf9rYUnpQ21i6LJ399YuX
	yjYDFgp+vi38AwguFFTgOUJXjNauwtnikZSAfExYS+BZLCCkRrZ66Dg8xjYVbEkBMkQEBQM38oJ+d
	QFWMsTSVGhZ18VUjK/GI4ioF43gurwtf9e4pwu/RRSfE1I3OmhfYeP1/g1QBFXToNfi2lkSZvk8NM
	WFUlWTl27KgCI+ZhSUKv4sEchSZxNK0JYFWfOcYMEcDOgtt6yeUvjRouxCb7gILK8wfLA5BZOrNjR
	LhZTx2/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwx9-00000003nnB-3W2E;
	Mon, 30 Nov 2026 08:41:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwx2-00000003nmK-0Dze
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 08:41:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3224E611CA;
	Mon, 30 Nov 2026 08:41:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256821F00897;
	Mon, 30 Nov 2026 08:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028090;
	bh=qYuSCkJ/r9k/UbotS5QpPdN2FJgzu8y90OCuZ16cWZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RVMktVBtE8E8Qoxb6w+pIhzZJ2WIxnGyjGshuv3F4TytqMtwRBCCRcAXu3bXKzzUa
	 goNZT60vK/zsilGL4wuG4gUQD15Mf7GvN3PdLuin9IsRtgM4CDyESu49eDDOfA0BIQ
	 3Lryt2vNgynfOKtthBMCbDrmmBsJQnj7kPh2f/EPwyHGhf4oPIo3tltiLmepQIhnpK
	 ig+xJjRMrZQRPO9Leh2oKnDsksidQsSwK92wgqLRcOEXS04tWJOGcgGqYj7vAZGUXW
	 /n6NGybDAnLwUaBuUi7ucISdS9LfFYLwhG/nPCS5XKwKq5jPovUh3xNs9pCH4VEx4J
	 JaZWvamw7ZgzQ==
Message-ID: <5f7eebb4-4959-4a2a-8499-e2dea452c4dc@kernel.org>
Date: Mon, 30 Nov 2026 09:41:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] riscv: defconfig: drop unused legacy netfilter
 options
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-1-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-1-a1499084d8bc@oss.qualcomm.com>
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
> Since commit 9fce66583f06 ("netfilter: Exclude LEGACY TABLES on
> PREEMPT_RT.") these options depend on IP_NF_IPTABLES_LEGACY or
> IP6_NF_IPTABLES_LEGACY. The defconfig enables neither, so the entries
> have no effect. arm64 dropped the same entries in commit a54929fb60ed
> ("arm64: defconfig: Drop unused legacy netfilter options").
> 
> Vincent Mailhol posted this removal for all architectures in March
> 2026 [1].
> 
> The resulting .config does not change.
> 
> Link: https://lore.kernel.org/r/20260317-arm_defconf_cleanup-v1-2-8eecb7fdd24d@kernel.org [1]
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
