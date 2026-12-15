Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20C0606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 21:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TE/eD2HD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNOA9B1L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PXJmzHpIVgde6C3tBVrOQe39GP2KyhTT2gQNLYATTNA=; b=TE/eD2HDQMhqrsGqGxhiIqWcxY
	xCTujsM5vavy+DLWRr79lJM8smZ0IhzrD6MsPol8RXHBYI2o+riG2g5OMlZW4mYQz0EEAIYQr5PTD
	emgOIh369wt8nRKP3s5eaJHa0UxAFixWNNDTuSdD4bF8mvpDR64nu74faQRdkT0OqXgkO+5G0bPBc
	gAnqAsayJb/QUf+Imk8EFGYTIp1zY5IIVtw7GVKl5+H/eWvT+3SaFlEpBE8Cm3yAd8Pk2RdO/Y/7M
	l62UPA/rvuK5/X1dDyBQNjRoG0pl0Yo5854mHjEFtrbTZhkRYD6HmGaOgpUXS7iJdPRjuoABFXu9j
	0wgOv6Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaCn-0000000BfPo-1c56;
	Tue, 15 Dec 2026 21:37:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaCl-0000000BfPL-1NGL
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 21:37:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6156A60A9B;
	Tue, 15 Dec 2026 21:37:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806621F00936;
	Tue, 15 Dec 2026 21:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370622;
	bh=dQJh3V5S3TxrxWiVmrrLTMBlrCyc7WzBNfDUXx0vQV4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YNOA9B1L2jtR8h/ljhaiz+495FGEYvIEDuJaWBVotn8eYm7fKys1WmlKYQcB29uue
	 Ukxp6Hvay1NYRN//37KHciUx5mw1JRAHAWC1osmkqoKUNDUGL42nDKL5pcQkKAZxr+
	 7mxy4/rBtX0sFTRUZseJn2HD/y3Xc6U7vR9bjq0aTmp2WmC+yD5+9dFHZoSH6HFxqL
	 HrFRu5FyJigpfJRy2yEkeuIppBSRM/gfofAV92Z6KdmDAGI3c9mVcz+9AOpZ8/J3m8
	 XnvvWOkBopUdRFFp3A0spdrFEPavJvSxhNmdL1x48RcqxBo+YxToeLkCoInUbL40tU
	 MHTC+AuZ+6NqQ==
Date: Tue, 15 Dec 2026 13:37:00 -0800
From: Drew Fustini <fustini@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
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
Message-ID: <ayGy/AR86stztWK5@x1>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
 <179727458570.1477561.13975790814068843616.robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179727458570.1477561.13975790814068843616.robh@kernel.org>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:56:26PM -0600, Rob Herring (Arm) wrote:
> 
> On Fri, 11 Dec 2026 19:13:19 -0800, Drew Fustini (Tenstorrent) wrote:
> > Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> > harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> > capacity controller, so the cache node carries the registers and lists
> > riscv,cbqri-capacity-controller after its own compatible.
> > 
> > Describe the properties that CBQRI controllers have in common in
> > riscv,cbqri.yaml for device bindings to reference. These are the reg
> > entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> > 
> > Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> > ---
> > Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> > since the binding was reworked.
> > ---
> >  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++++++++
> >  .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 58 +++++++++++++++++
> >  MAINTAINERS                                        |  2 +
> >  3 files changed, 136 insertions(+)
> > 
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thanks! Your suggestions were very helpful.

Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
