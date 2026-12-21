Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B453606A685
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 13:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+nLOfil;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNLt0PQF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=40X4KPLag69EaJ8ziObOuQVG2OrZs8WQsg+io2+tMUU=; b=0+nLOfilPE8Lt+7A74s5n60Kmi
	aYLr8u7NoTe09mn8wA/QOP2uFsV+VLh6aDT4oYJGYT6bOjP1ASJWOF0f7b9GPsCvrXynGjPF9/hZW
	sWzDFI4H+N97rSpJC/zbdEFLCyAyf+7734CJwe/RCkvZqlp0X7Ploh8qbrX2BOsaMAveDeDm/TS/1
	VMTnLkMjveegmEOyJ0FxdAfxMrzDaX7kue7gRshqRh7vK9m2P2E2cLGaH1yLtty+zOu/g1c0lMkVq
	7eslhQtsqZAuc07xCh2mmYcb2Uj0tjQD+zAqk1MdiRsRuLTRm4jYbWzA/3c6KukYsi+qguuesroo4
	73qkIYPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd9c-000000083sZ-2rcX;
	Mon, 21 Dec 2026 13:10:16 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd9a-000000083ry-2VKt
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 13:10:16 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso2555076e87.0
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 05:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797858612; cv=none;
        d=google.com; s=arc-20260327;
        b=BSkMgYY6NKBN6G40kfT7Satrtwcd6YgM6FweSmJX34zW81fCz2PDkZYdxlmFvTMXCO
         sll6UCKVylNjahJJx9m7lXJmaqA9j0AaCdZdFpIvSGR0I3iP7M5SWsKdTtN6OIA6eaeR
         Dj+eG78oK0TGssFkAwAg7TtHJZ2Nf7BMAjNi5k4t9gCOVPWP2p+sBl8OlJBWZ8V8pw1K
         M6X/d0lra0UUoya0miL8YezbKrhsrm5wpnXKNpIvPwMbla6aISEOKFM0o54JL2VsE0Vj
         81smo6Uroc9FMnEd45c/D69IY0eXHYjl4PCk2pCIQ49J0jQDOSKj5FTWv6QSMdC5te43
         CDvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        fh=4/AI6wqtmuk2p4xOGg79HvMk+zCEd4qjt6LHmLa3XD0=;
        b=ce1nzTOYo9EedGKDfV94+wsm61nptvY/MkEfOeeSnQVsQNeInCl+wdJoYGmqBMF1xj
         BZEG7FMGHWpfAhAhT/B1tETMv1+ye8V32yMMdb/euufqOOzEjeu/RbGDCUCtqbPrw7dk
         UoGQP6QFFPsnxLxVINHlG64XSVNbd1BUhWWALUXz1pv4kANRHx90p3jtvsrJvxuPuS3s
         q8/AoIVuCtwIwZChzQ3IatARlxE40G20ewN65vsYtq6uxfduQ/ig4nVO7+Ms2ZTORQ3W
         6l/fOvtiBGPn7tB46WIzgo1Tx/kyVU+xImF9lYaBjSRb1aRszT0zF316nDL99nfBdwuN
         gRJA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858612; x=1798463412; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=uNLt0PQFmcisuMyyAgUq+64Ri2cMqhl5mcdrSoHdIt8nMDtzXUF24cp1jr80M7dd/P
         Pml4oAsautwHULM88A9yUg5QcU/bNkJzD+kmig+1LbThiJNDFyTpiJVLCtBYG3aydRY6
         ModWOJ+OuSnEHOYnHZuFQzVEgvm4PgMFzZEYR3gw6wN+hjW4RqsHA+t4gnDxhZshfev5
         6TQXsJOc0nFBbf3CmHp9vZLunj6M1ScsE9G5EpV3/nE6OqS2htR5JN7dd7ZmUoBS6L9n
         qAf2tcJcPKfrczopC8pRdU+NqSo/ryBdDM2Rn0v1NRoYtegNj0nwS4dMql15m/929F8Z
         2chA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858612; x=1798463412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=GjbmvNov0CSjWN/T6l0m8qMucCVJTGoMFIzefzrYz2or7pDLYd6N9hYooBfIYv61c0
         HCc6qEH5SLwqz/7RJ//my6/UpVtZ3l8/KC2ddIRGgiJaSYKcK4ucyjCnqQ/MWagfiIj/
         SZ5Q913ga5pWWAIuacwnT3N03YAnbJzKsB9Q5zV/MpbR2204iawM1X5Ogyqyv76bDKHO
         EnJ3MmcIKxFo4FtcJRRf0HzfzGillNOHXPJWPY3Ntd/AUPJevqJvYZL9I2cuei5woaXj
         G1O9MqhvF1LAZfPHqRrxrirG/Km5cvsCJoE8tLdFxQYOcRReO6uyQfxqxMGdqnBxWWEj
         v7MQ==
