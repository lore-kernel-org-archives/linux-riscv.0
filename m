Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9EB606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/caxlR+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bB3DGrNu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dh7mKZy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6fvjI2DpbKEuOxhOcZOnR1o0H5wXb2PV5noKzbTRJhU=; b=D/caxlR++ooTxWccPubcijyTAd
	u2bRF6dzfUoX8RbjoVs76ONpg5xbDrpa9Zr7hpwcwsl5NZG8F3vXbcCuGuBwE8E3hGWIkf91z5lHb
	nZC0ceR1drFu0aMsSFOvJgGjjW2TXlEwPsqB9qxQoq3gAR4F9aGf4s5ISnX70IuUCC2W+wTYXUkBy
	4xamEyBFGbGGdVm+e9p7e8OwKPDD11TdLoFsRwLsrWa25T+Q0F53aW8OR3LNRwV03IbqzgsDiFvGG
	AwJ4IMJMcAkK6tT6kj9K0hB285BIZE5dlrBDXj/v12rJc2WhjrrPyS45v9bqASEUIFXrZ5yVtppiw
	JOhA1Sgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0jJ-00000004WfD-0qtw;
	Mon, 30 Nov 2026 12:43:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0jG-00000004Wef-2Ul0
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 12:43:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VKRD2004697
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 12:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=GI2Vteer0LfCKZErLW1QXQ/2jStmsm4NCwPVpzHXr9o=; b=bB
	3DGrNu0dGvYu2Fz7SE2PMZKtxgaxiJEosK87DT+NIyjS24+bzGJmKpvMXQ7qDK1H
	s46x4yQx7QHQtprMx8kpWa7uh9vIaS6+Gw3HB2kcVqo9fPheThxdnd+ICVFoSetw
	KkNnKlxCeix64e5htZEkDElgkTXdRfQ/W6zMwq4M7m7t+t8+dmD3hWxzi1CphjkE
	3yEPILL4y04rsSVDBbYxhl9o5V/wu52es1HfLYTMyX+LKMFGv6p/t0ZMTOqB9kkb
	GVXFabwO0kdQ4leeNosGu8zI7WY1vjXtm18iq/KU7xbZBtP5AM4GM9pvSZK+AcYY
	A59Ak836pxeNahSSdpKA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hc3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 12:43:33 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dbb53a803so7125903d50.0
        for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 04:43:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042613; cv=none;
        d=google.com; s=arc-20260327;
        b=QjGTQqBA4Obk0szW/n4rD86nEbiLR51UepXVdT6T9ODJ8yyuhetZF2cLTpHtM84XNH
         In7F0+f/YuTPBvpT80hkdczUT9DxxJJDCy+XcYjQoC6I24G1mPr3kYaQv73fDgIobYn5
         kKzLYu1pHZtDPsTKzzY0Fg5qY8XPV3c3w6GGY68OvgTdTlcnb4BQEvHNCDyiMELmrRDj
         ATkFXWpYqWSZB/MK2ALYnrvaEuOgh8+NP6RpgOpqOcOh1Z3nRUNZJeZaTxXoa3R7z8OU
         ejXHNHPYE9sbqKMXvHXvvctS6jyMRPLW4x6U4HntAYRYwAlcCWGVfBu1aOjO9621A66A
         iuDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=GI2Vteer0LfCKZErLW1QXQ/2jStmsm4NCwPVpzHXr9o=;
        fh=pz/r9KlVJmBiRoZObyEmLK3/OWLLr7ugQfwhCy+rYmQ=;
        b=VlQC6txcagZhefm2wviRPYpFNJGx+QTwFB0q/7TFZ+L5PCPkQX4gGbPgG/QquaqX00
         zd4o8PCXhlU0TdgbijooCLZim1dBJL15JbdLz1wNavnrJpBXw669AXs1ak67DnJrskqf
         cdJw/4+4yhKc9jSMmBXjjme+chV/WHzVpe+JGMwI6bH8G+NwkJQDnw67fmg4xwwI3P8E
         cDb7hKhClHD7M+zCh21NC7JEK9h4Jn3l+LJ/9wc+YMh+T+vYwGsLPJ1oWcawF/Arrz0D
         hE3OtnPMl3Q7OpOaag17apkVSfUPIbP4xT5/XjFU7AiUcJ/X6DIqDRdqmkE40viSDcZ+
         8/Sg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042613; x=1796647413; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GI2Vteer0LfCKZErLW1QXQ/2jStmsm4NCwPVpzHXr9o=;
        b=Dh7mKZy4tE1QxqvWzMrL5xfjmd03EJoBIzsQRTvSo84swlznz9Xx2+2+XQNrrCEXDi
         zyJKjCdo9cz2MpOlRflZHU2byRDaNV7u/3Rmlfo6bxeX5Wny7l9moZQ6TzoXaILciYGN
         EL8BmOan3Gt8l5fKlQo5kbqqgfYBN3Egw6tmhAH5aPam7IPLS+4jumDHiTXyzfM6rQxy
         XE9U6ij9uTH4dd6CrGuioKTZGoIldYOfZKPGp6TVb6rFHvQP+xgoYg3mikicHZSubZje
         VHxK59rnxfsiIV63ECb3U1B0OfEHWFcTj9ZrnzOcIaYqfnSb1R6KVKLP6KwZNe+Fejs5
         q/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042613; x=1796647413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GI2Vteer0LfCKZErLW1QXQ/2jStmsm4NCwPVpzHXr9o=;
        b=OqvvlCTagieq/6BC1foL5XBHTaSBwRvIIPaXQosUCdpJhORuE0cB6E8HBUVwRMmL2n
         Ybb0XJbPl8rhiwWrJFx9+Phs9gOLIY2YEgMH+dWSvMM+4y4AWyI0sJZqNoeTfOV77yYr
         pJY7+c0dVhpLeHT98ojPCMxBHqJKmR36d12nS/05DqVi3wKYChSkyzFlsrU7B3+WwEdo
         ZTcGUcj36F9oGwMBNppojvfqvxhAIMA3HHcYGbPC/p4/UfUvBL59Wy//Eozg+LHCILzG
         lVJSNpsNGnrEgNSKxYvjy8KsCN2AEajX1/gb5HxDJGaGe3wT+jNFzX5fwoaBWz6aeBL/
         oFjg==
