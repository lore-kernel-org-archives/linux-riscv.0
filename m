Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C60606A332
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nx+vC65L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKHSxzH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1PX4jxi981Ifa6Q2ulw+nKqFe3hkpQLt7aoK8iVxXik=; b=nx+vC65LantynR0VkNtGgGKVMD
	UUZaMs7/Ov3rzyF9bNQAwlbm+UopFr1+8N4HqpuaqKf5MEx0a22Nx7LQKp8KuXxQUiFRYl5+Q2h6Y
	zuFuJZVWemayvhSv687wKrQiekjZHMhwPYDNpAvmQ2AHkdseH4owxoNoT+L32k1xhUdfBTaqN9Sgr
	MFTFueNgu1YCd3YSBqbG09ZO/47tDpUoADvCQDEIhnjddKxAiQWWQtK68YAxxCQzXMZH2fHixmZGj
	Y5m3wJvJkW9hLY4P2rxzIr7k+RmZwbMsJ+M58sR0LtgeBTi619fj4SciNoA//DhAXrWFwUjRcK91K
	Vvd65VJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLt-00000003m9H-3km4;
	Sun, 06 Dec 2026 16:44:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLo-00000003lu8-3MMS
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2DBAB450A2;
	Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=AuA/n1DChIaD+Uk+iwHJi4FELWv5DIO4UZhHhouuJphb5EoY/M3ZACfYx5r7IGcMPj41
	 ko/3wSUNMBRpmAHaUDCDfv7mPolCFtDFR/oHwQoKxs9S+kkFGFOpFsVneIjNjCxHSjs7L
	 pRQN0bs5QHTlL7XCgY/KrpnhnqHUxnqm8H9qHQIUN/QjHU3Q4WG8kSK50CVl5LJTqbOsY
	 eiWWfvq293GukEVqnwjdD5dx7ffqzS87rt/YPSfS3r1lvFLak/8JFBHomtl2X0azYWARe
	 f9/2Kr5W6hDsPl6LaVftFCC5zdGNFqOZz7sQTHs+YANReP03qwYUKj/W2IZCmfGLb7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BO8v5plrH58BRbYI2detZo0dybne+jpKHsnK7I06LGI=;
	b=LsIIUQh6E6dZFKACS6O6el/Cj5Qs414LvoyHGgtTmW5KESh95Mw4/p3QsA7rMbgsrm2P
	 OTrXzSz5YkoiIAJzwgJpA4/mNydK3Ys6cNoDS86XwOWmiuBtDttTeIiu6+M6N5rV0fAbu
	 Qp5lZRnqn4I06S0Jaxl2DTohg6SMJV4ewgJqkCVb9/WC1tUT5J+I32KKotb/uWzWMd+Ll
	 FHvPfB830vSkotoxe+wfMA5TUV7dZGsTWNX93g0U5NxxofvxyxWbZddnEDcqaUSv3jTe1
	 RFcHAZzz8Kb5nDqpeggKz+ZebKxJH2XS1xUCyzdpi1vlWM0e4abFgoT+em4GvV8Gbow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757B21F00A07;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=BO8v5plrH58BRbYI2detZo0dybne+jpKHsnK7I06LGI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oGKHSxzHsH+P+yfF6Qd8XffpcXWy9jhONEeXYRxNzJjwyzWYbqZXFvV4ib4dHq7wV
	 WcztiFTEcXoAsbifSVuVo8YTSyn/YR/IvxcvNNDnmW/J2T+lxXE/oXRED7Tkztr0Oe
	 6ujCoh+7wHNBPGC21Lrmz2bXl58+qi625wjsbh1TSelryBqN7CYBl1Ee5mgB6grKcf
	 kZZD5jbk2hCrJVej6iB50mC8//V6whrUEMQlGUj11TxsapxmZztyYBs/RKOh85wDln
	 n7uTf8JDcH3j9M6a/3fQu015V5Aj9jx1z/GEw0nHdF+WJP3Fwf9VxwZQL9r3iNRu+S
	 cIV2REy5AEvpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C546F507FE;
	Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/4] riscv: dts: thead: th1520: describe the CLINT as
 ACLINT devices
Date: Mon, 07 Dec 2026 00:44:19 +0800
Message-Id: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSwqEMBAFryK9nkDS/nCuMrjQ2GqLZDSJIoh3N
 36WBfXq7eDIMjn4RjtYWtnx3wRQnwh0X5mOBDeBASVmCmUufK9SlKLSIxsvsqZIUCPJNI8hbCZ
 LLW9371c+7JZ6IO2vyGtYmpdw5F/tOE4cluj7hgAAAA==
X-Change-ID: 20261207-th1520-aclint-6d942c2e0573
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=1341;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=mDNDAhBpPB6krtZbqRXOOnxIypauo6FighBhCvJmlNA=;
 b=ZA98LF4b5k87VCwGUWGu7LhUWnOWE1d03s3goI08EMzx1fDC0jQ3UCNBdECu8vJOP7C9ciNJ9
 KdHjMbGor0MCfrEdTuwexmR6d/ceFfvh/I0CV/27BiMOktXT31M0QUg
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TH1520 CLINT uses the T-HEAD C900 ACLINT layout. Patches 1 to 3 add
TH1520 compatibles to the MSWI, SSWI and MTIMER bindings. Patch 4
describes the CLINT with these nodes. Linux then sends IPIs through the
SSWI instead of the SBI.

The SSWI needs firmware to set MXSTATUS.CLINTEE. Guo Ren's series drops
the CLINTEE check from the SSWI driver and adds a C900 SSWI compatible:
https://lore.kernel.org/all/20261129-sswi-v1-1-003d9b8b9588@kernel.org/

On a Milk-V Meles, the kernel uses the SSWI for IPIs on all four CPUs.

---
Han Gao (4):
      dt-bindings: interrupt-controller: thead,c900-aclint-mswi: Add T-HEAD TH1520
      dt-bindings: interrupt-controller: thead,c900-aclint-sswi: Add T-HEAD TH1520
      dt-bindings: timer: thead,c900-aclint-mtimer: Add T-HEAD TH1520
      riscv: dts: thead: th1520: describe the CLINT as ACLINT devices

 .../thead,c900-aclint-mswi.yaml                    |  1 +
 .../thead,c900-aclint-sswi.yaml                    |  1 +
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   |  1 +
 arch/riscv/boot/dts/thead/th1520.dtsi              | 29 ++++++++++++++++------
 4 files changed, 25 insertions(+), 7 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-th1520-aclint-6d942c2e0573

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
