Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876A3606A323
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 05:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKpfT3dm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WqDZicLn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O1OlhSJb/KN03V6a70wKarwYeb/VyqysqaewtCif9bc=; b=NKpfT3dm8HMEoIiLEeqq4SKeMs
	aNXrrgHo1MHQmmeGfDsgIajIHJauP5FINn4aXdlWK1YiHIZvgZQZfTEaP80BP1lJMGYFRVUh8Y2iG
	YYkzmyb8na38Eh2oUUog6b+hbBiDrXoGktmdP8cm7WA3RWLj4+NkE09yxRoMXPQrnqSp28DyTMAmP
	mSvSmVouLibLnujiYVXceY+hTrx6IOtu4tJq5eBgw2ehZLHel4Zvc0Np1wbY0ykpPTCLstunbSMzl
	9qRRLO8ZkFTu+1YL6uXe8MtcCj9gkYeKczCxUK1kznRIE4IABhCAT5NMCW5V5omySNuKOXAKVIkHm
	oe3/oXeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX4K-0000000DvXw-3sz5;
	Thu, 10 Dec 2026 05:51:52 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX4H-0000000DvXK-35BQ
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 05:51:51 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so992173b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 21:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796881905; x=1797486705; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=WqDZicLnSR9aPSDvT6D5Oh7PDwhEaS19YmNukjY53cIFOr21TRGoiGCgDyBoy1AN7H
         m48VZW9caKutak2CofmPGy7OoU6dHdGf2wYOc45GV5VaOxBXkHSQql+ItKABr65EX/zc
         AHdkiKexan9dc+Pokuk/5uwtle+k+yy4QgCjR6uZXBtiKTH6JLkve8kLuUiEP8NhVgF3
         os4zNccrVJdCi1ug+Cc9F5pr7k9Ke3UqdwbHoLSFqpTF1A1812fgrxQVITAqjbGZS9wa
         nekyY2M5JbZXYRsD9AsOORYtqViXwie8IWissgs7q1NqIwHZK53SZEX5bZ3sjamR/bij
         R5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881905; x=1797486705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=gnU/qyKe4hI2obBBT8hfrOXl3Qaz+0tSznf9draOqhBpJ3Ncb997u5ngNM4KaNZ9W1
         pkw/2nyD7UypvuLDjtSieOY5UrekSlI5sFA9JOl1JzgXHf+WGd+8Vj+7F7q9dwROxM9L
         BODZIRu97yfg19QBfSEQtlB3LcepJi4Uft9AwNd2qI95vutGm9JprVYLWCXseO7a7Wzh
         R+4vVzwunlTZohGcfnNPJBBeAKWpLTsxnPW9bIybI/vNfHIqeGdJYFCcnWDvGp2bvYAp
         WPuHlkmAeKIu4aS8D1GEAr8OfrbTO23yA86EO4upbzVlskaHDFhLYjpEKPY5fhA5KxPV
         nPsg==
X-Forwarded-Encrypted: i=1; AL+hErEhU3B/uAuHn2GZipgKnLh6TU+mN7FozcCy+7Y67V2pZ/Ktykk5ar8K+f+pkO619qo23TGX7hFS5nWhKQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHPggDtzizz7mcCRhAoGozZkS3QZOTUGWQWt2CWYBZJR0wMC2Nt
	AWLMb51kdK7asLmT+SIQBBiwLt7neS+AxsnAKfApmLpsNDTw37hveysY2L++AI7iPxg=
X-Gm-Gg: AZFdTZcOayoU21VrpoxAW47rUIQOOOq/kpO+HduP0o5JdgsOjkucecyPzIwN6bMfSJk
	QNl4O7jcoxlC0SlqmHQg2BhNN3exCnDrb+q61ddVlT7kpUma1BNU4OPtY3PgZ5f6cONs5QbcvY6
	WwqRFNxLk/zQu5+eqYGU6BaRwLjMyJey0o5Ju7lm1jKvEz0gc5o1OGzinmPsKp1rHqvbkSl1Bno
	kTyIr3GGLkDozgQCl/stbhE8rM4/wsjmCWU2A6juI64oBcNXj9k0ku9bmZ3OFVysnb5/LpbFyHq
	+IBBbUCaqYq7HaxdgfTkX0rgsRnvYUsMpXCPonDT1cmBfylDrrUaReborwc2QwP0spIa9bZ/Nw4
	SJIvwNHArqszKvQjixk0PLEg2OwEA8e/9IEdIv9mk+roz4ndOVdGglHfKbHNy2u+UhC1ro1p86v
	e4C5Hy5DtItGc5dcOVpA4iEqIR3rX4ZEi/QtkvffQbjb5WvBkV2aFVlBEwlgPyFtZDaFhhTF2fH
	/hSwdRRkNhn7Tako0TVNk2NeYUCY+tMlgSSrpx/IUljfFPRZA4FUFfIGpb+ZBqjxRTO729Zd/P2
	8p11ZOlrGEF58WikJ04ok7wENG0+JWO5VCxNcYgeFVdjrPcJ/JnI5DtBi/4AVrBsWzM=
X-Received: by 2002:a05:6a00:1741:b0:8e1:d974:cd9c with SMTP id d2e1a72fcca58-8e4fc477376mr4900334b3a.44.1796881905010;
        Wed, 09 Dec 2026 21:51:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm2724772b3a.5.2026.12.09.21.51.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:51:42 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: atish.patra@linux.dev,
	anup@brainfault.org,
	will@kernel.org,
	mark.rutland@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	thecharlesjenkins@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 13:50:41 +0800
Message-Id: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_215149_764010_1BBAD61B 
X-CRM114-Status: UNSURE (   6.97  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After unbinding the riscv-pmu-sbi driver and attempting to bind it again
through sysfs, a subsequent perf_event_open() dereferences NULL in
pmu_sbi_ctr_get_width().

The built-in driver initializes a single PMU at boot and has no remove
callback. Unbinding therefore leaves the original PMU registered.
Rebinding fails with -EEXIST, and the probe failure path frees and clears
the global pmu_ctr_list still used by the original PMU.

CPU PMU drivers generally do not need manual binding or unbinding. Set
suppress_bind_attrs to disable these sysfs interfaces.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 1 +
 1 file changed, 1 insertion(+)

--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1587,6 +1587,7 @@
 	.probe		= pmu_sbi_device_probe,
 	.driver		= {
 		.name	= RISCV_PMU_SBI_PDEV_NAME,
+		.suppress_bind_attrs = true,
 	},
 };
 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
