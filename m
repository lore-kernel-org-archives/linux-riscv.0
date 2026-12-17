Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F227606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tsYiA9PE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyNwKHVB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u6M6SMPTTYY2U2774W4tTU/8F0GstE++Rye6P5wnNsw=; b=tsYiA9PEXsGvWhrysyTfdYwzIa
	NiJA5Um4sf2kDtGnTbmkh96moM6hQKs4akJki5H8WIAjYVCVrmCHtuasaVVdCEy/3FBZ1MFoLNw50
	LDMmHipqyqaHe4twwkJcPLqxXwG/Ab+U4vUQBg7mrWsbB/NhSYP8KHJhE2w558wDqHsIgXQjuxjTx
	OVG7BkTzWXSOeuPJQtlozxuKd95Y/n/9/eey+pqQDKeCWtEGwRdbZc9UaRjYQ7o9edwlluDhAFxlo
	M/V3MxSO2j01ciTOT/mItRj4nrJMMqaU7RSjMH5Q3ercWboEYL5Zqxiec3tBIgR/NqtVC17KwAOvD
	RdDdXk8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jY-0000000GCTd-2krt;
	Thu, 17 Dec 2026 09:25:08 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jW-0000000GCSI-1ZO8
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:25:08 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo362028f8f.3
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=qyNwKHVB+cFbSaIgLavSYJ/gfgdd/UCOm2zk0//bRCKx+I/rDVqlh6gEIkbs7PzwMJ
         brJbMq9e/fpr+4fzvj7oc+5VeUg6GqCsukVQEwH1dNkXOS0rYC3md461hlOlNBFDXUje
         55iqtyf4h5Td3N/nN/ENwfl9M+tGiE6P2Sl83L6oj4bpSjhcp2H9+NR/A7WAHbclcyez
         UTafYxpdJM9Lc1L6GsowV5UryouX3OUc6/eaF9eKq5Swo5BzqZPt+8BTD2s/gd94nKpX
         y7+2bt8vN3BP2JMDyj1OWm8hVsavlNOtFyxhHOI0cGjMgEuMogxsC6XcCutiJ2jgNrDR
         CfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=kY2M1suUMyQPYkjZ4IQ4y2dSe9hNdyYWyHrcwOgq6gQP07Fu4cTjIqHH/g9Y0nEQ/2
         H9B+guJgC2txwv48mKBZanAozWtWAT2mgq47m0EBMMbTRoXzjqGzb/SahldxA4yBjkNW
         gFK2hVkPzpQy74XEEJ8BVj5xYzaoi2r79Jxwn5cXes77Cj0BGp0zJdxwk7RnCXGSGswV
         RlF0m3fYSLS/fgcBtkXXk5VviApoIOB4K0ePxT536JI3684n1MtGPExobT8pACw+GEsa
         Swn9nBWADCfsj23IRFoXI49l4/qyyBq+DAjEU3HaZF7vtc227qu5dtmcQO/iwQ3HHwYV
         RC7g==
X-Forwarded-Encrypted: i=1; AL+hErHOMafrmd3a5IOG1g7ED840qzXfVKGOvz63aRJRokiXwE7toREj4f1TF6mEuNuN2gHF9UJmUHD1I3VDoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGZbiG/JfmwEC4oCL2H3W/sEypl+jxQRVeb0p0gKV5lbqH643c6
	aL8yPBEi8PBF1vhf7IEOlYRPnxXSg3noyJA2uLe2Zu0MWP8r2wNhtiRVlfM4SStB
X-Gm-Gg: AZFdTZcqIP4bMVgdhaMgU2+vYRLjOVRk75t5RXlmGDxC7WaBoBZkVYQ2In3pj/rotwm
	hKG9U4ouYpTqHcnZwHHlMl8g8sOTvFB9SUdK8pfVCVe0pcFKaA67iTYYPCg5pHUgREvXb7VYvLK
	2+NbR019Q6oL3P/UuNnMOX0jy1ec57eeuTtXSnr/FC5763OlOWmNYzvrWSTegSHtRXov7Snw96F
	evHqSHY5LWZawf1BXoL9c8cEIOfDToFMVAFpqU7ipiw6hczUmChRBW5TPygJTcG8VWKpLmp7imB
	L83H2uE7ryh2Iv4TcJdRy5q3x1Pw2eqgIYAPTFdx7wYOOIOmjlA7GEYv95wkkBtEgvzeXmpwT6e
	VjQg8eXM2aN2n2ja2TUrssR6vMjlBCnxQsTf/CDFl9dMf8z4vF40tIm9QnFRhkHUBSggeW61qtn
	FcqgGWKLIQjW+wyLp2V6mO6C9SFuZ60gI6NHSYb+/1ptmb0DY+qF2ij5FsBXuN0dLf/OehJkNOf
	7ylEVVlQfCbizo24yvmtT9c2bbzfHzhKtvgopCOpQ+QsqxgVYHjJPFdjXQVCSUJJiOfbfVyshrM
	yF4vLv0fh0k9uH8bjjDrCbD2PFfWg7FFVpJ3hrQYv0WN/4KZZ8AeGOZ6HoyO5xAMRbwF9VqcqBm
	wAI4=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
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
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012506_428149_FFE79688 
X-CRM114-Status: UNSURE (   9.46  )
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
