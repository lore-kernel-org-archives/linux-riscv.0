Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B218606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 03:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3yZaGmVt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfjYurWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jsKB6DIENHPYZKFEezmdZ0bndPsqfloylXQ4AX8g6wg=; b=3yZaGmVtdQlfs38wIh1PDxzwob
	QlbchjUKxe2QnVzwZ7ccWM6Eng9+EkCQhX1AMe9ONq8mZD9NkizPUwPowFjLP7ss3SJV4mT+yS638
	4VkfV+GXL2/ganm51PlgXn+fksJ8QMETANWUFOplPM2gR2cEDEBfg8V0jaJB3UxlwIy2WGEuAYxzB
	Qu6pUKgEdmk8H9s+pP42gg9QFzBczoMLVluGk2xyrPJLkhNWwcOkHfvCNVYJl6fNC1MzM2AnUVooX
	xoJeIg0b8G4ZKeU7QB4Tk1WktMNj8jjKM5Znv1ERbPi8S6toVN24M/vM2dC6+cGraER045RRus6E/
	8KC7NbBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEwb-00000006UKa-2gSn;
	Tue, 01 Dec 2026 03:54:17 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEwZ-00000006UJq-2vbm
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:54:17 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f138cc0a18so8091405ad.1
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097254; x=1796702054; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2to2gzsgMp+5O+O/vMja/CzuCJh4wTuDlRkSGkeras=;
        b=JfjYurWhqgqN6r7KFUmO3Yel+ZT2mvH4U4h9Y7EXZ/5b85tihYVg/UDsfaJiTAiOF2
         Uq3KBz2ZNcgGKajcGh0pt2fCzH+kdRTJFJvjNDYMHZaU5vLj+CtzvdgAfGXc8vmATYAr
         IvcdXyZ8UxoWeEfSRs8EPrVpw41Kc5wssPimOAxD7RlCPIpYYhTjhB3Pbw46tm7h/nJu
         LS4y29PM/5OnTxPR5C84EesEqTS4qYjbZ6cCJMCclF8D3/E6VyXpw/ghZbFbbT+zGv+N
         iENTqkVMVMFbdQkNdMgvqhWO1rXBKzp+8umJqLEythADx40SykXlg6ozy5knhmzxdRwi
         GoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097254; x=1796702054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2to2gzsgMp+5O+O/vMja/CzuCJh4wTuDlRkSGkeras=;
        b=Fi6SR0coxIp7yn9AFf9IPnTa4bDhbLZBPBK0FmAIcrzb9id+m4tBOOPPCEvQ2GrrIp
         4D2leV0nBo3/K0XjmPaOKUBISTCJz1FoCRYqR1nWOnIQy0RwTY4TkUAmsGtDono/tAQP
         Z6Oh78t8C03MxwX3VQ7NueNGuUiFOQFPOZfoyWBb81g4lvz33T5857j7ST4+31IGH8Lj
         7X2r1bUAwv4xb7ZaTXvX8p6BXi9CAj0SNSW5YsGLBY6FwWGKr3+KUbLl8EBBBAEF30zC
         9xtVXuUJJKm3ayFaqhfuuEngSpX9POMV/EzrvR7isZdm3uP1sq2ovAMBEZ+Up54EVQdZ
         S7dg==
X-Forwarded-Encrypted: i=1; AL+hErFNluHa3ZXDxwYEOFLzcXXKQZQbbJnW4Q/fiykyc8JmNLuVnIZKOMg8r/5cMBBcQkooHs4/YR0N80u2yg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9QJ83JlSSlIetP+94ZXq7uqAvTx+U+GOwrfLiIc5RYoO9LVkIn
	pVVzomK55eTsp4LF9y0LUZAyU3GIKUyybBMjMkIA2d43iKBBPX2MKOdN
X-Gm-Gg: AZFdTZdJk7uWBLVIJf/1C8rzzmobtn8lxPx8vJkn5f3YeYZ9YDXXtowQ40ymgscOEPp
	Dy/CAcJVus656mQCJBTNnGCyd8O0luWsLOjHlj+L1/C2eK9GDE9uDGMrAYuQ3FFMX2WdPNQV2vp
	lK0Ldb+EVC1ui7cgcptgBJ/Wyh8it5DD6QecZzzz+yaLZ6zN2STthgiEmT8KkihdOPfNGmACh2N
	C1VBDqz0WW/jBmL/VJ45ft/wFna/RC6/BsbyzXC2xuxsAB0DHDey9RGFXnSXTccpOYTEMSQZFWK
	2PXkDyjV5vfHHw9vKTI4pv+4/wEsGgtvvoRwGiIS7vlSzvzrwaIhXHTGID1oV0ADTbprMJqrCVG
	DRA57g4jWJzO0ggfa40T5u083kNcjq2rwiC0F8yqOHQHSI/ozzDji2VNtL+7vZRgcUoRd3Hzkh/
	vDUaCGiacVjczxDCU1dZ8WTEsXIQt3U9RgXdT0iptnSMNLpHCHRAZPlFBl2+XflD3GvKIL4ZcQO
	SaHtitnDv91sl8hgsazEGfFwVHoRgdLViGPDIv3cKnJYLoPEVR6UxsEBUWQDRepToeYZIW6IYT4
	EArowN7qfVkzMCPT8virTFDT1VsDrY/Dfg80xToG1eVCQ5Qbb21HjLrVH7gqqnConpwsGgsHFdb
	FLe+G17o=
