Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4CC606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9Eqs2nx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MHMuiNpU47v3z0R9Lp5fVz9tQ/1ZwB+VgV6RiToPdR8=; b=f9Eqs2nxBroJ2yVq1gmUTE6eoy
	VA41e0F6DcgxrPCoWjl47hVPaCi13xIJ+BF5MUsVNUli0/eeW5ZAdLCcvYdbbND5KZayhsqZwkF3v
	1R3nqQPKt/DZ2IgV71LK5Em934a+LfVZz7HP3vmfN942xLMmI4OVOKLclSNJdYud0tvBLmTB4+oNo
	WzGMnIxBSK4GLsYJXwchBLHOFtuJ1Fx6I0klr2WvNlnopNwEyhSFbJlizk7cbiCUVBkB4N+MEEU5L
	SilCJZsV5brHvtpcLSUAFKvXO3fxthff34jnj+x8Xg1QeButQSlxiAHnDRB7cHh4rVX+GAmsEeEvr
	kg/YRBMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchM-0000000Bv0I-3qlF;
	Wed, 16 Dec 2026 00:16:48 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchG-0000000BuvZ-01ee
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 00:16:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=cj94UuESpzIYXQtiNMWLmfMwEiSNQrtbss3XLdVbH8pw4Je5AkklBWHoKK3nSoiGNzBmii
	BQ+4ZYIZR7D//6FSSDXYc9+/pYKUBKAX0zjRLykSzIpwvydksdNWU9LXXV77Z2eLCwiqTB
	ovWsDH3cA973ynuuslG02J5WnVSaqsc=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-25-ondwazZ0M0KfVsV9Z3MFGw-1; Wed, 16 Dec 2026 00:16:39 +0000
X-MC-Unique: ondwazZ0M0KfVsV9Z3MFGw-1
X-Mimecast-MFC-AGG-ID: ondwazZ0M0KfVsV9Z3MFGw_1797380198
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1430069eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 16:16:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380198; x=1797984998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
        b=MyxCxyBLOSQFlLy+H761Fo9bRg/vyZw3KPdIbK01m0rmQLljOBJBvxoLtyFYad2RY0
         xre4+VpiC1JnDxpF76tmtqMSir0M2M7scdXln05mnOMJHPoz1Xe4wfG8cZOaF9djwmfJ
         DbBVVF857b920pL7BVwgo7+cZOg3fcUy2d4tC36iVH6l9muUv9iElRGkcIii3a+v7T6E
         JDH5txcABwni0NHoJfQLSK1JtxnVa4YUIvLaHE4cYB+vYX4+Mq1Bu8frPkG2TRQVCy4z
         5TIDCsMXiSVRq537Ka6/b+KiEwqsz+aDrv+MnSdcJmeGR57lg4OjeBnr50K4BZ6aZDNu
         K80g==
X-Forwarded-Encrypted: i=1; AL+hErEJnAXFvaWSy482t/5tNwzXfFMZ0iTCQPiJL8NW4t9wqQ7YDOMzgpqLg8Pr8qUSKniIgn67T6ZWVfEjwg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEH2oLn5JBrn7tEDQIQltUL72BLxbpt4rGTF2l+UQx1P3844kEJ
	U5defZViK3ad8Qpyym6x56T55PElWVHY7mD0MXW1IeeBmwGj1ODIFsgpPbJ/dK8ARSpAIDinu9O
	9by7SHYA684hVW5SrfhpbEzGvwLPh3VXLhKK6tuDnrk1kUDdKWxDrFLrFhIokA2bUiQKdjA==
X-Gm-Gg: AZFdTZcGKafzO3TChSLVWvVGymMkJyIPc+fA5n24KhYezeLLIwWskDwN4cvmuFJmlZ/
	FgbB7aNGM1Aw3s9QaO5Jurmfm3faPJRnPSfH5Dc/vw3eP97gh+GaY73MVVl2IJwo+LKozl10IKG
	lVg+Ajx3zL3p9zhOh2VFA51fJgBvVDP6nC0frbITIQOGcT3zGBQw3EYIV06wgqQtqvGlSk5cnf2
	ASem9VXFH8jZsa/46Ax0wg6AjH9KD/ky1xMowDB74y2Gwo0JZkHpSmik/tjgrZyRaoqZrSg/LwS
	EIyURcQydmDvrCuVekX7djIn/zrxZzfTbh3b1BJ0WhH3ObiVok1YLQc5AUeQC+ou4A1MXm2Ylre
	6SscOuR+lgUSAY8VMm5P+Wn4e4BSB1VBAozNvrAm9BOMi9eppwufT79uZkya+2glIpOOwD08D9C
	6dsvhxVeAlVc1wcmGKEvPhF1tJg8g=
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454198eec.22.1797380197869;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454156eec.22.1797380197253;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:36 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:58 -0500
Subject: [PATCH v2 2/3] dmaengine: convert to
 subsys_platform_driver_probe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-dmaengine-subsys-v2-2-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1446; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=glb1tefg6tnOrey05WgYD/KGe8MNed3/UOoj5APyEcw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwRPk/YrvNO0fANbaMPFsw9vvPjpPCnUZvW/tjdr5
 I8YXJJw6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiG5kZ/ulum3//9f5ixfLF
 /Q01n96z3D/8ovPmmtCIV69M9uvt9Whj+F8ixjB3jm9y150ZUZ/F9iw2/eF/ueFgkN+j3K1mr3u
 THjMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jAgIyneEL-ZLi2fiRYDek7NmQjX6REBt3YDZD0afNR8_1797380198
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_161642_127771_E4F4D3D7 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver_probe().

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/imx-dma.c   | 6 +-----
 drivers/dma/ste_dma40.c | 6 +-----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index ca1d08e90a06..edec09a8b4d1 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -1238,11 +1238,7 @@ static struct platform_driver imxdma_driver = {
 	.remove		= imxdma_remove,
 };
 
-static int __init imxdma_module_init(void)
-{
-	return platform_driver_probe(&imxdma_driver, imxdma_probe);
-}
-subsys_initcall(imxdma_module_init);
+subsys_platform_driver_probe(imxdma_driver, imxdma_probe);
 
 MODULE_AUTHOR("Sascha Hauer, Pengutronix <s.hauer@pengutronix.de>");
 MODULE_DESCRIPTION("i.MX dma driver");
diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 531d1066f6d1..0991f910cfcd 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -3982,8 +3982,4 @@ static struct platform_driver d40_driver = {
 	},
 };
 
-static int __init stedma40_init(void)
-{
-	return platform_driver_probe(&d40_driver, d40_probe);
-}
-subsys_initcall(stedma40_init);
+subsys_platform_driver_probe(d40_driver, d40_probe);

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
