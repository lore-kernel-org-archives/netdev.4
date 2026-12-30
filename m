Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636422;
	b=kfMkEK0XPTBSFDykoprtnRsvVkIxwL8rVEzQAmPsqaZz0OzRxjDeG/tPzDdq4cKpLiQP
	 G6RYdTzVkAsroK1NIatpvA9aM/oxEmR4YN0SOf032Kz/cvQMiPJMcLsh3Ie01johcEJ4G
	 aT80jBXUbQGp0TQSBddMY4+lPlzXzlIvb3g4g4/5fMshL2jCGy2bCCC3z+7JwCExvS5Jg
	 W2pTlI7J07T4nPLOayUwm49t0cWCSzDyN36hZpMwsqiLibAeMBxCedXoo0VX+FjN55qBm
	 1FEiGkyKOVzjDKD+6zrLWrZMb8GtF4Xk1ed5WQK/fh0QKjLKRChS2Mb7LzOFKchWP9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PX/59eWzCCZRY1ATzbUnVtuYM6dQYAVETZ1G22UtS7M=;
	b=mDqo+WtXlS/CbBAjNAJuTxxRTCRA3VyoN/pjknJIO74ocovRW4Im4WYXMDnUXgWRQHvk
	 x/Q7127LELQzjYBDeIZ6QrgbBO5d9ZCqnA2ECViOljmVpPnJ0D2KoajVQbY7p38Nf6clR
	 REEtIpqb9hfh7c2iAjqJMI84hp28LRz5P3yaGPcRzR1Pj/SvaE6ydoua5tQRsEcT6ZqK6
	 FzLOQ8yk/DkAkGiTLqCy63iT1UBdpttqISJis96IabwvSYLDhzkEag5lTWtD06sAv2oOd
	 QgnLMye+O0Lqs7FnPOrCEXzC8iuRB4AL1dbQYIvjcQoBQ1n/gLaJu6xRcYEBiuPW26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJlbiblN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwCy3XRJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC47606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJlbiblN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwCy3XRJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUDBKSu1217073
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PX/59eWzCCZRY1ATzbUnVtuY
	M6dQYAVETZ1G22UtS7M=; b=gJlbiblNaV+Pf80puDA+eqw1qWBYv/9VhfRgnvBr
	db9G3R5wVXBNjcQB0y/EuG0CGl2aQOn6kCM0pa1mNi3g60ZgGGt5My0Yxly4ppt3
	3KlSe2i/n8E1b7CDegBrsGYpcTwy6b5nhWCaQLqoHGZEL1uMiTwwjpm4DBrwQf2x
	Oxko5QodyAc4BryJvbZdBjncfgthaXlHUwnPC27Vg8dzXAgTHPMeZSeoW18HVLAZ
	I9xpjq3rtl5myzvoqRuF2H3Deyz6S47XUtkQQD00ZUhxm24r0hF2vi+Gb+iXvLdF
	AgzlADVKr7PFeeNagq1SN/FLQKYJmNvIuecu88fQdyOzDg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpauc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:13:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso4626467a91.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798636420; x=1799241220; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PX/59eWzCCZRY1ATzbUnVtuYM6dQYAVETZ1G22UtS7M=;
        b=cwCy3XRJluuFfqJT0xOFjErCq47e9bawGHNgPhyqRBo0Mqgdbn/XYrIkjbL2k/6fIX
         xOOsa1FAYkcdQE9LvoRt8fJyf877ZpE+RJs0c4U6XRrzUnoWKbAqJrukqbLZtc4vD2lS
         d7r/qnSFXbXjzreATbfClEiy2R1cH387O2aZNl4g0YuSnUXq4TjKj4RORg4Iu27aEn7l
         5y86SoRWmOKxtzpQmAPJLE3SuYYIC+UtMgLR4gfPMOsozRwjgorPNtYaf/1HjsJbNaTy
         Us2uI/0mj+lW9Ctwe9X4kRomaAuqPi6uR2+zyO2WEu2Fk7OyGOyOkgSXhHe+1ftZWQOc
         BMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636420; x=1799241220;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PX/59eWzCCZRY1ATzbUnVtuYM6dQYAVETZ1G22UtS7M=;
        b=gxZur63HskhU2xygoOtan0FJ1/o/zkORpAnxOVdH7SCEvzIDDrfkiXzo9Iy1rpRc0z
         Me540Gq9mwaHF+jQ26vImCrjjCTtgkpZdSzI7PxVqon7U1Hb9TEUi1OmV3uMuon8W/LW
         wsaV4CAN2P2cBghYfAoTghUVDtfgI3yv5o25/0w98DFx3xua7o7/5Lf/W/pVcb7dVISg
         XHa4IvAIjutAAGaX1rFASK6Jx1vxRQONn5dC9jcdWPNOAG5YmezeXw8WQ57S1k9gATdT
         Bz4KLX3m5aT/2RY43m1hSIZNZlt6ccikFsbCGsqJJauK5bO3Z53fz3q7EVZYBsicG/Zy
         tg+w==
