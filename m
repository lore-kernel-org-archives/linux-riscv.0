Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863E7606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 13:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dAlS8lus
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wX8oOTl0qNHQt0my0vmmjpoI0cnYqILFT5BalryOFKw=; b=dAlS8lusNhGyeyJbVH809V8sPA
	CJ0PRtjIY+e4wJHsW2Jyrmzvo55EAk+rupBmdICyjKURW8wUzOEWvWoKyIfSSEHdw4GSbLzujxQDA
	4wHHXy1CnErKq/FlD55rI1mYr2w3iptXz9T4mve7iHWnT1eziMi/ZYMdR8nCzJI8LgsG3cDlMgWIL
	z3eu8/07/D1F+m7FBO35no0R9DEA2uMEp3IBAqYeco4nG/3yB74hpyFFv9JGT6lauWQtDUQe+v9Kn
	qruGYhAfOmcCShI2vu2otQj3snJSghFAYVMWr24CqmVRgrgYkB3hfv/eOyP0MaIEfNf5T8ssozjyE
	tp7e5N5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNvT-00000008G7s-3kIc;
	Tue, 01 Dec 2026 13:29:43 +0000
Received: from dggmsgout11.his.huawei.com ([124.71.93.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNvK-00000008Fyp-2rY6
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 13:29:39 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jf1v46KhNz1c1mp
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 21:29:04 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id D6ADE40920
	for <linux-riscv@lists.infradead.org>; Tue,  1 Dec 2026 21:29:20 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgCHveyvyw5roXYmGg--.32601S6;
	Tue, 01 Dec 2026 21:29:20 +0800 (CST)
From: Pu Lehui <pulehui@huaweicloud.com>
To: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Pu Lehui <pulehui@huawei.com>,
	Pu Lehui <pulehui@huaweicloud.com>
Subject: [PATCH bpf-next 4/4] riscv, bpf: Remove arch_bpf_trampoline_skip
Date: Tue,  1 Dec 2026 13:34:04 +0000
Message-Id: <20261201133404.2227100-5-pulehui@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201133404.2227100-1-pulehui@huaweicloud.com>
References: <20261201133404.2227100-1-pulehui@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: gCh0CgCHveyvyw5roXYmGg--.32601S6
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw4Uur48GFy8Jr1fZrWkJFb_yoW8KrWkpF
	sxCrsxArWDXr48XFn2qa18Xr15t3yvgF17WrWvkay0yay2vr9xtFWvkw1Yvr9YkFW8Cr1a
	vFZ09asxZw1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmS14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F
	4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq
	3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7
	IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4U
	M4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2
	kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBI
	daVFxhVjvjDU0xZFpf9x0pRQJ5wUUUUU=
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_052938_055287_010E8208 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pu Lehui <pulehui@huawei.com>

Now that the preceding commit extends bpf_arch_text_poke() to cover the
functionality of arch_bpf_trampoline_skip(), the RV64-specific
implementation is redundant. Remove it in favor of the generic weak
implementation which calls bpf_arch_text_poke().

Also align the skip nop in invoke_bpf_prog() to 4 bytes with c.nop when
RVC is enabled, as bpf_arch_text_poke() requires 4-byte alignment for
atomic single-instruction patching.

Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 arch/riscv/net/bpf_jit_comp64.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index 3a533e26a0f1..89634c3bfa86 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -10,7 +10,6 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/smp.h>
-#include <linux/stop_machine.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
 #include <asm/percpu.h>
@@ -918,24 +917,6 @@ static int gen_poke_insn(void *target, void *ip, void *plt_slot, u32 *insn,
 	return 0;
 }
 
-int arch_bpf_trampoline_skip(void *nop, void *target)
-{
-	u32 old_insn = rv_nop();
-	u32 new_insn = rv_jal(RV_REG_ZERO, (target - nop) >> 1);
-	int ret;
-
-	if (memcmp(nop, &old_insn, sizeof(old_insn)))
-		return -EFAULT;
-
-	cpus_read_lock();
-	mutex_lock(&text_mutex);
-	ret = patch_text(nop, &new_insn, sizeof(new_insn));
-	mutex_unlock(&text_mutex);
-	cpus_read_unlock();
-
-	return ret;
-}
-
 int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 		       enum bpf_text_poke_type new_t, void *old_addr,
 		       void *new_addr)
@@ -1083,8 +1064,12 @@ static int invoke_bpf_prog(struct bpf_tramp_image *im, struct bpf_tramp_node *no
 	int ret, branch_off;
 	struct bpf_prog *p = node->link->prog;
 	int cookie_off = offsetof(struct bpf_tramp_run_ctx, bpf_cookie);
-	void *skip = ctx->ro_insns + ctx->ninsns;
+	void *skip;
 
+	/* make sure skip address is 4-byte aligned */
+	if (rvc_enabled() && (ninsns_rvoff(ctx->ninsns) & 2))
+		emitc(rvc_nop(), ctx);
+	skip = ctx->ro_insns + ctx->ninsns;
 	/* nop, patched to a jal over this prog when it is detached */
 	emit(rv_nop(), ctx);
 
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
