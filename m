Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615417;
	b=S799AO1Q1T05d31Xg7yKW+XvX+z3v5RKeF0yWMRcjSxAAKBq8Ald95tFyhRt3BsvlVfh
	 LcAihVgGH40Y+PX8u4VIsc5r9oNyR7UvP3izAJSNeaMSkgS67cKD7beNXANmZAUO28T2r
	 fKY6k2/YZ8ttUYfjDJ1YWEPdu5rzPgIDRxDlkZhrPNLxpNa4i04+1nLTe2YHgW8PM18G+
	 UbvY/zh90drTVQ99hyycVbATfd+P6P4AwqsZ/k48nhRzzu0NDFLTx9g2izgcJcU/Vsmh3
	 Ru9dCUnZ0seAAXfu4jM1kFcOnqk9oAA3ZpVJJRwX70nVyFEidex/jF0xpkBOc6ylvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
	b=BQVJFx9FEgE0SXktIpM8/ZwkWcQ1KU0vyldkXf+Diz56drBkm+CUcOUI7Td8z5vIbral
	 9YlxqciG2uGSmdGF/E2lp6tB00eAx52i3ypnrnrL6/MNz93/9dRaxYg+uh22laVXcD1cW
	 zXlklhkkqZvqxtOWrjXFgXQEQ8BRx2cUjQqrkeWnoiggBqeOe9jJ0aa1/jNygerFQrm/1
	 bHrfUdkjiPJZTwESm35Jtly6z4pm03yXfu515sU4+93o1RKpQ3b9Ve7mgPaSxvJXgIcoV
	 p7Jxd2aI739279t1EavzcKqCR+pRMMw9Jdwsm3yOyBdEDrRuQf+HvM02UBZSBLYHFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF65606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF65606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a2wn339711
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kjsAcIPL0tVAnN2TdwV3nyRp
	tZL/gqQiK0HrBOwHqGo=; b=pjCQv9ckMaT7RpEIWHdRD4D3VoBbcATvp5/d6gq7
	xtEV3J251B3DewcUwH1mE8dxQeuFg/xibBsLnEG/qdT0jbKF96MtrNZTvN0bGAC4
	qemkx7V+ibJybohxQSmxI8e1tSgVAvPMukoH1APWoTEv71wnv+QhSUXWUbNXdSbI
	hOJ2YZS8XhVTBmpdFqB5GAMfFgWu3HhNTGwyaS8RnlRrHgxUhuxifGvqe4nN0+ap
	/DbUemyhRCyZ2X0I9hjTe3Iv0IoUU1VRW2Imb7HaZGhQLGWdINKSJ264mK3Q3cO9
	Orjwfz+0OoYvv7r4cuTyhqabh/5a0InXqBq9bFz3wNx8pQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9uyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso6944605a12.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798615399; x=1799220199; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=CW26yE730xMY4zz0JCr/bZuoiy4aJGMIr0XXTA+dLpcQN6/RfK8kxTRPwCScBOKUue
         ibEIfIm2UqcCSvboN93cLGL69SvgXaaBSGajdTuLmVEQI/tNj3NBntx6zMWq1ceX7HFb
         WGdE+fbj0GhTD8xb6GoNEJs5Gho/r5NkvpQH3lg726s4xdFd4OzT4FShvvF6HcyIbfyj
         ifS0PAeh3HZtjnIeEyBXVgHgxehfS6/gmZ3JSd/MfBldNgd9dhlUIMXPr0CbY3P+qEHv
         YiAgpy6xTBW+Wl1KDOXzG2Lfudc/V+PTi5Czh7dny/o07k10+CtouoLh4KIBfVMiZ3hl
         Sc4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615399; x=1799220199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=lQz9gCanydIEpaqBuoxdT/iMIuM91vOtNbnjI+azb4hHJ2sWlLRfKy8xGccYOilsRX
         /s5DXCnnZYXSJkFciSnSbr1ou13VGETR1QYiJj2bp8ItGTXAnHKM70WnP8sSvRMbyZt3
         zuZj5E0A8LEeFnKdDy4lZywvR9PU/XEQQFSxr3Xt1nzaf9A+BLCzd3Kh1hXBkRAWJP/T
         EXHd3Eknz9trKXEkzpqpzsD9dD4XPI3q39dYJTJPfXUoaTfNYOtd0JZGlJQO2Wv0peM9
         v0FdD+4vuB3p+Hmr8qykxkTxJc78rbHbcUhtj/nLkVI8lEzCnqnUZliDhnpo5CbJB8i1
         Utag==
