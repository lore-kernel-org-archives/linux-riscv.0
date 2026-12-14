Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FE8606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KPfFofl2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxQ097lL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HDQQ4wd6S5nMgpzQEu5rBy/3i6eSvrGygQYL7Cjs9H0=; b=KPfFofl2VC0yZyF2/KaKvEjoZA
	51Z2+YZKMf4H7uC+Y03vNSfHw9CY8q318/C4pR3p2hepqAiDcQjhWCzENOvf4fmfV7u/PRbP9Io7s
	203EiVUrRMAXSpnuT7koiGcpx26FbuldbzF5sHMFs2mdDQDV8e8FcRGV/9vb6AIGQ3YbeZj2QqvdQ
	lTRMk0a6NBQVoqsMwHT9tck/N0UeGqD9+8fFhxuueC2U9/zA2rgie5UeXz9D4Wr8xNkOzh/Fi3Tl/
	ZnRkUNuGYlflKeZEHTsqPrAdAOLhiaPLtfN6kCtwdSNGMyvKZKtAsIUsDbY9h/LwLUr5lmACSgc+G
	w6uUmRdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEi4-000000094z7-3Gum;
	Mon, 14 Dec 2026 22:39:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEi3-000000094z1-0xn0
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 22:39:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74F4360EE7;
	Mon, 14 Dec 2026 22:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0EED1F00936;
	Mon, 14 Dec 2026 22:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287994;
	bh=NZFyfJg9AFH70uBXgVPmEDU5DjgTRh2R25jXeYX4eRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WxQ097lLr4kgHTykquHWySDhzdbh0GQVX42HTRUpa4dslk/w5YddcPKRboZ6do6WX
	 Cg0yGFm+uUYPqDBNQf4kRxVVbrmdWJoHliEW9Zn6/5yCbZp4etDOYvM0r7fOpTq1nB
	 tOMqGdr3ufwFtjBxKP/IINaoWO5BWkcGlzXTk0kLP9UURw5aWHxjbhNRHpggPphU54
	 vtenjwugNccfJf6PSWo71WFoWowhN0X/+iPo+B0DmHw+3ekeOjAPgC67Kw5wYCie+T
	 oe63I4Xt6o4uadH5DvYjAxmaRYMyE/FBPeg0P9qHeLP8WkIevWQVkHzc0lsAoMvk8o
	 25qyV6J3LzMxw==
Date: Mon, 14 Dec 2026 14:39:52 -0800
From: Drew Fustini <fustini@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	patchwork-bot+bluetooth@kernel.org,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>, marcel@holtmann.org,
	luiz.dentz@gmail.com, guoren@kernel.org, wefu@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Message-ID: <ayBwOFS94cq/0Px/@x1>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
 <179640060590.1250723.3545398333493615094.git-patchwork-notify@kernel.org>
 <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f05587b1-7906-441b-9f15-c7394dc9bf3e@kernel.org>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:35:08AM +0100, Krzysztof Kozlowski wrote:
> On 04/12/2026 17:10, patchwork-bot+bluetooth@kernel.org wrote:
> > Hello:
> > 
> > This series was applied to bluetooth/bluetooth-next.git (master)
> > by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:
> > 
> > On Mon, 30 Nov 2026 16:20:49 +0100 you wrote:
> >> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> >> and bluetooth. Wifi is already enabled for this board. The bluetooth
> >> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> >> interface is currently not used because of missing I2S drivers for the
> >> SOC and may be added with a later patch.
> >>
> >> This patch set enables bluetooth.
> >>
> >> [...]
> > 
> > Here is the summary with links:
> >   - [v3,1/2] Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
> >     https://git.kernel.org/bluetooth/bluetooth-next/c/878acc0cafde
> >   - [v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
> >     https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e
> > 
> 
> Please do not take DTS patches. This probably should not have been
> reviewed by Drew, but nevertheless, DTS is different subsystem and MUST
> stay independent of driver code.

Hi Luiz,

Sorry that my Rb mave have caused confusion. Please drop the dts patch:

[v3,2/2] riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead
https://git.kernel.org/bluetooth/bluetooth-next/c/c682d192a77e

Otherwise there will be a conflict during the merge window.

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
