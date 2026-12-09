Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D103B606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLrQ4du9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQTzyvTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cq3Mn8kUHICIRMNe0pP4ZxNVSdIlWSvNOIYb7zU7Tl0=; b=vLrQ4du99u7Rjnf9pXOAwDd8AF
	dPseNyuW//wna0YJK4bLzD+WUqS0F1L1d8yqsU7nqdUEAWY+iJ5S3sB07qzVugGU7CK7Om0TJNAPN
	2gT6RORhu3AUQ85YHeuehEeC9zc5CO5CEgkxUDm7h7QpOezdsqfMXnZj5DngJX6yOs9yul2vQwJr/
	Xjqo1XTgSdDQr4VqfsDLWULjjGUo9AeDwrJLVU6ncu7yey1N5Mo8Vrdlh6jmJnCUL57Fs3OrSei/+
	b87mlj+Z1z8Ewosv+Yd0sTckw21fMFTK90SmTIFaBdayCZOtyTLS+1b7S93rs2Gb/O/w2dV8WVi07
	I615EGWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBLZ-0000000Azfx-3ra3;
	Wed, 09 Dec 2026 06:40:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBLU-0000000Azey-0jCT
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:40:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B792B404A4;
	Wed,  9 Dec 2026 06:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3221F00936;
	Wed,  9 Dec 2026 06:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798407;
	bh=4ebHgTDUaQeE+cxkSKXvcfyQxsk2c0xYl0Qq+bkfCOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hQTzyvTeN+bRTXnnhxRG57Pf7u9jR8JgAjLvpm7lZJ8WJbM7IOjzf9vIulL0Gs8jA
	 UMOJRgTZhnXDL6n0t/KUIW5D55xebj9RWAug213fPnL6w9MjuuRJWTB5MMIuoMnu78
	 AlXEi2BwQWizgBHlK0g5z/z5JOvH1YI9coG4UWIAt4E1iigpUOoOtCELmM4D7Vgl0p
	 fWa34QJsrp3r6a3mkltLWwp8pA5/qDFnfJuKuhO4rOOOAwLCkbxEluGr3YsFl6bLxI
	 2/wv/jeg0Jmhs05aO7fA6Uf6YaSTsOhFZJPJZhek0w1+CGJWVVUxDLunSLMkr6OVzD
	 er18MZlI/cCVg==
Date: Tue, 8 Dec 2026 22:40:06 -0800
From: Drew Fustini <fustini@kernel.org>
To: patchwork-bot+bluetooth@kernel.org, marcel@holtmann.org,
	luiz.dentz@gmail.com, luiz.von.dentz@intel.com
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <axj3xgZRUx3vhqSJ@x1gen8.tail89d63.ts.net>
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

Please drop the dts patch as I should take it through thead-dt-for-next
to avoid merge conflicts.

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
