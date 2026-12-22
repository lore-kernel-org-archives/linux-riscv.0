Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04840606A333
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a42CZj3d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHTi74py
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cceO1HuZDThy9dVpyInS5G7tKR8TRJuC5Aosik3beDY=; b=a42CZj3d8gnvDuJ8vKQk0ThuOj
	sGy9PrakEzcFyq/59G7ikyeOHaZtIxwW60YGx58XeyAg/kL5lPAyYbAbz4m81JchhQgLf8vCnw5gn
	ROJUf69QMiw/Srbian/sDmqPaXXeMCc/FasYakwZdn8lVuT7QlUuGdLY0Tv5D8Si6FuSpHIva97xQ
	k2ToeH7kwrsduBl89K7mZpwotgxtV0g4gqZ+6FNk3CxeMPCgk7NtRoo7D65AE+LyUap6hRjIjiwzk
	EETgek6ha1v6hTUE7Z1acy45G0EPlj4rdCPNhMXIpSOfmkUDm37rJ4RgzK+Bo1pF7uUYtBedAITrC
	t/CwjWjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwmv-0000000ALuf-058t;
	Tue, 22 Dec 2026 10:08:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwmu-0000000ALuR-09qF
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 047E8601CF;
	Tue, 22 Dec 2026 10:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3531F000D9;
	Tue, 22 Dec 2026 10:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934086;
	bh=ejU0jZWV/p1xR8PLM4GfCZERt9JEp5n+SJjROVUoCFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UHTi74pyo/j3rLyirB0mh85UmAy60FkYYEvWW/G3egVcsjtvg/7UggcDyvP/8OXbs
	 FMLrtnSN5oXApkzpapPIDWurK3vi43ODG3CWHDwnlH4k4p2RGogs74GvrgxSeW++zV
	 rNHP0xk5ergU5ZVymw2jztbNeFZBIRz2Kwp/FRn09rWykLOfXOjP5HHKM9l+4UDB3o
	 irCd2A9mutoBg7mbWG3AHV6ZMAQcQ8l1O0Y1vDW/bbLx2ynOqsUe6qe3qSzPftC+nw
	 XMbnCo6xrO/XOFNGbwHS8zXDJ4DeKKBdEHcNH/8M/AMNusZvBq4GMj+TB7nPRxqGa8
	 31D/KktmVKSmg==
Date: Tue, 22 Dec 2026 11:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT
 supervisor timer compare registers
Message-ID: <20261222-rational-cassowary-of-influence-f0dd19@quoll>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Peter Zijlstra <peterz@infradead.org>, Yao Zi <me@ziyao.cc>, Guo Ren <guoren@kernel.org>, linux-riscv@lists.infradead.org, Rob Herring <robh@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@outlook.com>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Arnd Bergmann <arnd@arndb.de>, sophgo@lists.linux.dev, Daniel Lezcano <daniel.lezcano@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Chen Wang <chen.wang@linux.dev>, Han Gao <rabenda.cn@gmail.com>, Paul Walmsley <pjw@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 05:58:59PM +0800, Han Gao wrote:
> +  reg:
> +    items:
> +      - description: Supervisor timer compare registers, one 64-bit
> +          register for each hart
> +
> +  interrupts-extended:

interrupts instead

> +    description:
> +      Entry N is the supervisor timer interrupt of the hart whose compare
> +      register is at offset N * 8.
> +    minItems: 1
> +    maxItems: 4095

Why is this flexible?

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
