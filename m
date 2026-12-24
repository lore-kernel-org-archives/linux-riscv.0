Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73193606A321
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MHA7VqH5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxPZriui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3fMtW3PR5gl4vBbiO60NEwOmKCOf8w2DnTZeo3cg/+I=; b=MHA7VqH51Ko7qr6UZNXlzjoY9T
	K43ZAhAJQoOVePW1JicMx6NhTnOJW5KoAh30SBLVEpKxf8Ov5dY9AusaID+nm3iL9kgOyo8732GpY
	aXLePGFfWj2ygLrJ+/zED/LsDmHDaQzq5F7YMijwI3HzFrOot46fxcSF27LmBDQZNGMW3b0Oa/PzB
	6SdDEFZQ/wLQ9kKLrR/Yjo2wwRayBghZD0qtVumNCUW/l59x+n79f1FpS7iA/C3opn43MLAdPDD9I
	fCH8yzUK2bqYwZRZKaM8hQ8dLwZqwJ8JxzvQEEIAQFLL3BNtfh6qz6AaqCvtWcldT1Fud7loIX6kj
	k7yH6fwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg3s-0000000EtZt-3I0s;
	Thu, 24 Dec 2026 10:28:40 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg3p-0000000EtZ4-2KAr
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:28:39 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5282583eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 02:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108117; x=1798712917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=lxPZriuirqI/zVJoHbaGGOz6to1fev42ECDc4hauCkPb5hAqLRj5nukOGGooABVPmT
         jWEzVDAlv90ilsfgIUHyoqbWrDC27ApR5B99htNqLzWvkq/NGnnYbfwXDkRYm6Ujl6s7
         +ltPJmKOGblm8cLXZBCpAPctWc3+KL+9I+QyKN0vMJNo3XFROjHtpU1LUWDK0tsvglPQ
         bIWDodcQdx7mXGxjxl2sgqS0f0kSxiamhYIllWiEmoFrxqVr9CYu9jooUV65zADCRP21
         Qt94x6+PlsmAw4HGLI9ddIKiJPmm9iEBhZbye6eqCyLMs2BnWtkXp20T7sDL7jpU4hbl
         keQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108117; x=1798712917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=SCFmHOWQsGtCZn8T/0AyQfB5+k+W7Kvz8iwASB4Zv+L6MKHiSPe8g2m3JSpzVePySe
         xlvSdbZhRcwhU8LFaDOh10ovGi6kggVVvE0hGQWp3HJupzY2fXamrGCOp0FIeVUgyra0
         TN818i+jYH1mXdNBbJdabzVRaCLtdIhzqHIOMhrU+taT7a1QpwIWXvmkovEakgC3Pfh+
         aV5JWhvaqwluZ3gsrxIgOhIFNorXrpA0Wt6mEfqjjlOkGbKWZykzVSEB1CDj0xvHtds0
         1eRQkfo4TsZYz8t5Ac1J6XAfbfCBlRtGxltv2UtG5UK3ko/Jl9F7TlxlHbGa0lvXyKbG
         ZH+w==
X-Forwarded-Encrypted: i=1; AL+hErGKhjBBPRu0llFV+3eFiuBgbmJd0eQy7DWbQSN1WzrAaSgxSwI/AhkuDjUZIDirGBs/scAijwYdnXQT6w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGEeNj9PTrbJjTuXTSqUZoyhJ0zanos4yoJf7bNda/5Qqv58YL4
	N9l0lOT0aCui9K/DMMpJetPIDYpsG9CnduATxaT0XGroeIzNY1mfuv6R
X-Gm-Gg: AZFdTZcAMW19K+NP2GuGipNoWcMIleYwIQTFoy7k9+GlWJt+1LuH0ch30e/iWKjxlII
	OwALeIU9Dp4U57Af0j4SrOB0caI0bu0brIHB8ADKqfsQqaAzYyD2Hbk+R6beywtHoD7Si6x3V6C
	MvTkLTKxT1VQSf1/fYuXFEGsQkFfmeFUwlFoGyb3DGGgOWz6/HgJCnf+yJbgzFkHmaQSzJnW0BA
	lugAVb7jFrOdrulWgH7rZKc0xkWPayW5AX2fpBeiMZrRL22AQdXpOGlOL9uuCUkkvfQqy31kaKf
	pwiKkeLFcAHQNHO7Q6DrtVMFlVY5UmCRZWBTbGenqrr9US0qEmC9D1rhjHMLLlwoP8Q/UV4+gUc
	xjdW0xWzfo6J6G/c73kv+JOwwl2AppBczEVyYLsUFkedbeGk3DVKdMxV2cL36rnOUYfjszki7vE
	EcTVz/u9OUNMrpxKg9lzgiG/xAAFhGBH/DjmbSPm8cVhS6ku7DUv1oXISBreIZYiF3bedufu6dK
	Ye1XVApBRRo3bfpIigjhCnMImtb00pOJTvFiLCDN7wDC3ifLYj7O6dQr/xbiaH9qmar23hjWgbo
	UtbvZvL6TZ7zSwhpOOMb/L2xV9LSKj1uFZWxk7Y6EX3nrO1hsAUFvSJrB7UgsK73anWIljtHV5v
	8h+xXXYzBatOQUrxOtw7mJ6fWmp5huEXZ96lpfcc0KzgB99sdCRgENpZMOPqlTw==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr1047344eec.20.1798108116673;
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm16305497eec.16.2026.12.24.02.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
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
Subject: [PATCH] RISC-V: KVM: Disable vector instructions when userspace disables V
Date: Thu, 24 Dec 2026 19:28:19 +0900
Message-ID: <20261224102819.4149585-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022837_599962_125E1B8F 
X-CRM114-Status: GOOD (  13.27  )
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