X-Forwarded-Encrypted: i=1; AL+hErGt/5FN60DRPy3BdobQOF4EUgncXdWjg/pZNShjNWf28lZxZXh9pCoMvJ5hU+2D5SbOdtrcC6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzyDiuatE5HMmkaz7dhUx1pzDxLyEX+i1RzLlsqwdmUGYxRqJt
	cMn0cMuRisrln1sy+WZjNgQ5fWYOwPaXJG4RJ1b0RDBB6nPifKjuUYxzzScR+VIU7PJZNi8UHGm
	2/SzGFy6xCgxNpUhmjFm0rLfAJ3DuMw59ielPcYzccDpoySakEcUZNEp9JHE=
X-Gm-Gg: AZFdTZd+datIzNrD0DNNDSZ6c7HOiZ9lOxoUfLhgWoUn7lLnNwDmVfREuCJpWJLBth3
	xl1AR+ujgHg7nKu+7vNc+yxel/HrSwclQah+8HyiqnAM/mq+xlnKNL0YUi2NeG5n1uXro7jlRXB
	IULv72w/uPFtIpxRg17tildscmALWEIh9ewORgwagoKn62FsW+aP84A0AAXGPv5BEjhavMF94kv
	gbu9dpCvLlKwLOFBzOPPAuGVpV+/OuYtOWU59PYf56nBfbhaJW/u9T1ANrQOQU3dGPMb5Pray53
	M63g//TP8MQ5ha6hFFyGfvTGd8twzTjAgS2OkgA9g/kNb8LHkM6lY+ustzA9qSlouyXZurB+ls8
	pSZjxI6sjChkElXh07y/YkbsJ/OUFt00T7Y34csuUzsVHhZEtxOOJr2QHKBsU3GyFsDwMsbZnIe
	RdffDpStnuNtRgow8CdAMBd3I=
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312735637.53.1798615399510;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312710637.53.1798615399053;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm23119197a12.29.2026.12.29.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:23:18 -0800 (PST)
Date: Wed, 30 Dec 2026 15:23:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
        linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
        pabeni@redhat.com, hongmei.xu@oss.qualcomm.com, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from
 the PMA
Message-ID: <azSxYL0d0ou92jR6@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
 <179851225643.2435140.18089726308780788365@kernel.org>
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
In-Reply-To: <179851225643.2435140.18089726308780788365@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfXyVgiaIVYbeX4
 QU/S8rFol1zRHvZ/sU8DMojk/l49SDI9bSpJVoyrqMRTdCWzaWo4I2bCen9WksJsyG7wCVPJLTb
 JboafecXwJB5hnb2AWJuQjRW/nmMAfc=
X-Proofpoint-ORIG-GUID: _T1XcwNI6PCB8vAkmQKlHisa2C3NP5AR
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34b168 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=nGvx34MLXVsCRFXr9EAA:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX4RH/Ho2yrvkl
 qvsEFxs8CEdPFhpsuwsyWOETNpX1tHbgwDBJT3rcK4kWBpk0PkPehwzCn/0sJv6WAUq/1gv03yt
 OeXeGfycZudyrQioXq3fSzrfRtp26a1JhihZVlfuPaaedtWVBvgmzf4cawoOFkeigFMt6BE57hQ
 09moYDiLKEIj5Z9VQTA4fgfWslCd9mAR2mBiK+Sj4bTxCrdUZkbE1kqI6bkU2BPga00hiJyKsfO
 wS6zR8PhC8/3cgP5pdt6RH+ztEjQvAWVokq4GSlkoixiU5TA3wlqGp74UC2O2OTxNNPpFsZpo+T
 o9+yIKmkBFzLVlx0KvE63p2X+cE41ne2mX16P7c3iFrqb+sL1wKVnHHmwRbdY7VpQuDM7/0yIN3
 k475dFUTqFZ3yk3jVlfpo3BpNW817P0QD4auB0oVM89Y7fBW/9A14qvlRfnXdvXoWcmkSDtPih1
 wqFec35EoqNuk2Z1CPQ==
X-Proofpoint-GUID: _T1XcwNI6PCB8vAkmQKlHisa2C3NP5AR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300029

On Tue, Dec 29, 2026 at 02:44:16AM +0000, netdev-bot+sashiko@kernel.org wrote:

[...]

> Should the three backplane bits be cleared after the PMA read, or the new
> modes be described and justified in the commit message?

1.11 does also report 1000BASE-KX, 10GBASE-KX4 and 10GBASE-KR. The
driver only supports the BASE-T MDI, and aqr_config_aneg() can only
advertise BASE-T modes, so v3 will clear them after the PMA read and
say so in the commit message.

> The old list also provided ETHTOOL_LINK_MODE_MII_BIT through
> phy_gbit_features. Only TP is kept here, and the commit message doesn't
> mention MII being dropped. Is that intended?

Yes. The PHY has no MII port, and the PMA read doesn't set it, as for
the other Aquantia PHYs that use it. I'll mention it in the commit
message.

pw-bot: cr

Shawn
