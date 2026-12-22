Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E3D606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 13:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g0ttdQ89;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkRq8LnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WdJOF7htKccXfQPQp/IE9roYOtsRd0sQGmAOcD0m5FI=; b=g0ttdQ89t/ivCFQ6ErZw0wVs2m
	iKFq6XWA+p3N7UEKaW3BgazfmGbD7FzL0OR18tL/bpjPJmCMalShZsisu74a+h2cl3WyCxdDRdzEz
	SYUvtdS2E8qwVBEp/jYdBZWF12hXEDagM+ivNDOG+jlV5SjTUc17SypkHEZZUHPnBO05kNSk3YV+d
	3T85qCQooqxm6uTHijFUqWgYnwCArEuQFu9gqIBLkQQhm3REy3dtnUr0rsyaqrmUFPJ1+2+8yn39g
	rhI8W5QrRZrMP05eSF0IxzOVu478f6O/HMI3WZ4OvKqK++xIxFFoTcGj619DpnPlAa8DcjGdErBYy
	hQNQAwLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0K8-0000000Ap8L-2vdB;
	Tue, 22 Dec 2026 13:54:40 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0K5-0000000Ap75-1iXp
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 13:54:39 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3bec6810a57so8101641fa.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 05:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947675; cv=none;
        d=google.com; s=arc-20260327;
        b=bVI/R6k5fJdkIl3O5SpNVN8ZHwQalmQFqAnGMAnGUHMkdj1EndqlUnUoKZiz47CalF
         5JRFPLJLjpw3+liDNz/on+SkZoTR6E6RYy9bmEGHnS8QW4gidw4wfxI67D2OfHl4AelH
         BA7HLGXTaHjox4XFgIe8KxWFb3QLV/qvUumAlsKa8BWbqldCG4NA+euk9lpl+0BFdtFs
         IScXd8kbpwvQSK2e/q6Qq1HvVwCpxsIH5ezwe50UKB/Z2uj45efoQjBDuln69/5MUEvB
         HbHRJ0Y1QAr5r5uL3HkF8+8V8607ZN/ufv7sYExA9XW/FSYU1kiqEEHpxJtOhPoWU+U0
         QKbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        fh=trE4AsS1eJw0Oxjskzcn28gVgabhiKQdo6eeUJdMzKU=;
        b=Uu7votMXfZ+SUQewXcVu9TVohgch5aZzMYXjsSeT4xDooQyHLyF9PjUNiGH6ZMK8pW
         WG+/AQnYyJXeiWhWuFQ+AqDN2PCQyJMaHojlwvNJqNCTResJyqvKS5mioJ8NHT9rnvD0
         N1HA0LG0bVL/QfsCyIMjPbPN+Ghkl7AU81qSC9wRX5xUUSayF5sXrQxgk7zaTrRMNS5M
         MX5OkThT4N/90Es4Z42EYuPk/bPtg+dZAebza9WU8EtS7caVZ10z+P948B8l2d2wtHXA
         NR4/R93dP+mAUXeYsvnCNssg6W3gXtBhz8ISw9zn3KIcRH6weQd8bRtdMc3hKu5jSxqJ
         WDNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947675; x=1798552475; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=NkRq8LnPO5hZ3Aq5TwsEWAJ/DjuxC6n4DrQtRjC7KzbvTkQEMlqZBkbzHlvkz78lQc
         qKR6tlvlq6o8cgohMm/1c1wTcTjnNYLzLeuvULcagwBKWJGnjcbql4REBCJzPcGY5rF+
         iFSXEMP69LWWkXVVFtnnABzitDeYyK2XMWl9zgeYJSML0yQ9A4lGq1939hCePAqkcuWL
         kSohGco3X08GsGNm/lWV3T1HUTB2GSCvlxiNe7pTxKKvl27pkEtXJl3X1aAFYYaKOIYE
         9uhNmrSMzMxvFK6susiFsqaW6mK+NfCWqAyw6DxhXznAzsaJ4rmgqt/kGXq0ligv2BYS
         L0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947675; x=1798552475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=alZRDkCnehwTuvj5TlA8Yy4LyKSv5R1/7qn4K11oHuFQCXBMY5K2uUcizmcAVLVF0Y
         M9NPsYGqK91qzX9+I+3FloOM8R8JIHOH94ksMMCTq6NMvud2luQRVEtvUPi/pkHrgqsU
         2adAf6DuTdFQiLZFWj8TD7tzQPbFrCU3EZHdT/qiYEfWdDyOtsRIZC35DXkiEJJf0Sx6
         uvgS6Q/kpHU8Fuq/etSqqhpT4pUBtXXfJMw5UVJiUSd1pJCPryE6mtM7aFwhdOt1PmIT
         ngYuRXA0+xlwlEPIeh7pgbSYC2bclasfMQGjdQN6eOFI4PoH4GMQu91DwIUZ6KpR6LJ8
         dPhg==
