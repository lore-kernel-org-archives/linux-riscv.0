Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256DA606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OjdWbQz1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjsjcDda
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E2gOk43hkHDkQdjrEkg8txBMHfXTMFp3I3SKNMizAvs=; b=OjdWbQz1LDY6A8d3nPhDduNVux
	GyCN7vHAH5EnEdGhfiTouz1zoExNDYQzD/u81WrwGwl7Eyr8SCMFDl9NTDtyY7ts6GEUUqhGq7eid
	OAaCtfFhvc7+esYz6855H8Jo1PgmrVWsNDmHZeXONz0POVEKHeHPsXQ3hhlrAtYKRRMU7eYK8ilr1
	92sCS4Ml1sOjDvK+qyv0kdTuUTymn/aaL2lbXGWSpysCLEg9YGTOKpN/Z4ztiBrQS5ltnZeZblJnG
	KOtzsqAOmOG1t7JueDafXdkUoBJE+wJ37d6h6rWBEpfie7B28PF3zujVmMmG2Lg501n8BbSz5UwOG
	uHdpnhEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcztS-00000006Nhq-2Qcw;
	Mon, 14 Dec 2026 06:50:42 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcztQ-00000006NhK-47Tx
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:50:42 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1411575a91.2
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 22:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231039; x=1797835839; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=BjsjcDdad9dkGGOpl9A2zIpEEyMEJjTHumRTecre+peT3NHX8IUUtVjyCWvOlYNKWf
         zhvu0LY1hT0Q5a3vQ/osm65bh/fRd4F2z92a2KHYr7+ZZYUX35TjVkxtnlVpkstKIcXy
         rljyyn+d8XEGAdS5A5h08ih/7Ergi9lEfW4UlWPTP316Qa7rvhk3D/8NiPrR0Nq5yREf
         jn/pHNut7eD1cyA2NMa4f7KFcHy7HxDZZklv+U7IT7L6XIRby2L3NcFKzdKJMDS8HcMf
         kcAHu8xBKsbqBcyvYypoFUeSn9gZTzMmknOj89TBvrLsxnu1XC9Rkz6fI6/YFzcPzR+m
         TfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231039; x=1797835839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=OXNownl7lfHg7pEnH9B4rakP6KSjC5tk0MlFFWnJ5isUipb6Z2Y/Ea3T/vX887tJgp
         FbD8yhIbNiYuQRxTOgqKI5DGKkLi8FNr/AK6CxV2ovuRv8MF+j2nG8SxfPaF+K/8YOzU
         bDGR5WV1g6cCXM6TDWfFzE1AnkeILqFGIKwQyf4p0N9cIVw9cTttXXG3icpFTnAUAzYg
         RbsjbDHE2btkN31EVHVeXtw5yUzI0Nz576WJ27QJFZhRZmrttRzOvqEtxxng73fba4t7
         CpuIk3LHh0A7GDIifsE82/3XAjYRDxst0kBhFhwbGh2yWnQmCVJbWgvgWnvRpo32KUnE
         8yBQ==
X-Forwarded-Encrypted: i=1; AL+hErGv3J6K3AXHlH1nK26SU5TlpoQXa258t4dJZE01Tk6PGgyZSJqhuYGMZS1AWCpQI+bKyxNV9uX2QrMMEQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFekaWD4106d00T2BXBYqOzf+NN4lnYn+VcSn7Pqv0q2exl0sWc
	CtpXPjUdx0o39RObxTaTxFcrk4kG/LuPd+VU/ctW5ydSb4k6lxDsJDF0
X-Gm-Gg: AZFdTZf5Mjafth/TZHyb52jFgLh4awKa5KM4sX+rNuUSl8/jmwc8JMGGhL6vCmj74pH
	pcsU9UxoU08o5OCCb2RbAql5yhgBGqAuBCwEczVKmkmybTBz5uw3jZ9NqFTnAec8eunGeDPfAmU
	EibqHnFvvm7RPBVUex5ZEG22Mux2ZopKKbVtJq5w0JLWqPbJPq+gaMnZ1+rjx/w2txhaxpFPGRl
	iEm8rdHUTOzyf5ZCzg9uJn7DNqnxvBoiWmEHv+r4QE6E8q8cdv7lOveZAtx6AiEOybIyNWuLcIa
	Xx8CbdK+MfedVQe2dNsTi9f5YFzKB/uT9pwIikDQv8jXrXXMAV7Q36v2lNSpYJraGLOjCvOd+XG
	LB2/RhmY84+j4Kr1A2KaWjJ3r9xCo1jO37RFIQtK3ynOJHj8bg+EBoz8zfVy9mblkZdmg7lo16H
	27BzlB1TtfyC/uYBU21RiZN+X4LE8sYlED9SmtA2t5H5e5O8Z+R+tyf0JVKyBcWclgSPIxh/wKJ
	RvcSINMWJZI0iIm54CkbqzFimuMjp62yKdjXpBEENtTS6Gx9hUGWPTqGQypV6C9zFFaBYtDk6jl
	4jCh5lzsbX8U4jbKCEA+xNZb1ejdV3K6WveWVyO4+lbjqncvUtbTEEfzCw==
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr4748437a91.24.1797231039425;
        Sun, 13 Dec 2026 22:50:39 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm3193711a91.10.2026.12.13.22.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:50:38 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Yao Zi <me@ziyao.cc>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-riscv@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Radu Rendec <radu@rendec.net>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Mon, 14 Dec 2026 14:50:27 +0800
Message-ID: <20261214065028.3392105-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_225041_021397_54375D25 
X-CRM114-Status: UNSURE (   9.76  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 21:10:02 -0500 Jassi Brar <jassisinghbrar@gmail.com> wrote:

Hi, Jassi

Following a discussion between Icenowy and me, it has been determined that
the mailbox driver for the TH1520 and the A210 can be shared[1]; therefore,
please drop this driver.

Thanks,
Han

[1]: https://lore.kernel.org/all/20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn/

> Applied to for-next branch, thanks.
> 
> [02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
>       commit: 093fbea62bbc
> [03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
>       commit: b4cfbb827ad9
> 
> Best regards,
> Jassi
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
