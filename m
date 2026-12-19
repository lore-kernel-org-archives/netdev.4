Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711365;
	b=I7oFPlRmzGSgh7vWpz4xrwk10HqRtgA9Xpxs20x1wX6qj/qnmMH20Ohw2Dpi9AJ2Ep8h
	 Xk6Y+rByASc6kXlgRT7ajPpRsz9vx66Fmh0bCehTWGTXoSbgqrtNv0LHi+W64XHsFw+nE
	 i0+/bdHa3YJuPzXY4veJI6PXbgKXXGhLkFL8SONN0B/d48ESJ9DmLpLNZTFVRrnLuK41m
	 mCDXopACnkrrNNwkjN7Y2vqKfWZsZEfao7+8ZZlxGTyVq9qefMXydDUZtpq6zTW56cLFL
	 1lZwd3H0e7d9v9fAJKjz5HEmwoUzA8RD1k0jzB/oCAFNMqnGT2TY0LJhiEEqVX1RMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
	b=z7qXvbCKG3IG3hWzVhWThuAvVvUGObgapMRH1bOwRhmS9lTEDcFNMbsJLVQCjfwoYIgt
	 bKHKn2y5u3rrYfKzJEUF/YZCLkDRB24ZoVYHTL6+oXDv0zT6uA1jLBLh38OrWGmTHKbpj
	 fYRL1nRR8iY6XSCTPPg3PvInXHf8f5U80GwoMTTMTz/xk29JEVGBjjnpfw98dYh3Bzjs+
	 gLXcXh2NMwOjoCOwTo25cx6HtJJcZ211HTnfxFxUxCO67uoPpO8b7B1ajFdiI9yKvxqMt
	 w6xkJgLcjz/RxiLzaTiqXMY/0p2TSMw5AQKzqT3gycUHbazpRSepEBrQRboGRrtu/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gMAlTLbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLWjHS39;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A28F606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A28F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gMAlTLbo;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLWjHS39
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJafxg411599
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=; b=gMAlTLbovLTPxGvK
	1MaCWg7+CYvgtHyFa7ft02l6FVDIqVlcB54btfpAH6XImdv65p1HelB3mZGjuiCb
	F+yMQnPVX9Zss87PACcRORPLcwCViRnK2m9roVnDR0E2ERsNiDRCaFJKk1Bkqlzk
	sD5Y814/PLlMzlm99NDdQN7qsQq/bwJAX61K+JEH1oDo6ZkdPmYCxH64UBuFfIsY
	NVYBdghdM+MCa+X1P+YzuqZu6ihMj+iFl8e/185Gvt8exdUdIk0+H+xdOb2hLvC2
	vOCySL+LH1+doQn92V7abbx0yGPFjy2DZYeE4uZpS/evIIkO7kwfAU99Wmm7i2C8
	DN2ZFg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79shrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:15:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so234564eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797711347; x=1798316147; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
        b=fLWjHS39+a7V1h6RtQ+n+E9OCK/sq8B5LF2Cg70zggjoS1HzrG6XHgSSIU0hA6NpRt
         iw8TSh4wZhYqPhtIlKuajCWSpnDdQ4l1foNl1tqf5REHwOlliCAskUmrF7HcY/9P4u/i
         UljTrPCK4rmjw9Q/LE7Oew78fI0wPLVE9wMGbfjzkDWUnJxGcKTv1w+PHygkeuK/+bnr
         a6uvLLsEbj1pzn9wQWb0PC/Rm5lXluRSNK5m6ApgCzGSb4dAMaY/GgBaOZicb6a8kT0V
         xIfRf9U/HEUuwilowh9T0ECmbTX0MzWHc8LOdEmXlymMBlSLr6c9v7qe5Sllf3EisWqW
         yJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711347; x=1798316147;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
        b=ULWCWxnOlJReXMQtFGiv//8mhFMnRCzG5VQWOJdUBENVlbD9UTbN7vz/rNym/HsvdZ
         rZiGznRgTQVXL5IpBuCjaVmJJpgYJIuwzEhkXd95c5I4EeqGyN9KSpXxX2SqovHI3u/W
         BX81lOUrrxehN17bsdHU/fz16WysH7qcGjJjyNy7cdytZL+YyPNDdwhTcAUmdhC8ofGq
         05UTV3IynaeOV4645lZSqxwPXPhXRCkWhqPkPFGWNIduoQpnNLIezrav4XtNVbSl+VXI
         GpVxZre52J+y1oytYIdFTT5oxrknNqPYpjoaXuQkc4GKdbYEaMQVbcLa+4rgaAVqLeoA
         A5bA==
X-Forwarded-Encrypted: i=1; AL+hErGEO90TP24trBkkTf4XEf0s2EEuKRy7dZSzzNsT/lPqkufjgJx3qgdXfS8VDtd+og+pZ8T7+WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIFXVVfsRka5edDD6j8Pmj2bE46zksRKHzSWQJzXqfEuWfIyNA
	FcFZ96plsnPBcryrhVubaD3EBZgVWy1jYKj8/yYvqfk0TbwghoCN0zCASqe9W97P1cmcZCe/L+F
	N8oI42E6L6Os//buJ16pqjB3gtd81tIOpsnAYnGQo2mvr53a13fWdAwkOzis=
