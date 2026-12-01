Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBF4606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 03:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JAdSXTTv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a55At87i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cylAMmsRQAXaFE3KLML8nTqlQnDUHM8Al6mQ/BrLDXY=; b=JAdSXTTvMxFAVBX2zE0kAiAbbi
	4ChqHQ3s4dvX8Xpj2RjwTkMHoMH+am3EE2J2lgIvusX2/nfGRbtWwe9Zddn99+smzbLAnnkmly/ae
	HT6h1PLDq3zx6NNf8Ng3gvLpjPzdQIXMoRmhYpJEWJbCL5MT6pkDAuEaLfhxQ3FUGdWUfE76Nskbo
	u5SYwbt2q7sSks1OK7QFfWdlZEF7h3ZHdKmkzUWYIp4tvjQOYlOKRzv06KZ7IpYT+uVpigwUDpbXB
	0Splc1dstxwnPQmAsvGTsg9io40u5eNB+7XKI9hN+oE7OgVTVwC5BI5syUq1HS7Da8mXeVuR4eD1K
	dQwjP70Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYF21-00000006Up3-3mgH;
	Tue, 01 Dec 2026 03:59:53 +0000
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYF1y-00000006UoL-1FDD
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:59:51 +0000
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b40a2025b0so771473a91.0
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097589; x=1796702389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXreIexpxLl41tC32Yh4UKH8BI4r2PafZ3CmQY1owok=;
        b=a55At87iybCu2E6AxoVbrp7Ji85EoUQxFDdd3+TitO8uHNYe6cblntkJq5BDb9lDbv
         vZccA25B+r0SSwwrWVR8erasxfnrwBJt4IPMD77HCfggoQ37JvKFffRH9GPMVdwmyAcN
         S49V7htWnlcHmePMdSh7E3TZGTEWyVvRmwjreZPO1gSoSQioktgmnEAUEWhTsvS/NXke
         UAFPpJqiPjyhDcG3ZYwfp9anPGxSA/MSD3jlmXVvkORdgc+B2EWrcnwXQvCq0OG+yHJZ
         RFhf0t0qkkUwYJ47q1njaefbln1rPdV2FauUA4XJ52YJbxg4QSHd7ybKxOwI5WL7Jr7M
         8sbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097589; x=1796702389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXreIexpxLl41tC32Yh4UKH8BI4r2PafZ3CmQY1owok=;
        b=aWTZJlwnKI96ui3akR1tlgp+A0laq2ghepmqQC8Df0qQjfU+v86WNak1dcMo8Pd5jO
         F1z9ebL99Xy9eo10scFq5EnIq+bBIIF0UaBA0mE4s9vDG4a+gXxwcpxGmNH7oitT/v/Z
         7SnNYwgNap1IdoMbRBrSP8XaEJOl7j9j/FGJP9emhRi5zDy81YhEzPvDzE0Ek+nYYq+O
         +PE8gEuPzOKsZyAWr1xPmyV3s3tz5X9Kgi7D8euLSwoIsOPnSQYgA54JnSoabQ1w+s0O
         29pk58zhMZLqwRfLhRlj7kUUj6QyW/dM7k9z5/Haitn9cYcmSmT7pO0j89g0u8Qsx5rZ
         tvSA==
X-Forwarded-Encrypted: i=1; AL+hErEL3KTPUlwVSiM1XKWy5F/fVPtfMEk0tO/YpTuI8sndXl8pY0XD5mPv+fboWlkTLSf6OTp7D+COhtLYSw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+9ejRyuFqHeknIqBcACQ54JMTORcqi+O+7Chasv9YfpMbJfiqv
	a/ztI4Q7CvtvIkDgkMuBPx7tF87KNOW4lHNao9mujASXo6XP38fBjh12
X-Gm-Gg: AZFdTZff0qpuBRHMe0tr6XYUIB/i77Bh9IBFeafvuoEl+X2NcXDr92Q3udHcq9bR1DA
	HgBQEV5tJ4+UMpfkExCTKBJMrtzbq1Sx3Lyv4GVJgPLFfClWZSdA4T3Nqpd2psn0srLXwvc08fk
	8jHHYrW/NqvVWUS+1scZy+/B/bqaDPy6rbueYjoIDwvWEy2GeRiaxIxXl2j8LZo7kcnxwnNZSDY
	edar+C6mpybkZtPcrXeprjwFfNTMkU9QJzeB+qjYZs7X8wV0o81l/WRmQV1Ak2gB8Wk0XUvDZSV
	mbgWN1xMbbeYL34T9dknfCx6qG71fXdOTXgMjqCdRCoT045iaNzvPIXApBn4s0XA8gQEjHSRgnU
	7FosjmPziB+TgYfm2q44WTBQkzXTYoDx9nh4AqPURLm7zMlj48Wr9/3A5tSlt/n+eKloRqXGZo2
	I+2pJBSIuIXkuLxs7SLXYVYfVP8DDmQ4Li4cjym6fqmSIk8PqqN0ksRdCxNbukLLrKS6BN0/Lzc
	pmrERgfzhXaHB/Id3tS9dvzEyoJq9W2gJRpcpnitS/rr4bAoGl6zYhXKCPuaYIfn/Iy3WofpUUe
	6jpjFnToXk+M9rOtO11QolD/apNlh1OqMDjbhe6jAOJK2Kamau8PzTE8a21OwoRim4N0eNKW51I
	p9L+M1kF9TS/10jm354JS7VaHwk/b
