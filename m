Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C945606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E8/TXLJf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lz6+eFQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jOYShbgOuJ64wh/X5ekC9jEnqXZRghV8VUGFRz/R+t0=; b=E8/TXLJfJzd6ddx8P0Wpr7lpq5
	euKjHOs2/+R+eDheW9y1sBjHcOVtY2jJU3Pg2IqCr++Q4KhI90qqNlr8nyWdtVyfGyWFRlNMLT/sH
	z5hJU/fl80zBsSMPzUtNmXy6nlnArqnE+PWMXiNrp2CZs0YVEVlQ90rvmQ92CBkBYTfZGwkREdDrt
	YqwckeJ0juGz8l2/6l2ma7fSGghn00Ezz6wM3KlXZdbl/BJ2Kp+Sbs1hpBsiMJm3diClPctXfmbzi
	Y02dj6RhdbhuFSht+QWTyYBYQIlmsYgQQfnsxBOUXNatDLwaM9sg58alMWyvCc/KwXcZy7Rl3K0fd
	lq//NsLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTRF-00000009CPe-0SYM;
	Tue, 01 Dec 2026 19:22:53 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTRD-00000009COu-0oOL
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 19:22:52 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-170135e43c7so5482804c88.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152970; x=1796757770; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=Lz6+eFQ+Aa1hQy9S+VAjl6NOmjxPtUA8hGMtqOq/cymc5qaXeiufw69DCYcBce9rFX
         F+d3hRh+RDwtFsWl3xKmJprL4GuV2+FCwdaKpFQElM3fek6J67a2rpwVCn1sOq3PEqRd
         OP2U1gb9nH4nKcZAQIXTKZVQHPKi6JEXofpZa0LE3AL5HaaFiQr4AXJRDNyFoZqV1zXq
         9OmO2jGl5qBl/rWT4ojeKFrdfFa+JYt06c5N5gd5adMVv+2FqpMDG8xV0ahDGXyVF0Ea
         Ih6HTWg7PmfNTFPm6u+Ah/Aie/iHGcsCGb+VY/hmxinnsbGVB41S/i5t9Hg/YiqS4ZFV
         7X9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152970; x=1796757770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=Waq2KI1VipUIjpIJie7Js62DxCCLUME2zPZea1clr/F6PLqfqUqqHiBDcQai6mTNJb
         InHm3ICrMlv05GiDLllfwexjYk5clKlanRdmoGTK+UVArYrlNh/mt00X8w58s1KBQ9EI
         gliP8tXHKgJJktnjUnKc3c5LkvbBs1GPAySIMClJdiJ741mX+sdoGYoXUiNdzaYmvlcB
         OF307qWSyhydmwtZI5O335dCPSYEkf9rj4iCebLNBwLWQjj5lfCk7PFlAHPxTc+oPYBy
         +2vjTyME0Zgf01339DDn9+c1iryQYpAa6XoYElYrGexWlZUiMlsXMMg0O378/5xVxncg
         1xDw==
X-Forwarded-Encrypted: i=1; AL+hErEiIOhQwNAknBzMO0KY2v5JH2qtxm+RMEz+HGiebpFlUyM02MRKSq90QlWhixMZLTU2qwvINEhYdbIA6w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/4RgfaWv3T3C6MuZ1r1yk6IJ+FF1JZa99D8E8E8PRWJtLohQyL
	ojp9g7+1dQCCGZDRsJ8SxG9GTOUXWHXdBf+NYb9LOJWR8QCe/VjD8uLI
X-Gm-Gg: AZFdTZeP32qLgvsnHBUmxiXSNNvX+W/y36k8tCcZRfzvucq03z4ANSDFd/HirdM3317
	aoQa0pHVQ9MB+da1hKXSS68NuBPS5kqrPhzgdAgA3iQjBDWeraXSNEYMC3HMXa/0EXHAZoXVA7E
	VIn3cEp9Ju7m38blyUo484a9BuKkbPYuDEQJ4rzfGB7zCwzOWAXb+d9SjfZfGYF3X2q+J+AYcJk
	qyGMHmG9Z65b5ZX3cfauzPE0ZNk66dhrrlNFO2bPN04Gx++uljCVbylIhsSbqUCX8FW6xSDK/Zi
	8wo9/wt1zaxd1mKc6JATLBsHbd3xwfablBhg90q0NgBD6pY+zDfxvrd/5DXhVWd9IL6yY+ltN4z
	TfcpvK2VTborh7TE60EvP2vZLPD46tcBgKXB52IpeE/GPGpnmxoTGVJHnpVHLJzkWBty9HPQYqQ
	Wr5THb7nG5G3PDy4N0joFjDz+11SmtigibkNSmCmC8s4Df9GeWTatQIiNiJJszG5bQgp575Ls3A
	L9EHc8YB49wuTi0aZ4MyaIxUpQFu+LZ0D2iaGmUfjNfEWb7W1unLuXX17ydMKBfvm6fd5Dep+28
	HlRGnYDgQBMl5XEC6kLtrozWH8pr826RBKoCLtCn/dCxGbB8ngFJMYmUfG1L8+p+KqXYlA==
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr55817481c88.17.1796152969786;
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
Received: from hp-OMEN-Laptop-15-en0xxx.tailcef561.ts.net ([122.172.81.44])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102740836c88.6.2026.12.01.11.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
From: Jayaraj Devaraj <jayarajdmit@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Greentime Hu <greentime.hu@sifive.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jayaraj Devaraj <jayarajdmit@gmail.com>
Subject: [PATCH v2] PCI: fu740: Check return value of clk_prepare_enable()
Date: Wed,  2 Dec 2026 00:52:18 +0530
Message-Id: <20261201192218.35189-1-jayarajdmit@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112251_233299_17D21879 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fu740_pcie_host_init() ignores the return value of the second
clk_prepare_enable() call on pcie_aux, so a failure to enable the
clock is silently ignored and the controller is programmed anyway.

Check the return value and propagate the error.

Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller driver")
Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>
---
Changes in v2:
- Add Fixes: tag.
- Rebase on pci/next.

 drivers/pci/controller/dwc/pcie-fu740.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-fu740.c b/drivers/pci/controller/dwc/pcie-fu740.c
index 00ec69a09164..b2eded23b52c 100644
--- a/drivers/pci/controller/dwc/pcie-fu740.c
+++ b/drivers/pci/controller/dwc/pcie-fu740.c
@@ -270,7 +270,11 @@ static int fu740_pcie_host_init(struct dw_pcie_rp *pp)
 	/* Clear hold_phy_rst */
 	writel_relaxed(0x0, afp->mgmt_base + PCIEX8MGMT_APP_HOLD_PHY_RST);
 	/* Enable pcieauxclk */
-	clk_prepare_enable(afp->pcie_aux);
+	ret = clk_prepare_enable(afp->pcie_aux);
+	if (ret) {
+		dev_err(dev, "unable to re-enable pcie_aux clock\n");
+		return ret;
+	}
 	/* Set RC mode */
 	writel_relaxed(0x4, afp->mgmt_base + PCIEX8MGMT_DEVICE_TYPE);
 
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
