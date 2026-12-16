Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B2606A69B
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcZ5mQgU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5+/f5Ib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=auNa1F/DeK9f095mH3CErPlQYpN3c10YBZfBuoGVAiA=; b=QcZ5mQgUuGX9F/fDdxzzguHuiP
	rgUhEcc/nk93q6OZBZlhn7iI+RFTfKDdBdJ5A30it2k6QSlmU9doyb3jBe1zCWRRp81W7hdYHNLFH
	PvjzSXwrq5csMmbdtCgu1mbqOynxQzZaa2MG8EW0cSgWYxioy9KO8LH5ZQMShwlIiRtXAExZVK3DG
	diAxwO6waca3cYvuHiRD9U6+dUeLW6HiyOmoZQrgcf4VFgWf/ooowtQbD6GXJDgAARXt9Ooh8u0lI
	HBeu6FfwyCJ2c0DPpF5u131lstSAggdZmKgYxN7fx4bXSeXdLfc6tthZwqLyOVnoqL5+uELPaOdcU
	a+p7vKcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRf-0000000DlAr-1GI1;
	Wed, 16 Dec 2026 12:49:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRZ-0000000Dl6z-2Axp
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E29B4596C;
	Wed, 16 Dec 2026 12:49:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425357;
	b=IliAM9VhKN4I46Xqacufz4kd8apAo3qdg2a8++Gz9JcJdWyV9hVgllLDqXou7lt4oQaw
	 Ka3s50xYIkbwAPv8d8IVb+UXQXBzdg0SPWdGiWWBrCegxUfxX4uL6cjqEp8swVXqXF5NU
	 GvLAdtbySHILZHHzUDSaG1/k60S6WFSRTXb2Scq/Sj42lHlR/BeO/DEsjq7Ozf9+E4DzL
	 B/PnmwBTZ0MXXUSlIHRsHFylRN2jXQ/AxcWKC0T1XGxkSh77fqMtXcKG5gZOBQ3d1cHKN
	 01ak7Da2vFCNLZCWgSg/uJ2W2Gbj4y/n5NL1omo6Yn3gU7dKtuxetluxyLYxUKPWfZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XeTPJRzLnMfezFOItfK4riH5TSvgd53y/Fhcb/yKBhg=;
	b=t1JZNeOV5PE3w8CTd5eXKijvHJ7NXpqKQos/BiAgeqQfMKlbxDtB0+snEA2YTCi+pd4+
	 en2ysiMpsEHShUs5eCGsn0qaSqgxM286izEvt6trvoWOO3rlSeDzkMennbv8LkfE1La9w
	 aqmssUGemNv9lc0SDaz1/IhoF7xJQA5PmtkTjy88A6kDfgzBp+ehsU+kpnTSW5UKlgRDD
	 wnuYwFytoxjMfZ2HY9qhZA98yg1q6jqeHqUFlV1vDjpWoPDiy2tAOE15LJpkkadVSGL9x
	 VIdvHLnKw+70Prja0VnhxNj+8+MfGe5V5KeH7o08WlYavH2LNJZehJJg7aCvqYUxEyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71C8A1F01568;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425357;
	bh=XeTPJRzLnMfezFOItfK4riH5TSvgd53y/Fhcb/yKBhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P5+/f5IbUFp21tGB4AHr3pITOnpZDpJGUNAB1fFtdh9PaVWMvctUhgNMI7MhDgchZ
	 1SMoSYj7JiT6kqeOqof9jv5HvxoBbjbOibcNp7Jszu/JO+VnDMSPS17ndqLdRqVvkP
	 fAOATUsrUjSY0uhMMfbYTKHHPuJNcj6eXUEPU6PR7BAEceTUoU404CnlaXEmRX9dGW
	 g9MGljPn60EH5b56niPDymTo6Ui3uz3eY80A/bLdrQEf9/zoBhdSzSI5fX4FWfwX9e
	 STgzuWtn1c9Zbm54X2kkH17C/SWH97UAIbT1NMIeqQmikSUfLIRcUp8e4kHgg8Hb9L
	 dP6+MqsV9l0fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEADE546C5;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:42 +0800
Subject: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=889;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=EYPwaK7EuwXjvLEWJobcww4J8QXHwFcsnJm0Wibi6GY=;
 b=gvKlrwoYMX3W440DMPJ1q1/CIAoC5bR8LvDeEzL904JPBRUgRgoIfew8Jdf1ZEdV1JejN8FOC
 g/Lw4QcgDsjBRAx/laip9YQLLz9mjb++9opEqeMrwMZi9iLbLkVE/gL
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
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, sophgo@lists.linux.dev, Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Allow each SG2042 PCIe host controller to specify its local NUMA node.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
--- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
+++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
@@ -34,6 +34,10 @@ properties:
 
   msi-parent: true
 
+  numa-node-id:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: NUMA node local to the PCIe host controller.
+
 allOf:
   - $ref: cdns-pcie-host.yaml#
 

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