X-Received: by 2002:a05:6a21:2c15:b0:3fa:349a:f54c with SMTP id adf61e73a8af0-4014de5db82mr27983379637.30.1796097589072;
        Mon, 30 Nov 2026 19:59:49 -0800 (PST)
Received: from zihui.lxd ([137.132.218.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285ccf4sm18243323b3a.12.2026.11.30.19.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:59:48 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	Inochi Amaoto <inochiama@gmail.com>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] RISC-V: KVM: Redirect software-check exceptions without henvcfg.LPE/SSE
Date: Tue,  1 Dec 2026 03:59:43 +0000
Message-ID: <20261201035943.3737302-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_195950_341197_46BA353D 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Landing pads for VU-mode are enabled by the guest's senvcfg.LPE.
henvcfg.LPE and henvcfg.SSE only cover VS-mode, yet KVM redirects
software-check exceptions to the guest only when one of them is set.
When a guest enables landing pads for its processes but not for its
kernel, which a Linux guest does on a vCPU with Zicfilp but without
Zicfiss, hedeleg does not delegate the exception, a landing-pad
violation in any guest process is taken in HS-mode, the
EXC_SOFTWARE_CHECK case leaves ret at -EFAULT, and KVM_RUN fails. An
unprivileged process in the guest can thus stop the whole VM.

kvm_riscv_vcpu_trap_redirect() has the same condition on forwarding
SPELP, so a trap redirected from VU-mode loses the ELP state of such a
guest.

Redirect software-check exceptions from the guest unconditionally and
always forward SPELP. Without Zicfilp, SPELP reads as zero.

Fixes: 864260d71d82 ("RISC-V: KVM: Handle software-check exits for VCPU")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Tested in a nested setup: QEMU 11.1.91 (virt, aia=aplic-imsic, cpu max
with zicfilp=true, zicfiss=false) as the machine, this tree as the L1
host with KVM, kvmtool, and the same kernel as the guest. Without
Zicfiss the guest enables landing pads only for its processes. A guest
process enables them with prctl(PR_SET_CFI) and jumps through a6 to a
target that is not an lpad.

Before, KVM_RUN fails and kvmtool exits:

  kvm [66]: VCPU exit error -14
  kvm [66]: SEPC=0x1075c SSTATUS=0x8000000200806620 HSTATUS=0x200201080
  kvm [66]: SCAUSE=0x12 STVAL=0x2 HTVAL=0x0 HTINST=0x0

After, the guest kernel gets the exception, the process is killed with
SIGSEGV (si_code SEGV_CPERR), and the VM keeps running.

The SPELP part is not covered by this test. Not tested on hardware; the
test program is available on request.

Assisted-by: Claude:claude-opus-5-5

 arch/riscv/kvm/vcpu_exit.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_exit.c b/arch/riscv/kvm/vcpu_exit.c
index cab46eb32e9d..e1c440c7d441 100644
--- a/arch/riscv/kvm/vcpu_exit.c
+++ b/arch/riscv/kvm/vcpu_exit.c
@@ -175,12 +175,14 @@ void kvm_riscv_vcpu_trap_redirect(struct kvm_vcpu *vcpu,
 	/* Clear Guest SSTATUS.SIE bit */
 	vsstatus &= ~SR_SIE;
 
-	/* Change Guest SSTATUS.SPELP bit */
-	if (vcpu->arch.cfg.henvcfg & ENVCFG_LPE) {
-		vsstatus &= ~SR_SPELP;
-		vsstatus |= vcpu->arch.guest_context.sstatus & SR_SPELP;
-		vcpu->arch.guest_context.sstatus &= ~SR_SPELP;
-	}
+	/*
+	 * Change Guest SSTATUS.SPELP bit. Landing pads for VU-mode are
+	 * enabled by the guest's senvcfg.LPE, so this cannot depend on
+	 * henvcfg.LPE. Without Zicfilp, SPELP reads as zero.
+	 */
+	vsstatus &= ~SR_SPELP;
+	vsstatus |= vcpu->arch.guest_context.sstatus & SR_SPELP;
+	vcpu->arch.guest_context.sstatus &= ~SR_SPELP;
 
 	/* Update Guest SSTATUS */
 	ncsr_write(CSR_VSSTATUS, vsstatus);
@@ -275,8 +277,7 @@ int kvm_riscv_vcpu_exit(struct kvm_vcpu *vcpu, struct kvm_run *run,
 		ret = 0;
 		break;
 	case EXC_SOFTWARE_CHECK:
-		if (vcpu->arch.cfg.henvcfg & (ENVCFG_LPE | ENVCFG_SSE))
-			ret = vcpu_redirect(vcpu, trap);
+		ret = vcpu_redirect(vcpu, trap);
 		break;
 	default:
 		break;

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
