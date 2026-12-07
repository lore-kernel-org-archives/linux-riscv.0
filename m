Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F45B606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 13:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bdOa25yE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CrUhoV/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fq16uyXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:
	From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZaKiCtTvzXOi8e2JAlGNTc1lD1FMLlRnVAYu75bwmVQ=; b=bdOa25yEykIUvk482QNLm9b9Qu
	d4OrVn61s7ESGVswh5xIPKTxI5bBJ+So9Nfqxnf12FDVfYmKHb+kRgdM3luI7pXXx9g/O/wOsAkuR
	1ZSIgejg2F0CZmfxobLQCXb2ZuJ596X/SYz4ufAoxYR8CxTUevfBu+iqZKGCmxkhajo5BMvX7KOu/
	agtsbJmXmyCiv2IhXL/RNNODWj/A5dm/NhjI0um1YXiV+eu6eW8f4KP0iBatGHSZYlUwjhjLqXQIE
	Yama/7I69yqH4s/6nrlDkAFC3jyhTeLLLG6vjnu1BdE8B1wQyV9l0xUiBafRo2sJKRcNLnBVd3Tih
	pwZYqFNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYYC-00000005li9-47Vp;
	Mon, 07 Dec 2026 13:14:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYYA-00000005lgZ-2ChP
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 13:14:39 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7TW840457
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 13:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=; b=Cr
	UhoV/7BT5y40jv+lpkD6P03SuwlDW7X0hye6rEQL+OPBmA8n8A+qL3Tzi/GWKWQS
	tjTVSUIG/5FLxfX85+1ewRCmsJXMyXpbEk8q5ZLqYFUPgu7tFSQYfGb41vVH4BQD
	SgLQAtheLFIGYPVlh3wOLsE2VMnmfL4gdjyJkbhqoUpDTjta9+qjiiwQKNjpYSfY
	NiVD1nhEmT1asgAgug0FO4+CXZPr6VSYyy9A/qeg9yqRWgADLGVqLWtsDDvMsetX
	rMHoe1LgXCMqfWtuAxWt5ya49Kj04tmOVAPYDCzrf8cCu+86bH7EPUQDnDovR5Wk
	gIo2LrulFwhBYVzU3RtA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hqky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:14:37 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dae919cb1so5921918d50.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 05:14:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649276; cv=none;
        d=google.com; s=arc-20260327;
        b=gGYzQUbWW0qNTTKeLteXq/oviwPOCtdVoGIL2r18sFHcTuR90+Nc/B/CBSA/Grm/qF
         MYuU38IF4t1Sh1pa0nTAJyDVgB9zM9rE2Cw2t/ZpqtlAvUwQy0nQNU/xVAOyQ6RbLIc6
         23MVzrDDNnwQBt0YlkMbPKGWTfAeUNm2ucOS7hPeoA9I+ymQaPNdfnVIU/uHJD4lkjrr
         2wDg5EmBSmuZZQC6nMaMv/gfcApvZ43SJjDCp+kXVqo0/PBIrJYOJSzIKeqpmeb0yOq2
         gzkGa71jvu4iZF+NAqkceuqPLJvmaBZIm4HyGAkhNvhuX6/E5OLcO1f2Gsd3dBVy4Zy1
         UdNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        fh=p6lBXvDWioTDCkez1yVn2HoqP3Db06A1fYGr4p7EbQc=;
        b=A/VDNd+xcvSWMxZbqRPXWKKnjWFfX5hIZLHky+54oA4G4vi6ziDCYrhb9NuYRO6yA0
         aJ+5dROp8b6INNKNlDsuC4Yg8oMKmEcpgs5RHUUMTsT1sqrn6WP3m55scxPkfXhGCYGl
         get3hzxrZqX+L/yyUV40Cd6z6+OyiCtS2kqruucoU26asXFygc+aJZaH0D2YG4IB8bAf
         ZYWGkM2L9PT2GDcCrXXtUmxy13NKHOYaHX8OSr6FE8nhbyONT8Z8SXjGkPtz6QmHlz4a
         SWexLbcz0swJdY1W7jyUH/1TvwenGfpa6s/QPgWdfopHy6pk9scLX3mlj9PbjnXLWYmu
         lhYA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649276; x=1797254076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=Fq16uyXYhOwKjVGDFLfG/pcSzVvvKSTpjSc1OTolPXmE6FO4sFjXUeTQf0764sYKrc
         QK0lTeVpHIFybihMvIqlkHOOp07eTf+TjmiDQR8TuWKQMmxZ1rWnm1nQNRi8Gb7w7dIT
         AXjbXaXou+TFSM4hZErH/ExweT7LeKZIwk+hqGmmP+KiZE4sZ/2YiNMtPRilzZSi/Imy
         04NXjfh0KiukmLA36xAjoIc9yiX88cyAQrL8WROrKwnJyKwYbxN+U6HCT8X0s9isnkno
         SIhg0y1fjkfqJm6KqA8LTki7kOXM19khSEa7HA9Buf8aO64F68rgtDwmUTqum3o6K2sk
         s7TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649276; x=1797254076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Hhp8WYe3XLDsM7qk6j0KbNAKCZ3oAz8fIT0Ii6Fr4E=;
        b=0GcvqtDFrtKXEXyF2pOrZDRsC6YgSc3w3G3AJmTQJXU/dFHQSSVd0Zmgv+T+oQLKEo
         jMVavtAsElTQz4RI+Y2qMcHbItO8wy6m6I+99Rtszki2R4LAwzx90MC9krgah5Ee5gew
         skFibelqUKMvTh7E8x1CL3sThhTPIDDScOSEd6rT+Wy/4WePQmw9yq7wVusN9XxUW8Rj
         nHloNIswQ3pyyxsuEgmChY4GsAWZAL/sotmUpnvR0WG4mXxsDGO1iPqB3Iixm1neLu1f
         e6XAeqXQqYy/PiOuNXMbKuQdmtcMzvyjCQB3Aj/SWhQSeMa8HeD/762ymB9G4DAcIkA4
         C4Lg==
