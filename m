Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947539;
	b=FhBauUgNVPJ5FFzWYDYtqRh1uxHCoA7vyp/0dL6di4x5dv87z4y7z/L91NBDodw33ESk
	 r853UXvg8jQv5xx9W1FwUV/q8/a3h9HXL1QZ44zM0SzurcpaCJZtvY85ry4BWWNwasilU
	 cFZPSGPpgmfrMBr+13pYlIPfGxdb4C8Mtvm0kUBZv7KmrERao9iyIOAXslXFMY/oogDA7
	 7tjXG6ctJvQdz1qVf3YJ7k1Oz2tJ28Ke1DR1wStm0AtZnAPNDguf8tqIYDY/wIAd+h+gr
	 QTM48TRJIl2Q1lBHjjuC2LCne8dzKVKa6h9jzhwLxwRgOhl1AQj+fFYZTL4wTPpE/9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
	b=FtsmHJtuj8dPWKtbxicFSBvm2+rADaTwE8mjxUOpak3weWeytnKkszlHdTaKEIXpGOR3
	 0UsczTwopMESHmiF4mkiyqIlbEHCnqRNOBTJ/KFPpOedreonY6A7M2FKwSQXJXUiBMmRC
	 Em/85l3SKXcC9pqt4jbWCvAD2wORrc6d3WXtp0l92qXij2/hQSHQ4fLeHSXSqHVudXJfv
	 IZFW8F+xjJyVX/wLJWawBW45ZA8kbl8w8O7OhpWfuZZT/ucF38OGxWe1FHZ0jF2iTgSYJ
	 Z7+Umm0xWzH/WbPrxzEvt7SuWWHju8nX70LNOj35Mlk4v2VSrfKCtFau4WKTlAHOO5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4C5606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYV2a3853265
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=; b=SOeDjarMA1aes/s2
	/MvTjHFHU4raDgWpSpXCNxWor8U1SJTHr/Hy569Y4zkjqtodjJLioD9NLcT8GHR6
	w7VHIdm7XijTv+7Xj12jaMTUNa5RlG60AvtHqimexMAKmY7sOm83XfhbBMO2K3Nc
	OTiNbbVVwcWQz9wxkj6oKp8ElNyCgJfrPOYrfSbp0Sy18W53Q8ikPW7d7xc4fRWq
	DWg/3bR02oZCJcZ1mX1uotptm9JvGvayQ2t9NCHAuvQqdD1Y2PdCokx/iUrl/F2+
	O+yTlmB150ozjj0tXM3gkbwHcpyWmoV/V0P969ZFdrHXjTLYuYF43rRT1bq/lQe6
	daAhvQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugb03w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so135443585a.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947537; cv=none;
        d=google.com; s=arc-20260327;
        b=YulGQetlm4Nkn99zAHaltGzwDs33jb68cZDVkugPN9rOieNgBIShgNjmuLChHDwex4
         569LsqIzlH1Hrxah8vdflrEgtDIIDZeLhvf2P31+Ykcd3s+YQbHdZN2E1U4wBDl7eGME
         xUrNYx+is4WLekt/zGBeSP96k/KTK96k976ttCIcqU53Li4YnbHn/kjtoRX8boiU55a5
         l+H7V9V1bPCzzvMS7tWuMnIOR08zz4KIr2zFi/d/KfcZFsphBWHg5bns3eUSfXF9SM0e
         BX0Yh7vhwEdBKBxEn3LkdmSl3i/OGZOZo95f/rfzzuJRZUguLIwFkcb4MQjApjtFMLe0
         X2vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        fh=h22XrEDxO/W1SEqCHIaVToomfOebdKXJhCY5r98ieyg=;
        b=MAKdCJ9ELH4T90oapyuQ3/81DLxWOT5zf1VSmsVZVgIDuKWnh4JThnJ2jdMcSpmmeL
         +wkmAiJmNCEIRjr4Mhv6ecnh9L0QKhykfye0H1xJ6XfPLJvlxOQJlSb98pAXm9w3p1Or
         fgJmRrRaDHw40yTEjSMMHsf812xdOa0cXPIhIRvOa7vI0NBmDT2o+g28ajqMyZ3YRilp
         Gl3HU8CjH27Y6gxaahbaS5WJYgVEwsh+iRHZS0YjunCsXeN3rPUdbvemJAyp3iI7ymYJ
         5M3Ku6hGzSfeknAdZBiFvaK2OUjNbivpLmvWF/5ERGJDOQL2ezoe9V0GUKDSSr7DOhav
         RRhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797947537; x=1798552337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PDPn4PBdX9Zw8p8F7mqZ05fUrHvJyYc1y+Pc+fWrd3evK9o1Xpwu8Rukp4lkyANEee
         wJgqfQQ2yfsTJXFUMWkd5GlCqLPQEUos/XHrtPJNtDCrvYxMdcjef+QeQINX0cZg2zj7
         ETFBvEGz1zw4SceaJoj1GD/EJzgRsA1I+E2zQW/ILDpJgL3xIRTOAPi/WLmgoGoQ7Efx
         fcrauwRUxURC6qRU5JJhw//zVBX+CSdbnNtbGGGQ15ZlWeuCu+a7ganRfy78ByIjybVs
         5edROTNs0fkz1e8tnHJPrf+WwZWDC/2Sa9dyXa9K0BvD/K9xIHg1kAY2K/Ovxu3e7EMu
         MJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947537; x=1798552337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=HApEYR/62o4riUHsxBnnY/5huC3i+7I6YcwkxUQXUFS1iL3rfEFbBki9y+0HeQ5UeD
         WlVTYW1zhcESRyhnc1obV1iT4gyQTaCli28JVjWeN/p0V3mRvzmO8GBW1Qo+9EpZQ+mG
         ta4Pd//9TvUUFjbP39UAIx+OhQyVf3GquOsOmu+/DtFMnBW2pKQHI1c4GBeGGvc2Sn4i
         PhTf4uqfDzxKltD032n/PNyP6c3Fz6rOibYfaXZbTg8+fP0egQKaA0lqdj7zkn6BRinj
         RwFjzMGNm1VNapcZPEMElVgnJUERMRCj7xaOc2+/ooHa0eHzEFkPlwb6eiFKqzLGt3Z2
         /SXw==
