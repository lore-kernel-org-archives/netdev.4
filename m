Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821214;
	b=G1bGnHK/+l8CtcYYgoiptuJoNZzF6g2dOHINc2ybedrUWSVsE9DlrWkHzXOMAvPMS8Cw
	 xp1e8HHK5QAfIE3Ejnaki2ECRSysIQN3j6nJzhrPml1P+saHhfgVBCGKbQniJGl/zDqWf
	 b4gUjBErnyCuXOMp7ClElDceCflhL8kyEi0laQQEe/h/cvpgSwyzMRJfeyAJgRmelGqxS
	 f+Jf9qbJN24luFc1N7wcOWdGl1pgDLqzgWd5H0iV6+ikWX593QoEVwUZs9dQz2BXzIiFk
	 o6e2MiwwJS+5/akwB90xTDzf+/idCKysDJHhmWJbo05YHa+M/cz6IDJCk1YgMuR6G8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
	b=WRlm7qWgAqbcRChpGu7fbSePSydy7TAMOY0/i9PG9nfayqxAclS43sgk1sMZ11KlWeqj
	 NR+E/6abpQp4RIbcGrhrTlkK/j5ONmDcqXlXDCOVciWXcItMueOCzp83ulEOVuWu8Q3d5
	 F1UtlkOCibSsiDqa7OoqLewBLNSYGJUik+MtYPAYX18Vja4NHMRJ+VR8nfdqjoWlIIPpy
	 DA0SQYzHM3UbacHjEl/Ff56Ey94qkmmqbRzPB6lg1wjYVe89xWwXnWR66ZZJhdwZPGfD7
	 SGzxZCRjSx3v64XQ2CFqI1YyFFUQriRTIbX0jCvBv1k3qkxmDnkaKJte01Im/HZrLag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOzyZlpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L0jJibhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4577D606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4577D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOzyZlpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L0jJibhi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASM461498685
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 13:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=; b=cOzyZlpX5wQVPO7Y
	3KiwjGRkL65e8zLXAuJ85aEwB/NnxlHKD+R9+XzWCCWbCUzluafo420ljKsVsbUs
	+C+hJ/361bgmoARbrN9lKIhfU/0CDMq8A+q1QLp94t476XQ5eHSwoBY3786QXwW/
	wg78hJB0xkobkewOpV97F2zzWX1K4zhOhn0DKyK4ACP3Ev2EmItbS2yMdoe0Go8E
	GybvHmN2u4kntR2GtJASadmTFNg2kpGndFAY23ufSg5km7SK/g9w0djGZGmTJ+yK
	xlFH+xryFb0P7Jhy1h3RER6mXxS50Gr6NyrsMYXjeN383J6+kriwEb4FlmlPcmLF
	O1Op9A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bnb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:00:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so174993285a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 05:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821213; cv=none;
        d=google.com; s=arc-20260327;
        b=Qv2lzTawVY70+aXxTwEfjw8Dzc1oki8zwZdu6EwwgVWHLdHsmk8ZixmSiEsURZgzJ0
         8z6+2+IB2aO2ndtPm1ySFuydgHf6GSvxT1wip1hyw684T5i1Rve9Vwx69rTerzttJnmL
         LEPL47Wp8BeKcai2oMoAFYlaPYnX2m289QbthyS+XYtIY8c6O6s+5wZLn7lp+96j2i9Y
         J7xJPuPJYatFqF22BdkImtVe4Al2sSwJ8JBtJJDiealFwHbhKiXK/YKC6bx5gR6BH94D
         P7uCOQ7lXml4WG4r6NeKVNzIOHHfUd6SU9jftAXhENgiFpv0iYd3YLgAej6n1FHNi0nL
         z80Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        fh=P4HKmny2l4SjAjymuHgO/T1U9plpyLKqkcmxit0hBAI=;
        b=OKX7GRMS/rVqbq7kOtZHy3sdjdDsFyzZ8Ko1IKtcRHvb3+LWZ+NEAlktyw9NIERdOj
         NvcAyyHYl9wFhfF/gT8QlRpZaRjLHcalw2SNge5lG91mmnbx0izKY8LPzSBGWasceWn2
         8wIK4LxvWNEOFM/K8VYKUr9E1vR2FGbzKnICCAjFe4sR5TYqmJ0SjSm8lIDP3/EghzU/
         B9SMQMBdud/LYEdW717MEsqWMRTP3pdC8Wb4Qhg1E6yn9y0BLVDDKlFjAWPHlBQwlUyN
         exXQ/AB3it/qBAhvRuji5X7+94wZqMCNAlKjUiMrz80dHda7HUh/db9bKFctLpS22qIF
         b8bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821213; x=1797426013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        b=L0jJibhiHu0TDmk4tb0r5nz/OgluhwAlFlYnk62dIhWpDlsVUOIhUrJvHvaTx8vrSZ
         3bHPzG5hNggF5Sk0DYSL1Re/9Qmjfu1EYhbh4Tf41NZOo8P7b1+ilCuhnCWpaUCkxbdc
         R+wdN8V1CFY2DxDBC7+F3VZfQj77iHp5KMc4I595RsRm4KpiDtmxZu11XkeEbJ5Ihz73
         aUEV9bXJ1jEqI8ctrPZydYZTyhilaG8lcCsp0mLAkROuevooB/FvK5bejukeZEw1FfBG
         +bHYgMkPwTsd6WeYJ/2SjaxG7gfZl41ou61A1TdbL6V316rZawlUd1TgzwXlCD65ULPS
         fI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821213; x=1797426013;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        b=Qf8Zk+3u43sNGoNEqbRUrmv5a0905yfDJJyBHBQA3/tySvLNqRLHYOy+3GcFOt0USx
         1bkerGrfj+RQ8vStdr0Ol+/0o9aOPtU6blfOSLqAAGBhBSxR6n9Q2X7YwahxP9MofUul
         d3eWfVIt7FazTNjp02ZD+g69XSB+FY7ntv9L9xiag+J01HcN5dlLM+d4GP27f/u6M/uV
         06TRR6ksCA90dWaf1US4JlodWFKQxzzaWx4zt360fxF+G9mDHt7cPj3ll2cRRw3a9389
         xmrhChfKqMBpvnvoLNByIYqO1oC2SIFs8HG3S7QCaqlyfhvYZfML+Z2BwQccXLvmRItA
         2rzA==
