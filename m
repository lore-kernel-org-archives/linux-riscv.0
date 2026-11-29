Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F41C606A32E
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 13:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHmolMyX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rYr5nkH2grGHMLDvmLnAteKG7lRmiR9/fGhP5WohjbI=; b=QHmolMyX3qcWzJr2w/LyCXAlxf
	Oi1C0LYSlp1eogcCxeZkD+rjXoE6o8lGnWR4BhFj+mMbDVqTxjrJ/zUklf+AiVCHaNnLFpEF+gFfK
	XjI+UFwOreJxc6NMRgnt/afMqi0WAzaJKoGZY6VahFnwImNVTOFEoZSPuyx5iBGkVGUmcoXi8wTIz
	YawVcGPOGxuzEetqfFnuKct2F15km7l8jRJHZGLagLkxcN7hVst3U1Z/G8KiYI6AeprLirSFJZS4w
	ugdIeB87IQwI9n5l5LAPTWGcQNZ13dggU3/kEg6wAbJ1z29zlCLNzr7sBLzQrdX56mHrPsXaJlyn4
	K+pt40bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfCF-0000000244B-0W1g;
	Sun, 29 Nov 2026 13:44:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfCB-0000000242a-3FjG;
	Sun, 29 Nov 2026 13:43:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AE2541A96;
	Sun, 29 Nov 2026 13:43:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB21F000C1;
	Sun, 29 Nov 2026 13:43:53 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] PCI: Fix ECAM config window use-after-free in five
 drivers
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Hongyan Xu <getshell@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Marc Zyngier <maz@kernel.org>, 
 Daire McNamara <daire.mcnamara@microchip.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Robert Richter <rric@kernel.org>, 
 Zhou Wang <wangzhou1@hisilicon.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108105640.875-1-getshell@seu.edu.cn>
References: <20261108105640.875-1-getshell@seu.edu.cn>
Date: Sun, 29 Nov 2026 19:13:45 +0530
Message-Id: <179595982504.2288.5307901597669855886.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=852;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=sObHQMeMo4bqQHzbxdWSSm/qSmgH9v45ZfwMDBfro5Q=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDCwUzZlsa274IasaB2H+OQTOFlCxAnkJUNKF5
 UB8SHWaNkWJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCawwsFAAKCRBVnxHm/pHO
 9eTsB/wMGmidyKDEGjf0Fc36E2lRF+fijMhE3o4G0wPh9VKLBvAt7kWg9XwBn+aaOBxe+yQkiv0
 iRQ3QqGitbbxo56sBECaMKfehJbx8ucnbaF7OKlU9mSOBtcwvM1YAw8yPaOvQuDW/e5Rhk8NBAM
 87CN8nyHO0X+bACUxwA8NWAMCRCTrrPMUJbwJnBJB6YDqLc+vokEoFED/RmqQKTE4XzOyiG2bei
 /Js+SA3A6sSDpAUQ1H94iU7nA556ey9Ja9nYSBYM6b2rgF9WlLs+7yCl9MsdDuPHu00hwiKs9BQ
 7xT5AdOQD//uu+A1xH/3g6p0tO6Pb/wrcJCjxtuizGzQgTQl
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-08 18:56 +0800, Hongyan Xu wrote:
> Five PCI host controller drivers use pci_host_common_probe() or
> pci_host_common_init() but install no ->remove, so unbinding frees the ECAM
> config window through devres while the bus tree is still registered, and
> the next config space access is a use-after-free.
> 
> Patch 1/3 is the apple driver.  CONFIG_PCIE_APPLE=m plus
> module_platform_driver() means one root command, "rmmod apple_pcie", is
> enough to trigger it.
> 
> This series fixes the lifetime of cfg only.  It does not make these drivers
> safe to unload: apple's IRQ handlers and microchip's PLDA IRQ domains are
> still not released, both pre-existing and out of scope here.
> 

As Marc stated, you should prevent these drivers from unbinding by setting
'suppress_bind_attrs' to properly fix this issue.

- Mani


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
