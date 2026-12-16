Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431158;
	b=4V42XPWzhgCNlwADdkspRgZ3zOTy/QajMmPXYDT2cyyj+S9z/1Ky9INI1FhfxZXeLdi7
	 QJ5VGYGltuK6g1S4o6yXXyy4heVLm58ROuMMPwf62oklZmJR8/T5gOVZZxLAe5B7Pfmfr
	 gSmULJJQBILk0JOBA0P5o8O37sD/T0l3fVVYD2ngtGFbjGhxKMU2fy36qK04VqsGiggJS
	 1hqcT6+YBrbFXofmvqmyJD/zlomiXPDDiAg3hgbKeu4Y+URa52uAU52ioyPFL94OLfs1S
	 oX3Mj2VOpQBmNw7W/0sOLqtoJABRp78rO5wC8LB1u7GufSKjWUKds+BCD1oq1iduYPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
	b=tdobGnLz+c+cLNDXZysMSqe2HzhQIycAz8jKeEwUhn7V4rJ1nGDoiGOu6K2+WewLspEB
	 N3SoNcW0LEILkxG+DGuTZP8Kv+plBh3bHArQ2OJLHTLaoYMTIyeE1DGaMJAy7tVZK0bkW
	 VANaCzbIz5hvdenZyMa450HSPJkhJnHCmvtlPcNqVCKeFLsc1c1kBXBDXFcu7F+LSlR6F
	 O/D7AfnjgXTZxGEb394AmqJalQw3m+B3rGhTI2DQDV+mYJaiyeDY6wVKBruNwbhUj6nlA
	 VK5SQX5sgYqjqWcQQ2PAb6oOruu1vgwwzpzyuLSGyRgKaJwM8ZFfXJdqCpu5PwXWXWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=graI8E5d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ACE606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52ACE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=graI8E5d
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGqm089101
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=; b=K3knWnXOlSEfDbbI
	V75DcncPye2kECpx9UySJyTGfLTMQuDej3/GjLopggcFtW+MGCAo5xRxNpkYC3FJ
	BoDQ/ieRU6zLGyMTH4FMZzOi+z3AKA+9T8cI6n+Mqewlj5WU5KmLjzpgLTumRyRH
	073wa68DTj34VD2PB3IYxZ8v0pqD44sbGeindrUyIZhY2Bzaajshuu2DLQmV18xC
	gm0IfmzpNu2E7RANuRjkR8ZNkrU0LU5vK2GtKXzz4mMPObMBNd+dxoTzxn98VWGr
	s5+QPBUBFcB19vs11fXAdazhJy6umGIl8IMmGqpEPWlm7JbJZqlqbx1Fs8PEoELR
	6Yxsig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs32st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so295857485a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431157; cv=none;
        d=google.com; s=arc-20260327;
        b=d1LR5AzVxkpTpnpQIJcb7nhMcjUm3g7r6VNSO36mXxgoyloVLtH7NaZrPmIJ8olicf
         OxcL4ESw0TqoARWyb5PPIfpKRDYs2MC2vf5Zgtjw5+t1Sq7P78PON8EbWIwq8Byyg8bI
         2I3CXA1ZBpwgTJg/ELTtSbOnv6zPPXyNeVeoDcWyvBg5nL0YlZIgQ2ywgSSLx13OOCJU
         KwHHwyHYArtzjESUtpgugXFVzaMkht5s7Lk5z+1ANFfsRJUdMKTfSV4oe2EnSg6naWGp
         RAwZAvAQDz1zcs3iujIyV7SeDkw2WmAskbaAANl76cs5pw+4WtG/rZ6i4yMVgQK92C5l
         w25Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        fh=uASpKSH2Y0ykDUksm+jKHLkj+tyeh06bPTwlJ/Qclbw=;
        b=SNB0r2p+X/YOrm7tGfdHYtOusWxb05l5L9l3NT3jrljBKIwJfGHG6rNFlvHkaetTCx
         QZxXEaSiyXRZU99cGE8gzfdXyp38vtg+d3dqUur76xEq+RG1UJnhJ+ycOwp76psD7hN7
         QahjKO6PLG+px5J8SGTblQbJ5KCSJNi4VjtIuy1eOyRYdBfyTwf1cB/wDiIBNbOSo8qI
         dWPCF2jCJAeJruidEYrNbimlQncYfyBf3M0/5H5x3ds5/fm+SPQMA2RpW8Xa/u5ZRIB1
         igh5Uz3PB7pJyF5VqoJUAf6u1yfXKyfhVGt5x52v5DWvmtjz/TmQibqMa+1SdjQrsI4Q
         n1ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431157; x=1798035957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=graI8E5d7S9uZ5OfaztTfZi1/AYp8Pb1XfTKhLugbkfTZ1CBNBoHGgWXzaBc1glJ8v
         wIeVBHSK2N3HQS2hoyzCqk4dOuTSZuAVqcbKF7ZjxPcRmdcs0ckO0T8c9H+rrCxVS12T
         FxoSeUxRGAhZ9BZ9lvERkwJaH7FMUXYQwBhGNAV1Ixvobhgmi2ShGxtboY2qmkazq96k
         4e+OIultOVR9tXKCdz1kxUUGs9/c6pmTKAM5f4GDh8+V4sRuwJN4dBZS1dcEb77RSkOE
         tQe5/Q1D7F1Q0TJRGZ1vK9qG5qMKPhCqbv/+FX3GahrTwh01hGGSiYh3w1oCXgjJqynE
         QVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431157; x=1798035957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=MrfFCk0Nuz8ab7kJBaIaNUnjSVOk6rooNgvVs9f8dwYYmf2vdSZnjNy+PX1ip+zVg9
         iuA/XqM5BGjx6x3pzi7cXsM8wnn/X6js/vZyW9VC1MycEMwC67QZcFK1K8xVvLcooLcM
         irKjWiARZX3v+E8nqYVYiTChGVdzsxMnb/e7nNFHIhXxcEy1MDPuCr/CYyixA8UWGp4e
         VFSTiVw3HILzG4xUdYbs+3DAuoMt483+fHnLhPssdgHD8mwofFZQYJ1jyJNUB3BqzW1L
         lmfauwgylkHq8iMKe/jUUJFu8So5HzgdaJZ4pwH5F8odh+IM7tYlLFXdcYHfnUVLW8LV
         1Cwg==