X-Forwarded-Encrypted: i=1; AL+hErH+35p4K1OUFynsku+R4DyXBXHcCPW9Y3NrACC95h70qDnTZpaB2GyImSRS7zWd6sGPvVzt5cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3AQXt381ZIo1CriTik1Z5czUeIJ3tYQ++QorlswRPn3t/BLlN
	lVn/DYa2FLHnwTVfne2xGseKbCEtn0/wXbf+3THXCY4SWvisJ82ZcZsoILhJMv1eHEoNMViu/sa
	F3smxZ0or5f1JSIAMK91SGeRwbEZrAtAhlf4r6OnSjxCgSWMo2AQfTG23sBk=
X-Gm-Gg: AZFdTZdR7LcFCeBRmixmCWPgAObGaSpPyccU8ctTUQU8QjvrBKGw/ZnZu/1I3RlEj8Q
	koHYGaJYjIn0k5NspVqu6RBlZxG8FrYPLNWPdp+5tuvmV9kbfQ0SH3K4PKsn7az+F3I4bMNOw4o
	v+wI8hMA0TWDQ+gYugFsoh31+n8E2VD0pi/dT33lMKW8r0nUEKy7kesISewdKUMMIdsCx+bAVmr
	ESHqr/mKjJVIDY4TBVaGzEG4Pp0LTwqEqGr2Wp855UnAX9cQpeAXU7s4RngINF/FKuOR5yjjaIX
	WHlYXyE4rQMgZP41wA1iZeNWC78aTkx9ULytP09uLX/J5KQSss+fgqfcSms3vzwv2uHA7Hv2bHO
	wSJRMGlpFBBdsfKib3hYOsIH/fQQsOkklJYXhKhXEgQfukJxs0M1HEjOLJzsCi3LVdgLCx3hWtH
	v18YTResevqeDh8OlkOcporGU=
X-Received: by 2002:a17:90b:2ccd:b0:3bb:aacb:d5d0 with SMTP id 98e67ed59e1d1-3bbbb487c57mr17134813a91.17.1798636420334;
        Wed, 30 Dec 2026 05:13:40 -0800 (PST)
X-Received: by 2002:a17:90b:2ccd:b0:3bb:aacb:d5d0 with SMTP id 98e67ed59e1d1-3bbbb487c57mr17134800a91.17.1798636419861;
        Wed, 30 Dec 2026 05:13:39 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm2319312a91.16.2026.12.30.05.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:13:39 -0800 (PST)
Date: Wed, 30 Dec 2026 21:13:34 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org
Subject: Re: [RFC net-next 3/4] net: phylink: check has_c45_regs for SerDes
 mode switching
Message-ID: <azUDflcz4YdI61WA@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-4-shengchao.guo@oss.qualcomm.com>
 <9896a7c0-a025-42a1-9f5b-a34d5988947a@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9896a7c0-a025-42a1-9f5b-a34d5988947a@lunn.ch>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX4O6fjUCxMZrN
 8hLbjU5994al6PPP4Hj16XlfdDWTxD39AUNN8YU72aY62faMiMOAQ3zdZdsvdFrXwvSF5GA9ksq
 f+8vYLJBfFbgIB5iU8/tA1n0yO33pcc=
X-Proofpoint-ORIG-GUID: A_6O-uv8WIN7koVCM8O0Rvw8q4aqjpNJ
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b350385 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=xCNxJckqyVraKT_VqL0A:9 a=CjuIK1q_8ugA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfXyQQ3G9yVExhx
 rWkXQYWbsYzzm7iqtLoFqPQKDYSKZuPh09KaawyytJHNKkg7whSn5VSMTuWVprOxXDdOH08Ynd1
 T2H9yjxfWVk/nr2NBoU1dHvqcMpHgQsPKtLWK7F5Jamq0DMXjQ9By3rVkG6aLEO2dWd/45hcDjO
 2pA2FwSqlfklII4OFyF9/PAG1m0zNTpvWEKHCcNd1fQp7Jw4EoVg3+nHMW38m/aYFUHuRzfmY7O
 qzshMGlun9T1lJdZ0Eu2Wh92Hdbq9MdG/H8YTU/uIRa9qw9mvhmu9Z5CKIWG5359kSZmc/K1xKB
 Jegngb8CPjw0JHcS2TN83N62+DJdi2H88N0eQ+ppE1SCj0HxY7l/O7cTIMgEKN4/6/x28WoPnuj
 b+bEgiZeJHl9JJKAzO+f7MKtcS0zv1aAkensYIjsP4ZL5bNSXCQa+4usieavfXGztUbwEEcub4j
 rv7STxppIDIkMX9ZLvw==
X-Proofpoint-GUID: A_6O-uv8WIN7koVCM8O0Rvw8q4aqjpNJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_03,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300050

On Fri, Dec 25, 2026 at 10:12:19AM +0100, Andrew Lunn wrote:
> On Fri, Dec 25, 2026 at 11:55:09AM +0800, Shawn Guo wrote:
> > phylink_validate_phy() assumes that a Clause 45 PHY without rate
> > matching may switch its SerDes interface with the link speed, and
> > validates the PHY against all interface modes. That depends on what the
> > PHY is, not on how its registers are accessed, but is_c45 is false for
> > a Clause 45 PHY found via Clause 22, so such a PHY is validated against
> > the current interface only.
> 
> I would be very pedantic in the commit message.
> 
>    but is_c45 is false for PHY with Clause 45 registers found via Clause
>    22 bus transfers.
> 
> We are trying to cleanly separate the concepts of bus transfers from
> register spaces. So the commit messages should reinforce this.

Sure, will do!

Shawn