X-Forwarded-Encrypted: i=1; AL+hErGzbiQNkszgUXparhO40iUQ12th+RsTcx4DRZZu17AXfn1t0KRzMWwKZ+hGTIh7SdA1znpoW9yC693Yuw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFO+CmA8RWA/aiA+5Elu8Fs7hO7PlKiAg8H/3W1HgF/1eBbyVXP
	hHZeLGaAK5ntpjcgSdCmRyXHHBrm5QxrvwQgOOHAcoNCBXn0KztMw8IlkEyYOmyPJnmPJs/RH+C
	W0A5ykM2y7T8l+5ACwO4olaHrM5R4JPY=
X-Gm-Gg: AZFdTZcNn3R1SNRoa9hqo1LhYn5LqHa3iYjaM7JmqYXpI6fIYHeXuHmg/KhJuWg+6FA
	CkySWn/huwgnc8gJ37PQeBStnPrxiCDrMqdMWEf2D3sHRUNfr3zhWaXurY1QTcmxA8rKI/Yqnfm
	/eqQBkmakW6hHKy4AnVTPjkC983zg+c7nBgIKhFzQV9rtBpNnnXgWs7Va41+7hU3Hr/jaJr6co/
	RpU/xnIhIv0ITtaKK6l/HNmxHXsGLlcrlu96ybn4ja2GJDuALayKyceoHobaueR0buQTt0JLk9h
	Lxyp5bKFNXJQL9O9j1vjDDqIIr5aCDmj3HMFZlwCSwkYuI46ufnrVnDOa657hDSvi68ZJfzS85f
	JYnlvfcS+ALTWJDDKkDLtC4Mpnl11ravIUrfFO7kwXzyRGu/TfJRbZUnxlRapP/+uRn/gRYusj4
	06skO4VsRirYUBelI1
X-Received: by 2002:a05:6512:1092:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c580a3b490mr1467797e87.24.1797858611640; Mon, 21 Dec 2026
 05:10:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com> <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
In-Reply-To: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:09:34 +0800
X-Gm-Features: Aa3M54ppuikHO6ofLafagLzQLx9SbJ_25ckVsZYNXOu2-q3VXj4np9rwJuxi9r4
Message-ID: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_051014_678347_A49F12AC 
X-CRM114-Status: GOOD (  12.71  )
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

Hi Marc,

> When the CAN controller is not in loopback mode and connected to a bus,
> you should get first an error warning and then a error passive IRQ. What
> show the error counters when you start sending CAN frames?

Both error counters stayed at zero, and INT1 never triggered in my
previous test. However, I noticed that I hadn't configured pinctrl
to mux the CAN pins to the controller, so I muxed GPIO45 to
CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

Without an external CAN bus, I was able to trigger bit errors.
The TX error counter increased and INT1 fired.

> Maybe the busoff and error interrupts are wired to INT1.

You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
Each triggered INT1, while INT0 remained quiet.

I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
I saw the TEC reach 96 and then 128, followed by bus-off. The
driver correctly reported all three state transitions. I also
reproduced them at 500 kbit/s.

I'm planning to add support for this two-IRQ layout in v3. Would
a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
or would you prefer a different approach?

Thanks,
Peng Shun

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