X-Forwarded-Encrypted: i=1; AL+hErGIVPAcOaJa6r+qq9jNIendZU2F0psdSXKBoUlgrt+qXGLW88eJi3QdtiozlymfrbIKNa4lWB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4fXNUdhheBzxOBfEaM3GjfDKf8uenvwtS++1DIFU7FCS02DFs
	DiAosSR7xGypgkwhZlaS9UiiH7Ik1BNKcs6BvfrDln90+dNA+Ux5ykszEUiblLK9G5wretrqyLj
	ewUzrH5JjLraVmgEoKETXHqACLSLnQr7OvQIGCEiaXlFFGWry4ZNnSiZKp4rWWzp35RL/uUAY2/
	7oe8Iy/jFIIKWNcQDBGvVInG2XPVnQXd5hyg==
X-Gm-Gg: AZFdTZcUtJRmbKrgvQea29bV0VF8C6KPhNw3A1dVEDq82ckvREL003BUffE7DaPwJKq
	zRtZBb48qsIBB6UItUZk5v5ivvYyEp/NltvHIXzBG5W1JUrEWqjRkmWYkE/3Kdps2hnzGSuyxkf
	JwB7HmsByH/PnueQ/+N4QIc5SDD4ZDhsPoCE1oEJR04nsiMQ/fxN4FFPHWyew7MbzAEmvOBDU7I
	aFwfKknxcoSAGgVOPJsMGdx7SBCleA4q55fwVHEZGRFI+zJAtOZdlxr2jpkFg5PtbWYSCWfG07+
	z1HCirpcIz5q45k9juBeebIgkTb5h/9PBRzReMQ=
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id af79cd13be357-94d49b0e7fbmr334930485a.76.1797431156694;
        Wed, 16 Dec 2026 06:25:56 -0800 (PST)
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id
 af79cd13be357-94d49b0e7fbmr334926985a.76.1797431156250; Wed, 16 Dec 2026
 06:25:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797411130.git.zwq2226404116@163.com> <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
In-Reply-To: <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:25:44 +0100
X-Gm-Features: Aa3M54oWTIn5eMLFZk4UhOTjzDF35o0cXVjkekTA7itLx5mMIAg8NSA4WHtMikI
Message-ID: <CAFEp6-1pta2wqCGkDfTRGCcs7tQRm2pCpZyCJ-_K-P1GCmkj4w@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b229f75 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=Byx-y9mGAAAA:8 a=5FWdBngzKD2SJBRUJUoA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: v7R1mQSSA-oHdjKsh93h0MT-lGZD4dcG
X-Proofpoint-GUID: v7R1mQSSA-oHdjKsh93h0MT-lGZD4dcG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXy8iYu69VkW36
 NJMSoyuRAIuI+2ddXI3mwMdHrsA4eEdzefPoDNAEcnpWNww9/dtm1lo880qEEbGJYJcMkYyyV3Z
 9eWe5a3/Lu/+k37I1iI05jMefVja+k8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX7GFkGIBAqCIj
 +4HgqiCbFUR7/651zWTQcgEhaoNPYakia/StUdeCxjV1B3t99i7UnAOYBB3D8kKXPdcu+pNIsAl
 F9u0P08JZ4QG6XPtEDg/ZdX5J38dckfreN8ouz9X67o2Ik10fzzuiUFq/prcsHnr8+52terjieC
 efvrF9NR4L2SFe64zBQ/CSTGcKqKTUIX/e2Kw9hS1sBuWZxQO8Pyr/jIxIuaVsLVX6h8Mt4uF3g
 yEnYpwO1kLlkjL8kvs9nZF4e6UmkOuNDrs+8CmN3FctRLHMSPhIflztgszeWrQULURumy9ASmIM
 VzuoVQ5AXloKsBsN7t3Z5DB4vI5CHQT0HI3urqnY24z5p5CZTHqknhmN/UkIunNwxG0Bu8K3M2m
 61IFf+A+OL+f8bTSs/Zyu69EXWBA8F0cImnuRpHljvwiEprTgN1Dpp5+qy9/W+F4rBumOxQnJVB
 6b+DfOC6YVuDzci8VYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
> ADB port through the wwan subsystem.
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
> Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

Again, please carry the already given tags properly...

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
