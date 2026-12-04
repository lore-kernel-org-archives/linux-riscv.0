Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF099606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1bbFLhoK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=LLSXkfmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:References:In-Reply-To:From:To:Date:
	Subject:Message-Id:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hTN79hMIvqoPnTe6lIpW63auMcW/N5NLpfWG+y9s7IA=; b=1bbFLhoKVmRQA+tv03A/Ni/sSw
	xHm3j0yFbXOEND6hrqRvWqJJ8NImrC14trrwERCq3mLvf20LZYGx03PyaX8gaKrLS8Ies+YlzEkTN
	eF+GnxR11TM0FwMicPwRCS9zG9uIO+Mk+ELuRCyRUiwkcmGK+Ddxmz414X0nFu0vXBho6QXm/EOGC
	mhsdcTaTv7jV/o6R4GzeKFnXQGUlGhC09pCxuB3AOBwfK2j86pCqtGmeXw3BdIG69iWhp2Zdq0msA
	UjmHIndOfQJARNtCLyvp0QAOhL38GPCz2+XwF53BIBYHv/oYk4KmjJTApL+j43MaZfjmys1JRyqML
	xj6yy/Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKoM-0000000GbrE-2Cxp;
	Fri, 04 Dec 2026 04:22:18 +0000
Received: from va-2-30.ptr.blmpb.com ([209.127.231.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKny-0000000GbfC-0dwT
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:22:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358104;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=drld3HP8BYC0Km9NRsHqRzto3v1R1s3MrUKyXQ/6PrY=;
 b=LLSXkfmKAL24q3zywTarknkdeijTpNvBLLBz+nOeGyDlYyNJzPKIX7cciNsar4ESVqD4VY
 CJHAiz+MlL40iXsXLC5v6eDA2rHy8ou8VnL5FVYAm7U6QK5QrcBMZjd36vdP2vpzLK2d7p
 FO/Fu65EfesLr+rdPcxfk+pxEcA5BskcZWbGl27+0FnpQOGtxkWnmH8LTLRd+ORstZ1d+H
 99k8vOjK1gpaRTbvFqXEYzWQ3AcA95k2XvxFw69ieT+PhTRyV06qWgyF23E0XmVIYd+NRB
 2bn/+aLMvdXhjwoWUp1/sTQfyuRGF8twpjdVToLff410mVgYq87FRQTvvbx5Hg==
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:42 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b123fd7+4550cc+lists.infradead.org+yang.wang@deepcomputing.io>
Message-Id: <20261204042112.2985112-14-yang.wang@deepcomputing.io>
Subject: [PATCH v2 13/13] riscv: defconfig: Enable the FML13V05 EC keyboard modules
Date: Fri,  4 Dec 2026 12:21:11 +0800
To: <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Cc: "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<linux-riscv@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_202159_690951_68AD60C8 
X-CRM114-Status: UNSURE (   3.93  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the K3 controller and build EC transport and keyboard as modules.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/configs/defconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 21e7011a3b1d..de3d0c27748f 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -112,6 +112,7 @@ CONFIG_PCIE_FU740=y
 CONFIG_PCIE_STARFIVE_HOST=m
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
+CONFIG_SPACEMIT_ESPI_BUS=y
 CONFIG_SIFIVE_CCACHE=y
 CONFIG_MTD=y
 CONFIG_MTD_BLOCK=y
@@ -149,6 +150,7 @@ CONFIG_INPUT_MOUSEDEV=y
 CONFIG_INPUT_EVDEV=y
 CONFIG_KEYBOARD_GPIO=y
 CONFIG_KEYBOARD_SUN4I_LRADC=m
+CONFIG_KEYBOARD_CROS_EC=m
 CONFIG_SERIAL_8250=y
 CONFIG_SERIAL_8250_CONSOLE=y
 CONFIG_SERIAL_8250_DW=y
@@ -260,6 +262,9 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_CHROME_PLATFORMS=y
+CONFIG_CROS_EC=m
+CONFIG_CROS_EC_SPACEMIT_K3=m
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y
-- 
2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
