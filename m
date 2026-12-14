Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4726606A330
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 16:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ScarP7TG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q0srq7Zv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rLY4pMhdgUkrtZJ7QpEFp3hgvcNdRUWxEGMkha0qlxU=; b=ScarP7TGJKyhS8+6nXhTGYjcCo
	LkuyoeL5J36KnkGe7n/Kw4ZY5KW8kLPsAINPVOqooZJELU3skel93P9tNxup1sQpObQCyEoOxBMjn
	lDcnoq3OWYrFwoJnIzGviwyE1HbOnmO/FA1s2JZ45uhovGW/y65r9qypq/Ud4Xi3CYFFQ1o6+HhxY
	3klDjhzGWBgmzM/vs/G6MaVHWZnlGZiuNgz5NWxSpOvNDenbbHWkLymY1x89s2yfze21TRsfn6CcH
	vicC1fUJAmsT5lg6FBQv13kTh15LoCU6S9ilJ2+TBLZ0nkBHz16wkC7hQRULQUIHX2bhk7xY436fH
	OA+G/AAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kM-000000089tw-0etP;
	Mon, 14 Dec 2026 16:17:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kK-000000089sz-0FqR
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 16:17:53 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB8RP396751
	for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 16:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=; b=IJYwYUw540k0pVnm
	oIJBxcR5LYvFnjFob+Qcy45B66FsqxtC2mOIYv1qNeiRrGhx4eQ0Wy1AmWdTVxWw
	pEDi389dsNwe2kZBztvfUwnF95ricI/liOjsvqtLGZGDcT0ceY4KmDWmAOH0ECbc
	QU6QcoVuhWtJTep39rWN9k/qJhYeyxnxGgxUEuSyCrK88Z2/rzRlNA6prb7DBHs4
	9aBSvv68U9KeX0NyY8+wBBb/54VSzzAlMXQdqw13vut9jj1ZvClc0BAinjgnIBMb
	0dNThXQpO1b8XWkBeq2fdzC5VuJRJBqBAznkXBupoBFQpi0PkfuhL8md0IqEgL7B
	oiz6eQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchde0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 16:17:51 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso32395745ad.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 08:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265071; cv=none;
        d=google.com; s=arc-20260327;
        b=VMkoIlvga6PXpxhcvP3wt1b1k1Q1952wZ1/O3eyj4ivUydIcvWiEFiELKBaiwthB+v
         9QzdxYJLtqEDai27poDPPLyXZ7jtq7o8kgn0qn6KhDDE6cyxNP/GsT6g47ON4vr7GqGQ
         UDKGcL4qB/QkYWFQgbJcUWulD1lVHzlTwY8Egd+N3Lj8j85PxVb/7l0MsZhka5Mik+B6
         f7uSn++HhIIfKsBFf5JP4B1NCf6DjPjscN5OL0TIBvw6yl8t+oq4FVe4RanbirVYAYXz
         QWQYMBI0AR2sMsvojHTf1l532cm+KjpmM789As+xjZt3sGiaC2wjg6l4tsR7es8Sh9Bl
         HTtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        fh=GVS/SCbFBqIACTM5d5fzYCUv90RaYauWfbunWYfBWt0=;
        b=PZqkQ2kD0cC/0rDbmHxa2z90Dv0PEoRL2zrl1qhkVzjXy9ZXG6gHpkqw+65VkMkVSh
         ltv/Z6u5aEut3oni0NAaAluoAPPdBiMECYKTQuKEUgjdPCNNqaZT3zLsRYOhrBgfIUSc
         OnjwzQ2MER5UA+YNUFHKrekak7lCzTAjmt3gDOF/TZebRW8qWarwojKObApwf//8dDNh
         vIOsqXPqx3p3xUfxCoQ94qxyxy1ngtSOWoNvKeyE/INcE/x/kkd2HtvKKf4AWYzuTQ2P
         eZWUty9/C1ybDgLoMsocYATWk8r7cDYvNNEOLZAhMY5V9uqbzwf3V2IMVDxinrFsvuYW
         3L7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265071; x=1797869871; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=Q0srq7Zv9GxDIWtRcvNp/bDYf9ZYoergDZIp6OMZV1X2CSDV3kZmyIJXKahSBwzsl2
         wOjZm2nNNWoFvVIhMkZzjxYRf+x/TnqgjODosVsfSkVCNAMSjGNrQQK8UPrI4U9Q29mi
         oGp8vORCiXzU2DKE/qx3ECQ0mIqh+w2EwawRSx24NgWi64qQIjflcubnDcm5/d6IBcNk
         ZuQZ2AcL8ue117XeDQ1Tw7fjKfJViREMMtWcmNOrjkDK/fzUDw4+xv+q3O7UTQCI0Tvg
         DnxPD7TVSUwkaf6NKSZLVpcY4S3QEk1vxQ58FIFVplkBIc3ivJsGezmFi/o+PjRbAiNc
         Cktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265071; x=1797869871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=DEv7KWGLTQDWJC+Qlx6tDieHRAJnbGGneSmCKOVWSi8M1X6gvI5xtH50RNBZ6opxHL
         vK6BUZFxRF8leJUzpZVcY1HFDszyCmZSI3ZK0tnbTZ/LaGWIZrTk8WSdWnA+zdqTtTnl
         U5KSX1dwI1Y1e4mkd28ypk9PhmnPR4NsuYZxGhRI5oy5bjHctSzASKeuCsE+aSuBdqkV
         SHpMvGe05Up1A5G6x/qz1kS/LWPJRV7v0JDX8cSVDH8xhEfhhEsvz4jPyQz91KBjMELY
         Jk+fSGbovWtl4wbwfZpBObLVghjWPm4mA3SDxbMActlbCbetJbPNHHprBB2sNhoS/MPG
         jtcg==
