Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F94606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JqSjm2Dw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHE0i1gs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cdbdnNslMMNciUegZX6DfsI/46Qgwn2VIFFVAihv7jY=; b=JqSjm2DwkX8TfZJUq5rml+6blz
	9gIyCqS50HtgCAMVl+dkqclNbPz2iKeeCGs77wNP7pOIjL69qKl8icGgARqCn/ApGGqECbHtiH6Fl
	ucIl+/IWS2z3rvHUmBFb9QlE/JxgDY2lP7Yns+jk5pssPYvQBU5arKm0zGqqQhhw5ZX1iAg9kVGnr
	YJlswZLBq9FlemLkId5Tzh614RoY4169KO1WV/fdqn/w2Klzo3qMFci4YBNLlmsh6hUxM0TBFhEPW
	JuatdufDomWXsxlrxCZPYwxCP6F5sE6qR6/npAMSHEPBoFcCoIAaSlCBk2haT0meahkJEXzpuMu2F
	KbD5WWSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwPU-0000000DCxG-3wWt;
	Thu, 03 Dec 2026 02:19:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwPS-0000000DCx4-3UhC
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:18:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3E0B6113A;
	Thu,  3 Dec 2026 02:18:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A1B1F000C1;
	Thu,  3 Dec 2026 02:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264337;
	bh=GM6Q3mtt+4C+9xuxr3D1i4KT/5Xw79cR9+q4BS2QYZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHE0i1gs799eSoyCbl/w7lj1PwrAEVvUdeBrhfl1tlRz4Imw/lM2/X9QNF+Hi795B
	 1BzTDU79QbGFCtsA5guXGmuesoj4ogVkNEgaIuwRIgI9WYFcShtcBaZ16b9aH4qaV6
	 X8Lwz9YW+64CpJJi8Mea7CvLAlJkBnBGGCb3c9O5085NE5hRj31+H0jPiZWTyw50vi
	 2yYxN6TLqTwdOpipkDiL2iEPmz4D/SKz1gCy48abLSLpg2BKBlW83eJQMYV9pOpY6m
	 vAByr9BKp1yURoEaNl4aRWbd2L4SkBMW8/mdBOMdIhoZ6q6lXuqLujk3hwM2HGUBch
	 VNVhu1NQ4f+9g==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>,
	Yangyu Chen <cyy@cyyself.name>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] spacemit: k3: Add support for BS01DCMA RV2768
Date: Thu,  3 Dec 2026 02:18:50 +0000
Message-ID: <179626422668.1504169.1088508087404605178.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
References: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 14:28:16 +0000, Troy Mitchell wrote:
> This patch series adds initial support for the SpacemiT K3 BS01DCMA
> module in the SpacemiT Cluster Server RV2768. BS01DCMA carries two
> independent K3 nodes; each has a K3 SoC, 16 GiB of LPDDR5 memory, a P1
> PMIC, an EEPROM and QSPI NOR flash. The RV2768 carrier only connects
> the modules to PCIe network cards.
> 
> Enable support for the serial console, EEPROM, PMIC and QSPI NOR flash.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
      commit 9dc31ccce84dac22439d22ad28e40245ddc7b0ab
[2/2] riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support
      commit 09f7db7039be6e22adc02e2ca906a8ad05dbde6a

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
