Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3BF606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HO9VmVOo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfEUlB3g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/9U0d0sWKjwUF0dVbOZgidbyw6Il8iuXVIfpUfl9bOk=; b=HO9VmVOou+FugEzNVd1rWmW8Dh
	bLOb0XuY4jMsZvnYB4zbjOrWv640Pf3dkcHEmkFokfYEhkqT9IYw7/qfW2hNF/4KXOLlrgXnYDg7h
	pfGMseWnvgCBYrnlPfLFXjiC7QQe3QyVeew6RxU96sL7dd7uRHohrcR1JRaLuK23zSgEQRBML4bMc
	SA9Unm01RTWYhvLeWJnxW1AKow6RCkC3n6CSL2wyNrnKLuZcYv7NIsB5a7ivxckWK+2dSU4Z7Lj8/
	VYMBhcz/veCJkbU3/+q/J47II4vCY1zqVKDuXy+hkvSHJXgMPgfOHxBcTh9KttMg5BRAVfwW2Fufc
	zuTczS/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb4G-0000000A6Vy-48pt;
	Wed, 02 Dec 2026 03:31:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb4F-0000000A6Vq-1jOP
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:31:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D775843B10;
	Wed,  2 Dec 2026 03:31:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25C51F00899;
	Wed,  2 Dec 2026 03:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182290;
	bh=kxYIxocHWdpw+0WxZz3sC2XJDKTces2PMpLzcIglGqU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JfEUlB3g6mReU24lNzd+Q4xawQii5yTfYey4825xS7hTX/M4jlgMe93O5QKucWNTw
	 gfVYkLc02brBbhiiAhf0s25f4HZikiPb3CNdw3o82JFTpOSrek03D1Z+w2xS7n3Spm
	 iZqQmAarCsncMiyvWUsN26aWmRiL/V1cLpGg4Q3JVrGUod53UQAkz7B4L7cI4hbuAH
	 MafOLY3QYafnswvH632JK1ufSB7x77hll+T+ij6oLw1t+dLKbi4VuVRzjSzdi8p7Xz
	 flHOpd16OqAHMFiCwVhYXyr8cpDkTiQe9zAVisa54tYWmZAesuu4c38h+XRmIeSJ4u
	 9JCBqaBL2OBIQ==
Date: Tue, 1 Dec 2026 20:31:28 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: lv.yating@zte.com.cn
cc: conor@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, corbet@lwn.net, 
    skhan@linuxfoundation.org, rdunlap@infradead.org, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    liu.qingtao2@zte.com.cn, he.yilin@zte.com.cn, ye.zhihao1@zte.com.cn, 
    zhang.cheng35@zte.com.cn, hu.shengming@zte.com.cn, 
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] riscv: hwprobe: Add LeapRise vendor extension?
 framework support
In-Reply-To: <20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn>
Message-ID: <32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org>
References: 20261120145117988UPrFJYA461pgTds3xOCwH@zte.com.cn,20261120150437672HnkUOWm6mhr5u-3Ha2pJQ@zte.com.cn,20261120-various-achiness-6c942b0c4803@spud <20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn>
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

On Sat, 21 Nov 2026, lv.yating@zte.com.cn wrote:

> Thanks for the clear explanation.  I'll drop patch 2 due to lack of
> real use case for the extension framework.
> 
> May I ask whether patch 1 (LEAPRISE_VENDOR_ID) can still be
> considered on its own? 

Seems like we might as well wait until something actually uses it?  


- Paul

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
