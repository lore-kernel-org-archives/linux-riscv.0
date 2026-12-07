Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFE9606A33F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jAVvT1gH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0wFwKXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=uhDbnrBlzcupJVupPmOlH3u7mnV3shiIDeQqvmbq6fY=; b=jAVvT1gHJ12UQthWkXQLXjRIp4
	lUzlOKVULANy59eI4L0fbgOZnKN598fK76Z7uYjna6vXmuNyF4UX5VMgXA5y8Wk494pLtrl6NXvnd
	JvhJGn+lSbRP9c57NLvAbYvMw4Eu6FBz8p7sybBOUHjbE5i1OiJf03D13XKKK8kNsjhjRJsEti1c7
	k8wnnd7vK22zqSsXEynZT5V8RQWdNTXVZC/QeMbOabL2+RqC9gwzWus+qZCofVYWlRiKX24iLtCsA
	zZz8A1BF+ytA9fJ+oI9gJ0IXIXgOgfV/5qxtQWaZE5HHkARXuWQB3mW6ATvvwFEiXEy5ieNUbLAdG
	PooD+zXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxt-00000006IZN-3kxR;
	Mon, 07 Dec 2026 15:49:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxt-00000006IZ0-1zwu
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 15:49:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C44E962283;
	Mon,  7 Dec 2026 15:49:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7371F00A12;
	Mon,  7 Dec 2026 15:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658560;
	bh=ugmTL/XJrOj3w7m+RI3UdGBqw23sjQuiPUYGPX1yX8c=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=j0wFwKXSlBSA9aqmW6789X6bOOeoSXJWOAWXHSR5NXM2alKND6ukVWK5BNxafVZ1K
	 6vpbZgHOtk/uZKlxrsBxgOMYV2qTY9QeZEQ5T/o7ofhCAKisDHu0nhnC+zOZrW8RjU
	 sm0Phl1e6eByc3/LLH+UEaAEz+CANJtF3VGbpzTPVkZI6UXGuRZ8lsTO4dbESzX70I
	 qQBFDW9i0o+YWIbm0StYmIIjhkc2oDlhNL7e/IvcNW4jffPBEWEKGlXFlWnLJ0SXqp
	 kLCFuetwL+Ow/fkd25/lj6aB9oCBeQxyU1tn9X7Ey9MsizMK4cY3SGIWQKeTfPl8pz
	 vGFG52+yzWXSg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 38324198003A;
	Mon,  7 Dec 2026 10:49:17 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:49:17 -0500
X-ME-Sender: <xms:eNUWayN5vikp4PugrdYy6IrSHhf1t9WUfXVXupdHi_PvMcnI2NVi_g>
    <xme:eNUWa6Y7dJpk1wlGf6Ic4iQyLJUI3rvxtWbkiD2zu_h8aMPE4NFVXvpvPumgOWvH3
    _RZcdjNrJ-vX11M2X5skJ6EJheo6gxBehns4X5bG8b_QLWiyOQ6VvTg>
X-ME-Proxy-Cause: dmFkZTE2a6DqUWkz6+OA/JI10iMeSMO+NgwmbEHxz2Qjp0RnV6pCMZFmF3dHCf43KZbS3T
    SKjswWa0qmNtEIfcy1icDphMFoTxXM7LIxTY4jibAKUym2dSuRaxJE33NeRJYQIJj/XaZd
    BurbvTd7V3JbGIkSUslvhyp6wb2Ev9r/Djv80c8ctQooL+lWQO7BaAEBrShEGDNtUtM9LZ
    GzTEBUUa+lmGzb102DZZS0fPw2UQF6XgwBWvjQk6gAgWwoUrBICN5Ni9Ku1XOUYIEfvfNq
    l4huhryNZjbpnxLA7OVJ90h4xsPu0RLqn5j8Wg/2+Mq4TSjmSqQHQzjpG71ZZJA6apq8ny
    yYRGeegGoQZHI4CgFnKjmiqaqbGpTqPfLU1gGwg3GNI3+DIeWWPypAfO0gD7XpZTbEVxo7
    rUK+7HCbEAAdUL8GB9d3XR1ALdTSc4NqPQfpiHMYhh+Ls/uvyAbag7WOiMST6ralGrCLc5
    P/LCAsDoa5LwiVqPWeTG9Nf9J1zM19oOANoSZQimspWASKJ1SQ8wULtUHph3iKQdFBILAP
    bQOHuZU6q4U515FHbaFoCc7xq0hYTzLqckUK/VJgEDzYLWTQFqkHG/TN8IKKGbc/CpqY4M
    Mxvl6l1WO1ZDx0nLbldo6PK+F5EiRSE9jTsS35hcT//u6yLWShnJ4oCUSpHQ
X-ME-Proxy: <xmx:fdUWa5Ffalj59k0MNL6hiyd7yIhCGMLLSownUZ9gVVoMRnbbaraDJg>
    <xmx:fdUWa5KIC97MsfZMKvqB_DnTol34E1oK20gcH0TprAaUzgn5SJEWjg>
    <xmx:fdUWa5YeXDzdX2U__EW8Be1uIjnco5B2wfgsHzRmcdxHIcKN2qC5ag>
    <xmx:fdUWa-qB48a2lVINhb6mhPxu6-uCnL6pZY95XxJtaOiJdRRIdRTiGA>
    <xmx:fdUWa5EN3qi0zniclRwIqMuEmoUX8JYQ6r7M15wIkbJo6YOTYqPa-Q6D>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E1EAAF80093; Mon,  7 Dec 2026 10:49:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 16:48:52 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Jason Gunthorpe" <jgg@nvidia.com>, "Alexandre Ghiti" <alex@ghiti.fr>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Jonathan Corbet" <corbet@lwn.net>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Justin Stitt" <justinstitt@google.com>,
 linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
 llvm@lists.linux.dev, "Mark Rutland" <mark.rutland@arm.com>,
 "Bill Wendling" <morbo@google.com>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Paul Walmsley" <pjw@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Will Deacon" <will@kernel.org>,
 "Leif Lindholm" <leif.lindholm@oss.qualcomm.com>
Cc: "Jonathan Cameron" <jonathan.cameron@oss.qualcomm.com>,
 linux-integrity@vger.kernel.org, patches@lists.linux.dev,
 =?UTF-8?Q?Piotr_Kr=C3=B3l?= <piotr.krol@3mdeb.com>,
 "Ross Philipson" <ross.philipson@gmail.com>
Message-Id: <e1175843-d73d-4fc5-9b13-42008cbefa22@app.fastmail.com>
In-Reply-To: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can be used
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jason,

(cc Leif)

On Fri, 20 Nov 2026, at 18:52, Jason Gunthorpe wrote:
> DRTM is defined over SMCs, but if the stub blindly issues an SMC the
> machine might crash. To do this safely and automatically, the stub has to
> extract the ACPI_FADT_PSCI_COMPLIANT (without HVC) from the ACPI table,
> then check with PSCI if SMCC 1.1 is supported
>
> Implement a really basic ACPI walk down to the FACP and pull it out.  Be
> strict about parsing the ACPI. Put it in the drtm file for now as it is
> the only expected user.
>

This is fine as proof of concept code, but not for production.

We shouldn't have to parse ACPI tables to find out something that the firmware
should be able to tell us directly. If no protocol exists today that can help
here, we should define it and make it mandatory for systems that support DRTM.


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