X-Forwarded-Encrypted: i=1; AL+hErH/5gbCDI2RPDpi0+LsuckjYxRXVcZHLsD5ch0wfEVNHd7jQRZ2NanBESq/vUgAOHLtOUXToJ6XRGFOwA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFdEcZJQrnS9LfzTZXPHLrRaUBURyjWfBUou80kOxlAbmHaF9wS
	guY7zYUqGpDMkwijA8c2PhhgmC/qGLsvHdrWSII6A9GkG7/qszPEeIrd7TYBW87D13NNHyOUbOJ
	DXWyoiVMfnTazcQKBUOQGyt7rVbYjfYVOKNJbIV8xirM6Eur5p0fKRywyQr4hGZXjtjCrOGFn9E
	q+oZY+WCFrdQPu/gn03/bmwtP8GgjmKucAEr6gnDgsWtXkCQ==
X-Gm-Gg: AZFdTZcu3665tj22ZKexX7osHf0ISk67rvpKlqCCnaHsLq5tu8TODYVdED7I9YWrrp3
	FaPjQYEZnSqUr3OjqL4rf+BK/j0f1Un3ngmfUXhQ7E286Jb8EtYhNa8IoWXJG5DIWlz8cO1JFbI
	XUlhIUV2ak6TB9uZ5NIVJfPyGpdGc97Wh4a+eFz4EwPlxSftvspwu/QtIp9ocUknzKvhtv
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f49f519268mr54055415ad.17.1797265070750;
        Mon, 14 Dec 2026 08:17:50 -0800 (PST)
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id
 d9443c01a7336-2f49f519268mr54055045ad.17.1797265070255; Mon, 14 Dec 2026
 08:17:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:38 +0100
X-Gm-Features: Aa3M54pjT2shMlVV2I9A9q3GcFPibFfU1Rh9F_1RGyZaZCBKoACxKJEUozYoZMM
Message-ID: <CAPx+jO81et-Mz7pOQor0MDKDEDQqLzkFHQooHDhZU_PHtqFpyQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] mmc: spacemit: Introduce tx delay DT property
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Long Wan <long.wan@linux.spacemit.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
X-Proofpoint-GUID: M2miWdyLeaoBluKSMn0L4SSRUc1Fxudb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX9YlDww8YMp2z
 pZYzO0Ffz+pJtHKDs+uRlLpP1K0T5Ak9eMFfY6NPuM7yhCQBRRLxse/jE2lRdXVEyurtHJm+fg9
 9+iu0YezTY+l0bjDB28UtjuNDI7z+ya1lL8DN5rxxZUpZco5qpSIKWOs34LTrgXx2zWL7dQ36o2
 MJg9w5jdW4oyTh9DKqz4hox9dkNoJE75/S79E08QeQwDhPqJg3KANpiGt06iLRva1pWBTu8KRvJ
 a37gF9PCY3TQ6TkSOxnNMFVXazKN0i+hA6KoobE7cNm0k9VMNL5XyTubokSvbIi2ifx+iGoWu36
 TNmwhNYlabDakYbRxr5NKgZzb7xrbV//c7SnrHAbmzBHvx5k0QspUJRFIXUjX2ozQRuNA/+4xwl
 WjOYZfgJDSou7CMYzL3WdLKE20CXvqUSyPgkDIhISKlRP3Md01/0ACHkoYvXq8gNL/EkrRpEAGB
 4Fg0zMFRYlG7/H1De0w==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2016af cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=3A7IWNpJ4ZjO_9sgaSIA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: M2miWdyLeaoBluKSMn0L4SSRUc1Fxudb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX4NhOrAGNN3ZT
 pW4MBa8Rk6AjXPhTw64xtNRGYzltkXE98WleQYQj/Di1tl5AR25JoBL9DwYKIgbw3MrikUPVlbW
 iIal69rYemggYiHN6eOE11PB80/Nu5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081752_131338_CF69695F 
