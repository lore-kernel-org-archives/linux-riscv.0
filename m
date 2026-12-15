Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725A0606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 23:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdYHh4oh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGl8BRdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KJJHEDXEOLM4fldk1tscLQsISjWr0trp0edgXTGYM9w=; b=MdYHh4ohzzlRU0vCoFl/7T0rO2
	OSG8VCfgBQFjMQ37dyc0fEOjbUY7kqa908uJcke2AAskOzzRJATGf+Dh0JcOb5RougDA6wTOAOZm4
	TCuHRGR/jcpLlAWYpCQyZTCkio5+54/dU2cNY+iWyhKU9RPVS1YroRuotDrn8S1gH7lNTFEYlK+Eb
	6/1DoXCOBz8gN3oydTTgG2Z7a6CQiQ+d8gVAd1Ptmku+gDU84qmXZiq5WnHinaVCMpxfzmDuBucmr
	3AVdG+alro/+mNVNt2ucxgDGrpOmYw3oYGt9NFk7KG2teqJRqVZ8YsMMs6kUR4lujmS5JyVKjI2pj
	azu1DBGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQt-0000000Bs2l-0Dz6;
	Tue, 15 Dec 2026 23:59:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcQp-0000000Bs1z-44Eg
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 23:59:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6866441AC6;
	Tue, 15 Dec 2026 23:59:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B630E1F01566;
	Tue, 15 Dec 2026 23:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379183;
	bh=gKXBobjFot1LO0LcofW0YT+Ypke5oDiA0G/Dwb5O6RY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oGl8BRdovmsPxgEKz3onS3FaqvAqLAQKcAx/2yY768Ov2sLU0UgWR4ZGCIm6zICv/
	 pGR/uE6wceJMF9JZL50ikshDOa9HlYQuVIjZwdtDCSiG0XCt1IpsvA1NVgM1Mtf+nt
	 v2pNJiv6uFKNA8UwDzRf7PmGLehx9XNdZyVmhlNRXxPIwWRtiCGPsNeEYI1oBcon5P
	 xKkOi/cnm3mdVhuzwP05M5nP63YWPEAHFzXZ6EZUUHuBiTTqGTwue/TTynmOFEgbSI
	 JJSg4rXXkv2fELASTqV2X8d2XRKiRgyiI4Sb5okM+1soMeAQV4wtskthEae96vWqGj
	 Gqq6LIsGU94Ww==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917280.3358903.874349470694858049.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=659; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=igyvdwiAC3HuKwwaGGPGIzp5QA9KXqxAnni5OsJO+pc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRqu9QwNH8ngJ5P6Pd/BF5JjEAeQqamK4b35
 xgZCsJJ5wSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3hZ0EADH0gq/BBjyygGRRPeebwZzjn/BuHPKAIfk4ZmOFEPTlUbCjwQgmTJyYDDXTXG3bpAEBqI
 oneEyB+Hben4kDtp+ypl+FW0DSj3uu5MAfcvDuzNiLSfXpHpCHeGADiS/oeUitua/dIviWwsyaQ
 Z6Jjl40SI9GmaO7b50zi8bE8qL3vWZpMB1571vXJT90rxos/3mWayLPnTYcOTfO8dE5b0YOrDht
 rd2w0jB4cberhcN4BMuO2738kEpBf3VASvcXpOf5zDvpUax6IZ4wLt0tgScYKyV8RRlLHDWqZnr
 sKwlAVWEbFPFg8P2Y5B3oUxVWNwm7+mLnhrLqgZV9R7gP2OCGGmerFHcMPcxQAiFeOXcHP0awZD
 lYtTvUDu5uyjoDN0j8NjD9dLGlhVdyeCSSaKcqxZR6bBvsfLhM5/rO9N+J+/IrExPzeLrNRIZbP
 XkOReoiFhALdr8MUx/deoEavqUFlskbJR8wooqTscE+dwLzKL3xaQpkzwkvPi67Sb7/WUaR4Ic6
 jpijOIKXjfuyB5ItBpiipwtba9OdE0q8RV4qL9CRsv0ysWGRaftWC6T04WbGPzWsDqeu/RsIlr2
 UB54aL8WenZIWoeo22zJr0f8xMewSu/YSJdiFQYlWGwpaLh9zZjX6r4+ZSiEfqSg9fBldCBTFKC
 HZ8Jy0jcMTHKG0A==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 18:29:23 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