X-Forwarded-Encrypted: i=1; AL+hErES2Os44KJrR7KRhZsfLohN8DT9MpNldokKth7UtGRMUG1DqEHpfQwkyyeo+kHCyuGrDKHIlQbzwNiG9A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEehO5GwkqFfE+Iz1dRpsZaurHHDtdF6qNSaNq7rBUS0b/eJLMb
	Vd5j86/sxkS9Nz7j01PCWRImIpo7INcUaEGjTFeZgslc7Z3Q1uKinE7/D1+vWZNcTp1qLgN5pq5
	LLIkg4N6j5uVbuD7Sm6wbf0ktjiowaUlpW58+jJf2kMUb5vQpMMMkPLeKOVgU1lLff09CF25DkI
	hcKuJHOrLczvf9+afjBjhaX/XmHBqOANoq27orBdgJhe2ObtDCuhmRWu6C
X-Gm-Gg: AZFdTZeQNzxf5nuxjkIxENUggadC1U/NzGiG8zsev1p895ialOZGhfzQGNdzwaw6lwv
	ar/osZJDsrnaByFyzySDekfgoshEEynDf8p0n5VFz39U7Fo9YKr/L6tHFentM3qLCwWYO9rwNs2
	G+wp7e6v2TZDUhkKS1ZckKFn86gqkJ2NJoX6QLEJFoW11bA2jZAoZtJe4XUaU=
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id 956f58d0204a3-67ece01964bmr6493581d50.36.1796649275735;
        Mon, 07 Dec 2026 05:14:35 -0800 (PST)
X-Received: by 2002:a05:690e:b83:b0:67d:b193:78c with SMTP id
 956f58d0204a3-67ece01964bmr6493568d50.36.1796649275274; Mon, 07 Dec 2026
 05:14:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813154600.58861-1-pengpeng@iscas.ac.cn> <20260813154857.62247-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154857.62247-1-pengpeng@iscas.ac.cn>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:44:24 +0530
