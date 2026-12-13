Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761C606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 15:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WptH8RgT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMwivaaR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t+ln9psQW4aNZBftaoQ9OWfC/y0Bk+wj4W4yAskAKAs=; b=WptH8RgTxeNzzZMJXp9lBnCAQp
	46KwkMW85SEKvBLa5xwyAJ5m3tL6Im19SDG31VkVUcCeA2iNufQTRCtZuqNTv0qNOqC6d8k2cmMWw
	p2PyzHcT8IGwLDNBkbMJ6goUa0BwocYDibNo4tJuhdx87IgyQ6EnTx1oGzk9R8VtIF/ezO+IL9yIs
	rC4c0DWx+iRHEvTdRyLMcNHYbfUhrFCX4q+1H7sQB8jXdGpcrkDhLGZByA68vy3qf4zOJV98ufVm2
	u0YPV7cVgQ1g3xQYLLOcpCvZjPSnPg74GbbmrvK4oBz9gQlMGlXFO8Cm+vqRlAn/vXu2tO0o/K92S
	pBB9mxaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcla2-00000005Ezw-2u3w;
	Sun, 13 Dec 2026 15:33:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclZz-00000005Ez2-0Qn1;
	Sun, 13 Dec 2026 15:33:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90645611A5;
	Sun, 13 Dec 2026 15:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F531F01562;
	Sun, 13 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176016;
	bh=mIegH19pVshOd6K/t7pPwXPd+OrmCJGlddFg1XEBDGg=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=mMwivaaRCs0PDPAZUzXJuuDfp10vw1egeNZMsHLNNB1c1X/8qP+lVhSVyahBOSLin
	 ZM07BoQpRaqUr3OBo08Plgy603zL6IxjmUFDKzO4KytrELvihV7TurNwTVBpUHX52U
	 vz8uVk45EacrxsIH6KEjpZlVrm/3wnunwpNpjSkaYfIEc6EAWf50bGo1dP2z7gurHz
	 q3mKG4E+rWv6z8An3wKdiuS1jdmeHvtXEYlhAgUASDkEVdE3EPnbSL5w7WSXiR1giI
	 hIZjHKNhuhW+VlFRKfyY7xvZHKOwE+tJykniRwiNozXYmh9SAFQUqO9MZtB8xs26xe
	 RaTZJsm8DIWmg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sun, 13 Dec 2026 10:33:33 -0500
Message-Id: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>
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

On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been part
>> > of the series) this looks dangerous enough to not be exported globally.
>> 
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

As David said, dropping this export from this selftest series and 
landing it together with users vfio-pci or iommufd makes sense to me.

On the security model, however, exporting these symbols does not weaken 
the kernel in any way, symbol export visibility is not a security 
boundary:

1. In kexec (with or without Live Update), there is a chain of trust 
where the outgoing kernel acts as the bootloader for the next kernel. 
Once malicious code is running in ring 0 of the outgoing kernel, it can 
already subvert the next kernel directly. For example, by tampering with 
the image loaded via kexec_load()/kexec_file_load() regardless of 
whether LUO symbols are exported. Keeping untrusted modules out must be 
enforced at module-load time (module signing / lockdown), not via symbol 
exports.

2. Registering a LUO file handler does not allow a module to 
persist itself or arbitrary state across kexec. LUO does 
not preserve or load kernel modules; it only passes serialized state for 
specific file descriptors when a process holding a LUO session fd 
explicitly requests preservation, where only a privileged agent with 
access to /dev/liveupdate can create sessions and decide which processes 
to delegate a session fd to. On the incoming kernel, 
nothing is restored unless the new kernel independently loads a handler 
for the matching compatible string and userspace explicitly retrieves 
the session and its file descriptors.

Buttom line: don't load untrusted code into ring 0.

-- 
Pasha

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
