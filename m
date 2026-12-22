Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E844606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 05:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F09XuoyN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+WFPt0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cHMyminYDAMs8wGG7m+BhsSdzFnw8QiPZ3r67Sh1ri8=; b=F09XuoyNxPliXm9FpGI7uC4tko
	NA3WIFllfMCNPKjrygAoLlBO5khaQvW+vQvY6HgVGzxwZ1M2WsDPo0fYGNJYCrlKL1ADgBN0/wfFx
	6jC+Gqo2NjFYiFsc1ZC/0XnYB55VixjQ3RBPT7MBAFy0jvpcfZR/kEuaqezRH52vx3SHITZAjD9tp
	SvbavINJ2S+QGZHTifN+2buQoIWZRf0U4dkrnWapEZYiyXamFBWb8S0xUGAa/e3HjJAbJcEJMN+1N
	MQTERnTWXU8jBIVmjoTBp4n1hsi+rqghcH0OcTaMOdbeN5f60lb4HhAicGddnxYdmaaLwG7zvrE1y
	jhYxddDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsAO-00000009jTy-030S;
	Tue, 22 Dec 2026 05:12:04 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsAM-00000009jT0-1JYq
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 05:12:03 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso4162501fa.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 21:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916320; cv=none;
        d=google.com; s=arc-20260327;
        b=OeyLvHNXxiEdzCSQePxlAWUfDp2OZZjo3KtT2495XoJpFSsvqlGCBSSYPmoLb1FwTu
         JNQawKyQyyaBlhKeoQfRubr4PNc2W6u7m9KSCVRl9ZF3Gq/4GbvyMn/xGfiBc3GAzOym
         rjSMM3uHeJMnMH1KWquHmtrDn/PS6fY+HHu2HMiBhB36/rq91uDtpuzCryOHdxZUbpkZ
         Z1IZDHTHDcFR142mZj/nNVujRmmGcqf0/lCSU8iArr18rI0A2fN/2eY1MsOn3FL/JK/x
         E4O5QO81StYmiJAA09/Rx6MMB6VGKLTynk+Mf2ft7a0mEw4YRX5X80padKW7Y6VsYnKt
         zqqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        fh=qQGKeFOUXsak8mb+BsrL9ybvYnfA2219cyBfsDCeqQ0=;
        b=rw6WL3h3X2V/a7/70CQEHUDdI4pDpF8hF1rJzz7yBBPRyFRtUz8LhhXwtEMecgU4/F
         hOZPXo9B5DesMFOllYobFQ+pNoZ+AQEY+BEF1zXFThcW32jD4jyiqwDobj6UwerDHOZM
         dPKu95XoQQ7sS7or4UJht4BpvbFKg4cV34WnYtRSQ9BJ+4SGiWh2XNa+kQWnyEFxDrIb
         94zmxCbvq3tyj4tVMQ9R3W0sUCbB1fH37BaZbKgx48PqIbIzoPfXcNqyAcv0QqgZLE9G
         Uucg6TnCfRWM1tqG9B+KcCLAxJaGAGknKoGcU4rjmRMNvnRA210C9EQJAH7P0MmL5hfy
         WV1w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916320; x=1798521120; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=q+WFPt0QnVkiYTdAJERecGT0Aog0TQk/btgnRbM6CmeA5azVTpjLq3GCsRzWxsERQO
         mzjYeABpGkyDv+YWv1bNgCffs2tBGm/5FJLymQwAuDAxDa2CIfZirlOo7HvgzZ/GOsNA
         RGvMx3YQ6oXD0A6wt76fmNgL6ClFLmVGPDyzcw7b7TjeQZHaQfd16nSxqP2fhHhC7jjr
         tVYp4tYc+Jg9apIMEvsMl3JYi+ua0nj9MDMoaxWTq/DTxkSCqm+y0x8hm0QjVVgrz5EY
         sfKdniGNioaopVy+JcFitvTeay8EbNqQfQddKiXcVRyHLGh9LZ/PVs3v9OZbdWNAvd7J
         UZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916320; x=1798521120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=RQ71lVUc8Mp1LIcA64XR4/nvcOO19GlsziyabS/LE6YwnfM8kNoBdqGeWaUznQuvWS
         NSIbTGbMp55U0F/urC8Gj8WiJO4dCwznxywmB1A95SPlTot3GwbQn7eAgBiJyt8O+8Sh
         xdNypR1J7skfWHuMXnQoSAy0cUJPFiWRy0l3EtOZttQSzqvhAx6jnHpB61IEQHEb483I
         DkcWErCtBuFNBL4qm/2EdywbtHAgCGjjdOAmWS7erWWQ7yw2YsIV97SGFqlkoiAb9j6F
         PIGVKJuGpLUxcW5naEO5LLL9DZ7gMjQON0zrcU3ydUhgL5q944SSzse+aAy+xpJXI8ut
         5o/Q==