X-CRM114-Status: GOOD (  17.03  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMTI6MDTigK9BTSBZaXh1biBMYW4gPGRsYW5Aa2VybmVs
Lm9yZz4gd3JvdGU6Cj4KPiBJbiB0aGlzIHNlcmllcywgd2UgdHJ5IHRvIGludHJvZHVjZSBhIHR4
IGRlbGF5IHByb3BlcnR5IGZvciBTcGFjZW1pVAo+IFNESENJIGRyaXZlciwgd2hpY2ggdXNlZCB0
byBjb25maWd1cmUgdGhlIHN0ZXAgY291bnQgb2YgVFggZGVsYXkgbGluZSwKPiBpdCBpcyBuZWVk
ZWQgZHVlIHRvIHZhcm91cyBoYXJkd2FyZSBsYXlvdXQgaGFzIGRpZmZlcmVudCB0dW5pbmcgc2V0
dGluZ3MuCj4KPiBTaWduZWQtb2ZmLWJ5OiBZaXh1biBMYW4gPGRsYW5Aa2VybmVsLm9yZz4KPiAt
LS0KPiBDaGFuZ2VzIGluIHYyOgo+IC0gZHJvcCB0aGUgaWRlYSBvZiBpbnRyb2R1Y2luZyBhIHZl
bmRvciBjbG9jay1mcmVxdWVuY3kgcHJvcGVydHkKPiAtIHVzZSB0eXBlIG9mIHVpbnQ4IGZvciB0
eCBkZWxheSBwcm9wZXJ0eSwgYW5kIGFkanVzdCBjb2RlIGFjY29yZGluZ2x5Cj4gLSBjb2xsZWN0
IEFDSyB0YWcKPiAtIExpbmsgdG8gdjE6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MDkw
Mi0wNy1rMy1zZGhjaS1kdHMtdjEtMC00ZTc5MDljZjQyMzNAa2VybmVsLm9yZwo+Cj4gLS0tCj4g
TG9uZyBXYW4gKDIpOgo+ICAgICAgIGR0LWJpbmRpbmdzOiBtbWM6IHNwYWNlbWl0LHNkaGNpOiBB
ZGQgdHggZGVsYXkgcHJvcGVydHkKPiAgICAgICBtbWM6IHNkaGNpLW9mLWsxOiBBZGQgVFggdHVu
aW5nIHBhcmFtZXRlcgo+Cj4gIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL21tYy9zcGFjZW1pdCxz
ZGhjaS55YW1sICAgICB8ICA5ICsrKysrKysrKwo+ICBkcml2ZXJzL21tYy9ob3N0L3NkaGNpLW9m
LWsxLmMgICAgICAgICAgICAgICAgICAgICAgfCAyMSArKysrKysrKysrKysrKysrKysrLS0KPiAg
MiBmaWxlcyBjaGFuZ2VkLCAyOCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+IC0tLQo+
IGJhc2UtY29tbWl0OiA2NjI4ZTdkNGM2YjI1YzhkMThmMTM0NWUzYTIwZDIxODI5YWFlN2U0Cj4g
Y2hhbmdlLWlkOiAyMDI2MDkwMS0wNy1rMy1zZGhjaS1kdHMtNTc5YjE3YjFlMjA1Cj4KPiBCZXN0
IHJlZ2FyZHMsCj4gLS0KPiBZaXh1biBMYW4gPGRsYW5Aa2VybmVsLm9yZz4KPgoKVGhlIHNlcmll
cyBhcHBsaWVkIGZvciBuZXh0LCB0aGFua3MhCgpLaW5kIHJlZ2FyZHMKVWZmZQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
