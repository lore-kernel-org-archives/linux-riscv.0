Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D4E606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 10:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ripv62eI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dRSEsEnM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQJdaXO6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0NYMGUU2fjImNX0N119uEbIvHYRduN3MPgwkM/jWR7I=; b=ripv62eIr8wYa3nNnRatui3aT9
	rwIcx1oxlWkGOjpGt0N5K/qGr+zen828rtkYgrvVcvhjyskInQr8mBGFgprysNkQ2JXkoFR3kQJRE
	sfGH7waYQChfhVbb+SZ099BjNacnVVwmMTR7x8cwt61Um0AcnogCyXdwFWo5h6zQdqznkYN3zQqhd
	iaej6tZvNhrDSA18acBlEOCymJcA2HDtlkUFy4000N6b26nzHOBmUUK6KQoENqLC2SziKqNuac4y/
	gdR4frkNSI0RaNYUr9/pFdjEU0AIIP3SkmL+qQoGJ2s1yPASFEFPKmmQwWjTywYd/GFsanXPQeg7g
	XnFZheRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98L-00000003SZB-3rRV;
	Sun, 06 Dec 2026 10:06:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98I-00000003SYH-3ZrI
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 10:06:16 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aLHr2052630
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 10:06:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=; b=dRSEsEnM0tkxP8h3
	NRyEe4Jpi45Dh4XYO1oPER5R27g50Ery9oMAfdjuj6H/E1vkwAQfuMcooTjln0z7
	Y9uZ4OjNT/y5tH8pZiQVcBBfPVX5xjt2Vmc0cK2Op6mlZqx2M00PhWgCSRxI2v6J
	2lYURZ55Ktu5Cdbn/Bj6qjTKL056W1qWvTJ91uNUoaic+xYsYoZkHIkZdN0+yRIO
	KZjaMv80ngQOBUf2CcP9HcZpiSBlbh4f3GycC52oz/52FFcP+xhbTo65URVaR6x7
	iI0GGqru1tR6w2rvbJBX58OfBw56CldkdSFMukx1oniXeZJmMOTbSQmfNGEBtWuN
	dTdWKA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvua0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 10:06:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5171386eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 02:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551573; x=1797156373; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=;
        b=BQJdaXO6Hu84hIRpXhKpf+YdGMhkfRauMGYep84kO6HuoEZ7q+uqYC7GJOiEzJIp/J
         UEiccHBDMF/hnNqycVzepjs5GEUh0Pv35fIa0fmyPE/X8yKbzKGfukOAdf++nkWXNQem
         mu6CuIhSK3VXchSH3olDMQsXUyd8jlN5CcLQUWzOVsnSWgTMAaUKKphJoeD2GkceOCOh
         FLRKuVFw1Tig1+gkRNbhXek8K4ZJ2jR8LQqs/M+g9I6zqUuUMlzUvQENO9lqAL1x/Gsn
         UQd021dE8y040GJssb8PtFXf/ELykmbIMnChMYVkV1emuARP8jAu1nzFf+35+DwYl3Oe
         uDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551573; x=1797156373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=;
        b=O0zIs8d7OnhzH98f8yf+9tNJ8bNOHh3Ua68WIKT4k56Egwfey7WjZZR2TGEjUY/+N5
         pkuri73kDhYlWFlaTKJ17pidpVlByig2tq0hZQs7oPQqokXMDt0pZ8sYIO/pRvjQHtZz
         9ESzAqLTD7iDZp5C51eaI5pCS9mzc/kyHK27NfFHsZWJI9E5XMw6ddi4LZcKMFkEIdyM
         zh2UqFfTfUvnK3kO5FX0TsSqGVpJmoYiGAJoysRg6Kuv5LtSltbjmAhs9eEUPk3JkMX4
         naSm2EcZcBLQ61fl+M0xHN+QfK+ZweFmNG5w8wN4D9/YLUGAQVZRf7Rg3b2hDu0i0FhE
         463g==
