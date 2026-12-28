Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA1F606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Whnq44/q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bJWeqx1j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BvJTvrS70ewTqFqzJnYqZEraElNviYCSujAMF27D9Ew=; b=Whnq44/qXkUOP+3Nz9Vft20cqo
	nF2z68N8pQXBT1TnMIpO+4I1AtOR+UqXLAFehJ3Lv7gBlXpdTQTsL5rqlpaAYS4xc6MbpZgOdspV4
	mObtCo2s9bmh1ehlUjNpchJiZTIhtH/HkHlPpBzWCrQt+1vIX+sHGpbcuVQEfLDDjhscQlexLbTNN
	IVTysq7zQhRe+uuINBZAcIVWiwXeTsZs3IqDqc7tgn63+vsUjNvR/e/GO91dn9sxVGFk2fSCdVshl
	y6umJbOSI+PXLUkQfppxb1aYZGLQUNsRWgXON1z1qQArVyfi0yvqmLM6+I3WQg0cCVx1xqI1wf1L+
	rdmsz6OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lZ-00000001U4d-3f7b;
	Mon, 28 Dec 2026 02:47:17 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lX-00000001U1e-3I8P
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:47:17 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f76bb5e893so39335405ad.2
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426035; x=1799030835; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=bJWeqx1jm5KjYRR2Ne95Igncnwoi+tMcvsBUXRigZDdF9wacUVPS/zNmgBDPTGqMkW
         xT6rS23KmLa8TkvOot1+0tA/XYmejSkEzYk0xX3V13vOT7woo5hxm38TB58c3kC7bZjJ
         dM/kwpiiQHvAtUUtkUMJvBXYGKfSwBTj0a8oQldd824lE5D/G8wC98VqA8Jn/oiPiwsM
         YZ+cOFiQeUJya3bC2tBGuGuFjN0FcDORdQtqCWyFYHQ21jRwXHnKKl4QG9xC7+ooZJV4
         nGJXzPOSSjbPNxZYEQLaPCv9hXIIB6M/i2f+2Woikrz7aoQYq9RJlUApmLKsKWEQIxs8
         H6mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426035; x=1799030835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=Saz4N3bp/ea7eug0FifTyolFlTPlLvjOcneRemcZ65XP2L17+F1g5tMp4+vSLA1jiv
         jMuCE56XKk8PnJBjKWUa7zGQIPcek4sMTiPsUCB+SoVY0CTuu79nKTh/evI9OuY+nSpG
         PPsjIfj1wyBMVDyy3hOiQ9Php22kgS1Y75OGS8l8Uwacz6Eu2GxB0WNRdpxnTj/2N9E2
         ZPkSsK3d96y3hYtBX0DZdiPRsqqYCaIqDZqeu0dJ/JLxDNBmB7bDaNk0xom75SeVKzMH
         mZxAKcGAr6l8Yz8msQS/81qH1M9H1+xJ963/VE1AOc1Dam+y0jj5SUlGVMLeODOYhTLu
         4E+w==
X-Forwarded-Encrypted: i=1; AL+hErESHpozFITOfmruwy9mDBkbcjozR415c12mULItWxeTlvuNJ0tpc4KAfKpaK8DrCLXmFjV0YrzEC/droQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFrUMlbosxSr9PrpX5RZF0EJDGWpe2veNNAYS5wOlDhT7zQ+wFm
	XkN1i/OqzXPkvqLdMLzbDWv4ZgTvXmQ0U5QFpkimC0xj9BTc6BEiwjhL8HP61N7DLjo=
