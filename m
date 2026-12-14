Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E68606A324
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iK5+KbXm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9saR94a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cqcf153qYAEHdmHuHZITnQXyUNz5yb4QEIBUEoQv/ro=; b=iK5+KbXmGbex3JbqSulbQx21pe
	bFN//pK2JBhVpyRLjBJkEwC24nJhbq3NYh3eE1Qt3TOLgd4HY0ywa97pka5fp064kI3qvdCWBdnib
	mVvCw13GoFzJL6gzBqTBIGa4Qcwmg8Qqc8siMMgC4NfUF5u1pCJARk+Dheq0lRmMiWgk7e94gKSZg
	5rhA3q3aRu98m4na/aCNebnVAKgKqm18nitGmOFGgkLAnqaaMvY1bldJLD+PTNodRsjLgpcTi3WuF
	ffQyqQaGA20OS8xSBUWoQizXx9s2bSdpR7H2oz1azxcY8Qr/0F6MVjsVTMNf6sUgCSPGtoCEiqxWN
	h5Hx/ZXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDp-00000008fXM-32n7;
	Mon, 14 Dec 2026 18:56:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDp-00000008fXB-1iUd
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:56:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5C4B400A0;
	Mon, 14 Dec 2026 18:56:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9BB1F00936;
	Mon, 14 Dec 2026 18:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274588;
	bh=2qCd5HcHgmqQSuvI1H1+HmQxjhQ8JN4dsd1Y3pq3+00=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E9saR94aDTiN7CDsULP5RjL5ee1lZq06Djuhn0LIRqwMp8oKeNtooV+dxORAIJaqY
	 ObyLYSFzNlAAbckJImtTqDqnjlZ+rxAxZ+W2mLDzAQQmwrPy3/ClzFj2sYjVcnH1mb
	 +888VjXGFyLX4/0tYS5uHZRsYEy3LRnfnLH9ZUJE/AXi4sp2CRckomGAqRW1w1nBqO
	 h76DkXated6A9JvaICbPkNdQTLkhjybz592PplIyno9zNEVZavZrxb0b7FF9RJTc44
	 D0AkJrhfQCIZCuUfcYIa28gM3LXHqfYdzXsyIfFf7paW6uITKHYtD7r1CsK0RnD9dr
	 Cra3bgrF8ViFQ==
Date: Mon, 14 Dec 2026 12:56:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Cc: Albert Ou <aou@eecs.berkeley.edu>, Zeng Heng <zengheng@picoheart.com>,
	Adrien Ricciardi <aricciardi@baylibre.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>, x86@kernel.org,
	Gong Shuai <gsh517@gmail.com>, liu.qingtao2@zte.com.cn,
	yunhui cui <cuiyunhui@bytedance.com>,
	linux-riscv@lists.infradead.org,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Peter Newman <peternewman@google.com>,
	Fenghua Yu <fenghuay@nvidia.com>, guo.wenjia23@zte.com.cn,
	Reinette Chatre <reinette.chatre@intel.com>,
	linux-doc@vger.kernel.org, Weiwei Li <liwei1518@gmail.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Tony Luck <tony.luck@intel.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	James Morse <james.morse@arm.com>, Ben Horgan <ben.horgan@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Atish Patra <atish.patra@linux.dev>,
	Sunil V L <sunilvl@oss.qualcomm.com>, devicetree@vger.kernel.org,
	Conor Dooley <conor@kernel.org>, Babu Moger <babu.moger@amd.com>,
	Dave Martin <Dave.Martin@arm.com>, linux-kernel@vger.kernel.org,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Borislav Petkov <bp@alien8.de>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon
 Shared Cache
Message-ID: <179727458570.1477561.13975790814068843616.robh@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 19:13:19 -0800, Drew Fustini (Tenstorrent) wrote:
> Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> capacity controller, so the cache node carries the registers and lists
> riscv,cbqri-capacity-controller after its own compatible.
> 
> Describe the properties that CBQRI controllers have in common in
> riscv,cbqri.yaml for device bindings to reference. These are the reg
> entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> 
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> ---
> Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> since the binding was reworked.
> ---
>  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++++++++
>  .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 58 +++++++++++++++++
>  MAINTAINERS                                        |  2 +
>  3 files changed, 136 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