X-Forwarded-Encrypted: i=1; AL+hErHfPlb5i1H1YWf1mK1km11q9t5zgqd0LAioiES73CACBNVKRPj2yLy7SwP3gOj/rpGS5GnHLFBRRbhzsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGS9oGgJROQ07HLngLqUSKuMoQrIHpalDvwdMKNyaiEakBTy3YA
	yajhLvTR2UACiBCPbNDczDryhMTYno/I/g8wbQ/sgpCDaXYm9Ea09BT3ug9MbYWpp2Ou1nyhlAE
	HnN8RDEiEsyEMFGrAxr+okMAFIiX5dapmCh/CnQLNhKZMo4h5n7PZhOTehu/FP7CMonolTyI=
X-Gm-Gg: AZFdTZfDg6y+frSsf5hAmgwYNnmK4Q3oUQ8oMtDQ6yDNMxIVPHYGwMmcERaXayB/QTw
	vPehojz39WysCidWH37fR03JXdiP45qzslXud6TPtHQSTt+5CIluOIqBxnCL/MTdtELGjESPm97
	fCzksNu9XswvBxeXDhkjFjSx2nK5yxuNH3/vgDKMW1CwcbcVX/LMLkgrOW4MFo7I29udtrIFgdO
	eyy1ihcJfGQosRnPD1NOkuVx1pWs+ye5wnb7XtT33HyBAqb769fWdHkP+LeyyNUiVAdr0vzl2DQ
	iI2g6MAVzuGzuvCk8OSmuz5vLBJ1Gz+lOxMy5jbTWPQdGZy854O5rCoqdSTUlZZT3cfVce6eM1l
	6KKJhGPMeEBPPHFYoHyCzw0G1xzOSxAd7OP7jfzvV8/ArJtUhIDdgbcMJCsOz7w==
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr8062696eec.4.1796551572575;
        Sun, 06 Dec 2026 02:06:12 -0800 (PST)
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr8062654eec.4.1796551571686;
        Sun, 06 Dec 2026 02:06:11 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:11 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:45 +0800
Subject: [PATCH 1/3] selftests: riscv: Fix false passes in vector ptrace
 CSR tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-1-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=4055;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=/WLEViNwbxqbQhTNX7UTsRvx1HXoFAXgi49rafIjCJ4=;
 b=c1uZCsj3eAF+7dz8KGuXUscuEwMkyKQrKZeT6ICXEk3e1EvsC8VJa0YiQuXN7AyYNDCovvGnh
 UWL+ALnUtGqCFROYlKUfrISLSHO3YKTFmxVamL+LvCHtg1v3r9zwjcT
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-GUID: Egql7EoxBS0ak6WG96AAXxA1jz9GLc8s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXy9ktMIfMBTTf
 Jge3cBNQF7cOVhqEH7pNW5/eezACDPqmqS7gk1nJjHplrVRIiF1tBCjUiZgQ8MZuE9EbM6VYHuf
 G/F0w6ullFfs/8bs/Lk4mOc/Cwr6TYgm92qfZfWiTIr/xd0CyrhtLAdJVS4tWyq6pJnbCmxFYzH
 iiqbzHnsnwluARJm+4KGUU0VyGK8+2RMQzAr7od3UCBiE7KwUKpnOngpHuULPaA33+NCqBt0Jru
 2lw4qyaJ3fwDZaMyar3EdCr93Qn3odqH2CbgUweFGJqmaWUT6v3B5TNm0GClnpUIQ5pzTdsTvf2
 jlfHEu0SjA7xJ7fYYJVrFanDceYMUn3Q/eiLrydhBuoa6iLwIedAbOArM2TWwnb31e9IZuYR7Zs
 8oDeq70Le5/3vO/h3lIKNKVqvH5ClDpG59dNDWdYmVp1n1tVAjKmTl6YWrOYV50InaAFHmMdops
 SS2vPUeTd4sbn7D4jYQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b153395 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=PKmtp9Z4w2L_x4BJEHUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: Egql7EoxBS0ak6WG96AAXxA1jz9GLc8s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX87uXPzuqtY1D
 i++0F3FkBp7OzGifCLOkcqDL42j7KsshC35C7mCir8qVOAvmgMUBA4YSBHapW3fZXSfWWckVjiZ
 ZQ5nlHRTcPZAs7MidMbe49R+aWGpnhs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_020615_017359_0678DB9B 
