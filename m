Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161EE606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TIm5EutA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsZOcLxr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8AsBvxn/c/Bt2AMjVZ63NDUqp2NhxVL1BDwxpPZFzgk=; b=TIm5EutAivXwhK6laRKy6lHKvg
	ywnQHnKVtDNyf9frBkha+qK5540lFHVUTrTrh1yXR6gcmoLNwPWNtCIQWxJIULy06MBAeuLy5j9xb
	iOh2SZhD2sguUNpYNdXlWjeaU9haBZHtRfcsp6yL2UE/nP9auYhsxuuSDkGDAnMr/g/WqCA24xRI2
	WFQ1IfRE3+b92uJGMDHC4ZTZkUp24ZGShMRevEkTxX+N6aQCIV25ivDSmiQVHoNxhAz3DlDR2GZii
	SBMZy4O2MXyYV9aCT8mO03gZVM3hdQPSXWS4P8ms/fedj5LzGbkrr35Ib9dhtMrQkEzvkI3qU5S7A
	bFaP92YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfwY-0000000EsQA-1myE;
	Thu, 24 Dec 2026 10:21:06 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfwV-0000000EsPQ-0Ufe
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:21:04 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5d60183f9so2570672c88.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 02:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107662; x=1798712462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=LsZOcLxraYF9WQJ79ezgHhoAsd3/bO7JyZ6yWeRiwQNSMgrBg1gYu+jPHxVewy1O3n
         QynIjGVvseaoSKF6GL3Ws8+0U2G0/gMZmPkGHFxA2ZdeJ3f+PcbcmlTqmXT0SvfnmJu2
         lGBhZz90HrK/4rzZsRhiVe15GcHI4BZ31u0lEtRcNp+9klkPNX62DuLKFDn0AAdqbDOo
         x5JY3pH+BLy7cVheUso6ypI+kBKso6/r53LkZJgZ8iW2MfiHHvWrLkJ0ZIrctxPW28tS
         yXzagVD6PksiF9/epqlvArPP8eKpUxXV1UrvX+VpqcN4/YGnnjgbNF80FYB8fVcVXOwO
         mhvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107662; x=1798712462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=vkB6llKlX9+tdc/q9dgpzHDXKNExGYwSiKUCuRYLgQeqho7rdjKq4KeXJZX0lzGTc5
         +efMxuIbbJKaa3NDZZ9zzk9cEcOHubhkudiLviV+ptkfNIVFmj0F3psRnQRtfd4O4dPV
         2v65W1MrzyJV7IM3vNcKWTFXtvdPdywuofec3hshWxx00PvFtmhS3DI9h1xn3xZg+VX0
         t8IQo011xysR3ZsNzN8Baa2iec7ylwONNBlFNNlqjoH0N8AJYFEq8+aPfU4S6iUHvgHC
         NbX23Co0nYS5JMz0VRsRKrseEOB6w1h3xHarIg6PJY3Gas0Mv8kVfgWOCzvSFgKAcA6V
         mTLw==
X-Forwarded-Encrypted: i=1; AL+hErHAAOLUCDBNANwe4iCZ6p1DJN73D/qYGAZjHmuZkwa4BKzsQwHTYQNFiJjnlp4SL+5V2nst/NhPAm1kgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGLMbb7LLtTfkmlgU51QJAbsOd8X/mE7kI2RfFvKLMLZ6mW+nJ
	pu6OrXQ0DDVPTIlSUUoTP9oDhqnSYxewPC9m/gK7H7+Yl2vc9U0EsC6bISNkrXDJ
