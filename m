Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D25606A32E
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 08:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHM+Kwo4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yme/PncN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+nLV7YVOx7ePLPMSVaUEl/CQdc70r9O70bdoUdTkOtE=; b=kHM+Kwo4HBL/x6M2Us1V2GRvgp
	ozz05SmB88T8SlRfweLC+cl7Ml6O1jkSTXL9VvVfS8a9pFx5uYeT7/bdDikICumSmbeaWhPCucgqD
	u+ceJhDj7eRoUaCJMcdztzDIKo50AchM4sKhgeqUI/22dlSsY3VfjbpjOQ8qyX1CQ0Sb3eqBfECbs
	vHFUKnFhRBWVSSHfTQeUYxgJ/47RAK3ofoEt0GrFWDv7DKzfIowqf9WAINXx0YZd5RqRBWctfJRSn
	/Izk0czSbHZPJdIN3XZiMWgGutT1S1StNzHMCOIXsmPKG8OQaa5OItyV1B2qf8k+M+Kt8ob6DYyE9
	zLtqpU5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTOM-00000001cm8-1K7n;
	Fri, 18 Dec 2026 08:32:42 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTOC-00000001cik-480s
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 08:32:38 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd81927addso13202085e9.2
        for <linux-riscv@lists.infradead.org>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=Yme/PncNYi+oimBYg7xm/T4hHI/7LKgY1TZN+y1GHILRSnZOKuVtY+HDCRcwm/66n6
         OSD3+7X10SUifS3JPB+bNNJPPZLDqYCYkfrugpMp4615BLs4jmPCPtC3bLIUt9NbFd5a
         z2IaElq2yRTbR9qmDO8pG5f6sUQHEyInpSQNFHAuxLax6258wLZat18aXA1pRh4DeV4q
         yDM9qiCR2+6D6iR6jnCRnUb6Mw8BaX4kIVnrHumOcnDiVEcryfcOJpw6wBxjLVoOKYk1
         /vfGfEc3BxzQoqRM51JuQLt1fXd2CD/fX/WMQ49h2NHR8w4Otc90l5qY3tesAH39aBjv
         WyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=fHDGZoXkTF/fxKln0UXJsBoiXzen564Ff/MRASIKZINzn44ineuI+lUqRaOoZYzLY5
         4HPBbc0XonXKurrhsixQHeZHwAjGQdHG2uLGjSIjsEFKujliBifi2PtlxDq1ebQjHoQ7
         eRWBec6H7LrPw2cZ0gDM8LInRijUscRUIu+7be/kYKFgMR6MgoSCA58+HOwRi5zsvINV
         pWs2NglvuOCAltetS/9PJ1OPajZeKL+j3Ox8LqtKRAILzZKfvJuJGpF6ZLejRgwFLtXD
         6xS9yVex5rQFwlw/Di0XGLSIvVgobQM1N02Eoc8fLGb+V0cDGHJCJKK9KiI7IyjmxxOP
         xL1g==
X-Forwarded-Encrypted: i=1; AL+hErGnApFDW5wCnlWlFOjQ9Bwh9/Uk6FMP+YHWFaLmmWiQdv4JHN/u2sn7jZPi/cduG85LoQdKLkTttZhfBQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG0cHcVgbRfSJb2cLrkoF+DmLNjkfIFzLWF2i1LhbDyEGNVI8RX
	fyHTnyASCnVIDw9k9PvmyPVImb8c9y/PIql6elPnVra2//85ZC1x8i8e
X-Gm-Gg: AZFdTZe973KhaCDxODdIsYbMwbGxuMfUsOSloK8EAnQwgFssyiNlX9tiXyrorHKDkTD
	TFfmleAg6qROPSBWiucii3zabJFSAgp9CVwV18dgoVwrqd4v+9Zr2FZYbf8YXNu/KEHTtNrGmGX
	dkXxfGiLT44P6/FeSiv/ZBPUuxcqZnqvXOl7Zx+D4v/HXmMeg6lrYJz5aJLDrVDfmA46OV1Yywi
	fB1EtSKmVyLYMHa5nEKDIqr847SW1bSt4DAYFS3sjQT6tUkLlVpKc38GVnDNHaXN9ArOa9WJ69y
	a2tPzf4YKH8qYtlIeGohy76HYkGbbixilE28wM1aliwzVF4RS72ytxtmSpBIo1oZ51XiRyMBS9W
	CaCnOnGIqrORGYaKGnMPSwAip/bJq2wJHFzZKngZVKm5Kd9naUeEZJZs4mxMTGmB7N1/hMFHYya
	p5KDVujncf1FFxF6qjFCHOSPo+jqcdw9qU/5iPzwcPmaE1RNdCngER/QzA2zozb9FiaUuhztNHy
	HqWnn/DcgsLANe+tE1wt3xaWO5DfKhUhbCf6hCeePiYrFLSgQsUdLheBYrQjiby/YVhfm1tgnqT
	o4rz5tp991il8FLcsC9hGgQr9m56BPzRzl4ejSYK6PW9ELAi17TPZVmmeZH+GLuqsmi3RXVf
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_003237_048611_AECD3A96 
X-CRM114-Status: UNSURE (   7.08  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
