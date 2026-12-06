Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3343606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 01:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gLwrPqcD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f1h+elBL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HXA/SRB/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CtaiGmQWRaHoyAUmgrswUMd2DnOo4FpOLwu+DK2PP34=; b=gLwrPqcDWWLH91gcBxSvsfHJ0Y
	VRlQzF2Jbv2hJKmz3Fb5asl7tMvdXH6wg/xY30yInNUkNDcEkEciJFFBuxuen7yvdDn/SAPNXnTkU
	sfyWFyXzJYrKJFb2/rrM8ONODWDk77FmODakydW4PhPUMYrmv40bJ0xdQYIvbEwUtqdA4YPmz7RX8
	ilpasEoLwQwljrg5XD2Hlo/1qDNb+xW+2o8pfPmBGuy7iOsojYTAhstUfLWnBeDkkYnSbDmOaEfws
	H3rnAwfD78h6x08MhEaW1/mjGVXf7btYzGV/iEVAoYu+Gt4OpSygYy+y+P7IhFPMf+qt5uP8MKqxj
	mK1nA7GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa17E-000000036FX-12w7;
	Sun, 06 Dec 2026 01:32:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa17B-000000036FF-2dAc
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 01:32:34 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NblhF3119972
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 01:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=; b=f1h+elBLOsU+/Zqh
	9LSOJrjucao8TcBMbkAHWeAXnXpBEfq6XNacn3njmIheqT3Tf9/AbAowZDZFUA2P
	3oNdk5cycZtvANzFTo4kAYarRhxXDKCEDNkT4K+cSASc3gNqXFYFW6phCVVvySsw
	OoR99q0+Y1fWztBmH5WdEZKhfkB6ELVtrTXy8FJitpqB9jXuhEFZ3f0nt/yhe5yK
	PDcX8FpKMHheEMeRgsex/aPajOMJmcMMHJKIR+eI14/Sf2G1Cj8qYnJ21+2i0Ie7
	q5akGjK1H0EdiYLwy86289g2J/hIBN+dtJ+uTKeSpDh3WQuthynBCGRnrNgg8yon
	6hC0XA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk52huj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 01:32:33 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso3837398d50.2
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 17:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520752; x=1797125552; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=;
        b=HXA/SRB/pg1s0/Gz0MhqlP4bFIK7qtCO6Nf4eMaVNz1qv1pupLjR8FzGnKqlGjSd5h
         1w1hcfchU2yTotpH7ACkbwINEve4e3K9WCRLdue0/TUomsyD9whFOHkEvycyZkY/NaIB
         LX6bBTzhbDmB0sYVki3EgU9mmDtS1dv4UYIDfiblDlk93zN+Uz9Nu1RoQz4GcolH2fdq
         js2/iq0bEdgccpS+LbB4VdWxlAcwbGYg/rcbJihHThUtOveMVUzcMJ2Jymeww0BnHACU
         J5md4ftoauVR+qullV2f5CGhv3Jeb9vU94625cI/PvqN5YeZ0vtLO57O5UYZgGtHG1wM
         wN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520752; x=1797125552;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6vIsP74U6qtv5atAjIVl4ft2OoA/jmM0FRU40Z3SJpk=;
        b=vqpINfAskKihVXzF86zCFQNwQqEXe7q7jAfLXai94nNL55j1oqqZWSnnkP9gEfe2cx
         BQQ8tfgoh8gz5g3sAvjL4cqblosQ0fSMwZKMqUEAxjHrSXWonZS6QhyCjj1pKpIp1f/N
         2Zhjqyev2Og9PqEAr+oBRVoHKYV0+CY25OytWmc5qn8ZaZXxsIayFztKcrba5T38UJ0o
         HdME74MEYBjGgDp0yEDQhn8suyVb9FIRd7J8YlD12Jf/R6i8LblBGCptZCpvH45uHSep
         9T0gN25uXMpsJHg8imD5GfNuynIWucKuexZWPtbyfGhFo1STn1JQqafdNhmnlR9Ymyqf
         z2fw==
X-Gm-Message-State: AB4q+uHorzsgtC+IxlBbq7y5BiM3hI3TvXh9A4Lc9BqOylrlNevCZMlb
	m1r5Tc7sf15Fp102T0D1ScoDxIuFMMEzUXXNZDxYKjlxBKMARWyEBqnbNHkL7WoOGnIrqXb7cnW
	/ubNhsSrAm04/LgcrZCKqQnqpw+4hZZ9YkIc3c35HPq/P0t0w7dhXl87hCborGLcQe8nVbeg=
X-Gm-Gg: AZFdTZdMaBmnuW7X9bIGeD+su+r/oJ4MoF+knIYlrgE0W/0bfeiiFnqnS8SZz/i8eEy
	Vxzi8/oy5e4x/wjfkcDb3IQqzZm0Q69offcIIFQWl+OAJMQlPIUysh68KhOV3kPis2zbsEgfTqZ
	wc1JF9mnZbqX1t8VEYZwl+oAAzx3Hm9KKgNgL+n7GQhOlBLchO7O+2hVFkRnuF0SBmyV1a2YKiK
	JqSK0x/898iy7IXS1omU5Q5gXCclQYHt6n8Gh3cfhORXXn7PGN43emvV7n6ZJp/1upjuHzVSTqI
	aVYKp514UvvD0PD9VMq3K+IBvzfHHj26zvC80FzuMXX52jjuq8a+bKR9U3PNXzaUK8CRwpLVXL4
	pvmHv25Ua+ukbXP4/EijUIwVPJJZ8a6Y8/LyFf4BuWViDf2sp/Adr+74q4Rljlh/nNIa++kvlvE
	vh2s16Zo6aDA==
