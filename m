Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820A9606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 13:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GwW7YonQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtb6PeWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bywEFT61ECZG9oLRz645/7RMwqGeiXY2RgKQ+Sabbcs=; b=GwW7YonQgLaWhaKpDwThdep4wU
	zDyvnRuzWeq5dudJITo+Dl06p230Ntmez89HwjHnV32P9RKJg9H5rBTN3hMLgeLBh1gjqglOb5zMq
	gUQ2dbOMmW4Lb7NYq95M6lhmx5OzrVV28efc0BAPIQ6ZDafhASsMdp5QEsRr3jSvPH6eKFvetUW0h
	e0CdPgaWWi9nI292M9QeQW3fqPJ6H4/dcIDlR8H6t/mqfkWcRMHrLgjAXXcLCfRlbHpgvGGdeGNtu
	qa3JuZAx8wb0fnylrVX6IOOikwsaeyUX6zzeaJw8n9Gr24aroBBMEwmZeGxkIMPQ6BUr/94WoLndD
	WLlNILKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNLl-00000003828-2U8n;
	Sat, 12 Dec 2026 13:41:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNLj-0000000381p-47X5
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 13:41:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A655C40E30;
	Sat, 12 Dec 2026 13:41:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082879;
	b=1TudER6YiAh6tbljyE/S4brR9v89/vdqQrZblulO/G25SEoj4cAJyPG6Ba5ENoCx8g7N
	 6ZGwsKRPEiNc8BOYXWXNoQeRTn8gp963KftYlJLW9gbSvCiCSycAOBpT+jvxMkdq9z36/
	 I8HUBcDpH3tuJKdQzRYMW/zPl14BJrr8r5y6lkviMDkWhelReNlSeigSPpfY09S31Td4W
	 YI4bf4bGQhR/Kspyu3/IFAHEi28u3DXc/K5cJxJmGBswZI2lFQRMtuWQZYYBOxad6qbKd
	 /C0w6FK57qLFsyxC/S9hSolr3gh098on4N0h3XOieGXjsOB1LKTWgd00G44CynUwQwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082879;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NYXM3/hYP8BaiyUPwS+EXjWyDSGUd3KuJLhXAd2fibY=;
	b=kLJMrEvyFxBs7B6JenwC5AdRRDhoRuoLT7iyqAlDA0zLP0CxQ0UDoYp+Q6sTkrtjs60M
	 509D3n7drYh0th7+6OGypbnq1FP6AB0lzQyfKfP1HItI3VYGwtUS4oaiihSXiqjT3thhA
	 XJU/2Bj81TB3KyeuIt0YMZ8QRngsLlHg7kzHpiZhL/OELqG7j8YdstvIBjXjrO8s6aoJ2
	 dKARsSv0J1li2voBSElQT3Neuq+2pC+1BTn26fdqdQaXsmrymsahbSbgoXTJUtrMlNMBa
	 prOaioPlLcgBlOLDMroN6CqKrmn/0DQwF4ak/xUGdLc6JVEg3OAnsLYcTOVWvC6XyZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA7771F01562;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082879;
	bh=NYXM3/hYP8BaiyUPwS+EXjWyDSGUd3KuJLhXAd2fibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gtb6PeWZbklk+k8aC+kcvYN+I5Cl1sIgpcxZ8vLjUJPUfi1b7CLBpfhGB+wTs5of5
	 1YzeP+eXpLBq2Q1m3P4w7d6nEJB9UuRzGQWtpKWGUIkjdCLd9pAjqWHQX/sGa07Z8Y
	 Nr/x5V6eM4Fd/yRDq2mja5hwCrBHrU/J0oHECDWhc/wx7d8VP7qQtX7lz3G9rgd1gH
	 INn+IfSx08WeVwNdaSXDF7poIgieY7fdF+SwrR+MpqDHh7eAKvXkdlXzvtMovHSGa9
	 8K7FRQv0cJinJdmJN7VLb1Ehw0qtLqysjfcExM8lRGoQ+W3eAcrneQGwrwI1pmR2zs
	 0g4eIJodUlG3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7829452E96;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Sat, 12 Dec 2026 21:40:46 +0800
Subject: [PATCH v2 1/2] PCI/portdrv: Add per-device flag to disable native
 PCIe port services
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-b4-sg2042-port-services-v2-1-1743d0a56c9a@iscas.ac.cn>
References: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
In-Reply-To: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Kees Cook <kees@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, linux-pci@vger.kernel.org, 
 Jonathan Cameron <jic23@kernel.org>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082877; l=1894;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=ueGjFs3cHexgialUWo4ztIUv6+a0bpJR+TlMYwmARNo=;
 b=PmLJFWE3bWNmQ3lzbbnxrTfi1S4R4XWlz7rM/4LbntuNPc4O9RoiBf+aiA366PPXw+VhhSCb3
 Mu5D5LvZgI4AdbKj8rcRbT1/iLR2GB6fZu3dKL35df18swmce8ohUH2
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

portdrv allocates one interrupt vector for each port that it binds with
at least one service. On a platform whose MSI controller has few
vectors, the ports of a PCIe switch can allocate all vectors before the
endpoints below them are probed.

The pci_host_bridge native_* flags cannot prevent this. They do not
cover bwctrl, which is often the only service on a switch downstream
port.

Add PCI_DEV_FLAGS_NO_PORT_SERVICES. portdrv does not bind to a port
that has this flag. The port then gets no AER, PME, DPC, hotplug or
bwctrl service and allocates no vector.

Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/pci/pcie/portdrv.c | 3 +++
 include/linux/pci.h        | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 32fc623dd41087c7f92552117499359fae4c73d8..a9eb711614cffac6fe25f1fb4929b4d0ee6c6e86 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -688,6 +688,9 @@ static int pcie_portdrv_probe(struct pci_dev *dev,
 	int type = pci_pcie_type(dev);
 	int status;
 
+	if (dev->dev_flags & PCI_DEV_FLAGS_NO_PORT_SERVICES)
+		return -ENODEV;
+
 	if (!pci_is_pcie(dev) ||
 	    ((type != PCI_EXP_TYPE_ROOT_PORT) &&
 	     (type != PCI_EXP_TYPE_UPSTREAM) &&
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60762b7095f05d83605200ad7a8a01..922b5f9cc55ca589d4c8b2db82d59304f3906514 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -266,6 +266,8 @@ enum pci_dev_flags {
 	 * integrated with the downstream devices and doesn't use real PCI.
 	 */
 	PCI_DEV_FLAGS_PCI_BRIDGE_NO_ALIAS = (__force pci_dev_flags_t) (1 << 14),
+	/* portdrv does not bind to this port */
+	PCI_DEV_FLAGS_NO_PORT_SERVICES = (__force pci_dev_flags_t) (1 << 15),
 };
 
 enum pci_irq_reroute_variant {

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
