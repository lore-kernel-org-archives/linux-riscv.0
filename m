Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64E8606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xYKlmFOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFB4aWfh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DnEHULvFbE/+NrAe/dcnlyI/pz//CgT46B3WTdW08DI=; b=xYKlmFOUrjQQp6Ppfx6kX5DR45
	xdo+goHzj07O3EtAeA2mG/3BjS9e2bLtZwMucJHl3y9X4M1i5qKYpEPXBwTP+rpTqMgdoioU5aR3j
	Se3xh5q+p4SlDabP4GqCgS7qObBjRw3DFCiW95dMN7pEhY3ZP3HZhsp5kV8wRJNjh/zulNvUGZ9qA
	MOLS/7aJ2Z3NTxwbGlX2LV2xupBwTcB+V4woCh3mwuPSR5tzHe0kpKC72x6Asrjudj2IzE6bkHRad
	6URgwQ+R3JEFD70SvG5y9ac9H+9qPf36OST0rkQjBL49ljmZqrrLsf1/5xX6ut9XRrm6zlpBXabxK
	2OFK61Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwxV-00000003nsB-05zF;
	Mon, 30 Nov 2026 08:42:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwxU-00000003nrX-2PBl
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 08:42:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9812561D9A;
	Mon, 30 Nov 2026 08:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214DD1F00897;
	Mon, 30 Nov 2026 08:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028119;
	bh=QgTElvRIT52mHKzuzbnGgckqPTQWT87ruiGuffaQWiY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DFB4aWfhk6lwImc0FW/iXdfZ+0jeGXsVglT7VyfRXB+KuhFU0nR8VFEFeCw1VArEb
	 HE1x409duP1xVzNpdBhGqhpvaWlpWx+IrXtFLqDKZ/8jw508IQ3vwhlbiscsLEaDDv
	 ZTdAPp7WIl7//II8cM1AyLywpQ7lBRIDkAafKnbbbNxuFyxRNZeqZTvit+MCHv5j7e
	 CYVjuNTd7Uyxc7smtO9ZNJy9zGS2Pr6o2vVdNnN7K155m6f1B3uK1nOPPf7GJCTtP8
	 JorHhMfrvB8aJfXKhlhifH/naV2ZMO07Vkz0DRKG/vqTkSYKWRgdED8//Klg8sBlLa
	 QersDCPBFlsqg==
Message-ID: <125b3c23-5182-4719-bb7b-ef593f18c282@kernel.org>
Date: Mon, 30 Nov 2026 09:41:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
To: Guodong Xu <guodong.xu@oss.qualcomm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
 linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
 Guodong Xu <guodong.xu@linux.dev>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
Content-Language: en-US
From: "Vincent Mailhol (Arm)" <mailhol@kernel.org>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 13:40, Guodong Xu wrote:
> While bringing the RISC-V defconfig back in line with what
> 'make savedefconfig' writes, I found several entries that need more
> than a move. This series is for that work. It is grouped by them:
> 
> 1) Patches 1 and 2: entries without effect, the legacy netfilter
>    options and NFS_V4_1. Vincent Mailhol posted both removals in March
>    as part of a treewide cleanup [1], and Paul Walmsley acked them for
>    arch/riscv. Krzysztof Kozlowski asked for the series to be split per
>    architecture [2]; it was not posted again, and Vincent has since
>    said that anyone may pick up or rework its patches [3]. arm64 has
>    dropped both since: the netfilter entries through Krzysztof's
>    series [4], NFS_V4_1 through a patch in the soc tree, branch
>    soc/defconfig [5]. These two patches are the RISC-V part, each the
>    arch/riscv hunk Paul acked, with his Acked-by carried over. They
>    also carry Vincent's Co-developed-by and Signed-off-by from the
>    originals, under a new commit message. Vincent, please say so if
>    you would rather not have your tags on them.

No problem on my side. Thanks for picking up my patches! I just sent my
acked-by on those two patches.


Yours sincerely,
Vincent Mailhol


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