X-Gm-Gg: AZFdTZeopE0MBvBcpmpOKtOyDaA0em5NSDVF/kpZcewZWIAFjoewqYIkzhZMfdhG5+2
	ADfjTlPWyal8tDaZbzFwdGORF8XURhCcoGd7GT+05EreL0XW3ISuGaZeiD8oEyhn7NBnv147AbJ
	GfxzTvdpY1cE0qFP/Vc4/EUSMJcbx/0vJYaIh896RbJcO6T/5Ci7nCfXzMMqaR1E0ponfFhmJyV
	Lr7YZ5eICc3Zisg15gAF7SoYGKYfAt0YrBeRzmZX4e4tarE5ee4l63Wb3bvxem8pYXe6rB2MB9w
	p3iIQa255XYUMpGT+sk2uy+nSKN+MX8TFa6iIoxGod8rnK3tZQFhIGmWDG61qo7QReUnPRpCCMh
	+PZBjfTVRT2mzg8ZOt0sFUXYdisrOE5+CJfulTNNQ99J1KgT5HjxJETjhdafdZNKGacRpPLkSej
	t9A1GBMKUiyBivPG9pYe/MRbmKFitDzdhn5av5hz6+AXTGaNn45d81KrlakZ638W06x54x/bXQM
	WP+Evot3IfF9FU69VuODSy5RyLnHT9ZffhCf/zrfvufMQOYVAcBTgHBDjrF3IqIKxzVjS1aoHE2
	p5Vz0m0t4FZL3BWEktO1URFGGBGiS2gz0sXvojyE9JZWgXX2G4ehxHP5Tl9bthMAPJG6X5G2mRp
	TypIVvEQVo5d2k9bE7j5hFuR9cmoif5Gomng=
X-Received: by 2002:a17:902:d4c3:b0:2f7:296e:9fd8 with SMTP id d9443c01a7336-2f77238452dmr161777825ad.48.1798426034985;
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 5/5] riscv: fpu: Skip FP restore when the task still owns the registers
Date: Mon, 28 Dec 2026 10:46:33 +0800
Message-Id: <20261228024633.96310-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184715_891214_B4BCB59A 
X-CRM114-Status: UNSURE (   9.59  )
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

When switching from a task with FS off to one with FP enabled, skip
the restore if the incoming task last ran on this CPU and still owns
the registers.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  | 18 +++++++++++++-----
 arch/riscv/kernel/kernel_mode_fpu.c | 12 ++++++++++++
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 5161d23b96292..7509db44515ba 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -27,6 +27,7 @@ void __fstate_save_restore(struct task_struct *prev,
 
 void riscv_fpu_invalidate_cpu(void);
 void riscv_fpu_save_and_record(struct task_struct *task, struct pt_regs *regs);
+void riscv_fpu_restore_or_reuse(struct task_struct *task, struct pt_regs *regs);
 void riscv_fpu_invalidate_task(struct task_struct *task);
 
 static inline void __fstate_clean(struct pt_regs *regs)
@@ -91,11 +92,18 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 		return;
 	}
 
-	if (prev_fs == SR_FS_DIRTY) {
-		__fstate_save_restore(prev, next);
-		__fstate_clean(prev_regs);
-		__fstate_clean(next_regs);
-		return;
+	if (unlikely(prev_fs != SR_FS_CLEAN)) {
+		if (prev_fs == SR_FS_DIRTY) {
+			__fstate_save_restore(prev, next);
+			__fstate_clean(prev_regs);
+			__fstate_clean(next_regs);
+			return;
+		}
+
+		if (prev_fs == SR_FS_OFF) {
+			riscv_fpu_restore_or_reuse(next, next_regs);
+			return;
+		}
 	}
 
 	__fstate_restore(next);
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index c172d0344ec22..31b7675359b44 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -67,6 +67,18 @@ noinline void riscv_fpu_save_and_record(struct task_struct *task,
 	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
 }
 
+noinline void riscv_fpu_restore_or_reuse(struct task_struct *task,
+					struct pt_regs *regs)
+{
+	if (READ_ONCE(*this_cpu_ptr(&riscv_fstate_owner)) == task &&
+	    fstate_task_cpu(task) == smp_processor_id())
+		return;
+
+	fstate_set_owner(NULL);
+	__fstate_restore(task);
+	__fstate_clean(regs);
+}
+
 void kernel_fpu_begin(void)
 {
 	struct pt_regs *regs = task_pt_regs(current);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