X-Gm-Features: Aa3M54pjg0gPwHdklypbu1XRyOo3huc9HndB2b8_AKSPrZH3ZtSoYh9iYPNcGcE
Message-ID: <CAB19ukGxmggfH3EKqX7_GxfAOY+m49uST4BZN0T9skzLcAxkXw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ACPI: RHCT: validate table and node extents before traversal
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX3hnKL1+jWzBJ
 HXgeOeEsOd9MDdRad9LK3yuJvGchQRTofdPfrMpKTKJ6qYSFyX8Ow6JDunwt5UQXRe1JEfrttjl
 +zYf9ERx5xPKZDIYukJS2E5b6uRx9hcZN9JHLgSj0Ifkw5pAUdrX672uKPOk/RX+5fEEjt9AMdx
 9TxMEi6cPcKQ43guuRcXLSfFT3DQAW1j6KIZiubRQ0S+uU6wzT9NozlTmcZq2q3I6DNctWYEQ0O
 wbjyiVNTId0WoLNQ9D72zUTXs1WBt8ovPyL1fGD0zDNruqe7DT9tBDcU0HtAazOky1nhVnLvqhG
 Wmn3B8LzWIElfz5AZPPubFK6CqdKAjmLvtWipV7EzesS3BdM1PPzasVpJjsDHKq0/anvHGDg3Es
 LiQeaTj1//3ni2QuluMWqOrZB2GNADJ1GVRF+0TnH7oM4T/VFsSKyPn6XbSm+efxGXU4s4mzJ2k
 yun7lNH1Bn5uOs+aRBA==
X-Proofpoint-ORIG-GUID: k-rw0CfxdHIqLZ4dD6pRFWLJYYOt5K_x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX9KooZYXQNgg5
 iYMlGT3KIKXkS7GEhpQWUIQduq/fUaK6CLXnyqHI+6XcZvhxfnBe1ehNqw7KVSqnBxgtXj30yZq
 hB/dO+8cpUIgTEH5feoTaMjBULpmars=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16b13d cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=vsbytlSsZFwIdTNJ2t0A:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-GUID: k-rw0CfxdHIqLZ4dD6pRFWLJYYOt5K_x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_051438_702905_E6A97DF4 
