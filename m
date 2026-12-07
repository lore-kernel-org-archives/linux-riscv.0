Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF936606A32D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=49/ZfaXz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkMtuVaV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=prnI4e0+dexKECr8jlkeJXuzMpe/KrXcQpQ7t/AEDJE=; b=49/ZfaXzul7D09KarMqn/b8BAO
	E2hDiIg6OJGNG9jxeTfDODYBFoFz78As6FaC29wmDxYN6D9eJ1YCpGJrtcbTt0dlcX4ZY9a95chUr
	wgSyvCJEPms90br4COQ5DJCfHqSoG7R2OhadyteaXowFT+0tJWwBhBZpw2frCJX7IsO2MYNw8vsUp
	J8cJg5VSt4JCcRQZnSuFG6tPXTqagmDIh+BkhDXjC1GQVu6aMhD1vihbHCgxype8+zVsKUTeERv+7
	HzrrGb6gKvOwQ4wwraCqwNb6OAC1kAF0ZX+CqCvB0/61S/Y/xSwgGv3fSsTagS10p5km76gTcc4u6
	xWUlL60g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTNF-00000004pKP-1QBq;
	Mon, 07 Dec 2026 07:43:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTNE-00000004pK0-2BcV
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:43:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9482240292;
	Mon,  7 Dec 2026 07:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39101F00936;
	Mon,  7 Dec 2026 07:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629379;
	bh=4RgubPax3LUbI+Z9Y8hMIRhNQ88alES1p/q830Zy4FI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LkMtuVaVHa8ofnaLpEKL9sqoZA0NjBQ6plGMCDlvA4D6xtkKaH/wCkM39iFHwRBHk
	 SKOU+dfko6IYp3S+PEqQN3+ChtMq+/nn7Y50olzNnyA7oskcFHVrxjyuSOyZdcyBST
	 +LREMD7wcF9e9avJbvW1IhulJBd4KNI/yDwK7RmSzEVYQsTv+82elGOK0eQQDYImnW
	 +3TYnxYZUEDb3Fr0PP88ZAiSdWWAzyGBTNGZM+3O8S+hZJxn4PCFOwRdauWS9D/E0x
	 ec5d/qeUi1LU9epv+GosMUHSFgvfQk2jD45WjxHWK6uUEYZIjG3+x71MBwHf8vHcE3
	 /oiMgCZMZzaBg==
Date: Mon, 7 Dec 2026 07:42:56 +0000
From: Yixun Lan <dlan@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI
 node
Message-ID: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207072305-GKD107080@kernel.org>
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

On 07:23 Mon 07 Dec     , Yixun Lan wrote:
> hi Guodong,
> 
..
> > >> +			status = "disabled";
> I'd suggest to set as "reserved" status which mean it should not be enabled,
> and can you add a brief comment for it? To let people know why we are doing 
> like this
> 
> This approach could also apply to aclint_mswi and aclint_mtimer, which are
> not used.
> 
Correct myself, aclint_mtimer is still used by opensbi, so keep it.

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
