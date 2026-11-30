Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396B5606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 11:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbazQGC0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=O1dyrC6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jf0cREOHGApmZtWwkRd3qyua5xGpHXySuv83a5SHX2Y=; b=zbazQGC0vtf2i0J2/ApXQm9run
	aTtJgzmeXhYkXSYHskiHZQ1JthVbsGsTN5TBVsHZvDmPtgvqK7Uv+ipG1QPk1ATQxaOxAfT41ucdW
	XLJ+lEosJZGZsvL6d7zJvTP8mxE0IWp09baQnrJaxiN7gRCsW5ThnpndOBr5GQPFbnb8vuA+On9u+
	mE4OqX4b5lI181kmZvskpNeMg0sj2tZALuYOwdBDNp9V0Ebuq0FRexTBg3YeMdrgnuApzCguui0S3
	1tzHd9vy509GEU27vwty3aE3fpqOPJsSgFPUUyUshezpQfc9u7aS7d6jJRqK3fh4xw/FpqF7sOZ2b
	3nmV11KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY00g-00000004Quf-0MUY;
	Mon, 30 Nov 2026 11:57:30 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY00c-00000004Qov-2PP6
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 11:57:29 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=j5ceI7freBbErLWNQM1QCM3qhZ5NKUWbf3lS/dydGYE=;
	b=O1dyrC6I5eda4uhlJRgoX6vCMQdPaa5zHzvjASAmxvoU/ZoIpfQub5lcpmJUoyzo1fQBr1WKd
	cg4IgYwj2VMCIEELpHqkxMqZ0hz428Cdc0hUkxi+roDMLHjaltQsAtUjadjuzUv75jrgRLFSVWc
	BH/aSM1WlluO+PcnrKhusJY=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jdMv84Gc9zRhQg;
	Mon, 30 Nov 2026 19:56:52 +0800 (CST)
Received: from dggpemr500006.china.huawei.com (unknown [7.185.36.185])
	by mail.maildlp.com (Postfix) with ESMTPS id 4FA1240561;
	Mon, 30 Nov 2026 19:57:14 +0800 (CST)
Received: from whupemq100006.china.huawei.com (7.152.184.206) by
 dggpemr500006.china.huawei.com (7.185.36.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 30 Nov 2026 19:57:14 +0800
Received: from [10.67.110.154] (10.67.110.154) by
 whupemq100006.china.huawei.com (7.152.184.206) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 19:57:13 +0800
Message-ID: <676a79e8-2c68-4d04-85c1-ab94ea7656cf@huawei.com>
Date: Mon, 30 Nov 2026 19:56:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v1] riscv, bpf: Remove invoke_bpf_mod_ret in code
 comment
Content-Language: en-US
To: Tiezhu Yang <yangtiezhu@loongson.cn>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
	<bjorn@kernel.org>, Puranjay Mohan <puranjay@kernel.org>
CC: <linux-riscv@lists.infradead.org>, <bpf@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261130090000.2848-1-yangtiezhu@loongson.cn>
From: Pu Lehui <pulehui@huawei.com>
In-Reply-To: <20261130090000.2848-1-yangtiezhu@loongson.cn>
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemq100006.china.huawei.com (7.152.184.206)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_035727_120695_2499CAF2 
X-CRM114-Status: GOOD (  17.29  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/11/30 17:00, Tiezhu Yang wrote:
> There is no function invoke_bpf_mod_ret(), remove it in the code comment
> to reflect the reality.
> 
> Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> ---
> I guess this is a copy-paste issue from other architectures,
> because there was already no invoke_bpf_mod_ret() in the initial
> commit 49b5e77ae3e2 ("riscv, bpf: Add bpf trampoline support for RV64"):
> 
> $ grep -rn "branches saved in invoke_bpf_mod_ret with" .
> ./arch/x86/net/bpf_jit_comp.c:4552:		/* Update the branches saved in invoke_bpf_mod_ret with the
> ./arch/arm64/net/bpf_jit_comp.c:3524:	/* update the branches saved in invoke_bpf_mod_ret with cbnz */
> ./arch/powerpc/net/bpf_jit_comp.c:1150:	/* Update branches saved in invoke_bpf_mod_ret with address of do_fexit */
> ./arch/riscv/net/bpf_jit_comp64.c:1300:	/* update branches saved in invoke_bpf_mod_ret with bnez */
> 
>   arch/riscv/net/bpf_jit_comp64.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
> index a7a7d2f9da85..fb58524cd095 100644
> --- a/arch/riscv/net/bpf_jit_comp64.c
> +++ b/arch/riscv/net/bpf_jit_comp64.c
> @@ -1297,7 +1297,7 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im,
>   		emit_sd(RV_REG_FP, -(retval_off - 8), regmap[BPF_REG_0], ctx);
>   	}
>   
> -	/* update branches saved in invoke_bpf_mod_ret with bnez */

I think this is a bit vague. How about:
/* patch fmod_ret nops with bnez to skip orig_call */

> +	/* update branches with bnez */
>   	for (i = 0; ctx->insns && i < fmod_ret->nr_nodes; i++) {
>   		offset = ninsns_rvoff(ctx->ninsns - branches_off[i]);
>   		insn = rv_bne(RV_REG_T1, RV_REG_ZERO, offset >> 1);

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
