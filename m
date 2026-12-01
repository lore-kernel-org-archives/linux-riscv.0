Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8263606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 01:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdySACl1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBnwUtla
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V8jgc0ha5aJDUdk2v349i7CUjZ23qf21TcqNUiJARpI=; b=zdySACl128+0nH79orbHt4F0Cn
	Yhh4wOtWR9kpem4jBECeogq9sWzBToqBJta191oxbCG1S2FFdIqHYm7zp+uDK14aLV953QEOhy+kq
	q9ARNfxgzqHjbCLeYaIfm3HfKc/4xvmLm6apTsQ/tIb2vymLgp5wgQ7fT2zCokrhcEKVp6UwHyyRY
	K5poQXomQyjBjPfYz8niuNunPPJSzLRowa7N8F7yPh9+O30ranyJg+3/nl/mtc9MmIJYMWpkTkMgk
	LRgnfaWDtZ1qsDGyPR8CWhEJ2cdTH1A6ZRZpldB6s5120AT35BBlNsDWanwqkD94o8H9ZnPWN1lbY
	VmkaXoSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCib-00000006BY4-0N8B;
	Tue, 01 Dec 2026 01:31:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCia-00000006BXg-1DOz
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 01:31:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70AA661403;
	Tue,  1 Dec 2026 01:31:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9561F00893;
	Tue,  1 Dec 2026 01:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088699;
	bh=eThAYvstj0dQkoj9CojpiBe5lQEo/oLOgO2hti/DUjQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=MBnwUtlarUacMGD8ei1onvEFn8QFMiAajpZxfCREH72e2mINdNl/dTMNd91dNldCC
	 s+s/T160JCHjya9ek5U8QFdNIy6bV1nM7INHCqN4HZf+bzTtK05JbaEO9mZse4DIYG
	 crvm0iMsYFUrstJh4HdYmr5+Q+rQQSxWQbVp2J/Cijj5N2yY4j5HnK8xadTc3yK3I7
	 J8YZq/TC9Ksjpe6JjChZ2WbAs0TvpPnK7E6Hy4LpiaJW2dptnK6LufvQC1vmCXhtVu
	 +FIZ/a2YPJFB1jPErmRnuIUgY/SdMRgz1EmQ0AjJtlG31bOwKaDQUcRo4uqP0ky0O6
	 bwVQo2/3xAUOw==
Date: Mon, 30 Nov 2026 18:31:35 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Jun Sun <jsun@junsun.net>
cc: linux-riscv@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, linux-kernel@vger.kernel.org, 
    junyan.lin@spacemit.com
Subject: Re: [PATCH] riscv: cpufeature: remove _RO from use_hcontext for
 KVM=m
In-Reply-To: <20260609183250.41892-1-jsun@junsun.net>
Message-ID: <51dcf7fc-8121-6d46-5d45-19fe9c15f8e2@kernel.org>
References: <20260609183250.41892-1-jsun@junsun.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Tue, 9 Jun 2026, Jun Sun wrote:

> use_hcontext is in __ro_after_init but only referenced from KVM's
> __jump_table. With KVM=m, jump_label_init_ro() never sees it, so
> it is never sealed. Module load then tries to write to the RO key
> in jump_label_add_module() and oopses.

Looks like this isn't against mainline?  


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
