Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B37606A338
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iT8zfQII;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=S3hw8N0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fmYEJU9bx2Lb8XYNue9Gb/6/Pomp1PafF/IyH05Int4=; b=iT8zfQIIiVf3j+m5f+49p/blnI
	VCCD4IKb5AgJ8G/tfhXDAZWUHXe6yAi+J9lUAy9CPlVXIx8vOv+dwyBype4qWTBIxlyMxZDK4YPUa
	2r42Y8ySTg9CPKX55v0xRM9O4grXEQxinZWO5BvQ9KZddW7uqyi4hFWWtAvtWI0uA99d+oORULbrM
	YJ7AS43LNe1QStIZpC6f6lP4W4e5hEYN7Cnm4PChLp0utuzGXmozo3cujx+LgkZ8RESyY21MepYqj
	qV4ZKNTYuLOt9kEYhBJjJcO71oMmhsSMMiAHEGe44qVxQ3FS3dyn6bKeK95rwz/6Sexkl/oO1iDsi
	g/pV0noA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUt-00000001Pfv-1X8i;
	Mon, 28 Dec 2026 01:25:59 +0000
Received: from mout-p-201.mailbox.org ([2001:67c:2050:0:465::201])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzUq-00000001Pf8-2tvM
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 01:25:58 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jyJZ84HdMzMlGp;
	Mon, 28 Dec 2026 02:25:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Br3IrQqPE/WlYyCiKDhI/0n6gx7uRjOjoMUHjzTmIWA=;
	b=S3hw8N0dQZvZTD6nLQh3lBht6FQTDaQkyWgyCy94xGeoVVOu68+qR+rcmttab+4lAL0u0l
	+uVcncEoFrNC1YGSaxsqLl2Ekn2D2HRfnCA4qOWRNuIrkEmnTdyqDiDc2+fxaEWA73lhcJ
	gVfOC7tmK/gVbjoH+OVSjrT2stsNqRy5p3wTS2hRrESCI0FraCRHCy+vIifhVoYkNSydIw
	/HcUdEbShhVmrq0Wkydl7+pK6xqAT5SEskRs+yJHZZlASHRkqf4b/Pl53B6EOZLYnY+tHw
	Q1V/PHAPNnho38TFV/xDLHXP/aX+WpYg+T35snHQLQlGl2cqZkGsMV8gCW7moQ==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:56 +0800
Subject: [PATCH 1/7] dt-bindings: mfd: syscon: Add Sophgo SG2000 VIP syscon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=880;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=U1hK7qiS7N9k2XH9GCtrvK8cLR6n/VMsqxR+J2vzZiw=;
 b=Wy01aEbYAl8w0PF8udM5QJ/rHK+XKa02L2Bt/rtpVwKhEGeTEMhqdfjjjjbZz6NtcvUVDWxhM
 RUWVKwnWdobCyuF7+KluiRYtwmwv7e0ivydu+9/GXPg6eTToqmXIal+
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: 3w3s8xr5cguyar4bueparydpnfxz63fs
X-MBO-RS-ID: 954c735baed0f46a502
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172556_881883_C3021FC4 
X-CRM114-Status: UNSURE (   7.23  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow sophgo,sg2000-vip-sys as a syscon for the shared video subsystem
control registers on SG2000, including the per-MAC CSI-2 resets.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index 80ff0e1caca2..af5bc012f156 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -123,6 +123,7 @@ properties:
               - rockchip,rk3576-qos
               - rockchip,rk3588-qos
               - rockchip,rv1126-qos
+              - sophgo,sg2000-vip-sys
               - st,spear1340-misc
               - stericsson,nomadik-pmu
               - starfive,jh7100-sysmain

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