X-Received: by 2002:a05:690e:130c:b0:67e:d925:f5a6 with SMTP id 956f58d0204a3-67f6ec5b373mr3115441d50.33.1796520751974;
        Sat, 05 Dec 2026 17:32:31 -0800 (PST)
X-Received: by 2002:a05:690e:130c:b0:67e:d925:f5a6 with SMTP id 956f58d0204a3-67f6ec5b373mr3115426d50.33.1796520751275;
        Sat, 05 Dec 2026 17:32:31 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2788445d50.19.2026.12.05.17.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:32:30 -0800 (PST)
Date: Sat, 05 Dec 2026 20:32:26 -0500
Message-ID: <3445c6046bb0ba8ce225f8ccd52fd204.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH v2 5/6] riscv: hwprobe: Report XTheadVector only when available
In-Reply-To: <20261110175048.82208-6-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-6-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX6hBoB8yvg0jG
 7TU1tuqTntIzbCSl0EasWud7Ha0x6ugqMlYd5MlKdfrWww8FL4ae9yDT/5tfkhGqc9P5beVgPAf
 D/qdTmv7HFA74oI6JKSgVU9PXljbHh0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b14bb31 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=dPE2jY588YNDLkUElm8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-GUID: da-Qn9TyqqfLHQv8RegWd4BZOvrtC3JV
X-Proofpoint-ORIG-GUID: da-Qn9TyqqfLHQv8RegWd4BZOvrtC3JV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX8MLMeMgiqA0/
 VDNbdSV7e0JDrBwR6CPZJUtyJjjMRTJ+Yhfwt1tHuDi7giaoF0jPfwnYH19vMI9W8qS51woaUFk
 ZeDlYLQCY4r1oSYxAdL+lvDu5ZSLhF8Zf1Sb8nI9w5K1+uUUIkur/zgBfBuCM8+ndAslIMKrPoK
 5H/i5hpz+2ePkVJyfXcChACtKCW+qLMgKBXMjItlpe5ZSTOVFoHaHB9gKnUvMB1lzR6mh+8+Po0
 ouO55PPqLghIlgb1iEex0qVFZE8YArMRuFu35lt8OMIhvgG2XT2IYfm8Wgp4N6jll9Xyi/nvehE
 +wapMt/u73tG0kZJhIhJuzqTp/zynhkWCI5J/ByIij+Bs/c/+FnMgRlP75PKvf4idlYpw1lVAnn
 u+FI1ASdl34f0McLf1L8rnOz5g4MV549xz8HWm0ytQ7qYKebz2LtxkDtYdjxAnEq7x+jhJU2pJW
 aHdHHnquwJrx+9OUyoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_173233_708514_02AFE018 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.5 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAxMCBOb3YgMjAyNiAxODo1MDo0NyArMDEwMCwgUmFkaW0gS3LEjW3DocWZIHdyb3Rl
Ogo+IFVzZXItbW9kZSB1c2Ugb2YgWFRoZWFkVmVjdG9yIHJlcXVpcmVzIG5vbi1PZmYgc3N0YXR1
cy5WUywgd2hpY2ggd2Ugc2V0Cj4gb25seSB3aGVuIGhhc194dGhlYWR2ZWN0b3IoKSAoWFRoZWFk
VmVjdG9yIG9uIGFsbCBoYXJ0cykuCj4gWFRoZWFkVmVjdG9yIGFsc28gYnVuZGxlcyBvcGVyYXRp
b25zIHdpdGggZmxvYXRpbmcgc3RhdGUsIHdoaWNoCj4gYWRkaXRpb25hbGx5IHJlcXVpcmVzIG5v
bi1PZmYgc3N0YXR1cy5GUyBhbmQgaGVuY2UgaGFzX2ZwdSgpIChEIG9uIGFsbAo+IGhhcnRzKS4K
Pgo+IGh3cHJvYmUgY3VycmVudGx5IHJlcG9ydHMgWFRoZWFkVmVjdG9yIGZyb20gdGhlIHBlci1o
YXJ0IElTQSBiaXRtYXBzCj4gYWxvbmUsIHNvIGl0IGNhbiBhZHZlcnRpc2UgWFRoZWFkVmVjdG9y
IHdoZW4gYWx3YXlzIGRpc2FibGVkIGluCj4gdXNlci1tb2RlLiAgUmVwb3J0IGNvcnJlY3QgZW52
aXJvbm1lbnQgdG8gdXNlci1tb2RlLgo+Cj4gRml4ZXM6IGE1ZWE1M2RhNjVjNSAoInJpc2N2OiBo
d3Byb2JlOiBBZGQgdGhlYWQgdmVuZG9yIGV4dGVuc2lvbiBwcm9iaW5nIikKPiBSZXZpZXdlZC1i
eTogQW5keSBDaGl1IDx0Y2hpdUB0ZW5zdG9ycmVudC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogUmFk
aW0gS3LEjW3DocWZIDxyYWRpbS5rcmNtYXJAb3NzLnF1YWxjb21tLmNvbT4KClJldmlld2VkLWJ5
OiBHdW9kb25nIFh1IDxndW9kb25nLnh1QG9zcy5xdWFsY29tbS5jb20+CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