X-CRM114-Status: GOOD (  20.87  )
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
Reply-To: sunilvl@oss.qualcomm.com
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBBdWcgMTMsIDIwMjYgYXQgOTo0MuKAr1BNIFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdA
aXNjYXMuYWMuY24+IHdyb3RlOgo+Cj4gUkhDVCBjb25zdW1lcnMgY29uc3RydWN0IHRoZSBmaXJz
dCBub2RlIGZyb20gZmlybXdhcmUgbm9kZV9vZmZzZXQgYW5kCj4gYWR2YW5jZSB1c2luZyBlYWNo
IG5vZGUgbGVuZ3RoLiAgQSBiYWQgb2Zmc2V0LCB0cnVuY2F0ZWQgaGVhZGVyLCBvciB6ZXJvIG9y
Cj4gb3ZlcnNpemVkIGxlbmd0aCBjYW4gbWFrZSB0cmF2ZXJzYWwgbGVhdmUgdGhlIHRhYmxlIG9y
IGZhaWwgdG8gcHJvZ3Jlc3MuCj4KPiBWYWxpZGF0ZSB0aGUgcm9vdCBub2RlIGFyZWEgYmVmb3Jl
IGNvbnN0cnVjdGluZyBhIHBvaW50ZXIuICBJdGVyYXRlIGF0IG1vc3QKPiBub2RlX2NvdW50IGVu
dHJpZXMgYW5kIHJlcXVpcmUgZXZlcnkgY29tcGxldGUgbm9kZSB0byByZW1haW4gd2l0aGluIHRo
ZQo+IHRhYmxlLgo+Cj4gRml4ZXM6IGU2YjlkOGVkZGIxNyAoImRyaXZlcnMvYWNwaTogUklTQy1W
OiBBZGQgUkhDVCByZWxhdGVkIGNvZGUiKQo+IEZpeGVzOiA5Y2E4NzU2NDE5MGMgKCJSSVNDLVY6
IEFDUEk6IFJIQ1Q6IEFkZCBmdW5jdGlvbiB0byBnZXQgQ0JPIGJsb2NrIHNpemVzIikKPiBBc3Np
c3RlZC1ieTogQ29kZXg6Z3B0LTUKPiBTaWduZWQtb2ZmLWJ5OiBQZW5ncGVuZyBIb3UgPHBlbmdw
ZW5nQGlzY2FzLmFjLmNuPgo+IC0tLQo+ICBkcml2ZXJzL2FjcGkvcmlzY3YvcmhjdC5jIHwgMTAw
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2Vk
LCA4MSBpbnNlcnRpb25zKCspLCAxOSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2FjcGkvcmlzY3YvcmhjdC5jIGIvZHJpdmVycy9hY3BpL3Jpc2N2L3JoY3QuYwo+IGluZGV4
IDhmM2YzOGM2NGE4OC4uMDFkNmUzOWMwYzVhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvYWNwaS9y
aXNjdi9yaGN0LmMKPiArKysgYi9kcml2ZXJzL2FjcGkvcmlzY3YvcmhjdC5jCj4gQEAgLTEwLDYg
KzEwLDQ0IEBACj4gICNpbmNsdWRlIDxsaW51eC9hY3BpLmg+Cj4gICNpbmNsdWRlIDxsaW51eC9i
aXRzLmg+Cj4KPiArc3RhdGljIGJvb2wgcmhjdF90YWJsZV92YWxpZChzdHJ1Y3QgYWNwaV90YWJs
ZV9yaGN0ICpyaGN0KQo+ICt7Cj4gKyAgICAgICBzaXplX3Qgbm9kZV9ieXRlczsKPiArCj4gKyAg
ICAgICBpZiAoIXJoY3QgfHwgcmhjdC0+aGVhZGVyLmxlbmd0aCA8IHNpemVvZigqcmhjdCkpCj4g
KyAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPiArCj4gKyAgICAgICBpZiAoIXJoY3QtPm5v
ZGVfY291bnQpCj4gKyAgICAgICAgICAgICAgIHJldHVybiB0cnVlOwo+ICsKPiArICAgICAgIGlm
IChyaGN0LT5ub2RlX29mZnNldCA8IHNpemVvZigqcmhjdCkgfHwKPiArICAgICAgICAgICByaGN0
LT5ub2RlX29mZnNldCA+IHJoY3QtPmhlYWRlci5sZW5ndGggLQo+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHNpemVvZihzdHJ1Y3QgYWNwaV9yaGN0X25vZGVfaGVhZGVyKSkKPiAr
ICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOwo+ICsKPiArICAgICAgIG5vZGVfYnl0ZXMgPSBy
aGN0LT5oZWFkZXIubGVuZ3RoIC0gcmhjdC0+bm9kZV9vZmZzZXQ7Cj4gKyAgICAgICByZXR1cm4g
cmhjdC0+bm9kZV9jb3VudCA8PQo+ICsgICAgICAgICAgICAgICBub2RlX2J5dGVzIC8gc2l6ZW9m
KHN0cnVjdCBhY3BpX3JoY3Rfbm9kZV9oZWFkZXIpOwo+ICt9Cj4gKwo+ICtzdGF0aWMgYm9vbCBy
aGN0X25vZGVfdmFsaWQoc3RydWN0IGFjcGlfcmhjdF9ub2RlX2hlYWRlciAqbm9kZSwKPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGFjcGlfcmhjdF9ub2RlX2hlYWRlciAqZW5k
KQo+ICt7Cj4gKyAgICAgICBzaXplX3QgcmVtYWluaW5nOwo+ICsKPiArICAgICAgIGlmICgodTgg
Kilub2RlID49ICh1OCAqKWVuZCkKPiArICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOwo+ICsK
PiArICAgICAgIHJlbWFpbmluZyA9ICh1OCAqKWVuZCAtICh1OCAqKW5vZGU7Cj4gKyAgICAgICBp
ZiAocmVtYWluaW5nIDwgc2l6ZW9mKCpub2RlKSB8fCBub2RlLT5sZW5ndGggPCBzaXplb2YoKm5v
ZGUpIHx8Cj4gKyAgICAgICAgICAgbm9kZS0+bGVuZ3RoID4gcmVtYWluaW5nKSB7Cj4gKyAgICAg
ICAgICAgICAgIHByX2VycihGV19CVUcgIkludmFsaWQgUkhDVCBub2RlIGxlbmd0aFxuIik7Cj4g
KyAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPiArICAgICAgIH0KPiArCj4gKyAgICAgICBy
ZXR1cm4gdHJ1ZTsKPiArfQo+ICsKPiAgc3RhdGljIHN0cnVjdCBhY3BpX3RhYmxlX3JoY3QgKmFj
cGlfZ2V0X3JoY3Qodm9pZCkKPiAgewo+ICAgICAgICAgc3RhdGljIHN0cnVjdCBhY3BpX3RhYmxl
X2hlYWRlciAqcmhjdDsKPiBAQCAtNDUsNiArODMsNyBAQCBpbnQgYWNwaV9nZXRfcmlzY3ZfaXNh
KHN0cnVjdCBhY3BpX3RhYmxlX2hlYWRlciAqdGFibGUsIHVuc2lnbmVkIGludCBjcHUsIGNvbnN0
Cj4gICAgICAgICBzdHJ1Y3QgYWNwaV90YWJsZV9yaGN0ICpyaGN0Owo+ICAgICAgICAgdTMyICpo
YXJ0X2luZm9fbm9kZV9vZmZzZXQ7Cj4gICAgICAgICB1MzIgYWNwaV9jcHVfaWQ7Cj4gKyAgICAg
ICB1bnNpZ25lZCBpbnQgaTsKPiAgICAgICAgIGludCByZXQ7Cj4KPiAgICAgICAgIEJVR19PTihh
Y3BpX2Rpc2FibGVkKTsKPiBAQCAtNjEsMjggKzEwMCwzOSBAQCBpbnQgYWNwaV9nZXRfcmlzY3Zf
aXNhKHN0cnVjdCBhY3BpX3RhYmxlX2hlYWRlciAqdGFibGUsIHVuc2lnbmVkIGludCBjcHUsIGNv
bnN0Cj4gICAgICAgICAgICAgICAgIHJoY3QgPSAoc3RydWN0IGFjcGlfdGFibGVfcmhjdCAqKXRh
YmxlOwo+ICAgICAgICAgfQo+Cj4gLSAgICAgICBlbmQgPSBBQ1BJX0FERF9QVFIoc3RydWN0IGFj
cGlfcmhjdF9ub2RlX2hlYWRlciwgcmhjdCwgcmhjdC0+aGVhZGVyLmxlbmd0aCk7Cj4gKyAgICAg
ICBpZiAoIXJoY3RfdGFibGVfdmFsaWQocmhjdCkpCj4gKyAgICAgICAgICAgICAgIHJldHVybiAt
RUlOVkFMOwo+ICsgICAgICAgaWYgKCFyaGN0LT5ub2RlX2NvdW50KQo+ICsgICAgICAgICAgICAg
ICByZXR1cm4gLUVOT0VOVDsKPiArCj4gKyAgICAgICBub2RlID0gQUNQSV9BRERfUFRSKHN0cnVj
dCBhY3BpX3JoY3Rfbm9kZV9oZWFkZXIsIHJoY3QsCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJoY3QtPm5vZGVfb2Zmc2V0KTsKPiArICAgICAgIGVuZCA9IEFDUElfQUREX1BUUihzdHJ1
Y3QgYWNwaV9yaGN0X25vZGVfaGVhZGVyLCByaGN0LAo+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJoY3QtPmhlYWRlci5sZW5ndGgpOwo+ICsKPgpOSVQ6IFRoZXNlIGNhbiBiZSBmb2xkZWQg
aW4gYSBzaW5nbGUgbGluZS4gU2FtZSBjb21tZW50IGluIG90aGVyCnNpbWlsYXIgcGxhY2UgYXMg
d2VsbC4KCk90aGVyd2lzZSwgTEdUTS4KClJldmlld2VkLWJ5OiBTdW5pbCBWIEwgPHN1bmlsdmxA
b3NzLnF1YWxjb21tLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
