Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CD5606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 06:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OlM1fYVH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iic+1ZP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r/l2efIPG3ILf/jeknIVoLNNNRMw7WVo5QJB3KI57y0=; b=OlM1fYVHNTEQWzfozQSLRYMK11
	NlxepUjosoWHaCFN47fb2Rl7VRA3pQBaCIpTd5wvbj/DRUVrDZUIWkJG1yXzjN78k52u7p38gAHns
	Ow0a/6xttciHg3wlM1GuQwjUiQ+dgp172nr+8TO3IxTSSZ9s5VbbwikX9VaC891q8EoQuILnVSefT
	yedAXyi4jAXeEhTASUVN82HvEOwMqRlh/AxikKMOS9Y3C2yD77EEg3hX8AYnA9SdQMImTSq41Rb3X
	9sYmA0t+hxXKPPrKAHwGtDp1IC/QGAkrr4PD/7Ftj3tJy/ExmRKs9IDQHF1wVhxJhCb+4WOid8k4q
	D4c5q1lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFY1-0000000CXmi-1SRJ;
	Wed, 23 Dec 2026 06:10:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFXz-0000000CXlw-2Fqm
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 06:09:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A12566144B;
	Wed, 23 Dec 2026 06:09:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C961F000D9;
	Wed, 23 Dec 2026 06:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006198;
	bh=SbUfPZ3WNiRNaVE7LYYTSUz2qpJTNcbZOAseaWQg94c=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=iic+1ZP5COy1MN0P1FBoP37IoZNG62gk2YmNLjHTJY8rvZahyUFx8eOrgHoDpIj3M
	 6Rfemnnhl+B0xihOFvLcBjRt+bKbS9AaLrJYKEzaU2xaeHuluRXGbmiGH2Y8mbb2V6
	 K+ns8RZ3jTKDUOXx/b0hK6VUCOq80IBBwW0znNMkhrFKq95BorejDNse4E/X4ppVXu
	 DEtwV7B373VWYs87YvREzvkmlDi35NGyHF9WrL7oazh8iivabRTpSDuL5bLOxLPm1j
	 E861+OidT7wy9q3hMz3KHdEjz5V8HQyGgfBpnPVn/AvEWYEnRLxh/EM8+Napaqz/4b
	 aqRukz7awPA4g==
Content-Type: multipart/mixed; boundary="===============3771682279699869383=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <71bfb9595ea22b47527e3d5e5e73f7301858af72d3d39b8e9cb3eb3b084fe030@mail.kernel.org>
In-Reply-To: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
References: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 4/6] bpf: Protect loaded instruction pages before verification
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 06:09:57 +0000 (UTC)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3771682279699869383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Protect loaded instruction pages before verification

TL;DR: Nit only: bpf_alloc_subprog_pack() open-codes the same per-function
page count in three loops; a small helper would keep them in agreement.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> +int bpf_alloc_subprog_pack(struct bpf_verifier_env *env, struct bpf_prog **func)
> +{

[ ... ]

> +	for (i = 0; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));

[ ... ]

> +	for (i = 0, pos = nr; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		void *dst = pack->base + (unsigned long)pos * PAGE_SIZE;
> +
> +		err = bpf_prepare_subprog(env, dst, sub[i].start, len);
> +		if (err)
> +			goto out;
> +		pos += DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));
> +	}

[ ... ]

> +	for (i = 0, pos = nr; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));

This isn't a bug, but could the per-function page count go in a small
helper, used by all three loops in bpf_alloc_subprog_pack()?

The sizing, copy and mapping passes each open-code the same
DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn)) and have to agree
for the pos and area->pages[pos] indexing to line up.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============3771682279699869383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============3771682279699869383==--

