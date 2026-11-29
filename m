Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D958606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 13:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdpYfm4l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=shDHVbee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=32OgXOhNA3CHg+jpMnCvv6KnN8s4POkzoNSt4Rf2MWc=; b=MdpYfm4lOq8BRzISQLZcW1SXvO
	F2WdHgsjU2oyB9oE7pzDVGRH3dMYEJBjAMxSrgjZuTMJuceqLlmw99iVC5e8S7A4Ld63Lngs6nAFH
	0KaaszU3NBuu1mgpvfrkS7OaQqr6RVVspI94k/4h25YFgZ9lDHn5NmZ5W7zRraTrLMlE78U3ndqsw
	7dHBw6NAMewROXv2FLUiXYKnC/T/ZVMCAKu7XUHzUnhlSxgzcB+LKTuK6Orag1PeHDMxikJnNvN5F
	Nafp1P5W0U7U5OwQb0Y+omCxu/62jV2bwuWK0uqmVlvkYFRv09DCnzFi7u16s3I7MlAzLMMf/cpPe
	FDsHIdOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfDE-000000024Mm-2mxa;
	Sun, 29 Nov 2026 13:45:04 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfDB-000000024JR-3ciG
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 13:45:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959899; bh=38mkc4OuisHrImB4aHNUYRxZoS9zoo4oC0VbWVVncK0=;
	h=From:To:Cc:Subject:Date;
	b=shDHVbeezcAd0k9LclKbEvYMBbhBb0ifYCn2s78g0rbXRgroEFSUgJHayvYsxZHCE
	 Ie7ZcSkhQgP3lhcJyrNkQun/WQDXCdIHWwUFqkmx4syoewDou6KouXDTQaDcDtER1q
	 PYCHgL/FrOPKTzACUsgiBI1J6y7hu1Mp/j2V2YPE=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id B3720EC3; Sun, 29 Nov 2026 21:44:55 +0800
X-QQ-mid: xmsmtpt1795959895t8bfisi2j
Message-ID: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznCBa1KHWt1RcveI0I6TyKXjhBYywKDFFeXkrrZTSQ8JzUTmd7SE
	 SJdd8JI32Sitbaq/oxBAyL3powfPrko22IBTB7wwHc4eKp/YB4ib5hYbrPaNNHiQmdTmGG5JXZYo
	 itEhA1KV5LvWm6pZkwflKbeMU3XK6J1qZwhWDh4PmNhh/+W1Vm9DMMalLD+uL1ETXdPkX+noPd6K
	 75expFrMGal89nrNPgRL20RuBz5g9qzuRMscPR1BLMoqLwSUkd9acNdWRJqPKBFcHy/4kHD6niuh
	 YQ8C/ZM5tmml/kFylJPBP7DE0sje1w+q7iCtu8CnyGpwKPqUIkzZQlTtSPiQfyZX9PEU29wJKCe9
	 gnBPyFFuIKUO8s0HHj/oYGqDOzCmEtYHdPiwxKHgj5HV8jr3ZcWEQ7j0HyOSwjXQaSyz6ifgTU+Y
	 8QmqHyQR5kfCv0nWfl0yVbbI7V0chFUxOML1aRzzOpPfW1SinQyisd/4v1jFEIuclogY5vHumFot
	 vSSjesbPUl7FokMpQQ+av0ST+S6SGloN3lVd7Hq27km3ClupM33IF8DzDb8ds+yfGWbUTt6gVHRM
	 Wklg7u2k/1syPt5/PoFppP4JZwm112fac7In9Kr7ATo7Zbmvz8wbacuH8eedIviCNB5XvZo68Qaz
	 AI4mdpvnurkGxyj6cUL3+fJKGpMekS5X8qivP3xeuaJeXn/zCGoKtiutV8Xm8B1nf1gbUZa4Ihwz
	 E2k11Jij6VpIIP4YnaMkEB6TO+uwsSXfsCENmfKeC01cZaaYy15SQyCfR6ZGMpcFmCMww/dXBG/r
	 TpGqAhx/wpGFjAviA1zGWi/W6BXpibbJsuXUZjBLfqhdp79RYEvgDpkdOpzJZL9yPGY552AQ0p3s
	 e0GINDmpmFqkyGk9VXjmueQ9o6QEKNEPAjGTDfLaH4DCl3oR26u92uNcnhD2e67djCyxjqmz9aoS
	 0nu6MDIvywszYNkm7JXqS0mxFKBSUuaoD+s8OsnrWY2DTlbYhe7PJ6JswePHcJxEmGj/mOvE5FtJ
	 6+HURVmpnrlN2XAPDMIUWgTOEtS8ciJdZ4aAEuTlMogPjP4NfOEGhs+bKuUxifj4nqhUtn8g==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jiawen Liu <1298662399@qq.com>
To: Conor Dooley <conor.dooley@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: microchip: handle clock cleanup registration failures
Date: Sun, 29 Nov 2026 17:44:54 +0400
X-OQ-MSGID: <20261129134454.1613957-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_054502_260757_26B5097B 
X-CRM114-Status: UNSURE (   9.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mc_pcie_init_clk() enables a FIC clock and registers a devres action to
disable it. If registering that action fails, the reset helper disables
the clock immediately, but the ignored error makes mc_pcie_init_clk()
return a valid clock pointer. Probe can then continue without retaining
the required clock enable.

Return the registration error before proceeding with PCI host setup.

Fixes: 6f15a9c9f941 ("PCI: microchip: Add Microchip PolarFire PCIe controller driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/pci/controller/plda/pcie-microchip-host.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/plda/pcie-microchip-host.c b/drivers/pci/controller/plda/pcie-microchip-host.c
index ae26afbb73dd0..c118eef73d60a 100644
--- a/drivers/pci/controller/plda/pcie-microchip-host.c
+++ b/drivers/pci/controller/plda/pcie-microchip-host.c
@@ -521,7 +521,9 @@ static inline struct clk *mc_pcie_init_clk(struct device *dev, const char *id)
 	if (ret)
 		return ERR_PTR(ret);
 
-	devm_add_action_or_reset(dev, mc_pcie_deinit_clk, clk);
+	ret = devm_add_action_or_reset(dev, mc_pcie_deinit_clk, clk);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return clk;
 }
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
