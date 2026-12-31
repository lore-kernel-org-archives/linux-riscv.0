Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745E5606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wPBeyPRL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V46w1f8r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fqScf9tJuBnnMp4TzD4GSbptY785eqFzeT1Ux6Qd0L0=; b=wPBeyPRLpNRmjqGcCUzNL7HTfE
	m1zcRU0ipAjaLZuWkL/Shg5D7blYOSc+BdCWv5t0uZpfniFC65LkpaF9dCjSQQPAKkusq7J7WbVZS
	ECNnvm60s/tSTN2v9QLz1eF9s13+7K59Zt+3i+9/nfW4jPNLiJVpkFrlGZ8rF3BRbMnR8Mo5COl6D
	EU6IpFacEMivMzVAOiroRLU9TFRCANpCXAaCvoMEDmtnWF0HHcT0HVjbCY++rzcClDlyy2COLRGSh
	/DwoEc7x6hfSKvc95i4qUU0X61aZ6oA8dJA+yTen5OJuE9w9OwZKsCGYQ1gD7l/KJaSklzbNu+iyP
	ioe5Mwxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjC4n-000000075lB-2YTE;
	Thu, 31 Dec 2026 09:04:01 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjC4k-000000075kV-2eCd
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:04:00 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38aa42d64daso13266462eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798707835; x=1799312635; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=V46w1f8rbYECN7dCTcMm1ZqugKCl7RJGFn6dZRVtqN77cicgt7rJcOu4wx6v7TZ/Uu
         Nlzrtp7Nf4eC7S+xIcO5+2AVQPKGB24eC3rf3zunVrJfjT3H+R7kqBMV9FdYLST6bhda
         riowtzItdxlJ2aQwG7uFQNJU+DzaI4Qg4A2oL49YFX2qjeo9iduzMm0/Q1Q+b1I0URVN
         B2Jkjkx/Kc/KZZlCBgGHQc2AzrzMWzYh72DNuwVj1AMfq5LVZp3cGMIqY/dPVfwo2xEw
         iXGgLCV5TNN9qvmhKYqRfcPaFBQD2q/3yz5LWK8DeNW/XouRVSWHhYxrUp1HK//zs2yR
         Pntw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707835; x=1799312635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=1qohByU4MijUKyLvDnLMVixkC48emqi5crlwRqlfYQ2C+VyJbvmqdX5j5oqfE6kyNR
         zaupTW5mvvndoVPJHUOtoC4NvWn5ZGrsd4fGep8ZQyvjgnhZx91KbTiM96dZiuU1VRze
         /25xubycz12fveVLAj5/jhWSVZfpO2WBZpzB1YfHyB9gEGCeJ4V2MY/CKMmlNA9cnxgP
         wgW5K5khqBbmHK3mZ0oEW7EHu9+s0qBSDKF35UAe2h8Rp/NSRLyXTBFtTqkMQyinIABw
         BU6nMlTB2ifY7k7ur7HgdNVcOZCy41zCVtcmuK1xbwOWkLKgXmNvIRLTwzG+0ZQcgBvF
         ScLQ==
X-Forwarded-Encrypted: i=1; AL+hErHXWiryVQBFYAMWP7rgKVLi4YsxEnHn7nRlUbbm74zcUag9YGKHIQqyCArOnFU9NIbc+SozxmXLmreDDg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG0io3lVVGArx3m29BjiX87vG7qcioxZkNH/wCO67QiTq837Xlm
	0pT+yGBMXo2snZYuofRpZwBqkSL0R/hg4JZ3iKLt2wHJ7WKso3ptBHrIuSUHGjnSJkU=
X-Gm-Gg: AZFdTZcu5s6CZvrbkz6tNJe3I1Ch5wSRVK32V6QiiU2BCBMhcf80fNeaA4Adr1fTg6K
	G3ZOLwLqYDdqBWufEUQXzfy7sGqlOLHDI+81d+C41RRCADaZbq3wU1MHU8cEqAUkmDvwl5JEUqx
	Lf4bGQoL93OSgXGswV8NLcTLj+Yk7Warb7Fhp+htDGvXgcF72modzzEhmX7gdGBWGXdLgld76R7
	uyb7UdQ9qBo3gwbdraPU9ZpUJWxNu6On6dR9sec7zUDsUkSRtrIyJSgULpskdlNQcqV3M9YRDdk
	gZ69l9bhH+sogNb9CkLRN0Gccp/BQ9JBlH7nXL8xH7NSK+91rJoNnEZxkiQixforHX7zhhNucSp
	H9LpnMNgmOhA881Njx4+Zu57bZB2KDyAynYUS+RvSVilOt0FIp2JQtR1Edpz7eV50QjFUGXciXw
	gZ5Utd6l77xKBUrvg6NisKuVnE5BRQPjbexTPHb5vfyqeNxzxG7k40Onvggp2+qFwXxHu+TnktF
	Tevg0Sr/ojwDt2HvHLIWqW5o60Ct5YToZRKg05wCdnZ4zCItJDCz5STh5JSM/I0slhlwuDbBWJu
	PrjsyM7Az9Xn9qmVT3eErf64sJuF1wQgWxleAPXlhiJNGwbQ7BLforxRWGu1IAnCvfU5a7IkZBw
	u/VFAB1HoTUsvUibOjzGuexCu5ykb
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr47146461eec.20.1798707834422;
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59774771eec.9.2026.12.31.01.03.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Fix overflow reporting in PMU snapshots
Date: Thu, 31 Dec 2026 17:03:47 +0800
Message-ID: <20261231090346.89328-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_010358_678040_4E5F4311 
X-CRM114-Status: UNSURE (   8.43  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

COUNTER_STOP only sets snapshot bits for counters that overflowed.
If counter 3 overflows in one interval and only counter 4 overflows
in the next, the second snapshot reports both. With RESET, KVM
clears the snapshot bit even if the counter just overflowed.

Copy each counter's live overflow bit when saving its value. Use
BIT_ULL() so clearing a bit preserves the upper half of the 64-bit
mask on RV32. On RESET, clear the live bit and leave the snapshot
intact.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kvm/vcpu_pmu.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..db4177939d 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -715,7 +715,9 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			 * which indicates the absolute counter index.
 			 */
 			if (test_bit(pmc_index, kvpmu->pmc_overflown))
-				kvpmu->sdata->ctr_overflow_mask |= BIT(i);
+				kvpmu->sdata->ctr_overflow_mask |= BIT_ULL(i);
+			else
+				kvpmu->sdata->ctr_overflow_mask &= ~BIT_ULL(i);
 			kvpmu->sdata->ctr_values[i] = pmc->counter_val;
 			shmem_needs_update = true;
 		}
@@ -724,14 +726,6 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			pmc->event_idx = SBI_PMU_EVENT_IDX_INVALID;
 			clear_bit(pmc_index, kvpmu->pmc_in_use);
 			clear_bit(pmc_index, kvpmu->pmc_overflown);
-			if (snap_flag_set) {
-				/*
-				 * Only clear the given counter as the caller is responsible to
-				 * validate both the overflow mask and configured counters.
-				 */
-				kvpmu->sdata->ctr_overflow_mask &= ~BIT(i);
-				shmem_needs_update = true;
-			}
 		}
 	}
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
