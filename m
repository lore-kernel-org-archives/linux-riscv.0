Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8A1606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 01:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Viq6PZmo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=H7uMkfji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ba5bxuzSs0mf07yovUDoSzKzxep6xntAHbP2KxY4c5c=; b=Viq6PZmo/oRgN0XYxuExGOxt1Z
	//7GleMmo1o2BzssaFcuvae1u0SEcjlXoR1X5r6q5lfQcjgXffW9D4awkxljoe2zRdLQqqvZB342C
	rAgl2u5zMYQkUYW2ViIX5jd/6Xpwj5gU/gY/2WCLaKhWYtgKdZpDRNjxz5NzDEsB/PyxY538GZMcH
	/16Zamhwl9lOMEsKyC5NEIbLk1ijSX6deEsI9BHJmGMQYLGo/EtXaQoBOgnRH+/ih0E96Hg+tnTRB
	CLpfKqWdby7+LOmF6a9minbWN4gNpMsnFrp3D4BLuNfxE13DmQZNai/dO1go7g6h4+jPpGUoL9lzB
	XVO+pE9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvfq-0000000D7zc-35WM;
	Thu, 03 Dec 2026 01:31:50 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvfo-0000000D7z0-0HGK
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 01:31:49 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id 991039C6856;
	Thu,  3 Dec 2026 01:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796261504;
	bh=8t6GcWiqWjlf3OFh+sO2jFYfYuI1JekepYgJ4U5TV7g=;
	h=From:To:Cc:Subject:Date:From;
	b=H7uMkfjiCe57ekOW0ihd+t8z89IlOCbIGKtppMZV4U1AG3LArbtTINJB1oDL8rkdK
	 icrk5+pRCV4xlo8pw75+ETTEjbwnXlm6YIsb6MWioOZ/ku2oZMdL39VVuQQD1CsA30
	 OHEC/efjwOhh/u5HR7H17xgfoNYmsrpF7fYaEHNFtz38HOUz5ae5J3WGWWZ3IWdHAz
	 5AdRru0V8cChuaOzXxOMvzeaNfLKZFjwbukkxE3a8Z1Xdgs+21nx/XmagJvag0xMIJ
	 TWp3DB8nZyURocwvfiUrs93/oXSdmPirbL/6rgjejTxIPOiClnGWyygYP9pd3h9uNf
	 jwIorAwHXyO3g==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org,
	Andy Chiu <tchiu@tenstorrent.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH 0/1] riscv: protect the FP image restored by sigreturn
Date: Thu,  3 Dec 2026 01:31:29 +0000
Message-ID: <20261203-riscv-sigreturn-fp-state-0-5ccd3a25d31e@openrv64.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173148_132161_EB3BC877 
X-CRM114-Status: UNSURE (   8.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

While testing our asymmetric F+D RFC [1] on a two-core RV64 FPGA, we
found a separate race in the existing FP sigreturn path.

Your status-field patch [2] separates FP and vector status updates. This
fix protects the actual FP register image in current->thread.fstate;
the race does not require vector use. Both signal restore paths remain
unchanged by your patch.

The vulnerable sequence is:

  sigreturn: __copy_from_user(&current->thread.fstate, ...)
             <context switch saves the handler's live FP registers
              over the image being restored>
             fstate_restore(current, regs)

The context switch can overwrite a partially copied image or the entire
image after the copy completes. The preemption protection inside
fstate_restore() starts too late to cover either window.

The single patch stages the faultable user copy in a stack temporary,
then disables preemption only while installing the image and restoring
the hardware registers. It fixes both native and compat sigreturn and
has no dependency on the asymmetric-FPU changes.

On the FPGA, the existing path left all 32 FP registers and FCSR holding
the handler's values on one worker's 260th signal return. With this fix,
the focused test passed 20,002 signal returns and 18,134 blocking context
switches without corruption. A further integration run passed 100 CPU
hotplug cycles and 100,398 blocking switches without FP mismatches.
Those physical runs used our F+D RFC plus this fix. The native/compat
RV64 and native RV32 signal objects build cleanly; the compat path has
build coverage only. The physical tests predate your status-field patch.

Could you review this alongside your status-field change? Detailed logs
and the focused reproducer are available on request.

OpenAI Codex assisted with the diagnosis, fix, tests and this explanation
in response to prompts to debug the FPGA's observed FP-state loss and
prepare an independent fix.

[1] https://lists.infradead.org/pipermail/linux-riscv/2026-December/105889.html
[2] https://lists.infradead.org/pipermail/linux-riscv/2026-November/105552.html

Thanks,
Ananth

Ananth Jasty (1):
  riscv: fix FP state corruption during sigreturn

 arch/riscv/kernel/compat_signal.c | 7 ++++++-
 arch/riscv/kernel/signal.c        | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

base-commit: 2359fc3f3501b9de725c1f5699344c3ad11ac607
-- 
2.47.3

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
