Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC535606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 01:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pPhXum5W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eorYuBia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w/vw8Dw1xVecyqZymNkmO/w4MwnrjFtJ5pxEPY93Qok=; b=pPhXum5WPjpsT8QyHdYd67/1fs
	xLZ7OM/ATwiJJpwX4CSwDaOf9dE0034DtlnaVD3c/LhF0OvWZ1uI/tCGBGKcsIVVVxsaJKW+O1zd2
	+lSymPSeNvmzhKZDEQX7M05lTJOivTqX3CjaA2JunynAnLsY9o+643a2NjBPad24kG1ZQMSebmn5i
	RfOrxibtIjK+0iePO27O8+c7+eoDpwUF2BZQvY8wjP+G3DqlMXgbqmyExS8OX87RPNJZLmwDNTN1u
	HFC8t23hDPVRHQysec5l/4LqljlFiJh8vNACDE2Zc51bejklRfWELejXJI/sMWQ/wnouInBE/KUtf
	Vjo+XE2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCtP-00000006CXU-0HHC;
	Tue, 01 Dec 2026 01:42:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCtA-00000006CWU-3bYZ
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 01:42:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58A54430D0;
	Tue,  1 Dec 2026 01:42:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49BE21F000C1;
	Tue,  1 Dec 2026 01:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089356;
	bh=ItvxNp8uQXCk+486DsaSTwPlvfQ2TzEbrwdgF37PEHI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=eorYuBiaT+5fFC72GieLAeRgOss06F1e+ryIhHA0I5dL6UGu0CVGv3UoZGDjMY3kr
	 2wB1uTQ156zFRPQ48oDDFrtwcGu6phD9hWIc0vqYkJnt9vu9p2S3QyHg2UgB/97j/q
	 Pp8EJiCVofwGqhq8dBC3nMW/BEFZLZ4BDrWjjRtt/PL0yB55ud04i9gdyk64r+fyg7
	 9VycutMl0kDEJOFZeiq5TPaZREAUNyscAGfWggLwQWR8Dl7QwCMnBRbO7wMCfgffuu
	 JXlKTZ8Bqluuek6QCNyCIo9xCdFxkvr07STKQQhzuRrYcWpZTZG/eIa699qmYcfawm
	 euJ0GJyxYr+jA==
Date: Mon, 30 Nov 2026 18:42:32 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guo Ren <guoren@kernel.org>
cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
    samuel.holland@sifive.com, tglx@kernel.org, bigeasy@linutronix.de, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org, Huacai Chen <chenhuacai@loongson.cn>, 
    Jonas Jelonek <jelonek.jonas@gmail.com>, 
    Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
    Steven Rostedt <rostedt@goodmis.org>, 
    Jiayuan Chen <jiayuan.chen@linux.dev>
Subject: Re: [PATCH] riscv: Report dying CPU to RCU in IPI_CPU_STOP
In-Reply-To: <20260622134018.817508-1-guoren@kernel.org>
Message-ID: <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
References: <20260622134018.817508-1-guoren@kernel.org>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 22 Jun 2026, Guo Ren wrote:

> From: "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>
> 
> This is a port of MIPS commit 9f3f3bdc6d9dac1 ("MIPS: smp: report
> dying CPU to RCU in stop_this_cpu()") inspired by the Loongarch
> mailing thread.
> 
> The smp_send_stop() parks all secondary CPUs in IPI_CPU_STOP, which
> marks the CPU offline for the scheduler via set_cpu_online(false),
> but never informs RCU, so RCU keeps expecting a quiescent state
> from CPUs that are now spinning forever with interrupts disabled.
> 
> Please read the MIPS commit mentioned before for details.

The MIPS commit message implies that this is a concern when 
arch_irq_work_has_interrupt() returns false.  This only happens on RISC-V 
when !CONFIG_SMP.  So I'm curious - were you able to observe the 
failure on RISC-V that was observed on MIPS?  

thanks,


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
