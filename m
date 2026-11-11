Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6407C606A337
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xYoYvNHk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=vTqNIyb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=su4DUH3yl87CfjFP7Mdi+l8k02fVKcAWunKQQyiyiLs=; b=xYoYvNHkqo9+YCoDfbYqcy6fIM
	znJxFOtp3Hof41RYyABCCT/DLly+kXMulG0CEw16aGkSJT499O80ugZ7ptmUJ+Qzpwd+T4vwgNmB5
	i7Gj/GjF/IRKZ3xU0ImwIXjrUOG+Vpq71+Dfa5V1+u4DoEE84cZO0fhuuu+c4WrmfGw7aVa7gzxHr
	55cdTNyNKS+WNC1setucsKmfXghOpJ17TAP5YTqWU9ePTEjnTjGXmlaAD9kgq7I5aXYeJvFczqp7V
	z2eRvGlCAel4YT2KEbM3o19g+CNETEmCAejWMPohbt8lscxIQKjQRcGSqrUILByzEkQQAOt9z+NA+
	JlZ8U9xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkA-00000009PGK-0Eim;
	Tue, 01 Dec 2026 20:46:30 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xR4l5-00000006CyO-2Ff1;
	Wed, 11 Nov 2026 09:36:48 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jPdhF490Rz8XrrZ;
	Wed, 11 Nov 2026 17:36:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1794389805;
	bh=OWQQz0Or3HEOmZllORXZ/evEFZ/NmfH5mW+Je0IlXnc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=vTqNIyb8X8VOGgx/bgNK/ZyLw5ErsV0kjfTnrhqx+OoAZzsRmetcUREIQkeY5lqTt
	 QBGKUTtFrD6Pe+eLKew9VciIlBsrBwi3xGBVwucMz1+Fmi9Xyq/eUvsCvtBnNO8Q7G
	 aqZbctRTpGUMbAdCV+c5FhKztJqLoyodMcROkZ7qcsfiSGUJ8M03vichtVw/t4BS/y
	 f1zX8OHKEhJB+BXE/mszizZT52CEhMF1lVVDQrS8gZsGuS+7KUem8VKZhHFmrMdJc2
	 HwXUkSigxMMyn73Kwg33Ius/1fMxFqno23NRvh51XNYtgJv5KUaFxHshjNRDQ/bptN
	 ybb8L1rHQUusg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6AB9aZ4Q009552;
	Wed, 11 Nov 2026 17:36:35 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 11 Nov 2026 17:36:37 +0800 (CST)
X-Zmail-TransId: 2afb6af4372505d-e70c0
X-Mailer: Zmail v1.0
Message-ID: <20261111173637687ugnRPRBKJkF0zihl662i2@zte.com.cn>
In-Reply-To: <CAHi4H7GHGO27Q=O8Upfds8jk-ujSHU5h91hCZw6qjftNX7a2Ng@mail.gmail.com>
References: 20261110233450305Smji446Uhvoxa7r8SHEgl@zte.com.cn,20261110233459277eFsXn1VXUPZl1EA9CCa5Q@zte.com.cn,CAHi4H7GHGO27Q=O8Upfds8jk-ujSHU5h91hCZw6qjftNX7a2Ng@mail.gmail.com
Date: Wed, 11 Nov 2026 17:36:37 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <william.zhang@broadcom.com>
Cc: <broonie@kernel.org>, <linux-spi@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <pjw@kernel.org>, <samuel.holland@sifive.com>,
        <kursad.oney@broadcom.com>, <jonas.gorski@gmail.com>,
        <bcm-kernel-feedback-list@broadcom.com>, <anand.gore@broadcom.com>,
        <florian.fainelli@broadcom.com>, <rafal@milecki.pl>,
        <linux-arm-kernel@lists.infradead.org>, <sven@kernel.org>,
        <j@jannau.net>, <neal@gompa.dev>, <asahi@lists.linux.dev>,
        <ryan.wanner@microchip.com>, <nicolas.ferre@microchip.com>,
        <alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAzLzVdIHNwaTogYmNtYmNhLWhzc3BpOiBmaXggZGl2aXNpb24gYnkgemVybyBmb3IgZGV2aWNlcyB3aXRob3V0IGEgbWF4IHNwZWVk?=
X-MAIL: mse-fl2.zte.com.cn 6AB9aZ4Q009552
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 11 Nov 2026 17:36:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6AF4372D.000/4jPdhF490Rz8XrrZ
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261111_013647_750309_07C4B8CE 
X-CRM114-Status: UNSURE (   6.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 01 Dec 2026 12:46:00 -0800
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------------------------------------------------------------------------
On Tue, Nov 10, 2026 at 12:30:05PM -0800, William Zhang wrote:
> The bs->speed_hz is typcially 200MHz, reg(Frequency Control Word)
> will be zero when hz clamp to 1.  It is not a valid reg setting.  FCW
> must be 1 or larger.
> The same applies to bcm63xx-hsspi driver.

You're right -- with speed_hz ~200 MHz the clamp yields FCW = 0, and
2/5 (bcm63xx) has the same expression.

> IMHO the upper layer should fail ... rather than having the controller
> driver to override with a risky 1Hz clock.

Agreed; the fix belongs upstream of the driver, not in ->set_clk().
Mark, which do you prefer: reject max_speed_hz == 0 in spi core, or
have these two drivers clamp FCW >= 1?  I'll wait for your call and
won't spin a v3 meanwhile.

Thanks,
Shao
--------------------------------------------------------------------------------

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
