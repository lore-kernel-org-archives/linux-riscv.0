Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7F8606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 01:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K87y3k4y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlPTjs7R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QFFt7Qh0odiRE84IYzrjF7Mm+0SucyWfvYZRe0qRy9E=; b=K87y3k4ygaG11DncuXuyNQ21q/
	diB9Ybb+kmDxqT/pgH5TuRIHAj5CZH7c+wVlcX+TlW81qOR4U0rsJduW//NdCgrXJ/MN+7YvEE6me
	p7EjCUGjyb7ZuxqqfkzhICxwOQvySRIvuCrmIiLENy1E9L9KYJ4X5i0RlYpBu/u+0hp+SUQVH+4zE
	soDCSMtJserm8TXPERIx9QwJzR/stArGI4a9tfKkjFf59HcrR236ZYEsAo+lk6YWw0LP0MvOrYCPy
	x9fkww8ubfj3TazKNETZyElsCW9O9383JthP2Nc7QScotreoI5Xf6/+ZXwDGmDrPMPHjE2Zt7IWvF
	R7I0tz0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCVk-00000006AQi-3tnS;
	Tue, 01 Dec 2026 01:18:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCVj-00000006AQc-2wlv
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 01:18:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE73360122;
	Tue,  1 Dec 2026 01:18:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599171F0089A;
	Tue,  1 Dec 2026 01:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087902;
	bh=Vajjx3G917y+HHOGikE6IhwGkB8uCe3+8YFHrzHdWA8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VlPTjs7RWf2R1vL1z1g8anEaTXGCEC8nKZrcuHGpdV+n2C+OM+JEFiTuhJJxDFDpu
	 x6DlesJmbEbwismjFgG1r2iNUK6ia3hMDhGH0tsLBj0+E/Ha+rPn94W3Y5F86w/b1Y
	 WewwBkC7X0RM9PAxSw1yMZzTjpZ64BSht4XpCwqxyxsziqNF5sium+0of+4vB0MH7O
	 lTSBMeRvPAT5FHzntAFcmmvciZB1pHwUdUGTNSkXiK424Ef7P3bmeF1Xbigs3XhC+v
	 baOBnvK8f5TnQNklX6+HlPR+RPwIlB2g2otczGFmaqFYC4RCxm7Fw9VHRZbeD831Y9
	 L6uYzh7Ap8XWQ==
Date: Mon, 30 Nov 2026 18:18:16 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: wang.yechao255@zte.com.cn
cc: linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org, zhanjie9@hisilicon.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, rafael@kernel.org, 
    viresh.kumar@linaro.org, zhenglifeng1@huawei.com, pierre.gondois@arm.com, 
    palmer@dabbelt.com, pjw@kernel.org, lenb@kernel.org
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for
 same-CPU reads
In-Reply-To: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
Message-ID: <b73841de-e818-a783-ac03-ed80feaf0903@kernel.org>
References: <20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 9 Jun 2026, wang.yechao255@zte.com.cn wrote:

> Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
> ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
> to read AMU counters directly from the scheduler tick for non-PCC
> register spaces (like FFH), instead of deferring to a kthread. This
> means cppc_read_ffh() is now called with IRQs disabled from the tick
> handler, triggering the warning.
> 
> This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
> false warning in counters_read_on_cpu() for same-CPU reads").
> 
> Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
> Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>

Thanks, queued for v7.4-rc.


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