KVM resets the FP state of the vCPU when userspace changes its ISA, but
not the vector state.  If userspace disables V, sstatus.VS stays enabled
and the guest can still use vector instructions.  But KVM doesn't load the
vector registers of a vCPU without V, so the guest sees what the host left
in them.

Set sstatus.VS according to the new ISA too.  Do it in a new function that
kvm_riscv_vcpu_vector_reset() also uses, because the vector registers must
keep the values that userspace may have set before.

An AI assistant was used to find the bug and to write the fix.

Fixes: 0f4b82579716 ("riscv: KVM: Add vector lazy save/restore support")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: vector instructions now trap in a guest without V, and
vector registers set by userspace survive the change of another extension.
The get-reg-list selftest passes.  Stable kernels need a small backport.

I'll send a reproducer to the maintainers privately.

 arch/riscv/include/asm/kvm_vcpu_vector.h |  5 +++++
 arch/riscv/kvm/vcpu_onereg.c             |  2 ++
 arch/riscv/kvm/vcpu_vector.c             | 19 ++++++++++++++-----
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_vector.h b/arch/riscv/include/asm/kvm_vcpu_vector.h
index 50d4789b9c..ca165a9c3d 100644
--- a/arch/riscv/include/asm/kvm_vcpu_vector.h
+++ b/arch/riscv/include/asm/kvm_vcpu_vector.h
@@ -26,6 +26,7 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 	__riscv_v_vstate_restore(&context->vector, context->vector.datap);
 }
 
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_guest_vector_save(struct kvm_cpu_context *cntx,
 				      unsigned long *isa);
@@ -59,6 +60,10 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 {
 }
 
+static inline void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
+{
+}
+
 static inline void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
 {
 }
diff --git a/arch/riscv/kvm/vcpu_onereg.c b/arch/riscv/kvm/vcpu_onereg.c
index f16e25098a..d159d17dcd 100644
--- a/arch/riscv/kvm/vcpu_onereg.c
+++ b/arch/riscv/kvm/vcpu_onereg.c
@@ -133,6 +133,7 @@ static int kvm_riscv_vcpu_set_reg_config(struct kvm_vcpu *vcpu,
 				  (reg_val & KVM_RISCV_BASE_ISA_MASK);
 			vcpu->arch.isa[0] = reg_val;
 			kvm_riscv_vcpu_fp_reset(vcpu);
+			kvm_riscv_vcpu_vector_update_vs(vcpu);
 		} else {
 			return -EBUSY;
 		}
@@ -515,6 +516,7 @@ static int riscv_vcpu_set_isa_ext_single(struct kvm_vcpu *vcpu,
 		else
 			return -EINVAL;
 		kvm_riscv_vcpu_fp_reset(vcpu);
+		kvm_riscv_vcpu_vector_update_vs(vcpu);
 	} else {
 		return -EBUSY;
 	}
diff --git a/arch/riscv/kvm/vcpu_vector.c b/arch/riscv/kvm/vcpu_vector.c
index fefc2857f7..dba19c94df 100644
--- a/arch/riscv/kvm/vcpu_vector.c
+++ b/arch/riscv/kvm/vcpu_vector.c
@@ -18,22 +18,31 @@
 #include <asm/vector.h>
 
 #ifdef CONFIG_RISCV_ISA_V
-void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+/* Enable or disable the vector unit of the guest according to its ISA */
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
 {
-	unsigned long *isa = vcpu->arch.isa;
 	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->sstatus &= ~SR_VS;
+	if (riscv_isa_extension_available(vcpu->arch.isa, V))
+		cntx->sstatus |= SR_VS_INITIAL;
+	else
+		cntx->sstatus |= SR_VS_OFF;
+}
+
+void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+{
+	unsigned long *isa = vcpu->arch.isa;
+	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->vector.vlenb = riscv_v_vsize / 32;
 
 	if (riscv_isa_extension_available(isa, V)) {
-		cntx->sstatus |= SR_VS_INITIAL;
 		WARN_ON(!cntx->vector.datap);
 		memset(cntx->vector.datap, 0, riscv_v_vsize);
-	} else {
-		cntx->sstatus |= SR_VS_OFF;
 	}
+
+	kvm_riscv_vcpu_vector_update_vs(vcpu);
 }
 
 static void kvm_riscv_vcpu_vector_clean(struct kvm_cpu_context *cntx)

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
