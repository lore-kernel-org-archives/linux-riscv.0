Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E949606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 00:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OLMpNyLW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpw/r1WP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SQKsD4NWrolPFenSwY7TqL009w8BPuT0SJTG6+cuTYQ=; b=OLMpNyLWZrgkBUO94k40u2An8n
	crurmIElkEMGExT65zgYjMTDDFNJ7svkOvUN0Nq6o/FzU3JiC1+1YMz+RHgtThkV+OExPc22dMlvQ
	hgeCUm79h+jnsXY2JwAoBclWv/i2G8aSGNWTPPvaPXnAuvr9tuE/lAT312/Fd9tX/gQb+pjg8TVKU
	jmrzQR7mD4JVFSCmZg55jh133nyCAOrZkxCLMSzgGrG65xaW/+aBzTtXZPxIxKr7YTqwPZ8p7rGVf
	6RanR+TidtnYH8etGEU9QDcikXV+eCB46NJhXHWa+dduj1Pl7Vd+Ov3akWCt4nwNG5kHj5gD3MOqO
	0WQQqrcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBd6-0000000671k-0wNM;
	Tue, 01 Dec 2026 00:21:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBd4-0000000671V-3FJB
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 00:21:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BEFB601F6;
	Tue,  1 Dec 2026 00:21:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79681F00893;
	Tue,  1 Dec 2026 00:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796084513;
	bh=6IvhqM+HPHp+1sUHvJy09JKjtjBbeT/nlKZvMhEjcts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bpw/r1WPAnjnf3XL3TmaLgaGenentRnkuy5lfwl9xJjBEK3TkxnQP7qPDKkmn9BSS
	 7lK46J8W+IWJuLMC4YGPYUnFMesFaBdk2/nN71kpSkvBcdmtBeIKkWyg8+95Z8Zo80
	 3nhiq2tT5jm8nHFNl7Iw2ekL9IrpFFHf+h2ju0VK+rqu389u3N4Ogijdpdz+6bZxYi
	 fSgEmaJ1jziGSjiMCF3fQGOoFVSoKLM5X9kwm2oywPSbd3EHxbSzg+DaALRGaUlQgh
	 eVLEA7ZNm8QzCu0CslXtobL37bIN8rKXfXQW2TD8NEO0+XvYf2zz2RTK4ImmcuSY0J
	 TOyHWqQNcq8wQ==
Date: Mon, 30 Nov 2026 16:21:52 -0800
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
Subject: Re: [PATCH v3 1/2] Bluetooth: btbcm: disable read tx power for
 BeagleV-Ahead
Message-ID: <aw4TINeydTOvlf+/@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130152100.164892-2-thomas.gerner@muenchen-mail.de>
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

On Mon, Nov 30, 2026 at 04:20:50PM +0100, Thomas Gerner wrote:
> The bluetooth module of the Ampak AP6203BM is identified by the btbcm
> driver as BCM4362A2.
> 
> Without this patch the hci driver prints this message:
> 
> Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
> Bluetooth: hci0: Opcode 0x204b failed: -38
> 
> To getbluetooth working it is necessary to disable reading of LE tx
> power on the BeagleV-Ahead board similar as for several other devices.
> 
> Signed-off-by: Thomas Gerner <thomas.gerner@muenchen-mail.de>
> ---
> Changes in v3:
>  - As suggested by Drew Fustini use of_machine_compatible_match() for testing
> 
> No changes in v2
> 
>  drivers/bluetooth/btbcm.c | 9 +++++++++
>  1 file changed, 9 insertions(+)

Reviewed-by: Drew Fustini <fustini@kernel.org>

Marcel / Luiz: do you have any comments on this patch?

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
