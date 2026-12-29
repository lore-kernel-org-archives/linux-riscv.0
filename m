Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B000606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 15:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZCGCk1iF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6ooX+2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F5k/kwrBtqUla3K/1+WTkA1/2Jah81iLEvfN62PD4F0=; b=ZCGCk1iFfayuwFz17uWVI1fjGN
	Q0J6aDUp5Vuij92ly8iRmMBg3/2F6AlO+p0fbHqfF0oKLNpLNaeDWO5/uliu3WspUA7HbTTqW8sfa
	xNkXumpBIK4pCt0LrkWwavbc9oZ7ltDJXi+j/IUA1kRYgxTR/d986WjpXljUMBv/mzAgsTbzEsG44
	iLMcsgZ1Zr59nU2Ji/ofplwANESekXzkTHqka+QsuEks9Qxgzxi4Chg227srSrWZVeZ7HyuTmM5Ec
	2ZcitPv0/OLosyYKFde35lnpjuP6GeluC48tGkNFXGIGlWtpYwHsnrfbIvwzVuCPX6rtJ/GOcnEkf
	O9C1CU9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYla-00000004711-3kkL;
	Tue, 29 Dec 2026 15:05:34 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlU-000000046wi-3wBs
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:34 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so58919215e9.1
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=z6ooX+2ERD8eoOFq/df0ZA0cq+5Q2OelsbP8c6FXyrYKe3FQY3spXFDSJZwhLRokQd
         3GXRAmAuBYho8ebfhLxpoPzCQRkIS2FVcA4G7r1+1jyyVTmG+kcSVEnJiXUrA6u+JAwK
         5uZthkjCVBONXt9EgHdWP2MzLOk/u7Voi3B6jkGMTqPbFn01vi0IrI4JGy/f3oVwQLHT
         Qogmy5+J57Rxctr7I1Ip4R9DZLGOOJSXLYX6xMWMb61d5VX7GV1EnvoJPXosoQhhjDB3
         rV16ocGOecVZtCwNZpWUfJMC4Th+k2G1IjBTtnw6zZfR/+rtq65ctHRbC71Rg+CNAUXW
         bWRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=r8C0W7l9bHDf1q62OSw72VvY/v2+kh82JCpir9bW98Z3Rl/JiEX72oXz70ecpMl0c2
         Ge4r3p+qBT2dKYZFSR3yjJRFORimv6md1kD89cSrsjLnTDZ8fXo+BD334BDdhpOJa46C
         raBpujNfyxlCJefjY/Hvdl+TPM0zLRVMLreYxhOD16XW4Ns0014bLz9/pOHjcmFgKr0B
         r+7etb2Z8YJd1wVNankUV9vNTsJD48c0kR7XpleLZjhbX2MZ3c/cwoOcSH35kN38sfRZ
         qUHFBAEnjZ3dMQrlvJ8wvHMYW78afNn+SJNRv0d1AeZ1/LOAQJZE+vcZPn2QYlNst+aZ
         uy+g==
X-Forwarded-Encrypted: i=1; AL+hErFYHEgmWsK5Xc2581tkRA/RkdyPJ/6jQQjY7FbwchLwWkz/DQYyq8Zrpaa3bb04qn5lC1PFUT8gmdynVA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtZAebt122GEIo4AYTE4V4LwfKaYOoyDVLgyCAxMJHbEKbPFgj
	g2bGzT1ETFg7GhJa4vWdZM56LK096Mxkp6LAxOH5nthYPh35DHJblz/z
X-Gm-Gg: AZFdTZdyFJ/KvbTSnNZHE6NPbWxxH2g/f7Mk3fF33gC9ei/2uamznFvzM32k+ROZCVU
	rlmpAb8ZSx9iKpC8El5KiAp6ys5q4Ddf32kGTOCT3ApaFiFlCe0gq+kAwG5LMdMCY8sFowZMVki
	6SHa7Dz+D+huoMdg6b6QtmONx0AyZjwFX/AEJ8jJcGlHHgHP7xdbW25mFrhHh9fqLeXUh6yT6/x
	RslFGuPLsW+X+EwKp3sI4RfB2ZU1fFcepaybF98sz329wa3ljAigODGsKDcTFhRdn9mExfqWX8Z
	LEOZk9aUEUc9vjAoGrC2lKa+16x0bXjQ4K/BGSXQLB2+dBNq3/9bDS82tNAZUL7GuQLxPNr87pX
	pKUzWLuB7GKKVEYv/r6RC1icwGdbJeBdRT9K7Zup8wEgq2uHE369AK0UwC4Y2RGCOY4rdtuA6zf
	acDU2pEeFb4pPm//Ne17yS078d2UrLDXAKHVj/B/e3GG0AuYUxMDR1/tEZthju8N6oqLqt6MQNR
	R2g0weDmZDOO11M0iHBnMPMr7JDjN4FY//UfYqn9f1NymyUCg+uhtMEYWHReIjRqDjBKoIVD3I6
	jIU0wJzbMTWEK+Gl+Xb4I1J7H1yLgkkVFZr3acgPIeZk0hZ7DfmKzSGKoG7g5NtaqbMZ7DUsgi5
	9tWVoVE1gISs9an2vm+YchckEyAI0h8mkJ5LYMM/lhmpoI/MuiqucabTGy7DA0Map5xuKfhnB6Q
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070528_994175_CC58CFF8 
X-CRM114-Status: GOOD (  10.47  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
