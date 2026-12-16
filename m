Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25848606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sA06XZUv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGYxrSn+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fai34jswMPpWtk5sBKEem6PcFk7OLm1Gh1GMVa9kBNo=; b=sA06XZUvwbJwgDDMstbYMtl2XM
	IgGcRVt2UH19hLC3xEJ0UQxXMnjJXTAGcKImkTg2tV2ZequtFnFJyCylCrdYt1mGJ3JJlCYEnf7ov
	FelFx0/SPg2BoLU7bkzD24y2Xwi5dORohEws7Oiu/tZQ/46gqTRdjJtry/e0dLhZQyc6KRXkBAFsg
	9mfbS9z7/JqCo5BO2mbhUzeG4gGl5q/FUGtTb39C1mmN36/1LeAosNJ4jGfx7scczgMsrVSb4kF+e
	dCdHOuaC9Do9BRtMc4aUJbJKSTjmzJ+8sTPC0cSm7vash36CrKVtIsrd9MTbeMbqTa+G6gWTZJxkM
	0L8DitmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdofP-0000000DngC-0BkL;
	Wed, 16 Dec 2026 13:03:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdofN-0000000Dng5-1PBU
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:03:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2E0542DEC;
	Wed, 16 Dec 2026 13:03:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7CB1F00936;
	Wed, 16 Dec 2026 13:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426212;
	bh=Et4/yrYmPaynFyrX8ZUuNpgR/X39kcMSyPkTkblDQGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGYxrSn+PplneoISTvpRVWYzGbhI4fnyi7zI+IXz/uFf+HhFme8Hfhhax6kuumKkx
	 QlI/WSpXH56ter3wt3KB1LIiMZCDbyC8x7HI691j9rOPHp8sj9dsRt12Vjk42dciB+
	 9RkJzhSOV4KBlPtnhW2U10htCYFZjMyle9w+P/Ms=
Date: Wed, 16 Dec 2026 13:49:12 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, jirislaby@kernel.org,
	dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <2026121620-gallery-stoppage-0cf0@gregkh>
References: <20261216120825.1396323-1-evers_chen@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216120825.1396323-1-evers_chen@163.com>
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
> Hi KGDB and serial maintainers,
> 
> I see intermittent GDB connection failures on unmodified Linux
> 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
> kgdboc. With nokgdbroundup, the outcome appears to depend on which
> CPU handles the UART interrupt relative to the CPU entering KGDB.

Has this ever worked?  Sharing a tty is generally never a good idea, and
usually never works.

thanks,

greg k-h

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