X-Forwarded-Encrypted: i=1; AL+hErEZjIQh0bZbBwipJ9+1CKHWS9iop1j8RLFdBMTeAaoXvy5FBWhF+Na/HL+YKWSS5057K6w2X8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpKwdyohV7oAIQHZCzJgtB/990XbiBohUXVlvR7wvNzfJrt/uH
	ivWiQRsCNN1EU8kc5X1uUCCwaiCaaNN/waxA4ad9Ua1VAVt7OKiOd3PfwklOU4mvP17Iz7scfVW
	E2pHPrE9S/NoNkzoCfOajjN+mh+0PAIQcwG1Pq9NGZcl5g7CwWO9JVjKXH/6eMys6t01cvssiJW
	mObT6y3NV0VfeJj+H8AtRZX+EctGdNbvIALw==
X-Gm-Gg: AZFdTZdpLhZ+wdUSABeDuhWQ3L1Lj1samf6p6AmC+aMNVC6Hc5Vd28wu2Vq2QPijBaG
	drYQBCE+FgCacDU1oWGobL+TVGoX4//Ewfvx1RpCNXyo24FLnokt7aCNkS71RJ25lwRlTMaUQFH
	usOIqQWRe0gwl4c9wtqRl9JxbJnnd9FUQV3fnB4Ts2kYvWkZcG/bnSZmpH0fBPOfBkLLmURqfaf
	KzjEqASdyzLGLYgSUGNB3b+psfi27HWaEjL9Zo2GGx9ny/BfABTB/c6GXp7fsynvhesVulBOcGc
	va0usDYvpYOnClRFz0ApsswyZzgeMIa6O+zG0Tg=
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id af79cd13be357-9562d1841afmr335437085a.67.1797947536911;
        Tue, 22 Dec 2026 05:52:16 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr335430485a.67.1797947536338; Tue, 22 Dec 2026
 05:52:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com> <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