X-Forwarded-Encrypted: i=1; AL+hErG7Ov95YGjTpTEc7KzZErCr9AsfSSOPBGELRzeO+4gRmfGmMvOhJlcuIHjNZr04L9FAk/s4eeOJYp4Wmw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8S362EwTCcQ3Yh7a7wbtAkM+lSlqnha+Ip/mbFmHTVNEzbSIVY
	vUJm0noz+A4cPJEehQVcM1miXzIFh2MjW0BUnwpEGf2R2sx5IkS46yyq48xrtrzaIHqh4FgpFGf
	PBVt5OTtf1k5kLXkZnWa1wbuzS0p6fZE7IJA98UBJoJd63ZEx6voujcFIAOxbD/wgQvCdLpl/bZ
	Ok0s9IKuynT+vbIabVOSwDb/vSDgFCbUPMlrLI4JG0m2vXpg==
X-Gm-Gg: AZFdTZevwRLIBdERIkV52EWdY0C+sZbYA3KRLR/55wX6DlI+17iTuXGzKJGh7c78gz2
	WuD8d6txije2VXi9OrgisNa3L2Ltql8yUr02UiWjE7NNAPM/um/yZcbYvMB6OSoKns3x4fJpguM
	lOr9mBx6GqmSq0iMIGIa/OaxoTmiE7q4TJy79TeiS6SkNAe70W2AudRP/D+rc=
X-Received: by 2002:a05:690e:b8e:b0:67c:c65:89b5 with SMTP id 956f58d0204a3-67df448402fmr13193281d50.86.1796042612636;
        Mon, 30 Nov 2026 04:43:32 -0800 (PST)
X-Received: by 2002:a05:690e:b8e:b0:67c:c65:89b5 with SMTP id
 956f58d0204a3-67df448402fmr13193270d50.86.1796042611911; Mon, 30 Nov 2026
 04:43:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
In-Reply-To: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:13:20 +0530
X-Gm-Features: Aa3M54q1OlcR0rXp4u7srkzfnXHEuT6t8Tudz84Y-CIPLA0zanGxEC0St8AVXlQ
Message-ID: <CAB19ukHGC71M7tPWCFbufSwVCAYy1sE+nBe9pzR+TCYPcOhCMQ@mail.gmail.com>
Subject: Re: [PATCH v2] irqchip/riscv-imsic: Use the global config for ACPI
 fwnode lookup
To: Shankar C <shankar.c@oss.qualcomm.com>
Cc: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net
X-Proofpoint-ORIG-GUID: Wn-V6Bk-sPfr2Rl2C9WVViM_9l7foaRH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX/oRKPvWNmVya
 YQbDIwxdWe2R6d9JOX88URKt1lqZMmf4Bhr7brc3uDIOky0saDPqaOWl5CGWPlaRxGDkF2EpfOi
 Vh/W+8BFzq/CNdBaAJpjWyH+82cq4g4=
