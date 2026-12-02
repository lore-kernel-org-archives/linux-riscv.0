Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9957606A6A6
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 02:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KfoDn4PM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f5OMTx1x30Z8LMc/FN7jY5njrHQAq5uQkmhsOQl7x04=; b=KfoDn4PMlGRldEhal1x6w3jvX/
	NOzGXKEOhACEBjxFQMky3nuvbP2Yj77X3P7SXZvM9zJXG6nafsTiokR/TEt8uW4nlNOSXjpysEy4L
	kL6kG1eODLlV/hqnDWmb8muSxYeEL4cmQ1F1Y8QEtAO+zgO56iYcUdD5R5D/JbM69z8vZd0lHOJ0D
	pU0cK8ID6EbRK9UODCC8DDKTdsyA9Owtl6WPyj60F6DoCW5RUUozSp/ocUzpsCjdIixZwXPS8Sszj
	0bdhpdGpXHd9IxllmN4sCDSpbqJL+ZvZU7pa0jXR2OS2EFWgCwWXFLwlAIp8ok1sUtJ68Rcjof9ZF
	cZleKcJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa4f-00000009xWf-1SDp;
	Wed, 02 Dec 2026 02:28:01 +0000
Received: from dggmsgout13.his.huawei.com ([124.71.94.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa4b-00000009xVE-3VvV
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 02:28:00 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jfM9Q1rYWz1rr5L
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 10:27:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 617C040BC7
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 10:27:53 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgCHjP8ngg9rQwEQGg--.2592S3;
	Wed, 02 Dec 2026 10:27:53 +0800 (CST)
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
Subject: [PATCH bpf-next v2 1/4] riscv, bpf: Fix forward jump offset calculation during JIT passes
Date: Wed,  2 Dec 2026 02:32:34 +0000
Message-Id: <20261202023237.3775024-2-pulehui@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202023237.3775024-1-pulehui@huaweicloud.com>
References: <20261202023237.3775024-1-pulehui@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _Ch0CgCHjP8ngg9rQwEQGg--.2592S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw1Dtr4xWr4xuFW3JFykGrg_yoW3JryrpF
	s5Cr1fArZ0qr1YqF4Utan8ZFyaya1DWw43GrykCrWxCFW2vr1rJ3WYkw4Y9as8Cry8ur18
	Zrs0vr13uw1DXrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm014x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x0pRlJPiUUUUU=
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182758_226630_A4390287 
X-CRM114-Status: GOOD (  18.95  )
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

Running the no_limits/dump selftest on RV64 fails to converge within
NR_JIT_ITERATIONS (32) passes. The test generates ~560k instructions
with dense short forward branches that fail to settle in time.

In build_body(), ctx->offset[] is updated immediately after emitting
each instruction. When rv_offset() computes a forward jump, the source
offset reflects the current pass while the target offset still holds the
previous pass's value. This cross-pass mismatch inflates forward jump
distances by the cumulative shrinkage of preceding instructions,
allowing only a small batch of branches to shrink per pass. Similarly,
epilogue_offset() mixes the current ninsns with the previous pass's
epilogue offset.

Fix this by keeping the previous pass's offset intact in ctx->offset[]
while emitting the current instruction. In rv_offset(), use
previous-pass offsets for both source and target on forward jumps, and
current-pass offsets on backward jumps. Also replace epilogue_offset()
with rv_offset() targeting the end of the program. With this fix,
no_limits/dump converges in 2 passes.

Furthermore, extend ctx->offset[] to prog->len + 1 entries and record
the start of each instruction directly instead of shifting the array
afterward for bpf_prog_update_insn_ptrs().

Fixes: 2353ecc6f91f ("bpf, riscv: add BPF JIT for RV64G")
Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 arch/riscv/net/bpf_jit.h        | 13 ++-----------
 arch/riscv/net/bpf_jit_comp32.c |  5 ++---
 arch/riscv/net/bpf_jit_comp64.c |  5 ++---
 arch/riscv/net/bpf_jit_core.c   | 31 +++++++++++++------------------
 4 files changed, 19 insertions(+), 35 deletions(-)

diff --git a/arch/riscv/net/bpf_jit.h b/arch/riscv/net/bpf_jit.h
index dbe1ac8cd0de..3603bbfcb120 100644
--- a/arch/riscv/net/bpf_jit.h
+++ b/arch/riscv/net/bpf_jit.h
@@ -78,8 +78,6 @@ struct rv_jit_context {
 	u16 *insns;		/* RV insns */
 	u16 *ro_insns;
 	int ninsns;
-	int prologue_len;
-	int epilogue_offset;
 	int *offset;		/* BPF to RV */
 	int nexentries;
 	int ex_insn_off;
@@ -133,13 +131,6 @@ static inline void emitc(const u16 insn, struct rv_jit_context *ctx)
 	ctx->ninsns++;
 }
 
-static inline int epilogue_offset(struct rv_jit_context *ctx)
-{
-	int to = ctx->epilogue_offset, from = ctx->ninsns;
-
-	return ninsns_rvoff(to - from);
-}
-
 /* Return -1 or inverted cond. */
 static inline int invert_bpf_cond(u8 cond)
 {
@@ -228,8 +219,8 @@ static inline int rv_offset(int insn, int off, struct rv_jit_context *ctx)
 	int from, to;
 
 	off++; /* BPF branch is from PC+1, RV is from PC */
-	from = (insn > 0) ? ctx->offset[insn - 1] : ctx->prologue_len;
-	to = (insn + off > 0) ? ctx->offset[insn + off - 1] : ctx->prologue_len;
+	from = (off >= 0) ? ctx->offset[insn] : ctx->ninsns;
+	to = ctx->offset[insn + off];
 	return ninsns_rvoff(to - from);
 }
 
diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index a9e0bd5cc81d..a32fb59b74e9 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -787,8 +787,7 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	const s8 *arr_reg = bpf2rv32[BPF_REG_2];
 	const s8 *idx_reg = bpf2rv32[BPF_REG_3];
 
-	tc_ninsn = insn ? ctx->offset[insn] - ctx->offset[insn - 1] :
-		ctx->offset[0];
+	tc_ninsn = ctx->offset[insn + 1] - ctx->offset[insn];
 
 	/* max_entries = array->map.max_entries; */
 	off = offsetof(struct bpf_array, map.max_entries);
@@ -1305,7 +1304,7 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 		if (i == ctx->prog->len - 1)
 			break;
 
-		rvoff = epilogue_offset(ctx);
+		rvoff = rv_offset(i, ctx->prog->len - 1 - i, ctx);
 		emit_jump_and_link(RV_REG_ZERO, rvoff, false, ctx);
 		break;
 
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index a7a7d2f9da85..dfea7d24155e 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -342,8 +342,7 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	 * if (index >= array->map.max_entries)
 	 *	goto out;
 	 */
-	tc_ninsn = insn ? ctx->offset[insn] - ctx->offset[insn - 1] :
-		   ctx->offset[0];
+	tc_ninsn = ctx->offset[insn + 1] - ctx->offset[insn];
 	emit_zextw(RV_REG_A2, RV_REG_A2, ctx);
 
 	off = offsetof(struct bpf_array, map.max_entries);
@@ -1962,7 +1961,7 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 		if (i == ctx->prog->len - 1)
 			break;
 
-		rvoff = epilogue_offset(ctx);
+		rvoff = rv_offset(i, ctx->prog->len - 1 - i, ctx);
 		ret = emit_jump_and_link(RV_REG_ZERO, rvoff, true, ctx);
 		if (ret)
 			return ret;
diff --git a/arch/riscv/net/bpf_jit_core.c b/arch/riscv/net/bpf_jit_core.c
index 138e9fa90963..91b14945d3f2 100644
--- a/arch/riscv/net/bpf_jit_core.c
+++ b/arch/riscv/net/bpf_jit_core.c
@@ -24,19 +24,24 @@ static int build_body(struct rv_jit_context *ctx, bool extra_pass, int *offset)
 
 	for (i = 0; i < prog->len; i++) {
 		const struct bpf_insn *insn = &prog->insnsi[i];
+		int start_ninsns = ctx->ninsns;
 		int ret;
 
 		ret = bpf_jit_emit_insn(insn, ctx, extra_pass);
+		if (ret < 0)
+			return ret;
 		if (offset)
-			offset[i] = ctx->ninsns;
+			offset[i] = start_ninsns;
 		if (ret > 0) {
 			i++; /* skip the next instruction */
 			if (offset)
-				offset[i] = ctx->ninsns;
+				offset[i] = start_ninsns;
 		}
-		if (ret < 0)
-			return ret;
 	}
+
+	if (offset)
+		offset[i] = ctx->ninsns;
+
 	return 0;
 }
 
@@ -142,14 +147,14 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (prog->aux->jits_use_priv_stack && alloc_priv_stack(prog))
 		goto out_free_hdr;
 
-	ctx->offset = kvzalloc_objs(int, prog->len);
+	ctx->offset = kvzalloc_objs(int, prog->len + 1);
 	if (!ctx->offset)
 		goto out_free_hdr;
 
 	if (build_body(ctx, extra_pass, NULL))
 		goto out_free_hdr;
 
-	for (i = 0; i < prog->len; i++) {
+	for (i = 0; i <= prog->len; i++) {
 		prev_ninsns += 32;
 		ctx->offset[i] = prev_ninsns;
 	}
@@ -159,12 +164,10 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		ctx->ninsns = 0;
 
 		bpf_jit_build_prologue(ctx, bpf_is_subprog(prog));
-		ctx->prologue_len = ctx->ninsns;
 
 		if (build_body(ctx, extra_pass, ctx->offset))
 			goto out_free_hdr;
 
-		ctx->epilogue_offset = ctx->ninsns;
 		bpf_jit_build_epilogue(ctx);
 
 		if (ctx->ninsns == prev_ninsns) {
@@ -236,17 +239,9 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	prog->jited_len = prog_size - cfi_get_offset();
 
 	if (!prog->is_func || extra_pass) {
-		for (i = 0; i < prog->len; i++)
+		for (i = 0; i <= prog->len; i++)
 			ctx->offset[i] = ninsns_rvoff(ctx->offset[i]);
-		bpf_prog_fill_jited_linfo(prog, ctx->offset);
-
-		/*
-		 * bpf_prog_update_insn_ptrs() wants the start of each insn, so
-		 * shift ctx->offset[] by one and get insn 0 from the prologue.
-		 */
-		for (i = prog->len - 1; i > 0; i--)
-			ctx->offset[i] = ctx->offset[i - 1];
-		ctx->offset[0] = ninsns_rvoff(ctx->prologue_len);
+		bpf_prog_fill_jited_linfo(prog, ctx->offset + 1);
 		bpf_prog_update_insn_ptrs(prog, ctx->offset, jit_data->ro_image);
 		goto out_free_ctx;
 	}
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
