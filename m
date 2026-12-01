Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33B3606A325
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 00:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6AXlEvC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUbWJzI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n9wSGOmY75Y37Cn5JfMDP14PsX33668v+5FIEXSyeG0=; b=I6AXlEvCePFgdT+bw0EsNOhOVj
	mZtIsAH4wYcs93QpQIC5s95GSh/06qNMTHfdVy9jUKNq0ITPuPw8Rz6eyY8Ij2tgx5R2s7vxRaRH4
	XaUSBA3j0ze14jkJqorFRC3oB6ttXczaMg/5ZBswFKtHQmVtBGlQGV5MdeJFy4RziqzmGY7q+aBUb
	nG9Yyb0dB+7rvgqxTo5Sq0YrIK9BjFK3NqjA87VpT4S7gm7zqmlrIj6BAi18phuCbsfy0BKvZ87K/
	8ZiNmfk1CwJcaFBIYKYFXlDF3pqxUmIDsTq/bbqDqEYfWr7L38UHA1t2/Mz6GNoe7Ito967FZQWca
	wehrvT8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBeJ-000000067F1-1xMa;
	Tue, 01 Dec 2026 00:23:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBeI-000000067Ej-1Y3O
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 00:23:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E728402B8;
	Tue,  1 Dec 2026 00:23:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C712D1F000C1;
	Tue,  1 Dec 2026 00:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796084590;
	bh=lwMA8o/Ai6TT1/89GL/lXHqp4IMO2rc0XZOmCVIGNJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MUbWJzI/FiTJ3570ShbQCy1Y8nKu0jEO3rxSr7pmTdHYGTU0Lr6e40s392P9XQgcq
	 AXXrMQacKP6itYug3HBWvy3Dkcm2Mr3EEx4RY72UBUw7gdAkNnAhBrdTsyNMLqUKAd
	 6zPFEXuK+qmJ8bbDdP3jZu03y0rZWUiqASpSmJyJCYwocnYhxzBxE0YHY19SODrtcK
	 ZVwHeSRazwP+qTACgB2YI1EI+J3iaV8pqjwjziRzg6oy9/YK0IeQHIoXEVVVwrqOie
	 2c9arTx98MfbjJ/MClRqpaxd58IAj0PKez9anUoe0fxIsOuACgFOCqaqU7SzAc4PG0
	 KqhfMRMQKEuQg==
Date: Mon, 30 Nov 2026 16:23:08 -0800
From: Drew Fustini <fustini@kernel.org>
To: Thomas Gerner <thomas.gerner@muenchen-mail.de>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/2] riscv: dts: thead: Bluetooth: Enable bt on
 BeagleV-Ahead
Message-ID: <aw4TbNLItFte46sC@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <20261130152100.164892-3-thomas.gerner@muenchen-mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130152100.164892-3-thomas.gerner@muenchen-mail.de>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:20:51PM +0100, Thomas Gerner wrote:
> On the BeagleV-Ahead the bluetooth module of the Ampak AP6203BM is
> identified by the btbcm driver as BCM4362A2. The module is connected by
> UART4, several gpio pins and an I2S interface. The I2S is not yet
> used as there is no driver. It may be added in a later patch.
> 
> Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
> ---
> Changes in v3:
>  - fix some spaces and tabs found by checkpatch
>  - As suggested by Drew Fustini use regulator names from the board schema
>  - Use regulator properties which fits to the board schema
> 
> Changes in v2:
>  - use default pinctrl definition for bluetooth in and out pins
> 
>  .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)

Reviewed-by: Drew Fustini <fustini@kernel.org>

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
