Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B45606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 12:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=udYAqkAv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HRkOB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8xt61+Cpb7s9M8nuGzBAzG6tv/A6jHm5b/7fGbu3tLM=; b=udYAqkAvj6l71EKK8oJPZzQ652
	pD4WScqcGlw2azaATP9fFrKkiK/jtqu/jIorgnsLaGVYxMejhMnqFvazRxmuTQ+BkApWaWgIgKnke
	XCXLGsq7bpTveVDlqDJSGx6PxtMEAVDW4la1nE0XVFS1quxH5/3vC38CIHROLZW4PN12ghWqcuL1Z
	V2zvI4pKb9A2m9ZBSq7siWk32Z9ebsrYHwgVBXlqJ/65rwC/VWnNQV+xvWP/O1j4ygXiJFnmcdFf0
	B3HmLtl3WuXzQSRGPEMiRKumYL3SpQ1rSz+GxOwZ/nE6vCXIpbDbXKEYJFHUpU+xqGs3qksv814uT
	IY+wDk9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0fy-00000004W83-0Erk;
	Mon, 30 Nov 2026 12:40:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0fx-00000004W7x-0pZ4
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 12:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6936443B2;
	Mon, 30 Nov 2026 12:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8301F00896;
	Mon, 30 Nov 2026 12:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042408;
	bh=gUgzBAKoYPq+rpTyjLn3APBhYtn0hWamorQuUhMirrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A+HRkOB2llkqge5m0V1JBthYFix7/3+bf28FlzCPWyc95dOJzJ22MqQcnsD9LUwfc
	 3tKwKZuMsgLUv4KUX05TXr/n9r/3qqqfrERymW/xOLCUe6nTNWeU4B4dIJnjV2MF1E
	 6wMhAjuRqtZZnv3V1QcgsDH8RA6HZkwpP53Sm/PS3GyGNmmRhHQhyiFMVLyrtoUOua
	 cgiXZiDif1vsEPHgXCBTuGq2Uojz2WVNGEyyTnX0urTqzMESzlJm74i6+gIIMGpAY5
	 eTUamHwWCZs7PLVWz9n7Vs3CCSxbSMI3FWK5sodtvOdHnXAFdJOHP1PH0TWT36DRcW
	 l+RUMbUJIL3ow==
Date: Mon, 30 Nov 2026 13:40:04 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Anand Moon <linux.amoon@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Radim =?utf-8?B?S3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>, Alex Elder <elder@riscstar.com>
Subject: Re: [PATCH v2 1/3] i2c: spacemit: Avoid sleeping during bus reset in
 atomic context
Message-ID: <aw1uf5q9qpJBRbuC@zenone.zhora.eu>
References: <20261118104935.1716-1-linux.amoon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261118104935.1716-1-linux.amoon@gmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anand,

On Wed, Nov 18, 2026 at 04:19:13PM +0530, Anand Moon wrote:
> The spacemit_i2c_conditionally_reset_bus() function uses usleep_range()
> to wait after triggering a bus reset request. However, this function can
> be invoked during atomic I2C transfers (such as power-off or restart
> handlers running in atomic notifier chains), where sleeping is illegal.
> 
> Replace the sleep operation with the driver's internal helper,
> spacemit_i2c_delay(), which conditionally uses udelay() when running in
> an atomic context, avoiding "scheduling while atomic" bugs.
> 
> Fixes: 5dd75dac1b35 ("i2c: spacemit: introduce pio for k1")
> Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> Cc: Alex Elder <elder@riscstar.com>
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> Signed-off-by: Anand Moon <linux.amoon@gmail.com>

I just took this patch 1 into i2c/i2c-fixes.

Thanks,
Andi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
