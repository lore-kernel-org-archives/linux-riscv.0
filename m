Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB13606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 15:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Vyfp4sm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIiMftK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DxV5xb9m5oZDBcdCRzFd3R+iPEI0bnU0Hn6XLCQ+euY=; b=3Vyfp4smDQ9X9zhZVBSrO/5g3n
	Lvd18G7mrVv8EqdC7Q2iEXcKkvWEb/0T+Tw2V0rV46r3FY3SJ2ZbNtG9zPG/WAlG2bZMUPhG4ao/V
	bBWhbhTTqZv0rlFAjU0IcH9meKhuOHt0HQ7xNCm6IWr132SWDBADgZEEUS0kR077LnW1/0LZRPYJ9
	KdgLjBiWEWsCn15uk/lBvVtmjVu/GHjzeA8qhisxDDjVMlWUuEmKiNPkUabFT53Oq54g5eax9d7tt
	eizFHF8xSQCTNhPqxs5cXuNzYMPCysyxu444pS4nBfhCM4mudxBnzGsNNKYmV3a5UkeT59AwZHuRt
	sFWbiDKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY35E-000000050Ls-3Yab;
	Mon, 30 Nov 2026 15:14:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY35D-000000050L8-0wTL
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 15:14:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 939E14352A;
	Mon, 30 Nov 2026 15:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 948EA1F00899;
	Mon, 30 Nov 2026 15:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051662;
	bh=GN/rE9l2TUo5KeQbQd+r0Yzh07y7GKadxAB5E+bCezw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fJIiMftKVrz/8NbE5pRElq/J0UDWdv8+UoaxdjvehZVwUx2qHxYkaWBkCiXhkil74
	 bUESexaGv8215cifKcO6bK0Igpb/5h6OMSpmP1qQL2h3jqHujBPMYHSbuJbXvTFnH8
	 IPWamFXD667j4/ncVIXPfOMR5LO7K5qmrby6Pb3owOsY9kPIRlMQHVHRsH+WUB4O/e
	 8t+ErgcYODN5D23J+Pi62Jl7iz0WrlNCqzhxkUYcGvQ2BjwQwnz1Bp/1FX1B0fCWWC
	 D0zo+u+FLRqibfdO2G3EF/+lvcp1lJHeO30M8SDhgMRBoSr6jDMs057V3ev8dzvrkz
	 lXTueSU9KtAwg==
Date: Mon, 30 Nov 2026 16:14:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: linusw@kernel.org, pjw@kernel.org, samuel.holland@sifive.com, 
	maz@kernel.org, atish.patra@linux.dev, wesley@sifive.com, yash.shah@sifive.com, 
	kamlakant.patel@broadcom.com, linux-gpio@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 1/2] gpio: sifive: Unregister the GPIO chip on unbind
Message-ID: <gscwqts5uy3c3bnlldswsqsdyilaeekw7gxqal3fnr6m4upt7x@dryosljaxhxo>
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
 <20261128110229.875394-2-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261128110229.875394-2-202300460064@mail.sdu.edu.cn>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 07:02:28PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SiFive driver registers a GPIO chip embedded in managed storage.
> The chip remains registered when the driver unbinds and that storage
> is released.
> 
> Use devm_gpiochip_add_data() to unregister the chip on unbind.
> 
> This issue was found by our static analysis tool under development.
>

Please stop adding this line to your commit message, I keep having to
remove them manually.

Bart

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
