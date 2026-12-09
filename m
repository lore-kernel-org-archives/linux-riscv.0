Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB75606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 05:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=beKqEM3P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWweWWLR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VBbWM/zM5qm/lnikgCAbGiEfTtcyXYsNHPI7NZTH0Tw=; b=beKqEM3PFeVgM35QfJsdblsC6+
	oB62ilxFMUnGxVc15ytA2sleBXFERDMRvFE3JrKGoTiQ+cPCJUyguZy9Lavh3UHcfVmzHHs5cfebQ
	hLfV719gLiIci+5KIaxgqkGGBT0G5pU1Lsbb/bSTjjN/2fy73yTL7DsgJLjKX9G2tFXmHASyIKMlJ
	0MILzLTm4msKu8nYBo5uhbxb1mvipEgcd5y1YgfYHpG6cNiHeEX+vC3ZeLNZkoJjrvd7Fd6Ld7RBj
	qXUrlFt5oWR9YlvA3DCZ7P8SisVtr+0XuaWKmkwGvHmXYHEeoETyaB/8epLqiJZ0Eg4PjecwmXz81
	YvfXL+6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9u5-0000000ArSZ-3RRm;
	Wed, 09 Dec 2026 05:07:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9u4-0000000ArST-2VNi
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 05:07:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D39C04398F;
	Wed,  9 Dec 2026 05:07:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885131F0092B;
	Wed,  9 Dec 2026 05:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792863;
	bh=m0QZgQ4vpX8XVmaLjs5HFi1GEqPWXbweRE8pMYkGY38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MWweWWLRnRRPbvVXNTljIFn5isD3X61l2ln+VD8v6vtpuTNBzEUx0VKSMToz5bFht
	 qGZm14jK4e/Y81+Aaob5zjeOPE7SxW/cJduBP7GLvVQSUG2r+BiapfaLcVXrxGVrEm
	 dRTgU3N6ef5c4aByj6NKE/jniFW2KLVxmtAsISQGt8yCyQoY1AtDzAbM9o/VI9U5sa
	 mTop5/7RJGcTzsakyXSvvwBO+rIRcoa0qCxMuMeAVRT3xOqEVdTAY7dHAHioDll+Ql
	 yw0DN/6zlc2T1t4PtD03yTukvDfagyLEve66kG/RXaZljJ/Aaio9Te0gHHq/mO4t/y
	 HT+aXDYSPqYAw==
From: Yixun Lan <dlan@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Zixian Zeng <sycamoremoon376@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on boards
Date: Wed,  9 Dec 2026 05:07:35 +0000
Message-ID: <179679280876.3040454.9156996393793906114.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:36:18 +0800, Zixian Zeng wrote:
> The EEPROM page sizes on several k1 boards do not match the populated
> parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
> use the Giantec GT24C02B with an 8-byte write page, but their device
> tree nodes declare pagesize = <16>.
> 
> The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
> corrupted write leaves both Ethernet ports without a MAC address, which
> is how this was found. Problem logs in u-boot are as following:
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/4] riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      commit eb101c5a19083f0feacbab9ca360215451def8c7
[2/4] riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      commit 170a7b04c00540c8fd1547e6d89f042f10336380
[3/4] riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      commit a38ede26a700ee764afd301f29b0eaaeac6a050a
[4/4] riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
      commit d7f45c5b94280513e7518069c45978759d9763d3

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