X-CRM114-Status: GOOD (  13.02  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vector CSR test accepts any ptrace stop. If hardware does
not support e32,mf4, the tracee stop with SIGILL before reaching the
ebreak, and the test will report success anyway.

Use e8,mf4, which Zve32x guarantees, to retain fractional LMUL
coverage without probing an optional configuration. Require SIGTRAP
at each expected breakpoint so an unexpected stop fails the test.

Fixes: 849f05ae1ea6 ("selftests: riscv: verify ptrace accepts valid vector csr values")
Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 .../selftests/riscv/vector/validate_v_ptrace.c     | 53 ++++++++++------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index a388b7963d47..101c84143213 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -212,6 +212,25 @@ TEST(ptrace_v_early_debug)
 	}
 }
 
+static void continue_to_next_ebreak(struct __test_metadata *_metadata, pid_t pid)
+{
+	struct user_regs_struct regs;
+	struct iovec iov = {
+		.iov_base = &regs,
+		.iov_len = sizeof(regs),
+	};
+	int status;
+
+	ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
+	regs.pc += 4; /* Skip the uncompressed ebreak. */
+	ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
+
+	ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFSTOPPED(status));
+	ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
+}
+
 TEST(ptrace_v_syscall_clobbering)
 {
 	pid_t pid;
@@ -679,15 +698,15 @@ FIXTURE_VARIANT(v_csr_valid)
 	unsigned long spec;
 };
 
-/* valid for VLEN >= 128: LMUL= 1/4, SEW = 32 */
+/* valid for VLEN >= 32: LMUL= 1/4, SEW = 8 */
 FIXTURE_VARIANT_ADD(v_csr_valid, frac_lmul1)
 {
 	.vstart = 0x0,
 	.vl = 0x0,
-	.vtype = 0x16,
+	.vtype = 0x06,
 	.vcsr = 0x0,
 	.vlenb_mul = 0x1,
-	.vlenb_min = 0x10,
+	.vlenb_min = 0x4,
 	.vlenb_max = 0x0,
 	.spec = VECTOR_1_0,
 };
@@ -797,7 +816,6 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 			".option pop\n");
 	} else {
 		struct __riscv_v_regset_state *regset_data;
-		struct user_regs_struct regs;
 		size_t regset_size;
 		struct iovec iov;
 		int status;
@@ -817,6 +835,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
 		ASSERT_EQ(pid, waitpid(pid, &status, 0));
 		ASSERT_TRUE(WIFSTOPPED(status));
+		ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 
@@ -854,18 +873,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 
 		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
 
-		/* skip 1st ebreak, then resume and wait for the 2nd ebreak */
-
-		iov.iov_base = &regs;
-		iov.iov_len = sizeof(regs);
-
-		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
-		regs.pc += 4;
-		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
-
-		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
-		ASSERT_EQ(pid, waitpid(pid, &status, 0));
-		ASSERT_TRUE(WIFSTOPPED(status));
+		continue_to_next_ebreak(_metadata, pid);
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 
@@ -882,18 +890,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 		EXPECT_EQ(regset_data->vl, variant->vl);
 		EXPECT_EQ(regset_data->vlenb, vlenb);
 
-		/* skip 2nd ebreak, then resume and wait for the 3rd ebreak */
-
-		iov.iov_base = &regs;
-		iov.iov_len = sizeof(regs);
-
-		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
-		regs.pc += 4;
-		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
-
-		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
-		ASSERT_EQ(pid, waitpid(pid, &status, 0));
-		ASSERT_TRUE(WIFSTOPPED(status));
+		continue_to_next_ebreak(_metadata, pid);
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
