Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B5B606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3iNlfBt2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=YfOmPeoe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GCIgeZVfGCadf48Z3tpBbqpgHYYyYHjV+uWbVXuW1BU=; b=3iNlfBt2c6y324OH0XISgk3g/e
	MytYWJUtPle04Bdwj0+96S+oVe4KYyit4+kSWVii4IiA9loeYWCfVnC39WQXNfdtKKZqqVaWpnl+8
	zqalNhQcq24z67x0je5LEOBDZnT0CkrvhS3ZsTr3xYdhh87ARIkEHOO69/VgtqxYXzOt84WHY2Ehi
	5TjQdPKxdMRKUm3smNn1q24c/EKB2eIXU01nkr7K9tdHBJQnbDHZEzHnnYiImUAH5+EgBO24d/bHZ
	2zkWC+AbcMnRhfbatQJ3jm+dIVOPRVsGzjCADcUxmwoTIj37SmRjQueyY/gW93Z1yfXyHjkCK9wdu
	cxcuKqRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgirb-0000000FCNI-28d3;
	Thu, 24 Dec 2026 13:28:11 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgirX-0000000FCME-2Off
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:28:09 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jw8n36h5Vz4x6DP;
	Thu, 24 Dec 2026 21:27:51 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798118871;
	bh=86AKkcGAqNaQ4cNeifWiHawyTrP4H2J4lqwI/++SPiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfOmPeoeAjG9aOmedLi2dZGzpyn4ITYzy3l+2zHatL/213Uvs+htCcnCuFIHut9Yv
	 Z3uFSOFpG9wOsS7yzPNfTKA+8epXs4EytKcqI1wKq2AyNwUSK73hbzMLaUIW4quTnY
	 CW67PMw1++mJ/ZZZ9bneL1gzchi8ghFxgsNXUpVsr/sIvv86/D2cU6w6fOrzFt5Qeq
	 tXsnzTBcGdQp5IzyKvEjypjkmREblpcxQax8rePD3scvLjcljzwCCdEGl/VPaSEx5D
	 q1UkPxuNPOjmBebg13myQQApnbvWHofa2lx6equPpoU66n7bC+QEuGUL2P6dsrrbEz
	 2C5GjymGfN/3A==
Received: from szxl2zmapp06.zte.com.cn ([10.1.32.108])
	by mse-fl2.zte.com.cn with SMTP id 6BODRoxg093924;
	Thu, 24 Dec 2026 21:27:50 +0800 (+08)
	(envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Thu, 24 Dec 2026 21:27:53 +0800
X-Zmail-TransId: 3e816b2d1dd803b-dbb31
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: liwen.wu@linux.spacemit.com
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, lenb@kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org,
        rafael@kernel.org, stable@vger.kernel.org, sunilvl@oss.qualcomm.com,
        sunilvl@ventanamicro.com, wang.yechao255@zte.com.cn,
        zhanjie9@hisilicon.com
Subject: Re: [PATCH] ACPI: RISC-V: Remove obsolete IRQ check in cpc_read_ffh()
Date: Thu, 24 Dec 2026 21:20:35 +0800
Message-ID: <20261224132041.4133798-1-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
References: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MAIL: mse-fl2.zte.com.cn 6BODRoxg093924
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 24 Dec 2026 21:27:52 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D1DD7.000/4jw8n36h5Vz4x6DP
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_052808_397604_5D782226 
X-CRM114-Status: GOOD (  14.65  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> Commit fcd035659dae ("ACPI: RISC-V: Fix false warning in
> cppc_read_ffh() for same-CPU reads") added support for local FFH
> reads with IRQs disabled. However, the original IRQ check remains
> in place, causing cpc_read_ffh() to return -EPERM before reaching
> the new local read paths.
> 
> This prevents CPPC FIE from reading FFH feedback counters from the
> scheduler tick. On a SpacemiT V100 server, the resulting warning
> flood during poweroff prevents the system from shutting down.
> 
> Remove the obsolete check as both the SBI and CSR read paths
> already reject cross-CPU accesses with IRQs disabled.
> 
> Fixes: fcd035659dae ("ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liwen Wu <liwen.wu@linux.spacemit.com>
> ---
> Tested on a SpacemiT V100 RISC-V server with 80 CPUs. With this
> patch applied, CPPC FIE works correctly and the system powers off
> normally.
> 
>  drivers/acpi/riscv/cppc.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
> index 6eff147..774816a 100644
> --- a/drivers/acpi/riscv/cppc.c
> +++ b/drivers/acpi/riscv/cppc.c
> @@ -99,9 +99,6 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
>      struct sbi_cppc_data data;
>      int ret;
>  
> -    if (WARN_ON_ONCE(irqs_disabled()))
> -        return -EPERM;
> -
>      if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
>          if (!cppc_ext_present)
>              return -EINVAL;

The original patch[1] I submitted removed the IRQ check, but it was modified
during apply, so this needs to be fixed.

[1] https://lore.kernel.org/all/20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn/

Otherwise:
Reviewed-by: Wang Yechao <wang.yechao255@zte.com.cn>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
