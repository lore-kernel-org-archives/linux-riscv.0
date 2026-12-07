Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28392606A688
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r1FawdzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4MEEAje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OfNe8Ml0/0sQIYntMNEBxtwQfN4p0Zei7TI3/yCdKUw=; b=r1FawdzWphDkMdNikb3D2867lU
	1fZXBAG8is2lg43/GsY1FrmfCLIMSj8XCf6BNFGQmcyP7VxvwWChm0Hg+03PAibe5k1EDN8zyeu6W
	vZ02IAzNrwv+RC9lNZz+3TqOT7iyD0nidcKvT3dzI5GoiQSKK6yg+LwVz1+tcqQg+9mG6UPyZVJSl
	ZwnYnAUsfAl/ReQzh+wCxuyuNTLosF2FIgHqdQxtARsJIj/Nnaobje54TO9X8NfaKi+PIQtd2KE1P
	t5C5WR+MnoTiMttSEaapqoNLbvw3pcQZCU2O7f16H17yCfrNk1DnYb5SYEczsNlHlRY3amZ9P28yN
	+LgAEbKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadOD-00000006sRM-4B9v;
	Mon, 07 Dec 2026 18:24:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadOC-00000006sQq-2iN4;
	Mon, 07 Dec 2026 18:24:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D7F440903;
	Mon,  7 Dec 2026 18:24:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879631F00936;
	Mon,  7 Dec 2026 18:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667880;
	bh=1pE5ocm/kcJ233OhdwpsQ+ft+tqNoEB76RGmTolthFI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h4MEEAjeUmanmIIin56Jw5QjdGQDQ2G8ATRPp+AuafIrKytlxaXA4y4I5fG/0mefe
	 vUaimewE2nlCSC8lK3jcef1ZoVSJdYrckD1dM4x6200fKu8z+Yoy9vGGti96sSaxPq
	 M4stSzw3KtdCj2urUPSGtD2KIeHqn5TsUg5Unn6S83lUqT2XStW3XlYGp1oFRc/H1n
	 siOAmaGl+uWLGFQpfuaMHw/pNGZV3Vp+22JbOb99gSaVX3MmzrzJTOGaotteR5NPH6
	 GlV8bIEUD3f3Ui1hWJTZfgGZMVnMsvHGkyTFYNJ12enZs63701cO+4lWV0wNZxXshp
	 U16el4kta1diA==
From: Brian Masney <masneyb@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>, Ben Cressey <ben@cressey.dev>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the
 arrays
Message-Id: <179666785718.22468.13806506557105409951.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:24:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1900; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=xk3BneG8jBehn2FSQT8DGuNTcW5C2Knknxorv0ye4xc=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFfj4MlmI5HLBx4T6Xypzr9wJ+bnibFvTHoNpxW7l7y
 NoPGVHmHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEzEo47hf+qmT3eW+tjyz7TK
 rLv85YfLzo3LqoxU3x7zOhiq9p/nlQsjw72L1RIODrcsG0V8pu9eOX+XKp/NppIgnpBNl3a/t+s
 vYAMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 16:15:38 -0800, Ben Cressey wrote:
> clk: Set __counted_by counts before filling the arrays
> 
> Ten clk drivers access an array annotated with __counted_by while its
> count is still zero. CONFIG_UBSAN_BOUNDS reports those accesses, and
> CONFIG_UBSAN_TRAP can stop the boot or the probe on them. In v7.4-rc5,
> this affects Clang 20 and 21, where CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF
> keeps the flex allocators from setting the count. Nine of the drivers
> are also affected in older releases.
> 
> [...]

Applied, thanks!

[01/11] clk: anlogic: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/030c937f04ae
[02/11] clk: lmk04832: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/0afa6e042a3d
[03/11] clk: mmp: audio: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/596dbd3b9aff
[04/11] clk: sifive: prci: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/03055ff0c726
[05/11] clk: visconti: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/5dd7c951e1a2
[06/11] clk: clocking-wizard: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/a771252e184c
[07/11] clk: clps711x: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/5a066b745ef5
[08/11] clk: starfive: jh7100: Assign .num_reg before accessing .reg
        https://git.kernel.org/clk/linux/c/2d0f3d949796
[09/11] clk: bm1880: Size .hws by the highest clock id
        https://git.kernel.org/clk/linux/c/04141c525fce
[10/11] clk: bm1880: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/da3420a12bbb
[11/11] clk: zynqmp: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/c61eff6c2f1e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
