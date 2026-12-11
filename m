Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA878606A32F
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2V8/Yor;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOUIJti6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=//WfG3A1Up7xv/A/sG9EjjQkXtIc8xhF40wAVTHYMWc=; b=V2V8/Yorj/lVEW/w9/Ad4oXuii
	DkclSg3CRIS8emnkzHvth6GsBen8KARI7p4LN1Kp8jnZXfI2VrO2wuCecEAcDA8SFWf+CTIk414vP
	Vtv0IhtXIlKbkpwtITpyNrU1tjnNApxVnddJhoNdeZjsA/oyqlGh3I6HnIibL23elRhUzEUCIluPo
	FKn34JmCBeH+b2Spub/+uY5k5kZMxqIiuWOJe+r6Y2iBKJqpCp4BoQ+IW/ZixyBMftS/Jysr93few
	JiMP/8OwDAMrNcUUgb14z0pmj6Pwo5Cl6pqmv95yqFEV3M7i25+S4xZfxTeb1FpQyeHX68RkmXVHv
	5pWWm9MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbowN-0000000Gx3j-15SO;
	Fri, 11 Dec 2026 00:56:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbowM-0000000Gx3P-0TRE
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 00:56:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BCF96188B;
	Fri, 11 Dec 2026 00:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8711F00A14;
	Fri, 11 Dec 2026 00:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950608;
	bh=+bHaxLtTnyRpaYWUmKTzMi7R74CIM4YtG1XoUbn2CT0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OOUIJti64NlZUjWCPkyOjLkGLtvcNXiAJHWjFAHreXmL2Xn5cy+qDrATaDWgbDjQj
	 z6R0JhiMzYSVBEuIJWjC3c2aB+GGFG4PKYKWspHF46G/LJDCXtbyyKnElxIUQpkKzu
	 efB8ynmAnjl674U8NkfK7oDeHfD1Spkzuxq2TaauYvCmZlqWhUUvfoS8oYLS1ad6xA
	 WfK5U0l3nWHheJPZSfRpYJL4PQLD+ki6Z1irzhI13EzJ/ardRk63HGrl5hEVLvnwn+
	 96ZFQ9UK3XmcixHDTTLymgYgInKkTXWxdx9MneBVyJLLfdPtuYu+fNw02C8rIWvuLG
	 RitU78LCx729A==
Date: Thu, 10 Dec 2026 17:56:47 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
    Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
    Alexandre Ghiti <alex@ghiti.fr>, Paul Walmsley <pjw@kernel.org>, 
    Samuel Holland <samuel.holland@sifive.com>, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] cache: sifive_ccache: create debugfs after driver
 registration
In-Reply-To: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
Message-ID: <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>
References: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026, Pengpeng Hou wrote:

> sifive_ccache_init() creates the debugfs injection file before
> registering the driver. If registration fails, the error path unmaps the
> controller but leaves the file behind. Create the file only after
> registration succeeds. This avoids adding a conditional remove path;
> the existing guard on setup is unchanged.
> 
> Fixes: c90847bcbfb6 ("cache: sifive_ccache: Partially convert to a platform driver")
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>

Thanks, queued for v7.5.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