X-Proofpoint-GUID: Wn-V6Bk-sPfr2Rl2C9WVViM_9l7foaRH
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6f75 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=dW_eLJTNALgXSTXnP5oA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX/PHBsvWwP1Yf
 yKfmLpWBlnBuX8h76zp50x8QDRd0b/53VWzGwwXBsBkYNeewT0m8P2wq1QdbdhiPDXFVuABlYRV
 9ptagLKnfeuJamiwLmB5+4j1Eems2kjxddoYzjSd33A00qOdRd8gerkXnYyF0ibL6L7rpd0qDBk
 eY/sqvU9KAm5fQSILz0jUCzP7kCoAV/wJib14oqv9ef76jY3KmTrSr3jIn2AF4xyXGWRTfgVljw
 J+/tp5LH/V/iG2RgXYR0G+YP3KE5tgTiLG7lZWBlS1ijPR5lOa5Evt3GJBdHYrosgjl2UNXeVSV
 7GTXyFdz3uwTAgHFKSKZJfgcY35MeKQ2/hMfTgmvxOOqqqJA33exlPra16JVBJOmAZognU999vr
 ReD31lgrNRyqrgvt0lbl40bfoZfdwv9s/9SIvB2D0zdtIe6jxt+afCQrBWcU46noDnha+RMmt2k
 9J8IMFYreJyzCjp2iiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_044334_751043_66DF76F8 
