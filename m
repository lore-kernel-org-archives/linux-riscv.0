Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4344606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 23:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkmXCq81;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QuIfPs2R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ap/T0B/B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eL1f0FbvVdS0MccbAj/Yc+MFrxouPfdn7sHO4nYJ7rA=; b=nkmXCq816pGh6jI4GVBKfY8iZk
	axangcIAsisYffj5NIcY6HinoJm7/GsH7Rov7W0iEQylo5XHT+GxUudGDBlAFR4bUR3/y0rIkja7r
	C+ofdsuQ+S3cX3YdaS7xjKTgX02en05HxoHKU6qwLfAZO6WF8Eer2SP+L5NuObdOrTt2s51htMvZo
	p7oytmBjtY9m6d2LqVjEyxfrviyFw+HD14XNa9SaJqp/x+TqC8rp5TQDA6dbYqqgBsZoUBr0P0RaI
	ibopfacfMnXXV6Yrw0th0+uybe/IYmNXcujVRLbTDhIi0U8e8gdhEPgThd7uH1H1ME00k3degaqb8
	G5bZ0jTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXocg-00000002eKH-45AE;
	Sun, 29 Nov 2026 23:47:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoce-00000002eJs-25Q0
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 23:47:57 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLEW13880181
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 23:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=; b=QuIfPs2RiarRZkUv
	wa3POAuRWOamv04TWlmShMR8hpYQQOJijFWL6c0g6SzVlUepBQirsCdfirSkjphI
	TiD4+tzwbZUQBONNfAvYC+970x5cjMyAB4yllBrcBLio5L5O9RQSc1DiugeYbJiO
	04AonyZ5/HFaki/t7KNler27nKBglPazupBUzHBC6dvM/YWdmgnuBqhgHhekRHxx
	nOJOEZQExpJTMZe+qLD+o7VTBM2zC3bGVdMsCG71gGj1nwZWsZTRM92CbOoOFXDQ
	cEEdRTk+Yi2d4B06erYE6KNNETolJziyRngJeLYzJzzxuV+hgdsGkEZk/ppqFss0
	toW23g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89bt0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 23:47:53 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so105911305ad.3
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 15:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795996073; x=1796600873; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=ap/T0B/BGCtpfnTHM3YrK2PF+jiT7NEtlhfwj1Othwe3jBJ2DQTZLQMNwzLy5ouB0a
         C9TPu/Wc4oPpnDTxRGH8rm1WCrolaTiCfOA+MY3J1v2yQwc+fqx2rB1hw3nZn3xjjCY6
         IqEtGCQIUHXsZCLQnqYiBZI1eDG5XIcrvtlme/j4vVRhwxkN3onFnbhkCVfe8drfwoYl
         JSd4lqudJOLpghMTZHSCLiMil1iYAOyW8qVUNMY3PJLDaNiJDIKNcTo8rfwLUE129wh5
         pwFIoIqcrVW0ydG4uflWgAoyty6XrJ0QtAiE5pHShGmf2R3cZ5qfiBHK9p0kvAObR+fB
         uCxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996073; x=1796600873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=Z/yjj1g8Om7xsbatuTexgDlUYbL8VdJWXMA/JHLPlHGGYCJGUaYc6uK/zdMHhUmPh2
         C2L2hF4oKWAc/1MJOr7GGR9eRI14csLwNRcyMDw4UTuRbeJD4VrAD2IftduL6fzNYH2s
         c7zf+CXsEyf7cDMJ412RWBWOs7lBHgY88F54ZF73nSdgpqOtsE+ZfNI5i9WGE0es2g2u
         2p9Xbs75fqke/UW31fMIaNbJHnje9scV6w7f1ljZKg2clhld29FpS6odetdsD7wtf5tV
         R3F7bDU55z2upSNPb1/8LAY4XLJWxnslCVsHcb6QBZKr1PaKDe7eJt2UfaQzAlMJ1HzD
         fd5Q==
X-Forwarded-Encrypted: i=1; AL+hErG1rE97W0jyfdzVAy0rnnr6o7dEK1UKKRxALAcrcIrFETejy9ih3DdFg8cB48wmu9LTl1jSlhxXIaqs7g==@lists.infradead.org
X-Gm-Message-State: APuU4Z//vNL5tPVR0gwFfnAvcHJgi69YBYHexnWqMEUs5glx0KoXPBB/
	Jf3pRoDzJuwy4mzrF5/N9/xe4JYzYh3+sLUc3Jetsgac7BvsnxpjsSxRnF/JOsa2PnVSSE390pj
	mfdlrm0TJouhN9XsykSjkSrM8lu9c92KnOPW/AwT4TBdbWyj4244TP83eqaHCUCmVvmBP6go6/l
	wHng==
