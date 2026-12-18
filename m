Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32EF606A68A
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 02:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCn3rviB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xKN+8/XW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UXWn3XpDZF0meM8lUUw1dd1Zw0Cf+GoYzcbuHLOnRMU=; b=LCn3rviBdvpIIy+VBlKBDZ7Fuy
	pfWsdIGqWpngisWg8gXQX6eHQty1nETHik+PWho9jgbX8DO+vlsRfNp6gLS/Lg/MWddVbjwtLL3WV
	ju7S6Pt+Mbtj7xGR29nUk6Rk9ImCN3lqriVA7MksBatT66HBYpjpuwd75Z/73Wl667BsD85VDjpHl
	pe+KJTST3kGwH5jpUoSHFbElGEnTWrOvojTv/V8WNZpmkFFSvX+weafSTnqO0Ghpfwl4Do+HG2i30
	x7KgLHypIaOmrfTF3L8SMK4eMa6aFfWx+9wFRylMCLVZ6EMEwua4VGMsGLRPc9bbL/5v/blP8xXfP
	DDcSRwJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNK6-00000000zrI-0ynv;
	Fri, 18 Dec 2026 02:03:54 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNK2-00000000zpq-3cHz
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 02:03:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797559424; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/XRqRU6HPrc368OXLTTQTK2GbhCFryykDasjoiUJ1EQ=;
	b=xKN+8/XWU3m1IlkYd9hUj0PBm9Lu6DsoJ4+fU+rJ39yyZjXm1gze1KcH64v3H+bxbBo1YGoaHJ472q/CAR6DAC1qdGWxSxZqqZIMCudoR4zUcArKa8Mn6yJM/XfqsJe78w/bJxr0c0H56tOLCVlc4ZBuzWgxKIzfFv15/o0O/9M=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jianjun.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XHcuL6x_1797559421;
Received: from L-F9NL024XF6(mailfrom:jianjun.wang@linux.alibaba.com fp:SMTPD_---0XHcuL6x_1797559421 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:03:42 +0800
From: Jianjun Wang <jianjun.wang@linux.alibaba.com>
To: sunilvl@ventanamicro.com
Cc: rafael@kernel.org,
	lenb@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	yanhui.wjj@alibaba-inc.com
Subject: Re: [PATCH] ACPI: RISC-V: Set up DMA ranges from _DMA
Date: Fri, 18 Dec 2026 10:03:37 +0800
Message-ID: <20261218020337.18872-1-jianjun.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
References: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_180351_532963_6E4EFEE4 
X-CRM114-Status: UNSURE (   2.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sunil,

A gentle ping on this patch. Could you please take a look when you
have time?

Thanks,
Jianjun

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