X-Forwarded-Encrypted: i=1; AL+hErFZo94JmtwPM3mY3mwByhzKQMuBcSgG+AuDj6vphaKJyrMHd7PqFxc9WXZv7ReDqkgag38HDRI66l5FxA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEcCGwp1+EZ1n4QnQBSUJmB/Q0TgjB/dmkFFv9/YhSQsmcJbor3
	Jl5Vt5a6Bb0XQCyHqGGA4NajchihiiefszDin/GdybkmZRHb/jmvxqGYTRpUmOHkLol9/cBLKKY
	WFM2PMxFtmz89rZ//RWS2BkA7k+2JjEA=
X-Gm-Gg: AZFdTZd5vB8h1LwblRkATlGwxfVwPg/lv7A32xpwYvEiMeEsav86t61pCCFepJIxMlA
	PundQlqSWugCDTBugJgj6uSo7EuSI8DhHI3Zaz1+IQmVFZo4O24MlO02cW4jipislMOBukfO6+C
	MhenpwFoUdORWHOqt4sGsTB3KHZCSCQph2n8B2+q8Oqf4PKW1J7S2cBZOCKwwCuIDd7LwJbO2bQ
	Ll+gCyd9dde8Qw5VSzl3l2DUojI/Yt+PvXjMoppbJhNdJ+/ym8o09kkoT734VlNc3YuGs2NO56d
	XinPPBh5YpTPX8L5u0uK6gSPUQlTbPEfuiIRBr7Nze8JMi7JKyxwRXE90W7yWLBiVNE+2dC6oAG
	6Qo8tQb5IFNi+juYIIJ1Lf+a6XQg2zRGfZt6wb1En5Cr1mIhMt/4EuDCCoxViq2MW/ZRy8MT6pN
	DABkJIbIEOtyRsoPXQ
X-Received: by 2002:a05:6512:252c:b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c5a3cff5a6mr179791e87.28.1797916319606; Mon, 21 Dec 2026
 21:11:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com> <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
In-Reply-To: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 13:11:20 +0800
X-Gm-Features: Aa3M54r7z4gWA3am8F3TQHOiE9JOBihvwYgmkH3RfRKalNTEYYboG7sO3SA5gMM
Message-ID: <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_211202_379225_4F25CB6D 
X-CRM114-Status: GOOD (  14.09  )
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

Hi Marc, hi Changjie,

> Please discuss with Liu Changjie why they chose the fsl,clk-source
> setting.

Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
defaults to 1. Was there a particular reason for choosing 0?

I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
that with fsl,clk-source = 0, and did you also try 1?

> Note: with loopback only testing you'll not find most of the clocking
> problems, as you don't have an external reference to check if your clock
> is correct.

Good point. I also measured the FlexCAN TIMER against ktime on K3
and got essentially the same rates with either CLKSRC setting.
I only have remote access to the K3 board, so I haven't been able
to verify the actual bitrate on an external bus yet.

One more question about K1. I noticed that the K1 manual lists
two CAN interrupts for the AP:

    sys_int_ap[16]    CAN_0_INT
    sys_int_ap[17]    CAN_1_INT

But the address map shows only one AP CAN controller, and your DTS
patch uses only IRQ 16. The RCPU interrupt table has can0_int0 and
can0_int1, so I wonder if IRQ 17 is actually wired to CAN0_INT1.

On K3, each controller has two interrupts. In my tests on CAN0,
normal traffic goes to INT0, while TX warning, bus errors and
bus-off go to INT1. With only INT0 in the DT, the controller went
bus-off while Linux still reported ERROR-ACTIVE.

Do you know what IRQ 17 is used for, or have you had a chance to
test error handling on K1?

Thanks,
Peng Shun

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