X-Gm-Gg: AZFdTZeMGAj9y++j2zcra0SwgL0Osvvvwlc0qEqfgVZPIyo88qGC0TuiVKAKJAm+EQ4
	6w8qnRF2Z1dM/oXu/TnpqpJ/i0HS9nacAfmf4xbXni1YyI/adVT1kxNdE+NqLeewfPfCssUqIks
	hwzZqX0tFeQSJnSx9oFjadOjSzt058hrGuy2aUc4NwG0H6dJvBJH1LDGryBFhoYWI/1k/R/j2KX
	ulacGksIj1JRu1Gu+nbx23wdUh2D9E0CXSsSpkm5OVVrr7NcfK8/NHb349iceGUdnwLFgzacD7M
	9oRlZMrmZPlkuOEEcZ37qgM9NFJIetiozHYY5xu5wFmNHBo2qTnR9Lw5vlMqXEL5Cf34kApjGTs
	h3sgwBIJ9LibBmCEgzKdodsKd9h7inABsCdzNE6+sv5h+lTSmhb7fzdZMnfGSRJUxkXP0eqZ5vJ
	7w9C1s
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758675ad.48.1795996073196;
        Sun, 29 Nov 2026 15:47:53 -0800 (PST)
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758515ad.48.1795996072740;
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f102fc4sm155233675ad.43.2026.11.29.15.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Message-ID: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:44 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to
 arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: EE-5grmUGWuW6YwaIz4to2OBQahBKhyZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfX4ZB4uy/cIJHB
 1OhN3mceVN4lf44c3CsHwlxYSfPbm2xvVYW8TMfoDeltQtMk2SjqnroSKzjyf2kRUc0fbwStx8n
 nTDOSgEF0g216fhlnVZNJT1RrawOrCQ=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0cb9a9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=mc6QGLX8JdStxm3ip0gA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfXzhuM/i5NAKLa
 bmh3E7Qe8Y9XrebpemCWZpPRwzfE/LBhXAbojNFpB9ivyaj2gZel1O8xDp3aar+vKUGXdlSoLfq
 x6Mt8y5aKZFxXMDHU+XG1AXjVvW+el2GItJG3sW7pG95HwKg4SAwRLzZGz+JjmbdrZB+mVfDkIH
 nCNssLL86z+hoPbnvsOuN/jFL1V0JlRiEAb3pSeTOKazVTciDd4ujUbZH/WrWRxlAU2zCCaxyfs
 0hePKQp6CUYpVSWYr3lWfulsp72b9gfP2MU9BETZXRv9YWaxjFraevAp63GWO5ZdrA/KcIQA8KF
 JDRLN8Cw93gCYP1JMNGPF1Ih5osPqqlS+CAHUmUh2zagg0fq3CxcM31RFZs1PIuryLxQogz1Xnt
 v/Seu7AcJAjv6TGP5y05187kEzEtNH+wtSf6yFkGD7TvhdChtawm/mLIrwK9q4g3Jc3mVZCYMVC
 +EcW82n7fuevdlZWwEQ==
X-Proofpoint-GUID: EE-5grmUGWuW6YwaIz4to2OBQahBKhyZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290094
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_154756_558812_98350D23 
X-CRM114-Status: GOOD (  13.15  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anup,

On 11/16/2026 3:00 PM, Anup Patel wrote:
> +int sbi_mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
> +				    void *tx, unsigned long tx_len,
> +				    void *rx, unsigned long max_rx_len,
> +				    unsigned long *rx_len)
> +{
> +	struct mpxy_local *mpxy = this_cpu_ptr(&mpxy_local);
> +	unsigned long rx_bytes;
> +	struct sbiret sret;
> +
> +	if (!mpxy->shmem_active)
> +		return -ENODEV;
> +	if (!tx && tx_len)
> +		return -EINVAL;
> +
> +	get_cpu();
> +
> +	/* Message protocols allowed to have no data in messages */
> +	if (tx_len)
> +		memcpy(mpxy->shmem, tx, tx_len);

Before this patch, both send helpers were private to the mailbox driver.
Their caller, mpxy_mbox_send_rpmi_data(), checks request_len against
mchan->max_xfer_len. That limit is the smaller of the MPXY shared-memory
size and the channel's maximum message length.

Now that callers can use these helpers directly, should not both helpers
check tx_len against mpxy_shmem_size before the memcpy()?


Regards,
Amir

> +
> +	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
> +			 channel_id, msg_id, tx_len, 0, 0, 0);
> +	if (rx && !sret.error) {
> +		rx_bytes = sret.value;
> +		if (rx_bytes > max_rx_len) {
> +			put_cpu();
> +			return -ENOSPC;
> +		}
> +
> +		memcpy(rx, mpxy->shmem, rx_bytes);
> +		if (rx_len)
> +			*rx_len = rx_bytes;
> +	}
> +
> +	put_cpu();
> +	return sbi_err_map_linux_errno(sret.error);
> +}
> +EXPORT_SYMBOL_GPL(sbi_mpxy_send_message_with_resp);


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
