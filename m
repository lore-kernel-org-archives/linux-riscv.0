Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3533606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqP6/SJu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQMMQgha
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gZywWnyfDme5Arc6gGBz/POhckHQeKw2AwkFTTA7LNg=; b=wqP6/SJup8DSLEdLIcDlLMMJ1A
	rKcS5PkHYS8cjUGOKjPBBI4RLP2bTPEMarm/67+DWIfsITapJcKnApHP/4HHaYu8/MYJvPTy+RVon
	S7dGuDN68tnrXHaWJW+kIP4gxuSrzk7tTAE5KtAEX0+JbvexMt8Usce/rTLHSnrfLebdcZ9rRi3mW
	r8XvpHbX2oVfycr4xs+z5V6wpfH8/ea3oxMshARi7wyLrDcPDVkSsp2STsivfffEFnZ6fAXJNkfNo
	eWp7zabi9cxfS3oL6jLIVewQZbl7KsD2Vz5+YNd83SEzeRxJlgyWwjwSlPszvPtRGhxEHtlErBY9v
	jVAYuQlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzfu-0000000DdKr-3TL8;
	Thu, 03 Dec 2026 05:48:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzft-0000000DdKi-2zRh
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 05:48:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1687B42E29;
	Thu,  3 Dec 2026 05:48:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1FF1F00893;
	Thu,  3 Dec 2026 05:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276889;
	bh=RGNvIYk4fi4io2FOS+6AozAz1CFShJ+lkPSgKiT4Aqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQMMQghaYcExy+eIpBtg87nyNa3pwyLqO3g058s8ehumYSOHIKHte78tT3T64Z7jr
	 85Diz5x5x316+5nXsv4as2s/3jKTV7DGgejzussqglGK7prd2vwolc28W0c210hlvP
	 2AEwnbHYOixEA0qm/3EBe6jArY4yUjKx5c5cUUmK7Zcnkzy6XAYDvmAaLpLLM8uUTJ
	 9mBnUYtUySRps0nEebxr+R+F9ZnMWUVVCeDTeB66O2BNGy/oITbbOsKaNd+bVhPfbK
	 rncMPOde3wtPOpd/Fc++GqN2KF029s7GwgDXJmohae2iPN/XXhZROkkZmVi6nRe94u
	 PuyYbbEHHn1lA==
Date: Thu, 3 Dec 2026 05:48:05 +0000
From: Yixun Lan <dlan@kernel.org>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Subject: Re: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on
 boards
Message-ID: <20261203054805-GKA107080@kernel.org>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Michael Opdenacker <michael.opdenacker@rootcommit.com>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Vivian Wang <wangruikang@iscas.ac.cn>, Andre Heider <a.heider@gmail.com>, linux-riscv@lists.infradead.org, Chukun Pan <amadeus@jmu.edu.cn>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Junhui Liu <junhui.liu@pigmoral.tech>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, Krzysztof Kozlowski <krzk+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11:36 Thu 03 Dec     , Zixian Zeng wrote:
> The EEPROM page sizes on several k1 boards do not match the populated
> parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
> use the Giantec GT24C02B with an 8-byte write page, but their device
> tree nodes declare pagesize = <16>.
> 
> The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
> corrupted write leaves both Ethernet ports without a MAC address, which
> is how this was found. Problem logs in u-boot are as following:
> 
[..]
> 
> ---
> Zixian Zeng (4):
>       riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
>       riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
>       riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
>       riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
> 
>  arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts   | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts  | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts  | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)

Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
