Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E243A606A325
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 20:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFrwUMxR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=my0jfCCb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZFF05M+8MjgnluQH1H3IYrd1pTEirW6wVPJiUaLmNUs=; b=VFrwUMxRYRcnJyoYOCXH6HDa1B
	wC+ElodebjDlQGrAwWWgbdUMwslJT6latwjvOjU1sJhtBdRvrXXPG6h1sW/ZLg0s96qj67QxPZp3o
	Z786yT1tKi4bYMChiIYU/MXwWVcwDt6ZXVkbGxi5KBRkva8cqIl9f++wGcRffTUoWIKTDhNSTJYeS
	EqsKKk39SMWRxV3jDPXproDF4Mo2TuMnn0fQFghdM1qKtM7kYpOAAEpxwiUO7moJC7x0fDDT2JfGa
	a/at4nV5sPTU7zkbAMxMe8P2Q3Z1NVqowR6g4pCFavR/u30pDfwJQHivevlLtZmL91214on1rJfOr
	yZ7AXmzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkOE-0000000GTdO-1OrL;
	Thu, 10 Dec 2026 20:05:18 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkOB-0000000GTca-0zI2
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 20:05:17 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0414c1062so485475ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 12:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796933114; x=1797537914; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=my0jfCCbG/e3RBF7ym+P42rK4AnZDndRIsYD+EwHgLTxbdlXLs1Vwvn5wmRInn4ZSw
         zmoeQtLWea/58C1jHnIy6ihSuM52fL1eA25+4eVcpw7ib2z3rtSClLNU7P1dgvOq+Qpb
         gvNiO4LG+eFjDKVNadCgGbQuF1nzCrOxPpJZ1hasle/hfBtPYBQ3DFmfwtN/uZd4fUaJ
         +TCvYAkiJrfx2ql0r9x0ieEZeoXjLWLMHskRutHvYbNOS/vXC8SYqdwSIG554bvKPjFn
         s2Gi/gKEk5uaFeVqCdBLyF+QpYTIoXTk5LWFeocMT7ECtwtzuh8OpRkXTmeDRoQzr18X
         D8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933114; x=1797537914;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=BITiJUwd3n1H26TF3RmST56KIhoXQugE9gqXZYNfnSpwUy7nCIEab98lVn4/mgSkzj
         86aVWWvP69RtsTpiRM7O+qT4003w4cy4ghC4T3OtrT4U1QtMFK76t89CbWxabUupujkK
         09O7hTEyhO5PEQZS2iW0kzZJltruOWDjW+SZI64FEHe3TDjqai5Jbn/+HzDnVGA6zyiP
         PQOym42LlRy9UAvZxdxVNw32AhKqvxDp7F9a2tZg4SKGKeaNDfxW+/bJsoQwd3w2K6p+
         o43bfUn6Ln76O6wd0T4+FFGzYpKPdVh88N7w6TGXB/TmevS19ovhHslL/1QCn6Bwg2jr
         spHQ==
X-Forwarded-Encrypted: i=1; AL+hErF3jZileVC3UHYxBaqN8Kr7YyQVRtfV8oWU6qJxNMTQlFT5MT3RbAEGHpsYo9HW8IFYLkCg6FwXv+TCqg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQOv0fIWSvU+tnALicMIWWiBS8lkIUWaqDuvOHAGxBVbgvxp5H
	bNajaY+O1Sj4hIKlgTpgFweDcqfkAsT5GpegwRy70n9xMlNO3QJmyH8jgnKbppPaOaY=
X-Gm-Gg: AZFdTZdAX/N7J3A9JCglZE70dpw3XgKSyYSkrbjlkxhfdBg2w5jNdhHjzRvdgJtyGV4
	MH76IrVqQys5iMZewqgVKaCMyJIkgwyNUZ4byiamWNjxkA5F+8TMC4FNs7j7Sv3gilcPZyxF207
	3weIJmz1Xl0rmYQj3LnuoFJFivuK5Wghj6EhQ0avsvDW2SMjq3KBMrdWBsv13hlaxnPr84zYbGN
	F1dPSaluoJQGjJbairzGBMyBIryRIt5mll1hoEKyZxkbd5of7XfIYqu7q6iAKnk/GqVTx0r1ybG
	RgKfLWcGswq0Gk1xFzHTzhxzvVDwrpbDWprnFZhGogx2orgBTXu1w8sK9sPD9yeBrCzxw2hx9B9
	PhWWPDcbhjcZh/AfNFITLNwQHmmatJHg584SzYiaKBqUIDKYTMQj3P+TKSzQrhhYG/Bglbpf1qv
	H2ivNTb0N88XPQ1qYEFwtj8+VBSTdU2A6SVpej9cCGZ5X9g2w194wHE5zX/w11Tcy34B3FIOwEg
	UvPuiBaPgA9tvyHZohtPWssqQpWsT6pecIJQwXqkhbnfTbkRX8MgWW+f2pNoDXnEERIEaaNkk/d
	+dGhf1ns/5NG6+pbzsjI07zv7g==
X-Received: by 2002:a17:90b:3147:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b8ba855b90mr118640a91.47.1796933113869;
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm45245a91.4.2026.12.10.12.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
Date: Thu, 10 Dec 2026 12:05:12 -0800
Message-ID: <7ho6asnbpj.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_120515_282935_86225172 
X-CRM114-Status: GOOD (  12.96  )
X-Spam-Score: -2.1 (--)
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

On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao <gaohan@iscas.ac.cn> wrote:
> I ran into these while doing kexec_file reboots in a loop on a Zhihe
> A210 board. Things mostly worked, but every few rounds the next kernel
> would hang or purgatory would spin, depending on where the segments and
> the DTB happened to land. Most of it goes back to segments now being
> allocated from CMA, which exposed a few assumptions that no longer hold.

FWIW, on my boards (no CMA reserved at all) it's not intermittent: with
riscv for-next (v7.4-rc4-15-gb06114f8e746) built with LLVM 22, every
kexec_file reboot hangs right after "Bye...", with nothing from the
second kernel even with earlycon, while 'kexec -c' (kexec_load) works.

> Patch 1 lets the RISC-V relocation code turn the MMU off even when the
> entry list has no indirection page, which is the normal case with CMA.
> Patch 2 fixes the purgatory relocations, which assumed a PC-relative low
> part always sits right after its high part.

Patch 2 is the one that fixes it here: on the K3, patch 2 alone is
enough (patch 1 alone is not).  It's clang-specific: the same for-next
built with GCC 14 kexecs fine without the series.  Since kexec_file is
completely broken with clang without it, maybe patch 2 deserves a
Fixes: tag and Cc: stable?

> With all five applied, the board survives repeated kexec_file reboots,
> including the layouts where every segment comes from CMA.

With patches 1-4 on top of for-next (patch 5 is already in next), built
with LLVM 22 (defconfig + CONFIG_KEXEC_FILE=y + CONFIG_KEXEC=y), 'kexec
-s -l' + 'kexec -e' from a buildroot initramfs into the same kernel
works on:

  - SpacemiT K3 Pico-ITX
  - SpacemiT MusePi Pro
  - StarFive VisionFive 2 v1.2A

A SiFive HiFive Unleashed A00 still hangs the same way with the series
when built with clang, but works with GCC, and also works with the
clang-built kernel when its purgatory.ro is swapped for the GCC-built
one.  So there's something else in the clang-built purgatory that the
FU540 doesn't like; still looking into that one.

For patches 1-4:

Tested-by: Kevin Hilman <khilman@baylibre.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