X-Received: by 2002:a17:902:ea01:b0:2ef:da23:7aa1 with SMTP id d9443c01a7336-2f03f1c02eamr353564565ad.40.1796097254294;
        Mon, 30 Nov 2026 19:54:14 -0800 (PST)
Received: from zihui.lxd ([137.132.218.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm175203935ad.64.2026.11.30.19.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:54:13 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] RISC-V: KVM: Do not emulate CSR accesses from VU-mode as VS-mode
Date: Tue,  1 Dec 2026 03:54:08 +0000
Message-ID: <20261201035408.3734383-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_195415_755679_E00E0845 
X-CRM114-Status: GOOD (  15.63  )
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

A virtual-instruction trap taken from VU-mode is emulated as if it had
come from VS-mode. kvm_riscv_vcpu_exit() only checks hstatus.SPV, and
the CSR emulation never looks at hstatus.SPVP. Two groups of emulated
CSRs are reachable from a guest process this way:

 - sireg and stopei. "csrrw x0, stopei, x0" in guest user mode claims
   and drops the top pending guest external interrupt, and sireg reads
   or writes whichever IMSIC or iprio register the guest kernel last
   selected in siselect.

 - cycle, instret and hpmcounter*. hcounteren only has TM set, so these
   always trap, and a guest process gets a counter value even when the
   guest kernel has cleared the bit in scounteren.

Both accesses are illegal in U-mode, and the privileged spec says that
a hypervisor not emulating the trapping instruction should convert the
virtual-instruction trap into an illegal-instruction exception for the
guest. Do that for accesses from VU-mode to CSRs that are not
user-level, and to counters that the guest's scounteren does not
enable.

Fixes: a9ac6c37521f ("RISC-V: KVM: Implement trap & emulate for hpmcounters")
Fixes: 2f4d58f7635a ("RISC-V: KVM: Virtualize per-HART AIA CSRs")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Tested in a nested setup: QEMU 11.1.91 (virt, aia=aplic-imsic, cpu max)
as the machine, this tree as the L1 host with KVM, kvmtool, and the same
kernel as the guest. A static program in the guest, run as a normal
process with kernel.perf_user_access=0:

                                       before          after
  csrr cycle   (cycles event open)     counter value   SIGILL
  csrr instret (instructions event)    counter value   SIGILL
  csrr sireg                           0x0, no trap    SIGILL
  csrr stopei                          0x0, no trap    SIGILL

Without an open perf event, cycle and instret already gave SIGILL before
the patch because KVM had no counter to read. stopei was only read, so no
interrupt was claimed by the test. Not tested on hardware; the test
program is available on request.

WFI and WRS from VU-mode have the same problem. "RISC-V: KVM: Redirect
nested WFI and WRS traps" in the nested series already handles them, so
they are left out here.

Assisted-by: Claude:claude-opus-5-5

 arch/riscv/kvm/vcpu_insn.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_insn.c b/arch/riscv/kvm/vcpu_insn.c
index af752275c210..12c450143858 100644
--- a/arch/riscv/kvm/vcpu_insn.c
+++ b/arch/riscv/kvm/vcpu_insn.c
@@ -145,6 +145,24 @@ int kvm_riscv_vcpu_csr_return(struct kvm_vcpu *vcpu, struct kvm_run *run)
 	return 0;
 }
 
+/*
+ * A virtual-instruction trap from VU-mode must not be emulated with the
+ * privilege of VS-mode. VU-mode can only access user-level CSRs, and the
+ * counters only when the guest has enabled them in scounteren.
+ */
+static bool csr_allowed_from_vu(struct kvm_vcpu *vcpu, unsigned int csr_num)
+{
+	/* Bits [9:8] of the CSR number hold the lowest privilege level */
+	if (csr_num & 0x300)
+		return false;
+
+	if ((csr_num >= CSR_CYCLE && csr_num <= CSR_HPMCOUNTER31) ||
+	    (csr_num >= CSR_CYCLEH && csr_num <= CSR_HPMCOUNTER31H))
+		return vcpu->arch.guest_csr.scounteren & BIT(csr_num & 0x1f);
+
+	return true;
+}
+
 static int csr_insn(struct kvm_vcpu *vcpu, struct kvm_run *run, ulong insn)
 {
 	int i, rc = KVM_INSN_ILLEGAL_TRAP;
@@ -184,6 +202,11 @@ static int csr_insn(struct kvm_vcpu *vcpu, struct kvm_run *run, ulong insn)
 		return rc;
 	}
 
+	/* Accesses from VU-mode get the privilege of VU-mode */
+	if (!(vcpu->arch.guest_context.hstatus & HSTATUS_SPVP) &&
+	    !csr_allowed_from_vu(vcpu, csr_num))
+		return KVM_INSN_ILLEGAL_TRAP;
+
 	/* Save instruction decode info */
 	vcpu->arch.csr_decode.insn = insn;
 	vcpu->arch.csr_decode.return_handled = 0;

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