X-CRM114-Status: GOOD (  22.31  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMzoxMuKAr1BNIFNoYW5rYXIgQyA8c2hhbmthci5jQG9z
cy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlIElNU0lDIGZpcm13YXJlIG5vZGUgaXMgYWxy
ZWFkeSBhdmFpbGFibGUgdGhyb3VnaCB0aGUgZ2xvYmFsCj4gY29uZmlndXJhdGlvbiwgc28gdGhl
IHNlcGFyYXRlIEFDUEkgZndub2RlIHBvaW50ZXIgZHVwbGljYXRlcyB0aGF0Cj4gc3RhdGUuCj4K
IEkgdGhpbmsgIkFscmVhZHnigJ0gaXMgYSBiaXQgbWlzbGVhZGluZyBoZXJlIGFuZCB0aGUgY29t
bWl0IG1lc3NhZ2UKbmVlZHMgdG8gZGVzY3JpYmUgdGhlIGNoYW5nZSBpbiB0aGUKIGltcGVyYXRp
dmUgbW9vZC4gU29tZXRoaW5nIGxpa2UgYmVsb3cgd291bGQgYmUgYSBiZXR0ZXIgY29tbWl0IG1l
c3NhZ2UuCgpVc2UgdGhlIGZ3bm9kZSBleHBvc2VkIGJ5IHRoZSBnbG9iYWwgY29uZmlndXJhdGlv
biBpbiBjb21taXQKZmY2ZjhjZDI5MTliICgiaXJxY2hpcC9yaXNjdi1pbXNpYzogRXhwb3NlIHRo
ZSBmd25vZGUgdmlhIHRoZSBnbG9iYWwKY29uZmlnIikuIFJlbW92ZSB0aGUgc2VwYXJhdGUgQUNQ
SSBmd25vZGUgcG9pbnRlciB0byBhdm9pZCBkdXBsaWNhdGluZwp0aGUgcmVmZXJlbmNlLgoKPiBT
aWduZWQtb2ZmLWJ5OiBTaGFua2FyIEMgPHNoYW5rYXIuY0Bvc3MucXVhbGNvbW0uY29tPgo+IC0t
LQo+IENoYW5nZXMgaW4gdjI6Cj4gLSBTdG9yZSB0aGUgZ2xvYmFsIGNvbmZpZ3VyYXRpb24gcG9p
bnRlciBsb2NhbGx5IHRvIGF2b2lkIGNhbGxpbmcKPiAgIGltc2ljX2dldF9nbG9iYWxfY29uZmln
KCkgdHdpY2UgaW4gaW1zaWNfYWNwaV9nZXRfZndub2RlKCkuCj4KPiAgZHJpdmVycy9pcnFjaGlw
L2lycS1yaXNjdi1pbXNpYy1lYXJseS5jIHwgOSArLS0tLS0tLS0KPiAgaW5jbHVkZS9saW51eC9p
cnFjaGlwL3Jpc2N2LWltc2ljLmggICAgIHwgOCArKysrKysrLQo+ICAyIGZpbGVzIGNoYW5nZWQs
IDggaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMgYi9kcml2ZXJzL2lycWNoaXAvaXJxLXJp
c2N2LWltc2ljLWVhcmx5LmMKPiBpbmRleCAwNjcyNmEwNjJiNzUuLjBmYjU0ODRkMGNkNyAxMDA2
NDQKPiAtLS0gYS9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMKPiArKysg
Yi9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWltc2ljLWVhcmx5LmMKPiBAQCAtMjQ4LDE3ICsy
NDgsMTAgQEAgSVJRQ0hJUF9ERUNMQVJFKHJpc2N2X2ltc2ljLCAicmlzY3YsaW1zaWNzIiwgaW1z
aWNfZWFybHlfZHRfaW5pdCk7Cj4KPiAgI2lmZGVmIENPTkZJR19BQ1BJCj4KPiAtc3RhdGljIHN0
cnVjdCBmd25vZGVfaGFuZGxlICppbXNpY19hY3BpX2Z3bm9kZTsKPiAtCj4gLXN0cnVjdCBmd25v
ZGVfaGFuZGxlICppbXNpY19hY3BpX2dldF9md25vZGUoc3RydWN0IGRldmljZSAqZGV2KQo+IC17
Cj4gLSAgICAgICByZXR1cm4gaW1zaWNfYWNwaV9md25vZGU7Cj4gLX0KPiAtRVhQT1JUX1NZTUJP
TF9HUEwoaW1zaWNfYWNwaV9nZXRfZndub2RlKTsKPiAtCj4gIHN0YXRpYyBpbnQgX19pbml0IGlt
c2ljX2Vhcmx5X2FjcGlfaW5pdCh1bmlvbiBhY3BpX3N1YnRhYmxlX2hlYWRlcnMgKmhlYWRlciwK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29uc3QgdW5zaWduZWQg
bG9uZyBlbmQpCj4gIHsKPiArICAgICAgIHN0cnVjdCBmd25vZGVfaGFuZGxlICppbXNpY19hY3Bp
X2Z3bm9kZTsKPiAgICAgICAgIHN0cnVjdCBhY3BpX21hZHRfaW1zaWMgKmltc2ljID0gKHN0cnVj
dCBhY3BpX21hZHRfaW1zaWMgKiloZWFkZXI7Cj4gICAgICAgICBpbnQgcmM7Cj4KPiBkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9saW51eC9pcnFjaGlwL3Jpc2N2LWltc2ljLmggYi9pbmNsdWRlL2xpbnV4
L2lycWNoaXAvcmlzY3YtaW1zaWMuaAo+IGluZGV4IGI3YmUxYWFkNzc3NC4uODg2ZjgyZTUyNTQ2
IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvbGludXgvaXJxY2hpcC9yaXNjdi1pbXNpYy5oCj4gKysr
IGIvaW5jbHVkZS9saW51eC9pcnFjaGlwL3Jpc2N2LWltc2ljLmgKPiBAQCAtOTYsNyArOTYsMTMg
QEAgc3RhdGljIGlubGluZSBjb25zdCBzdHJ1Y3QgaW1zaWNfZ2xvYmFsX2NvbmZpZyAqaW1zaWNf
Z2V0X2dsb2JhbF9jb25maWcodm9pZCkKPgo+ICAjaWYgSVNfRU5BQkxFRChDT05GSUdfQUNQSSkg
JiYgSVNfRU5BQkxFRChDT05GSUdfUklTQ1ZfSU1TSUMpCj4gIGludCBpbXNpY19wbGF0Zm9ybV9h
Y3BpX3Byb2JlKHN0cnVjdCBmd25vZGVfaGFuZGxlICpmd25vZGUpOwo+IC1zdHJ1Y3QgZndub2Rl
X2hhbmRsZSAqaW1zaWNfYWNwaV9nZXRfZndub2RlKHN0cnVjdCBkZXZpY2UgKmRldik7Cj4gKwo+
ICtzdGF0aWMgaW5saW5lIHN0cnVjdCBmd25vZGVfaGFuZGxlICppbXNpY19hY3BpX2dldF9md25v
ZGUoc3RydWN0IGRldmljZSAqZGV2KQo+ICt7Cj4gKyAgICAgICBjb25zdCBzdHJ1Y3QgaW1zaWNf
Z2xvYmFsX2NvbmZpZyAqZ2xvYmFsID0gaW1zaWNfZ2V0X2dsb2JhbF9jb25maWcoKTsKPiArCj4g
KyAgICAgICByZXR1cm4gZ2xvYmFsID8gZ2xvYmFsLT5md25vZGUgOiBOVUxMOwo+ICt9Cj4gICNl
bHNlCj4gIHN0YXRpYyBpbmxpbmUgc3RydWN0IGZ3bm9kZV9oYW5kbGUgKmltc2ljX2FjcGlfZ2V0
X2Z3bm9kZShzdHJ1Y3QgZGV2aWNlICpkZXYpIHsgcmV0dXJuIE5VTEw7IH0KPiAgI2VuZGlmCj4K
Ck90aGVyd2lzZSwgTEdUTS4KClJldmlld2VkLWJ5OiBTdW5pbCBWIEwgPHN1bmlsdmxAb3NzLnF1
YWxjb21tLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
