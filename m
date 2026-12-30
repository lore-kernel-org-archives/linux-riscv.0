Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED23606A682
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gceM6Rti;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YV+H0kWQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oJKxxnttDdSJJiVOjJM6qLZ21c9oBGMlwqsXGDZdEU0=; b=gceM6RtioVj1aF6APae2m6O60B
	xKi1Cwu2Y+Hlp8KFUq9J7yTWrFM3p3M5Dma8WdK5pvFw3mNrxT9ufx2fPcIfjY5bxgBBP0FrWIVJS
	/rW6uwE+a5Wdr29rkNa7j4AWxX0lz5AxXVhLgcTjkCVCk17Fdda+LJwHwy1HR6Yiq83U7CmKGjyjn
	mlVn0zoEQnteDlt3/XhqwdfqIPRp19yo2h+hFBV7GYVQZyTB5j5AkBl8iUaJ1fXDwWxIIsOqzUsqo
	vlkzmYWgAyPAqgoD/as3szYgE0om4LX9HJGRV6SqXsMtPGBX4K+kC5U6G00KqBev396GzrO969fgf
	hGepVnxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipG9-00000005FFG-1C29;
	Wed, 30 Dec 2026 08:42:13 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipG6-00000005FE6-0KNx
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 08:42:11 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38d03109f4cso2647656eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 00:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620129; x=1799224929; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=YV+H0kWQkYKHVJZZFWnVD8VEn2TXlVNTKyRM8E6V7rWcA10ecF30dmCSD5ofaGqOwt
         WSsyRjBMqL8DRdouAODE7Mrerj+WPjBTIBGZnmR3SpWyOr0lKYGdWl+kgpEo4XR1nTLy
         Zbh6Szi5heiLk1qFkhcRJXpKA/zYxjWV7t1PYgsDM8+g5nZoID9Wqf/nYau7YMQfnvpz
         BmkSavHIGNEmB5fEN8dwiJ0VNlmWCpdsux+h+7EMTUpR+Rh98+pZUYUosEkLs5YsLai5
         xZJtmdQPuspqNLiDlMGo800Zsxn07gNnHtXk7c2V2pt3X6OXOwHuxj+D1TgEbh+rE/by
         xgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620129; x=1799224929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+VRHdPq0JwMEEJvNv7+pNgLxGY1j2Hp4l3wlCSow/8=;
        b=sfN8RENNMjm0iLlBddZMmaOO1d2FFLaweNWC6RRglST+mK7d0bv+WtavezXdvKllNx
         Rr5JU+W/1ja1DfMz6Cr3QQkAaCYlIuY7eXJONWnB/Chp3xwa7ookD/5OVS7ahyF0AGnI
         0X1uthGwiYk7u3XBtt3BeO+f/FOlLfYAKPBHFKxkFiTbw6RYybzi/BO18u3JCseyIYeR
         idT2RAcAveKMPLWz+OaAc9nc1DYzAF0ybll+jPllXxx3AHWNhc4//CxQmS0MbfQswYLN
         A811iMxGL3YXsrcc+0eBdGHbOspW7NyLbh4LsICZ5+EugNuk1puynSEtuzIvd/N1G2pS
         iYvw==
X-Forwarded-Encrypted: i=1; AL+hErEsr07o65S2vZnNqEcvgIPIzVLK35mr3EHDTG1SdIFHjJBFecakhnRgfTzHR0GKYXirAT9mG5VFXsNV8g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEb11nEsMlWecVbRSFUc1uyDeJNgq2VIhC6+hEBQ64L5NvVD4GX
	ycZ54Y29K8UuxGOyJshrf3DHxeZyo03mDR60DfeX9EckP6U2RMWUv5gopx80O2Y7cDU=
X-Gm-Gg: AZFdTZe9gV91ngNhcMFP/jAK4f0AgKvGXXD7xINBBIoZ2LWOLXWb87P4cxwMXmf4xt4
	JLrXC+T212GgN5Hhf+8vMTx7yIMIyJSfkc66/VL2y81jw3yKR9Yh4X+SDArfzXU5CJTkl4aMoQq
	InIuQW+jo1JJtPQVnENtZcnT5OIRN6RvBwsIxiy/Lq26MU47HqyBViAyXkVW29CxrHRd3wr9WWd
	k63UMbPoIr8Wvv6X+w+gY4c/V9veroNv5YKAVdPPP9KDDqHxgyV6jHwOOu2cSAFmj35vFO5lvF0
	foCrheDYjQO6hTr0FiIGdRn8xmHrWfuLLrcEsZeDA1bYh1FfM7s9LpdJeXvkZ6qlTGQCXjR+bX0
	y/QklBfx3RNH8ctjjPpM9POjz0qFCrLJ3ihUqoI4gQsVzpf7n4KTRc5xAcepG4uYqnOS+1ryHX8
	A9NXByDC5xQsOO/mG/tqX+KQAVqsEMyj0slP3RPLRu+n1/1F/DkV3v9sr2eeZfrmLKPbN2fUnGe
	pw8W9Mj6IYzSLuSvMIihfDYRGM3EW18y2pPWU/bj+g/tVkCO2n6HB56fye1IhGR1yhSsG/waKiX
	nMkfGuKovO8seAO2kkCymhEuVSKYZ7S2+I75RP69nTBEqYv2OmXFfcQcABhH6tmLVAeMARwt/AU
	L1GJJwGmBqRkSCuJBttkmkbQXvUNk2dXZOAe32RtN7l+Up7c7/w==
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr38114721eec.28.1798620129096;
        Wed, 30 Dec 2026 00:42:09 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:08 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	liutong <liutong@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] perf: riscv: Fix counter_idx_base in PMU snapshot restart
Date: Wed, 30 Dec 2026 16:41:55 +0800
Message-ID: <20261230084153.81032-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004210_142634_85A16802 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liutong <liutong@iscas.ac.cn>

In rvpmu_sbi_start_ovf_ctrs_snapshot(), after for_each_set_bit() finishes
iterating used_hw_ctrs[i], idx is left at BITS_PER_LONG. The subsequent
sbi_ecall() uses idx * BITS_PER_LONG as counter_idx_base, passing an
out-of-range value (4096 on 64-bit) to SBI_EXT_PMU_COUNTER_START.

This causes the firmware to reject the call and overflowed counters are
never restarted.

Use the outer loop index 'i' instead of the exhausted iterator 'idx'.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Signed-off-by: liutong <liutong@iscas.ac.cn>
Reviewed-by: Anup Patel <anup@brainfault.org>
Link: https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2f36ecea3aa1..2a86bb4dba34 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1408,7 +1408,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
 		/* Start all the counters in a single shot */
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  idx * BITS_PER_LONG,
+			  i * BITS_PER_LONG,
 			  cpu_hw_evt->used_hw_ctrs[i], flag);
 	}
 }

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
