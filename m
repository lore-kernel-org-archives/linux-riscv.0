Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90B3606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 05:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+0EdeiF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ojLOo1v3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4WXui22XI/AiQ6iG2HJtOzDYXmtFqSHvscpH6oe73Mk=; b=e+0EdeiFOSsgvNShT30+1imYev
	8End3ULpyWh8j6O8Ol3BBz3FLtQPnvezOmxBds615pzkclD6+nuyBriQA/xBzBVZPzYJvuvxhUJkR
	zZVrwUrZZn+rsAI4JPn3HoD+2jArzqEBduMHMlMCUGu/aqPUHd1E39h1R0TyQ8O4Pdca+u6ZUcwma
	BQlT+4SIGdVP6E0YXZlmxJo2m/s30pj7ESHhiEfwmlBpZKlccCM98Apnq0udGukdiH5MvjbP8CX++
	/2WVu7q/nzCu2xtUY82G6zgClEyfOHMz8E/wNnTAYKldeU8FfEV0GyaNW7MdlhpTeAFH4M9wH9joU
	jpBie4rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQuR-00000001Fz2-3rYO;
	Fri, 18 Dec 2026 05:53:40 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQuO-00000001FyZ-1o6X
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 05:53:37 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f048bc09d7so45025ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 21:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573215; x=1798178015; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=ojLOo1v3wrCC+VKDmgUDlipAaU4C2PjNsaieYlu4GdShujPWh1avw4yutgQYWXH13v
         Z5zrFfI+XYhM7mf1m5J8B32cwUerFleHgh6ft3S5TGc3ZjC/CIZrCfLQhWcnfST138JA
         Lmns797WGiTM3fYdr/DKhnv5WJl8hn1S7jyuLGCTAv2OrFjQGo4itYcLfKoatFI8jwvd
         X9X5qDfNyQmCGaADHPXhZF1GgYLnkXQQsYGfN9UzHW0koiPm+fKagqlxq35AJC02V382
         4S4+D3FOr6JbJUyyLZ6wV+4fnPzJaRxCl1q5jR49miNg3JvnxUb5+QuntKKQgAG88ZjL
         213w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573215; x=1798178015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=RzaS7PEwojZos6SQpM4Qu+jpV17yI6dbdo8CDrRkjpU2EgwlAmyb8KoGovDiJ8N/OX
         l+o7cUm10qQRlEdhnYPiT/+uNBlHLazbSCg1RqyOC+4plYu0rIcP9h1FJHaN1Eq3NLfb
         OPkOjos/N86RwdhP3cdxGZQg2fpQNLFZNXLQLey+1AhxXwLfYFA7Qu5ER/ONPLTc1q4A
         zxDRzAaeQUfw1ShbD1CitwJB62dVBwo9OmgGt46Ue1ws+A7NMDE+nqLUXZBrpLGUYr/T
         iDKagFWsb0l+bJrquyLZ1smRyG/wfyTZZ8VYPO3A6ePkEsYbiKz3fm5xpWdQsHgoMXth
         q6Iw==
X-Forwarded-Encrypted: i=1; AL+hErEDu4cCYkhcu45MlOTmzdq6+Fe8s4q69a29RXncLeoAvX3WqixbESaJMaQcB5hk/5/8f4Ubb4IDTbDJoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+eCvqwVt4sCgPMWOAwFt2hEIbUi8gBHRatqqRSRcM3tZdNt6Q
	mFEoYvdL0rVcxcWXfIddryH/6reu1qVUKiUD6Ybnqfr4v/TfHQfycC47MqRgmzWCfw==
X-Gm-Gg: AZFdTZeF/5XQNQyhkMtN6FvZmjd5bdjvz+NanQz6434DES5YpDefVTW/KCMNtVoaVuh
	/8CaQP5y6q15eO3AKq9Mu+sNFl5e3qrUfs1oou6GfVhwp9hBnBaZ8uu5wJ5t8lQ6RUcqtIUbg2Y
	qPfmqf1wn0RtIC8wNSbJufQlebb4ti3GCZtOUjSpgH7FoAlIks1H04/0LKsQNLeZrTeoI5Hw+U8
	JBajg7khp6GvM/eIAsE8MS1k5h0gvqEIHp1HZq64EwGCgd5Za/Z/UrFd5qgrpVkZH89AxuUILWA
	gw97aUxzCWrxq//IpE0SCj8J6ARlk/9r0pcU1IdgLYCx1d1tWn6QyNL/+b0efwozoQ9j03GC3z+
	8gvqFmqDT+17wlPHjWquJgDlqYctaF9jg6+PnSHexeiCEL78+TtCviBdJ/a18Eljb4qbcKRmKO0
	szM8eNDu/oxAW7x1V1jifuyErTnMqdc/yOkhLJX18Ysd2XkAGX8pZiuUnLxOUKdvIpGFECjupUC
	xj8BCV9ff6RidfEUS7q8gCXA2hYbMgoOWnof97cAIZhFOv8jIwb/2H70YmaD3lSI9liw1dxP47u
	1FTnTahY2l2deo3iGSVakOiB3+sdISySS/EmTb7u3632fry4IOw0Op5mWqxJvJuRkjNHtj5d8v8
	zW6WAZJCqPjF6
X-Received: by 2002:a17:903:b4c:b0:2d5:db38:8010 with SMTP id d9443c01a7336-2f568a30fa7mr1542205ad.15.1797573214734;
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22caada09sm667968b3a.55.2026.12.17.21.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Date: Fri, 18 Dec 2026 05:53:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
Message-ID: <ayTKVmUhmP7lIQ-y@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215336_505294_3918734B 
X-CRM114-Status: GOOD (  12.32  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:24PM +0000, David Matlack wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

with -ffreestanding in patch 4

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
