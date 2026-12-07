Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F61F60A381F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hr04TQAG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMtzTrLP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mUr81/1MXO/aMZ5IkHtasn70Dv5f7NRgG8ysugIQnD0=; b=hr04TQAGFQKNaXwCoPFuWDSoF+
	9iJzUlMTTV7svy2zoII+EHB4hRn5+XssokSXRSFEvjBqBnfscM9483F3yHn9+36vfgkDBcc4TLnRI
	Zmi2Ayh5KiQAtORRZYyu7gz2wteu841YzltexUkRhw9r4rVP7kkDNekar12y3oBRkIK9/sfDnkfnz
	7dccCCERySA7s7asTjeYMP+NTirw9YmhmyzjxGiDx1ux5deZA41PutD3kKX+QssV+jrlrbo96JrSN
	RJxBzylAWy8jhe5/9I9gI5WvVl/MtmuR9NOOfIOfK3lPJn0BUpNUyNt2Z4prTz9d+A/Uz1J8s9JjV
	u2TSHPTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPl-00000006suL-0FRT;
	Mon, 07 Dec 2026 18:26:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPg-00000006sqo-1B3O
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7FD9262391;
	Mon,  7 Dec 2026 18:26:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7DA1F00A1D;
	Mon,  7 Dec 2026 18:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667971;
	bh=JBOo/3wEWNLPRpxqYy3AsVI8L/riP+ITPWEYXxhkU48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cMtzTrLP1fYCnmLF33CB64idBoeDy8GLTjBn/fdAelb750AdDv360bUUUZvwoUmUV
	 3b+cBirtqAA6Z+ow4T/mCzDQbRDo3jRGl35nITjmdUs7f1MV8pvc4zDbTZy4SsOsWr
	 UDVSz6PEP3r6cJXFnxSPnn51nIYIHWfWERm57F1H6bqnmTqQ6R5vXOlgkSMtNfPt8Y
	 hS8G5ZgyackBJxZm+Ni4B3RmNhA9oEOLD0s3teEzzgtNcs6JleRDWoLYLx7wvkITdU
	 xH6DdBvYmIz04hKCM6yuU1RuMg4DJNCcyYuKHHs+JqW4+hGIAdu9996meqCFfFfhkj
	 Hxu+SjTcyIjog==
Date: Mon, 7 Dec 2026 10:26:09 -0800
From: Drew Fustini <fustini@kernel.org>
To: luiz.dentz@gmail.com
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <axb6QRZYa_D93MUA@thelio>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:10:05PM +0000, patchwork-bot+bluetooth@kernel.org wrote:
> Hello:
> 
> This series was applied to bluetooth/bluetooth-next.git (master)
> by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> 
> On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> > The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> > and bluetooth. Wifi is already enabled for this board. The bluetooth
> > module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> > interface is currently not used because of missing I2S drivers for the
> > SOC and may be added with a later patch.
> > 
> > This patch set enables bluetooth.
> > 
> > [...]
> 
> Here is the summary with links:
>   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
>     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
>   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
>     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

Hi Luiz, I would normally take the dts through thead-dt-for-next once I
see the driver applied. Mark resolved in linux-next for now [1], but I
think there will be a conflict when Linus handles the net and soc tree
pull requests.

Do you want to drop patch 2/2?

I could fix it up and apply it to thead-dt-for-next. If next is clean,
then I could send a new pull request to the soc tree.

Thanks,
Drew

[1] https://lore.kernel.org/lkml/axbH-EbikAWVQaf5@sirena.org.uk/

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
