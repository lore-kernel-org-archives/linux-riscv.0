Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2824606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/clbR++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BbAXuBgl1sTVZdmDUzITiQr9PfdkCYMLTdbYpH5SSfM=; b=3/clbR++rEbmcWLGfEG9L2HGVR
	0r2+bEY5s0OVgw9hYu86MiZ/4rUzNIBJqOHT4iCAiv609xpQKQgt/LTCXbKQLonJhSbfr1q6DrfxG
	wG1Mum3zzDNkEX8rqpy5Q3wBcRwMcDk9129FJ4IjXwbdD2tvrUjSreUTSaqKirhA7X8KW0RP5DO8L
	t3rAus6iAChM0ra/Pz+YRXj9ngESkZMddoQImI6wiEXmWDrtFywE0t7uebDf2+ywegNk7AmZWykOQ
	zn86PRy1Hku82bmquLoU2mpc1aYHAb9m5r0Paqf/iMtnw61xArhWVh2Nie4QR8fwi6skWyf5gI6C7
	ekRWw24g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOfm-00000003Olr-0z6y;
	Tue, 29 Dec 2026 04:18:54 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOfh-00000003OlN-3ILV
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 04:18:53 +0000
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXOkSiNDNrGZE1AQ--.44335S3;
	Tue, 29 Dec 2026 12:18:42 +0800 (CST)
From: Wang Yang <wangyang25@otcaix.iscas.ac.cn>
To: linux-raid@vger.kernel.org, linux-riscv@lists.infradead.org
Cc: Chunyan Zhang <zhangchunyan@iscas.ac.cn>
Subject: [PATCH] raid6: riscv: add missing "memory" clobbers to RVV inline asm
Date: Tue, 29 Dec 2026 12:18:42 +0800
Message-ID: <179851792291.459372.543098731498598134@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowADXOkSiNDNrGZE1AQ--.44335S3
X-Coremail-Antispam: 1UD129KBjvJXoWxtF4UWFW8XF1Dur4DAFWkWFg_yoWxurW8pa
	4fGw1qv3y2yr9Fya4kuF4UZr98JF97K3y7Kr97Arn7ZryDJr95Zw4ku34Fgry3ua48ur4q
	vryvyr4rJF9093DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE14v_Gr
	yl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyX_TUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_201850_526791_5545F3DA 
X-CRM114-Status: UNSURE (   5.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 24 memory-accessing asm volatile blocks in
lib/raid/raid6/riscv/rvv.c and both blocks in
lib/raid/raid6/riscv/recov_rvv.c execute vle8.v/vse8.v through "r"
pointer operands with empty clobber lists.

Although external kernel_vector_begin()/kernel_vector_end() calls act
as barriers in non-LTO builds, GCC -O2 IPA-modref / LTO can treat these
static helpers as not reading or writing pointed-to memory, allowing
dead-store elimination before the asm and stale loads after it. In a
single-TU test built with riscv64-linux-gnu-gcc -O2 and run on
qemu-riscv64 -cpu rv64,v=true, the caller reads stale 0x11 instead of
0x63 (rvv.c) and 0x55 instead of 0x96 (recov_rvv.c).

Add "memory" clobbers to all 26 vle8.v/vse8.v asm blocks. Vector
register clobbers are not added because these files build without
-march=...+v and use .option arch, +v locally.

Tested with riscv64-linux-gnu-gcc -O2 on qemu-riscv64 -cpu rv64,v=true:
both rvv.c (0x63) and recov_rvv.c (0x96) return the expected results
after the change, with identical vector instruction sequences.

Signed-off-by: Wang Yang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/lib/raid/raid6/riscv/recov_rvv.c b/lib/raid/raid6/riscv/recov_rvv.c
index 78e158a..714fe83 100644
--- a/lib/raid/raid6/riscv/recov_rvv.c
+++ b/lib/raid/raid6/riscv/recov_rvv.c
@@ -79,7 +79,7 @@ static void __raid6_2data_recov_rvv(int bytes, u8 *p, u8 *q, u8 *dp,
 			      [qm1]"r"(qmul + 16),
 			      [pm0]"r"(pbmul),
 			      [pm1]"r"(pbmul + 16)
-			      :);
+			      : "memory");
 
 		bytes -= 16;
 		p += 16;
