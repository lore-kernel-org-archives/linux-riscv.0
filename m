Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2250606A696
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 17:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mzEXbyt3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojUp+GBL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bRtoOiUdJSpRlOfXNM6YfxqW3B71LTebZcEKTakHHp8=; b=mzEXbyt3A2T2sGvqLVIze6vj+d
	xxdk9LQhW4BkX9XmFfbA7s57sDMOdY7W3EaRq0fN3QgMpF6ep2pIdV/EyDRoZadLzE+ASCjMPNSwT
	z3SkMK2lhYBXJlPfhkV5Id4CYVxNS1RWKLzUbRfRIQ3TG/rKq9bk0rN2PeQe4029mcOf4bYaL63mL
	0WKxUBcwgeMVVWUvqe8iRqOnYT1fI3Oy6Yi9hV/xUza5zuXIHc/WegRPMtj7MJuiblHsO6bFMJDt/
	0c4sY/r+Na3G3N2XNF3LZTCbZmkPmj7I1OyuXqzh1+QWOoDI5dCm+N6OdlY78hTrkLx4pkQrWjVk8
	ChlXv8Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixeU-00000006966-2p44;
	Wed, 30 Dec 2026 17:39:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixeT-0000000695q-2r8X
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 17:39:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C935C60D68;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DA911F000C2;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652392;
	bh=XUjyyqVMwe1PFzlE0FabLNCqipafkhgup2Yg9gUvCA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ojUp+GBLVHXqhpELJdEJRgl9kD/MAAfCtiP2TPDzI1DRes+yTSHx6lbYpju7uH5VH
	 ryEdVV8jY9TyT6z7h5mKCkRxGlDmfHL9bpYrj8cJTUET1vqww+T0Nu0gvZ07xQqVhx
	 xb2UghVIVaZ08f0D8dMu53zPmveVAAwNcf5fXPhV7BUofGtTUaDr732rBQjNysTLb1
	 xR7pO0dPAVJEwDBRyq6TpURU9S/EGeTI9PyaI4hs1hZyfKz5gSTz/VXFVzR1Kg49YS
	 mMMfdpysYtQ7EOHN7dMIDNGTGBI4jTXduukLsRegGcq3gXguqz54zdZ9DdWc3+6gLF
	 7S9flzIyHoh9A==
Date: Wed, 30 Dec 2026 11:39:51 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: regressions@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
	linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Chen Pei <cp0613@linux.alibaba.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>
Subject: Re: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot
 memory range
Message-ID: <179865238866.4194206.1482172358576838861.robh@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
 <20261229150506.1644-3-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229150506.1644-3-kazuruuni@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 29 Dec 2026 17:05:05 +0200, Seke Kazuru wrote:
> early_init_dt_check_kho() returns before kho_populate() when
> "linux,kho-bootmem" is missing, so the compatible string is never
> checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
> arm64, a kexec from v7.3 then boots as if from a cold boot, and the
> preserved state is lost without a message.
> 
> Print a warning when "linux,kho-fdt" is present and
> "linux,kho-bootmem" is not.
> 
> Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
> ---
>  drivers/of/fdt.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