In-Reply-To: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:52:05 +0100
X-Gm-Features: Aa3M54oSrwPTot4OwfqVjltmLe2leM7HWlF8Y7a8nW9nX4yzSJ2fjgIFAmP5_IY
Message-ID: <CAFEp6-0jwp7QddULxH6_8SnuV5uM8kCpgP6LuRhR--5tWNkDBQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, dmaengine@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Andy Gross <agross@codeaurora.org>,
        Bjorn Andersson <andersson@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ukNfvhUMdrXT69YZM7ddQWuTLI1XNZ3a
X-Proofpoint-ORIG-GUID: ukNfvhUMdrXT69YZM7ddQWuTLI1XNZ3a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX1wojrkd65dn+
 qblOPeWV7Db/4BbGo+LeXYaJ3yxJGMPRmXkuJOqh6nfqhDzizT2u8ANvsJ1s9qH7dXpi+3fapyW
 KRb3HMvPkmF8Hz2kvqZZPIYrrGLxP1o=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a8091 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=P-IC7800AAAA:8 a=625-r0rHC-xZLXZePDEA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX8j6FQ3WeIK6U
 z7lgy9siQZJl247DBs2Qerp5lV9ahNdkYxmZLY+0p8Mppisl5kn++X13uCG01TduHy3ELzQJoJL
 bxr2/v7A9HqHymydhbWez5yowNDUD1Fu6S2dK0DBXG+F3hpCe7c9hL/JaXH8xQSsIaWwKzsnP9g
 cvC8Dg5yVpx25l+IxIwTpghAeAE7GZj3V6NxskzHB5+skeufZzfRB4xWopdyN0xGMAbe007hVsw
 zYNfE87xDaiOlfMKImh57Hym1ag1haL03RVy+uAx1wOQpUodqA78WqVCoYJchYeuX1kRXqdCDOf
 2GBpCKMAqOhUn5sSjwn+18Ohtn6y6Iv1iE/AuUiMYsao18GGoaZFlizIsY36qetSZ2dgZwBCYz9
 8HgQHejGz5irzvn6JyaVIspqL9JOz3XIcfoy7yF3VjPxY7LIaOfKCgS/MVLpTBhp1GC7zCgJpxJ
 K3bRHLWe1jJdHb9+XDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220039

Hi Markus,

On Tue, Dec 22, 2026 at 2:24=E2=80=AFPM Markus Elfring <Markus.Elfring@web.=
de> wrote:
>
> =E2=80=A6
> > +++ b/drivers/rpmsg/qcom_smd.c
> > @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device=
 *dev, void *data)
> >   */
> >  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
> >  {
> =E2=80=A6
> > +     list_for_each_entry(channel, &edge->channels, list) {
> > +             spin_lock_irqsave(&channel->tx_lock, flags);
> > +             qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> > +             spin_unlock_irqrestore(&channel->tx_lock, flags);
> > +             wake_up_interruptible_all(&channel->fblockread_event);
> > +     }
> =E2=80=A6
>
> Under which circumstances would you become interested to apply a macro ca=
ll
> like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h=
#L642-L645

I would generally consider using RAII when the driver already follows
that approach, to avoid mixing different resource-management styles,
or when it significantly simplifies the code, for example, by avoiding
error-handling paths and goto statements.
Also, I would avoid introducing RAII in a fix (intended for
backporting), especially when the original code predates the
availability of RAII helpers.

Regards,
Loic
