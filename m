Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF06606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 19:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZlWQ1pu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1fi+prr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=czb7w+Qv+qb19LWXmnAZGXK8+zs4LTYotuccmKggW/E=; b=uZlWQ1pugQfrnGi8sgzwy0uUTI
	MXL30KlAWOQd/3cgKzuM6CF1zV4eLs+onZaq8kJFhIpAtij0vxc/AzQ9mwZsMrttn1f/uApnpFBJ5
	ur2L9wvvo8xg083LMjTML5RJ4EZZ/Bf3GOWvGOb0d9B1owrXr2P4EEI74bLMsCjR/ox4H/B5pQujI
	rlWQHGoPqTc0MjXGw6xfkR3GjeVcQ6OqMa6ozN414QJ3hxQaVnQ6cQZvC5rBTQk4VTy7Lfd081+OW
	fY7KZrv8YdYdH8UV+1XDLx1Gj8DRsXwUgOgU+RRIcNzcwBXVVCTq5xDUT5NWRiMKakN/6u1Ze+rQH
	SSOZNPiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHM-000000099Z4-1Map;
	Tue, 01 Dec 2026 19:12:40 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHH-000000099Sq-2i0R
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 19:12:38 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38190551625so22765013eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 11:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152347; x=1796757147; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVWtmjUDBW0ScVWuTkThrdS29a6HfCjqqYjSBP76u10=;
        b=j1fi+prrgvlzvq+hCh3fCkEtxG4yrS7wrRFRx5y0sn6YCtgoC0X22kp4RhLctgFyI4
         TTuMaPtYwvs53x1WBbmm5pPUlT6OzzNRtaDL+RDGwYjrNs42SftthewmWMpjwLBcbSC4
         joo5IExzIg7Bxh2qeOFIUkBNnqXUesdsPJZOloLbjuLF85oChhstlBHQzwVS9YmjEy21
         4/xbqB1ra5JjvUxjWZ4zFo4bYE5fkeL4uWAd9SNhbtCu93Eh5Ih6mUvPW8tSReFP9S3/
         S5XdU8B02t6bnJ+G5XLieUltzRbLF4TL9tqFEv0CM5NgJdPEx7n5DAOKP6+8PubKGD1b
         ayDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152347; x=1796757147;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVWtmjUDBW0ScVWuTkThrdS29a6HfCjqqYjSBP76u10=;
        b=0JcKwfQmekG1Ljj9PH34A85UIZeErb2XHmhlh9Pw/S9Xijp2KFObp7l7VFClersXyh
         IDwZq3mrgVfwUj8XbYmi4YjM3Wfzj+VcexPpNEqOQTrdbQ2us1+B1GJ76toji8j6H958
         Bg+QX7TNXoHQ5rJan+djZyo1qxWI+7LQQGx7x9AgMjH6hoiWPHsZN2Sx/2LnJ8jXeiNP
         cxy+SSeIkgbHph7maAFkap7O4qrCpfn/W+4EZ2tEG5qVxvzOcf5Oej6Tv13H05xCX7/i
         7xr+wT8lJB/TBympBaZ1myVgMmO7zfzXdaN89Mm1GhR7e9QAIBjKxJGJ9JawGwoiK7wa
         b0jg==
X-Forwarded-Encrypted: i=1; AL+hErHPMi0fNOMbDNHMF2T7HC+rHykAMQhRhOv4AkwHE4CNhhNAY9rkI0JBDpnCYZIsGaypjkFM7iTQ6mOgDg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8PNHo6eHLPyBA8Xpt71JWvEmPfOGuKvim85OASAj/H/okWZxS6
	3yzNZNN1so87mbBuoJTFJMdCpYPbRGRvsqA4Y29LXbUNz+6c/+y+CQJQ
X-Gm-Gg: AZFdTZfLm92fnonLVQNDfRoafBAgDbCFIf3GOh6rx6KINC7zDnryLFVsFKtYmEpaIEM
	5RX/3a+5EowEIDopHGpMZXBSXs2jMG+e7vC7avq7tk6vl+dBS+BYRSATA66m6zs5gnhT52R0Bt+
	ebTn0Z9qVTp61vxNhgfS1+3I7MG0VX+AKNBgRMAQv3hochGsri8XAiIndzsPclBWGjg8GkNsHEh
	h34VJ6GOVIQ3NQncNYOJzaZ3jFPqfbfTELgQMQWTSkuvf4q9iYkvbZucfDsfq9Sk/bwUQPiY57V
	q8ZxDtZ6Q0FXo8Yh3arT9VwGlVeAXtVI8gLz9qZ3HcYasCZqw4OODCEHXBt3UpyDNCarl7Y2mcd
	bj+IElIoKTufrt6+lxUCAUhO4CpgD+HnEFcRA7YNBKE7YQ71LmZn7++JvgGz8DyrhZvWjXvBDH+
	sO0jQqjZsStSRwDV37APv0NJoGuayK4GNQcIS6nyx/vl7b1LU3+cCWmTdLR08f6UkZAZgDd35pD
	gWz9aMCLz0/EaJboNjtqzqov08t8QeoLbz7Ay31j3q+md1zvA7qDlygYIhoyCUYenP1A5jzv70q
	fNVM++6/pmlqTIawEy8NLuJh7nHS7vAh0Il6/dwBPBVzxPIOblOagRX8IHwT3xkYxVmixw==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36652924eec.11.1796152347307;
        Tue, 01 Dec 2026 11:12:27 -0800 (PST)
Received: from hp-OMEN-Laptop-15-en0xxx.tailcef561.ts.net ([122.172.81.44])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm117112333eec.6.2026.12.01.11.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:12:26 -0800 (PST)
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
Subject: [PATCH v2] PCI: fu740: Disable pcie_aux clock if reset deassert fails
Date: Wed,  2 Dec 2026 00:41:58 +0530
Message-Id: <20261201191158.34811-1-jayarajdmit@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_111236_722736_7838BF60 
X-CRM114-Status: UNSURE (   8.57  )
X-CRM114-Notice: Please train this message.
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

fu740_pcie_host_init() enables the pcie_aux clock and then returns
without disabling it if reset_control_deassert() fails, leaving the
clock enabled on the error path.

Disable the clock before returning the error.

Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller driver")
Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>
---
Changes in v2:
- Add Fixes: tag.
- Rebase on pci/next.

 drivers/pci/controller/dwc/pcie-fu740.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-fu740.c b/drivers/pci/controller/dwc/pcie-fu740.c
index 00ec69a09164..2355243da793 100644
--- a/drivers/pci/controller/dwc/pcie-fu740.c
+++ b/drivers/pci/controller/dwc/pcie-fu740.c
@@ -260,6 +260,7 @@ static int fu740_pcie_host_init(struct dw_pcie_rp *pp)
 	ret = reset_control_deassert(afp->rst);
 	if (ret) {
 		dev_err(dev, "unable to deassert pcie_power_up_rst_n\n");
+		clk_disable_unprepare(afp->pcie_aux);
 		return ret;
 	}
 
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