X-Forwarded-Encrypted: i=1; AL+hErHcM242dGjSTnDehHIQkOc+Fe4XLZANA+OnYRU9z9J5R+c7f6Lk4o50ARS9kMHSlNNahtR6gCnLvqOnyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEiHLcrWmxCETcz/mVp3aW9XBgEnlUPkgYs4Ddu2aNNmtUKmOyH
	OVWlTv4LV2rVD61oAFtmmxl/D0el1MB6I9ssjVzVpXOCk4kfCVVFdgK1aHxpP6vhrUZmJXCPF+N
	LXeXkStJa0ccSFUKCcEjPg5TIDGPLEGg=
X-Gm-Gg: AZFdTZfE4V4I/0ltZhd+l+dkOBJZkMyRTqDkxQNajdALSpJ//gFgIbqr+44iwNkBaAO
	NE7BigF4vqLUyBY/+YSszJGIdCTWOyVIYFAfARlZniGm1ZyguhoRk+05iDwWkVtzlhlIzM5FxQt
	iiGhOIVLOBjlXIU2doAgkymNRi32QcMUde94wmvG3gmBJEAeJgB/OXWgkl3jtHcoAP3O/ObdbRW
	VwQhKCMS4AlgQgMdgIJ/CQLMK68IjbcI550OHSpRPj7BSx/uP6qrR8+d6NDlRu3px389TFXRdfz
	Dh4B5QwkxmYlGYQeybH/jBbMRPiKOBDjLcPkcLXhDlF3QsfxMmc8MNBtWKcGkZki5iA3QFIpsXN
	T0awEiDXyzILg2EwW59PbHnrO+2ATXCoEFeJfacbHKQU+W+gY+7U5WjKneCoGqype6ekSpB3wpO
	JAXgcd+UHG8FEBfOCy
X-Received: by 2002:a05:6512:10c8:b0:5c5:51ef:2872 with SMTP id
 2adb3069b0e04-5c5a3d2c3b7mr580101e87.55.1797947674343; Tue, 22 Dec 2026
 05:54:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com> <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 21:53:57 +0800
X-Gm-Features: Aa3M54qwfBuKAjhhk7KTdQVk8Bo_bFjgBYnv1LYePaAG7os35KY59w0M3pdfop4
Message-ID: <CAAYdFTfyueOpeY5weYVDn+EMztAr5Gio4NO3jRkQjZbcaFfSLA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Liu Changjie <liucj1228@outlook.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_055437_465980_FCF400D0 
X-CRM114-Status: UNSURE (   6.94  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Changjie,

Thanks a lot for repeating the tests on a real bus!

This matches what I observed on K3 with the FlexCAN TIMER.
It's really helpful, especially since I only have remote access
to the board. I'll drop fsl,clk-source from the K3 DTS in v3.

Thanks also for clarifying the IRQ situation on K1. I'd be happy
to share my test code if you ever look into IRQ 17.

Best regards,
Peng Shun

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
