Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D85606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 13:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wb4XP82h;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kagq4fiF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rzVh+W+ECLoe9GHoMHDrNlPyCOvdE/wMmCYxUZ3A+HI=; b=wb4XP82hc48nmBuk9eOkLxgWkD
	I1wLPFgA2l4q9PXrYS9UjhUy9Nxicmgi+6UG3CtUsV+K6ptDNcN4pb8fdTmRhJx/cs1V++SO0HI+/
	f8YNw6WzcpOTtEAv+uVfmynVjFNgf22HEPcYgKLAuQNC5JgNVlbvt4wQBW5wtt4fdfRl2005lMQoK
	+1kdr3biEB9un5rPOr+GR4fbvkCnf/vuxwIBJRdW38Y7f+H5HuwYewGCoW+CLjMmbEtbvTWicBIj6
	nVsQdzSJaHb86SaBjje/DNZNNbAUILbfh0wXXX8/8ydZTK2leibuX1uQ68tfOVp4uXSsuuMkfUteU
	qMkJE/2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMyN-000000035v1-0rOZ;
	Sat, 12 Dec 2026 13:17:11 +0000
Received: from out-184.mta1.migadu.com ([2001:41d0:203:375::b8] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMyJ-000000035ua-46OE
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 13:17:10 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=znCK/Vfsd0kKz/jdjxKSOm1upVLAcz8neeBoLm2ZBF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797081423; v=1; x=1797686223;
 b=Kagq4fiFLOXQEJudaqGC4ePQCIyYOEGnVnXruCH0ZslxGH6urc/qvbytJQOpp9ZIvt7JcFhO
 YZm/1fU0CM5uKtfc8k9YxmcYi8u/YkRSxOFPUneMT3YS/M/Rnj/fJjtwFwgfZwVFEOMHwJOyUdm
 /HDjaYbCkL0qLHXN4E7pk07E=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 68574996285459df;
	Sat, 12 Dec 2026 13:17:03 +0000
X-Mizu-Trace-ID: 68574996285459df
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 12 Dec 2026 21:16:39 +0800
Message-Id: <DNIS6TNOPXNB.3F024PYU8OT1Y@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Conor Dooley" <conor@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
From: "Ze Huang" <huang.ze@linux.dev>
To: "Conor Dooley" <conor.dooley@microchip.com>, "Ze Huang"
 <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
 <20261211-justice-afford-360cb953ca81@wendy>
In-Reply-To: <20261211-justice-afford-360cb953ca81@wendy>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_051708_661815_968530B5 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 10:11 PM CST, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 03:07:39AM +0800, Ze Huang wrote:
>> The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
>> GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.
>> 
>> Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
>> GPIO switches the pad to its GPIO function through the pinctrl driver.
>> 
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>> ---
>>  arch/riscv/boot/dts/canaan/k230.dtsi | 110 +++++++++++++++++++++++++++++++++++
>>  1 file changed, 110 insertions(+)
>> 
>> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
>> index 6dcb628a960b..d797f3a90921 100644
>> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
>> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
>> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>>  			#clock-cells = <1>;
>>  		};
>>  
>> +		gpio0: gpio@9140b000 {
>> +			compatible = "snps,dw-apb-gpio";
>
> Please add a soc-specific compatible for this integration.
>

Will do, thanks

> Thanks,
> Conor.



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