X-Forwarded-Encrypted: i=1; AL+hErF8iELBxJ30pzrIIZlshOAhv52UPXfoMRW05e3pKuKbwTvz92skKSJ2l01XrgQmqGqnRs9gHcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DZY0bmnuFOtKrqBXr5YJj5D81nvI1yg4fu1JdFpLcOoX5AkL7
	02vlqaxKWgO8H44lp9kjMDeM/62ICoSibvIEKRMUrlGef1ywTE2eq6hxHsyja/fjkxOUq1kSMdE
	98UAPdegSBfvhlmqJqfEoDEnpYgLD9112abs6afbjTUridiohilbtrlSkbRJJXMOpijaxBIn9E5
	RCXYCZTNh+jOWuULYSLjHAhwW9xCu+JdEaOQ==
X-Gm-Gg: AZFdTZdcG4bJmVVfs1kVpM/MQTU0hjdycQavFc/uZu4cMuzGCOhO3wErfxOFX3kXvwd
	P4BZTARkmrQE7XAyNpbfdIItvhBcjTUHrwwKAP2asONwTjEy7plw1wisB8fjcdoHjEHCV3rrddz
	dlbDS+z7z+JchYBzu+O3zIIqbghojwbYwVoi3dG/m35SxRXzQzfwsnY55Sa/hsDTfOyUZzRJgE3
	6RuhFn+3p3OHWQJL40LK/tnMN1gVb+rBzs968PpTPLFly9bKkpeC02ZNOVVNCW/6gj9u3vQ5El4
	Xbx2/LuXbMwV5H/sV7xz4Lh4xV6Z
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id af79cd13be357-94ac2ebf5f9mr468663185a.3.1796821211965;
        Wed, 09 Dec 2026 05:00:11 -0800 (PST)
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id
 af79cd13be357-94ac2ebf5f9mr468649785a.3.1796821211199; Wed, 09 Dec 2026
 05:00:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796814618.git.zwq2226404116@163.com> <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
In-Reply-To: <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:00:00 +0100
X-Gm-Features: Aa3M54pndq_Ys0DcYLj7jY32MtEMvnHMAITRMsV3KRmMtjZCiJlPpz3Wuh4KnLg
Message-ID: <CAFEp6-2r_7eD7qPrRTFhkO=th1=N7qhfLKby8qXQt6hPEaTuMA@mail.gmail.com>
Subject: Re: [PATCH v8 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: NzxfwfFYPQM4WwCX2wC77WsGyQlIXqBM
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1950dd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=DCJo_NNaWnCZTIJ_0xEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX39YrNtC/m91f
 kR1L401NG0ABXSgw/IcHTNkab0/0eUEGfPJwoOwbViBCDAVps6c8dcxcQKGb58TTcuom2OtcdMo
 YrPkrZ2tt7DPh5Cw00k+xx4Poa4bugV8ot9qD2rkUa1qumlrxjc/ikwXSuom09U5hIyrZ2noXLO
 +2b2a0bdDoY4+VKcJ0gWHVc/IBEsyRqlcsKfjhlxjCmQ3/tL/R7djyhtkPvk+bTDOdi6eCAINfN
 fsOFFEdbrrlIU1mixrRKfyrHht0jWYIYsycf5RfmPIgCoVYcb7VXwuvzbWRBSqxtiwN1GFWujbp
 6yDt/lR5cDnKjAfISnubmeJ/0RL8d4BO2avi4wDYFEqHQbjgO3QzA7cLTOnegZqbD3ULrpOCPqi
 2DX9Ews2S7otxfF++Rk9ZwINwHGGOAGpac3ggwY8EZXW1ckRKOwuB6xDa3BVnPwC7Oi1j0Jhtcc
 HayJUhcYHD2JALgYhdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfXxi8FJzExHeFb
 l1+P0DobdmIRJgVrbml/BHpxmBMmUeFmHhmQv0Snb2Q/5gmb02FWKDuX016ze9Svjh0EfF3J8bu
 x8xg2CQ8XpkW/VHP8iR9EDKmqkD55cA=
X-Proofpoint-GUID: NzxfwfFYPQM4WwCX2wC77WsGyQlIXqBM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090048

On Wed, Dec 9, 2026 at 12:15=E2=80=AFPM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
> ADB port through the wwan subsystem.
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---

Please carry the review tags along the versions.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).
>
>  drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan=
_ctrl.c
> index a31d8540fbb8..50a3a940357b 100644
> --- a/drivers/net/wwan/mhi_wwan_ctrl.c
> +++ b/drivers/net/wwan/mhi_wwan_ctrl.c
> @@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match=
_table[] =3D {
>         { .chan =3D "DIAG", .driver_data =3D WWAN_PORT_QCDM },
>         { .chan =3D "FIREHOSE", .driver_data =3D WWAN_PORT_FIREHOSE },
>         { .chan =3D "NMEA", .driver_data =3D WWAN_PORT_NMEA },
> +       { .chan =3D "ADB", .driver_data =3D WWAN_PORT_ADB },
>         {},
>  };
>  MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
> --
> 2.53.0
>