@@ -136,7 +136,7 @@ static void __raid6_datap_recov_rvv(int bytes, u8 *p, u8 *q,
 			      [dq]"r"(dq),
 			      [qm0]"r"(qmul),
 			      [qm1]"r"(qmul + 16)
-			      :);
+			      : "memory");
 
 		bytes -= 16;
 		p += 16;
diff --git a/lib/raid/raid6/riscv/rvv.c b/lib/raid/raid6/riscv/rvv.c
index 4ac5060..23ae034 100644
--- a/lib/raid/raid6/riscv/rvv.c
+++ b/lib/raid/raid6/riscv/rvv.c
@@ -46,6 +46,7 @@ static void raid6_rvv1_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      ".option	pop\n"
 			      : :
 			      [wp0]"r"(&dptr[z0][d + 0 * nsize])
+		      : "memory"
 		);
 
 		for (z = z0 - 1 ; z >= 0 ; z--) {
@@ -71,6 +72,7 @@ static void raid6_rvv1_gen_syndrome_real(int disks, unsigned long bytes, void **
 				      : :
 				      [wd0]"r"(&dptr[z][d + 0 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -86,6 +88,7 @@ static void raid6_rvv1_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      : :
 			      [wp0]"r"(&p[d + nsize * 0]),
 			      [wq0]"r"(&q[d + nsize * 0])
+		      : "memory"
 		);
 	}
 }
@@ -121,6 +124,7 @@ static void raid6_rvv1_xor_syndrome_real(int disks, int start, int stop,
 			      ".option	pop\n"
 			      : :
 			      [wp0]"r"(&dptr[z0][d + 0 * nsize])
+		      : "memory"
 		);
 
 		/* P/Q data pages */
@@ -147,6 +151,7 @@ static void raid6_rvv1_xor_syndrome_real(int disks, int start, int stop,
 				      : :
 				      [wd0]"r"(&dptr[z][d + 0 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -187,6 +192,7 @@ static void raid6_rvv1_xor_syndrome_real(int disks, int start, int stop,
 			      : :
 			      [wp0]"r"(&p[d + nsize * 0]),
 			      [wq0]"r"(&q[d + nsize * 0])
+		      : "memory"
 		);
 	}
 }
@@ -227,6 +233,7 @@ static void raid6_rvv2_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      : :
 			      [wp0]"r"(&dptr[z0][d + 0 * nsize]),
 			      [wp1]"r"(&dptr[z0][d + 1 * nsize])
+		      : "memory"
 		);
 
 		for (z = z0 - 1; z >= 0; z--) {
@@ -261,6 +268,7 @@ static void raid6_rvv2_gen_syndrome_real(int disks, unsigned long bytes, void **
 				      [wd0]"r"(&dptr[z][d + 0 * nsize]),
 				      [wd1]"r"(&dptr[z][d + 1 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -280,6 +288,7 @@ static void raid6_rvv2_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      [wq0]"r"(&q[d + nsize * 0]),
 			      [wp1]"r"(&p[d + nsize * 1]),
 			      [wq1]"r"(&q[d + nsize * 1])
+		      : "memory"
 		);
 	}
 }
@@ -321,6 +330,7 @@ static void raid6_rvv2_xor_syndrome_real(int disks, int start, int stop,
 			      : :
 			      [wp0]"r"(&dptr[z0][d + 0 * nsize]),
 			      [wp1]"r"(&dptr[z0][d + 1 * nsize])
+		      : "memory"
 		);
 
 		/* P/Q data pages */
@@ -356,6 +366,7 @@ static void raid6_rvv2_xor_syndrome_real(int disks, int start, int stop,
 				      [wd0]"r"(&dptr[z][d + 0 * nsize]),
 				      [wd1]"r"(&dptr[z][d + 1 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -411,6 +422,7 @@ static void raid6_rvv2_xor_syndrome_real(int disks, int start, int stop,
 			      [wq0]"r"(&q[d + nsize * 0]),
 			      [wp1]"r"(&p[d + nsize * 1]),
 			      [wq1]"r"(&q[d + nsize * 1])
+		      : "memory"
 		);
 	}
 }
@@ -459,6 +471,7 @@ static void raid6_rvv4_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      [wp1]"r"(&dptr[z0][d + 1 * nsize]),
 			      [wp2]"r"(&dptr[z0][d + 2 * nsize]),
 			      [wp3]"r"(&dptr[z0][d + 3 * nsize])
+		      : "memory"
 		);
 
 		for (z = z0 - 1; z >= 0; z--) {
@@ -511,6 +524,7 @@ static void raid6_rvv4_gen_syndrome_real(int disks, unsigned long bytes, void **
 				      [wd2]"r"(&dptr[z][d + 2 * nsize]),
 				      [wd3]"r"(&dptr[z][d + 3 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -538,6 +552,7 @@ static void raid6_rvv4_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      [wq2]"r"(&q[d + nsize * 2]),
 			      [wp3]"r"(&p[d + nsize * 3]),
 			      [wq3]"r"(&q[d + nsize * 3])
+		      : "memory"
 		);
 	}
 }
@@ -587,6 +602,7 @@ static void raid6_rvv4_xor_syndrome_real(int disks, int start, int stop,
 			      [wp1]"r"(&dptr[z0][d + 1 * nsize]),
 			      [wp2]"r"(&dptr[z0][d + 2 * nsize]),
 			      [wp3]"r"(&dptr[z0][d + 3 * nsize])
+		      : "memory"
 		);
 
 		/* P/Q data pages */
@@ -640,6 +656,7 @@ static void raid6_rvv4_xor_syndrome_real(int disks, int start, int stop,
 				      [wd2]"r"(&dptr[z][d + 2 * nsize]),
 				      [wd3]"r"(&dptr[z][d + 3 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -725,6 +742,7 @@ static void raid6_rvv4_xor_syndrome_real(int disks, int start, int stop,
 			      [wq2]"r"(&q[d + nsize * 2]),
 			      [wp3]"r"(&p[d + nsize * 3]),
 			      [wq3]"r"(&q[d + nsize * 3])
+		      : "memory"
 		);
 	}
 }
@@ -789,6 +807,7 @@ static void raid6_rvv8_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      [wp5]"r"(&dptr[z0][d + 5 * nsize]),
 			      [wp6]"r"(&dptr[z0][d + 6 * nsize]),
 			      [wp7]"r"(&dptr[z0][d + 7 * nsize])
+		      : "memory"
 		);
 
 		for (z = z0 - 1; z >= 0; z--) {
@@ -877,6 +896,7 @@ static void raid6_rvv8_gen_syndrome_real(int disks, unsigned long bytes, void **
 				      [wd6]"r"(&dptr[z][d + 6 * nsize]),
 				      [wd7]"r"(&dptr[z][d + 7 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -920,6 +940,7 @@ static void raid6_rvv8_gen_syndrome_real(int disks, unsigned long bytes, void **
 			      [wq6]"r"(&q[d + nsize * 6]),
 			      [wp7]"r"(&p[d + nsize * 7]),
 			      [wq7]"r"(&q[d + nsize * 7])
+		      : "memory"
 		);
 	}
 }
@@ -985,6 +1006,7 @@ static void raid6_rvv8_xor_syndrome_real(int disks, int start, int stop,
 			      [wp5]"r"(&dptr[z0][d + 5 * nsize]),
 			      [wp6]"r"(&dptr[z0][d + 6 * nsize]),
 			      [wp7]"r"(&dptr[z0][d + 7 * nsize])
+		      : "memory"
 		);
 
 		/* P/Q data pages */
@@ -1074,6 +1096,7 @@ static void raid6_rvv8_xor_syndrome_real(int disks, int start, int stop,
 				      [wd6]"r"(&dptr[z][d + 6 * nsize]),
 				      [wd7]"r"(&dptr[z][d + 7 * nsize]),
 				      [x1d]"r"(0x1d)
+			      : "memory"
 			);
 		}
 
@@ -1219,6 +1242,7 @@ static void raid6_rvv8_xor_syndrome_real(int disks, int start, int stop,
 			      [wq6]"r"(&q[d + nsize * 6]),
 			      [wp7]"r"(&p[d + nsize * 7]),
 			      [wq7]"r"(&q[d + nsize * 7])
+		      : "memory"
 		);
 	}
 }


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