X-Gm-Gg: AZFdTZcTPBqyIlzTnbg2WCptLfiroU9WHNvn8tFKF5jcOXFqZjdE3BrQDEf9rp6UiaR
	5uVYM/XJOaaXi15M2awZ1xUze5qwQuZxKN5Ios/GAs/dnKVlcI5cF7fGGVQQ9DnMW7YKS4cAmMk
	aHHsceuwTFQzShlk3A68+7M7spuCGyAA7vG+faHGZxMdusOLqsdpNW2SDi+FQ4zPdewJSGVoXNy
	J9qYvDp91CgMSt5V1NU3ysZKLBvu0RVkTxvv5cwhRxccpqKDhC+FrwkXeUVUWnmEIs54SJEGkPt
	sfMJINJmn+waY2WVLnPAj7XW/WDyGvYg/l3UrZVuXGmx6SWiJcS9+2+6bHZknbdURsRC035hFh5
	ArjcxXBo/4NAJgZ486OXDmpeehXWaKt2Q/KGAd+ExvVK91zNwf4jGAWTusgLE8DUqGo6dTcUzLn
	6QVzlaz7j6RQKIn3vwGnbK9GqkFSkYo2+/TZjBTi/Ts+HmNR6PoQywGayUfHJhfePxRiy5
X-Received: by 2002:a05:7300:7245:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a9a33e697mr3879646eec.6.1797711346993;
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
X-Received: by 2002:a05:7300:7245:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a9a33e697mr3879610eec.6.1797711346554;
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
Received: from QCOMk1gASIiYhG (66-33-8-210.colorado.intrepidfiber.us. [66.33.8.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm8831190eec.1.2026.12.19.12.15.45
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: "'Jakub Kicinski'" <kuba@kernel.org>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>	<179705745664.3307.12556074402269185082@kernel.org>	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com> <20261219121151.5aa1f7b7@kernel.org>
In-Reply-To: <20261219121151.5aa1f7b7@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Sat, 19 Dec 2026 13:15:45 -0700
Message-ID: <000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhAgYosHcBDzC08rg+nb5Q
Content-Language: en-us
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4MCBTYWx0ZWRfX/LckbfMoQ5/s
 YBhYDmejRpGKhDzBE1hbFzKvGAdfBDcozbjhHoTfiFh6Zf1rORvs85dcvhm+lVEQ/0bG/cV2rZD
 X9GTcwyPrFWcJie7qGT5Qoj88D1M34I=
X-Proofpoint-GUID: QEWMvc9gHmd0nD6CjAZ731-AZFXLNjuI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4MCBTYWx0ZWRfX14j8Ul0hzuFv
 2j90PhK4HupbYvb0zAah3Sq587yb1RbTFYXuGV7FFH+irA0xnYcHLzCKXsiZPanLZWGfdab8VjX
 WFAtKtPLwkYUyUb+EgTb77MDYFlEN2Ti/usj+vwu9eFJEpIsFIR8vYQaLoilpYiJV0TcLiyne0V
 l5Cvz+4EPdsXWVap0mcoD5DCBpcR/hz4A3zltFf3Say/ZNCr9SFcIr7kmLxijJuozVSadXe16oM
 Y7qXCp8qkdSfqkHNpQjd1p78qhbHIchaAOj1on5gwgQ32Xkz5NG0D7+MX7Y+g14rucPE3LIxSpW
 sdIj+2bp6TKQWSRUWZANm2sVP/l9k+ElUYTf+BD7XKEsi82zBLvZoiRsjjPA2iVMYCP/UlPVpED
 3JyJw6sO4b+3Qeyu3oTdgdxx8axx1qClklf6fUk7ha3Bv+R3Ge9SB1T4y7XbED5dNLja206DSRb
 pruJuaef8UTbceFaL+w==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b26e5f3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=OltkOWFNRHEXGe+8VJKHzA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8
 a=1XWaLZrsAAAA:8 a=Be_NAGHY_JtC8-4gDOMA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-ORIG-GUID: QEWMvc9gHmd0nD6CjAZ731-AZFXLNjuI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190080

> -----Original Message-----
> From: Jakub Kicinski <kuba@kernel.org>
> Sent: Saturday, December 19, 2026 1:12 PM
> To: subash.a.kasiviswanathan@oss.qualcomm.com
> Cc: netdev-bot+sinfo@kernel.org; sean.tranchetti@oss.qualcomm.com;
> andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
> 
> On Fri, 11 Dec 2026 23:48:14 -0700
> subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel
messages.
> > >
> > > Please do not repost the series just to address the above. Instead,
reply to
> this
> > > email with the missing information, so that reviewers can take it into
> account.
> > >
> > > *IMPORTANT*: If you do repost (for other reasons) - please include the
> > > relevant info in the cover letter or commit messages.
> > > --
> > > The evaluation is done by an LLM so it may be wrong, if you think that
is
> the
> > > case please reply and explain.
> >
> > The cover letter has this information already. Pasting the first two
lines below
> for reference -
> >
> > "This patch series addresses the code review comments raised by Sashiko
> > as part of the rmnet coalescing series. Changes were tested on QEMU only
> > and not on real hardware."
> 
> And which part of this quote answers the question "[was] the issue was
> actually triggered" ? "Tested" means you checked for regressions, not
> that the corner cases fixed by the series were exercised.

The patch high level description in the cover level and the individual
commit texts list out the issues and corner cases fixed.