X-Gm-Gg: AZFdTZcgkvrEHtAJErFHyNIRHbYykJggvedsE0/ntkZaGW0+WtjrhTGyXALTK8DNXfA
	y29p8SPLfq242RkHpzK0pEXPnOniCBXKKuSgvV531NMnbPAOgAIglVqqemFAS3Hypceo0XJjiQJ
	U2Mhz5bh+ndd2BuqMAXfgImtuoPVmuJtwBWAjLPoKN+pXZNXPD74NA5eZSVrFVhfBc2ntT+kfhj
	rlB0DQrTzAPvgPy0zZx2JZwrlwsOuFWV2vw9/650iTW3eGt4/6TRm0ciIrIatW7OnlkUBiaJ4sb
	MmIpYGHLFfR/8TU98eFde83BHbBmgPrXaMZOZDA58F4kELdIcdqvCyxmBRXaFizHRmNpuNEpEQR
	UZNykqT7zNfER9l8OwqoIdnDBcpqk++LEJpPybGgUXIXIEGGLnplLxETHRu4MIHdM1WbcgANQc5
	pQxefEWyjPwZmqyjVxrfBbqkkpJ9xiUF5i9WbFhHWMmxu7DiU8ZXFJsHJujf4hi+2vqok1OowwM
	Fd5Twnt34bOv7LaC9eWmCFfeAvFUVmIIkCf5n+Xv65yLlo8PLKsHwoPBzd7ooQMmFxP9wKUjGN6
	0O1/Mq6j0bFSqLWeYEd8dABNI/JUTuEI3OfRyx9THeaPaC5Rf+Pc+9bEVuK+JFrulQGIsnoBCe4
	sMESqvi4V5tXpszGFfewsa7uPzNTF92PwYOaWCsgz
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr7613546c88.13.1798107661640;
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm56681980c88.11.2026.12.24.02.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: anup@brainfault.org,
	atish.patra@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Don't count hardware events on firmware counters
Date: Thu, 24 Dec 2026 19:20:49 +0900
Message-ID: <20261224102049.2663606-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022103_167822_14D70320 
X-CRM114-Status: GOOD (  13.22  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With SBI_PMU_CFG_FLAG_SKIP_MATCH, the guest names a counter that is already
in use and KVM skips the search for a suitable one.  KVM doesn't check that
the counter can count the new event, so the guest can configure a hardware
event on a firmware counter.

The rest of the code relies on the type of the counter:

 - A stop with SBI_PMU_STOP_FLAG_RESET marks the counter as unused without
   releasing the perf event.  kvm_riscv_vcpu_pmu_deinit() then skips the
   counter, and the event outlives the vCPU.  Since commit 16b0bde9a37c
   ("RISC-V: KVM: Add perf sampling support for guests") the event has an
   overflow handler, which uses the freed vCPU.

 - A read uses the event code as index into fw_event[].  Only the codes of
   firmware events are checked when the counter is configured.  Since
   commit 99594f75b49e ("RISC-V: KVM: Fix array out-of-bounds in
   pmu_ctr_read() and pmu_fw_ctr_read_hi()") the read fails with a WARN
   instead.

Return SBI_ERR_NOT_SUPPORTED if the types of the counter and the event
don't match.  Without SKIP_MATCH they always match.

An AI assistant was used to find the bug and to write the fix.

Fixes: badc386869e2 ("RISC-V: KVM: Support firmware events")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: KVM now refuses the configuration, and the sbi_pmu_test and
get-reg-list selftests pass.  6.6.y and 6.12.y need a small backport.

I'll send the reproducers to the maintainers privately.

 arch/riscv/kvm/vcpu_pmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..7c81d2b0aa 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -806,6 +806,13 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 
 	ctr_idx = array_index_nospec(ctr_idx, RISCV_KVM_MAX_COUNTERS);
 	pmc = &kvpmu->pmc[ctr_idx];
+
+	/* Firmware counters can only count firmware events */
+	if (is_fevent != (pmc->cinfo.type == SBI_PMU_CTR_TYPE_FW)) {
+		sbiret = SBI_ERR_NOT_SUPPORTED;
+		goto out;
+	}
+
 	pmc->idx = ctr_idx;
 
 	if (is_fevent) {

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
