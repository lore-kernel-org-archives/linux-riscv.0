Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69354606A32C
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kjIo5wpJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=js+q7eYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/TWVHlvrx2f0ZsRA2nwR6ATpWh91bzAhX618w5XWB2g=; b=kjIo5wpJB5baMymUGnx7dbtojy
	so1OYB181tTOAXi4PYp8/DGqG6KskbANHcsTwCMzXTVVga7Y/ToeMh3+IkmdiH8gInHCOtWD1XNVe
	/d+qXV1XSre1z44SWPdPaE8z5cGyDs9LnP/kP439qq3fBfPtacwcEqRk+QrKXmdHmg1uMF3PAITPq
	kncxS1J+Rh7YTX+So5xYj+ZvUpFBrXD8GmJ+8IlqH7ffOM0EmpaAzwaSSo/vFEvAVimKb5CMrdgBJ
	AC2RPPYp9827XQt7neDRn29GUHY/iVEhQbCRjhbr/9tfuGMVQSnRG0ehqqGrAqOWe7YLlvn3TT8zU
	Qq5MQpkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7ja-0000000GCUG-3UF8;
	Thu, 17 Dec 2026 09:25:10 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jY-0000000GCSv-08Ev
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:25:09 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4231925e9.2
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=js+q7eYg31tnOGrd//dJODnvo1Gl/DsZP1YsdTizK4SMOPwh2+4f8W3WasPDm4Xywk
         30pNsF5K4oKIXZD4FQvMBdbHwzPDtsyqz/mnQLYrpT+1GEmto86Rhpc2J05Y3q1gOaEQ
         Q9QcX2xelSfhiUR8kWRbdmZ6OjiayFcYfFEe2wbYtLNOBUnuHoXU3O9cZE2MFXWZZ2XL
         2EO1F7iuvhHIIGmkYEgxk8DJE48PpuD5B024ALJc/4Y4eH7QDKuqvTf7+o8lkgvWpbjd
         OOdGm5HiCB9RivkmKuHG8+Vfd2L11riHK1fWtxTNBE7pv4hSQZ69tyRzA7pcAzbp1SQ+
         LSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=hnvQNbKAGBHpP5ydlPNgIyb+XAkIohxB+dtBvfQ3iSczMEC8UQhw03pq2iX0ptoRQP
         /dBIA93aZpM6tif7CRQp0tJxD7GKGh55lDL+4AHlyM3plZbC2In+m7HnsoS8g9cnIpLj
         5Kc8goWQ3W72GnAY1CsJDtjeGsauuMDjQpiwaMLGJL6e6ztQGg3Jq3MdH3cPw+3IbVBL
         nRn9qrXFPV8YRzXZE/MaxDPHPZeTYENqhhsCXrtYfF+cETkC32Jb5RHq4WFWSwTud0wk
         fxduNspMBLrOwrvnwNwEJ1TWFMCNr3b7CVnjDc6B/wl+3E9hmJ6m2HZXUuAq4hNcPsNo
         MPcg==
X-Forwarded-Encrypted: i=1; AL+hErGSut2xdwbPG8rm7c2GVaIJMSJHXOUkufvzwfGM/kNL10evLBreVYmOdffiZX4hxXTHmQwYPwmDPpUh/Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFIHibX6KUUhUWmVfUWuoStTL3obs1Bdmaj12wvq9pxLDIIIBJI
	UG3/yUrmU2GrCTLEfgqoB/w8lc/O6PqsfYDiCTq2OMpLfJsEloolmW5q
X-Gm-Gg: AZFdTZcvk5Ii1nkOZdK4eu3e3dGGAdAhx8xC66lX5MsLB10EdXYoaO3vwzHE5pjSkjM
	Cux8s3YlmqKof5uzzGDPIZA6c6eFDURVwcJw4oTEwNY3yYVh6jJjtrXTYquK0j41inqpvUJ07I5
	UPUwNGi1s0qd06MZUpZTDGaTsmXIqG9o1bzwe4Jdw46T0x8MpqvkAG4yrTTPUTWPVXrD9RNtpAJ
	0YawKf6JkDoDSMw7jeQjXSLyAIzjrMAlYjEULnPStHoZWh6g5QfOaUetb8fC8wQqHnpUFzvRvJL
	hzPFuyOHTf/PkjjDmLxjqK3irtRfbyz5H8VJfPb1FidB0QW7mIGhDuuQLqhid51r50MppUQ8iiX
	bzA9/S43+pzhd7uGJPIAg6Xn6Vith+40NX9ZRhFNc28QoKa6OLaZ4NjHWhmdkb9eN4unT6vtgsw
	Z/dzDKyFwhdCA68rJoJWMj9FiMV7TyLlWTXMAV9IJxBNsO1upWOSMBu3RcoUnvYdYoyX+3cB0GM
	mQe8WbVe5D6IKDWTsWCICe8vrYYq7XLyQJmXKfBl6c7ALDZ2oFa5OCfRdadhfmiMSD9dmrBqU/P
	zk3KhylCWM9q2Sm23ZulyULfCbvhK4HYux315BewJ+zgetIlNny1TW4sBBTP3nbY/+wPIuYM
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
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
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012508_084722_43AB0BC5 
X-CRM114-Status: UNSURE (   8.83  )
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

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
