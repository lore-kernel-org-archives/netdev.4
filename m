Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439702;
	b=Di/KDzWpra7Oh8XsL2RNrTFEV1VepNQvJOSVDF7mpJ1FQqjAdlrJoiAT1c8rZX+nRMcn
	 kTD9m5X0xi2YKqYoGljS/HoxI7//Iql95MhRM7anb1QL3TXbjj2EFLWATl20rlWqMQy42
	 uQ+g6tgM5+/2YGMTdnpGI7ozvW7Ks1AL3IgY6wjClFoCv0/fIujpywLtTIxFg6dJB3nyO
	 GHDBHygrlVc2VoPqylq88GraL+RcFK2gipAQSDbiX/hO15Ty3s+nggwVBFll/VVtw/EuW
	 ztelVyaJpzostFssDdSySKHfOV47gRVaDzc5pQWrHTlp2G6P9gN3WvEeWvUSnIY5o5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
	b=ZN3SASzzgKDwoqCxYeaNWoRJ5vvnQ3Sc24T8iJku61yDru5DTiHWtFgypa80i8qVvsGO
	 N8v++FEwAU1UUvanIFBZq/I2nvhyAC0MHRJWHcrVwGYkq3rhePIkLKbcjeU9CW5Z30ACk
	 1rfYpxpGIBfZ4HRcRVApSlYFNxqUE8oz/gTla5/CwXfyNpEtdsu8Pwhpqy5iCzKHDYpc6
	 vUt0o3HViyxeSFLvMMPF3VtctFaGcIeLzeITKUKUzX1koWJgjBd6cfCWdWqpeqLBJMlNJ
	 Joz1fFzXSgc4I47KBGZn5hTM4NiIZlPuBYtymyAkcbkjwmt650v518riD0cixMvJluw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcMJ2lp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXBgpFEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C2F606A332
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C2F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcMJ2lp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXBgpFEm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpN1h3501580
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:48:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=; b=TcMJ2lp1rbuyDNZ6
	G0gT/3BszCyQ9M9nWpJulXM/5UvNCZbCcKb6HVnYQI4IJZPngTbzKk7/jRnjL1qX
	Fl7D24Ss6oiKSzlJQPTyDCRUrI1wIu61eNHfAChqVkkpfXtKig5NtfjN9nwm9rkJ
	tEX8uctPZlrSCJWHXGqNxVVJiYZIfPzzqXBDrm9NBCBmNU373LCW+DmNHUqha7OU
	A9RFBuSS5iTd+y6VLuTC2zAwq3VevEcOe/hg4YX2E9tpUGLCCaIC0sZ57FtWNEHd
	gxvtmJSeM5WGeLu1Zni/Uo/6XRy+XgfD17Cl3mNN4BP6f8PQwvW55bl/tSm3D+s7
	ab9+Aw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46hxb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:48:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso420474985a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439700; cv=none;
        d=google.com; s=arc-20260327;
        b=hb21ZRWvPI/V6WO1FtGF4i/MIiFkyeLu8/wzlNxv8ewzqnFbJN0XXnY7EeAOo6//7Q
         HaPW4x+I8TxrVN2OPnuLaZ8BoxSGdmSDZWT4AiJ0Qo3kByc5Fdgf0FWF2vJa1z+f3+NK
         1GUZM/FXRaULXkAtP27VURcojJEx/JcdwQpFHny3vHO9DUPzUP8Aor3TXqiyiGK1iK8+
         2djpzd7X77+jbw/LZRNGsIGfunyq2lLitHGpjJoEAesSWU0WBZiawaABA6fksjnWm69d
         laUu8CCDnCQF6jm0ZltRolSbI5vbLF7nUfvSHSF4WnW8n1opbiqUHKaI8C5WcN6A8TZi
         gRKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        fh=1qlxbdkc41JKPwQ5h84jh6i4OcVOwQJuL1Kj/uqJhJ0=;
        b=SCvHKJmBdGkL+gnXcGuODI3dV+dJ9KXuGZ2uN/3OMS8UkwY9jCKZs/RsjmhwsShza4
         TQkLoOMnXc9Q64Bx2a8cqpQBItyasVAs/P0735Cgwg3knDbMzJ/viSbxkITHvgeX8yOq
         a6x1/efRqySt18ucE/nrj+akwyEhirrwdlpVH00KBPUlL28q3bvTkCpu23XocGv3GLfU
         eqknzgou4udvq3YbdsTJjqsVz7V0XAG3AChScJddBlwFahoMntKplopduZwEyf/OKoTi
         d8qxQLLQ2c983A4JnGlulc6EVjD56DLHpUBFWI6j7oHrO8K8suSLc4XwgdgEVhH0kbnj
         2rVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439700; x=1798044500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        b=EXBgpFEm1wbbFw5H+LoOdz1w9WNxRTecn+Q3LT1K/rouJYXYFmVRhwfMavawKFXKRA
         LPqWZ8tBTnh/3TPqV3K2cMkYO9sZ1GGgnlIK3LEToP+tmhsVRahN/ufK9Hv9IgO+AAwn
         RDbbkLjsaMJofIFJsNyCh07leL+j0tpsgHXsJuObvzRdbMK6OGuBjZeCrFeloCW9dlrJ
         D1fqjiYbjO6miTSQHXlMxLUAa4R6jRqxtJ1/RMfDqaJkV4WdxtOGMW/GlQ+8N3EyXDFq
         +e/DZ/N9QP0N2ztSEjQiTaJuOvIu+GacFm/1iQZ6fKJvzVmfCJzcBRIc+4lsdb+QqJg4
         /5Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439700; x=1798044500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        b=uKUJ/izMRLzWH4BGSAAK1HRBBcZLjQoHjvq4zZQfwYJs6FKScgyR5DdfVzOXthVMur
         nu+zFDMhrOWtz31naNRVQslDxVFfhyGcWjwQNzngfS2eVW4m9iP9CkAiPmgcg9vSNjnR
         3rT2GvuDJ3t1IgUHYWOt1tkxODFFu6rzIr5SXUGbaRVTnwgDtYgijYIdQ9Jv3h3mqj4X
         KO5BWQA02sWe0qnd0nccHYCl95DRcQ4rZohYZ20Da0EYOoHne9RxB6wUP1/CT3cmhi7e
         Ud4YEgQZfMoLePjMWBmX3btNrAwyXZvUlVR3nL1vH+tNnbxoc6pBRar1p0OJ0qcTDgOe
         Zh0g==
X-Forwarded-Encrypted: i=1; AL+hErFrZv1eFEAc6w+aIeh1tz0RaWP/fxdRHTYoGnwK5roQByjDEaKkuNZjtXxpB/6+c/0+ttpWUkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHBMzfOcJxVe9PERLIvuW1GK6vyEJmCeiY2jfnmt7y0UxuTtLN
	XmnaGUzHXqnyxvU8ErpCy1xtjNEmcdp2BKTCPq0Q8DwhDdgAIVj+6mq+90WSJ37QgY2VQ6n7us1
	czjbgCPUy6PCVL2YOQjDaJ3WsXyvUljHaJaqFCOTJAYymC3rflVvmiQI600gMtoz8uFnuyF4Whx
	rqoJZb8Nt3fMEGopsJrvU9JierH8v95Yxcug==
X-Gm-Gg: AZFdTZcd7HobCBEkL1c4rdLGGosTdgd03G5tSZu8SE2c0VhnZaxaCIiJmvf3ee+wQIZ
	pPHeTSrlMCvQW7uAaGjNZ/MPCnCo5bSlDI7JTUzAbVfUrSAZYtYlJDHqs4YizzXcZwgn8xe4XoH
	t8KZul2jwGN17gXfrTOicmSew3fnG0QBzY1C4CPdjPZRVTcpzE11catexV3v0wZ7r2Gs+g00pk0
	kc6rAHkLyWpiBbmVoahEhYmtqebPZ4XgHT1U54eDtKbWdx0js15Ib8+ha6emWmLiPr7yyspWLnp
	MGdpVvEq444YfXTHqRO883t6Q7noT9wERj8LGfA=
X-Received: by 2002:a05:620a:aa17:b0:946:1219:89ee with SMTP id af79cd13be357-94d480d3530mr474991385a.45.1797439699587;
        Wed, 16 Dec 2026 08:48:19 -0800 (PST)
X-Received: by 2002:a05:620a:aa17:b0:946:1219:89ee with SMTP id
 af79cd13be357-94d480d3530mr474986185a.45.1797439698949; Wed, 16 Dec 2026
 08:48:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797411130.git.zwq2226404116@163.com> <485f1c4ac4569826d3e27042e8947e7549cd1355.1797411130.git.zwq2226404116@163.com>
In-Reply-To: <485f1c4ac4569826d3e27042e8947e7549cd1355.1797411130.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:48:08 +0100
X-Gm-Features: Aa3M54r8gxtmA7FKTTjPiup774YpalInfMKH25BeiIxeniVcbt3I2f3jrk2BBAI
Message-ID: <CAFEp6-0Ovq7sF3Uoj7E+8DK8YQnNOLXEgFTH=+-t3km5-ktAwg@mail.gmail.com>
Subject: Re: [PATCH v10 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22c0d4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=Byx-y9mGAAAA:8 a=VsRPBQn_YAjjwQw9mr8A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 8D02Fn_TZbCQC6tdvM007hCIuEBLSidd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX3XJqShpp4uPh
 qgSFd50nTwZfhQprTfYFh1HDvFZXGGyf4Bew6UWF6II6fyEvP+Vp6qD7CozqPK4NYjr5Bjb5WXL
 +d0UezEidGW4NKUmT9krZiZsYUHqU0g=
X-Proofpoint-ORIG-GUID: 8D02Fn_TZbCQC6tdvM007hCIuEBLSidd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX5fQO3zfFB+kG
 xuzN4/46bcS+RAs6ALxGOxtRcLHCmM3ZTARywQPsJFLUmujn2G3do8dOCiJC0/fUQ1GeYfPVFrb
 gmGHklHbzcHQTJXYs8TqQFkCcMxOtZDnWwL34FNhjCu0HOybk2ty63mM+WF6rsF5pvcKxNt+Ken
 WmOOPjgeO6vOoRu+rKGO6/bZyaLcbJQ8ENe+SqMx1i8cw4oG2mZnq/PLvp1Vls2dNIZ1xLk5vAg
 qXQPu1dzvtcVGNY8XA0Gv9b1M2L4h7No1FCwY/bp4oprn8/fWeIy2WnMCF4hMeG9w5L+GyQjZhI
 S8/JxXvmwlcDAkhgwdPRoNA0OL7/38KJ/qKNVfIApJ7VSB0eJ6nTL/2M1WGQlPfl0DBM/vma4E6
 CDiBVVfwu4fuBqC/NIUG7zeqdNUbojefqJRvGrvd4U/UOyryybTuFLhLaOWMgMbribAvXTD8lTO
 tlbM8Ko41lmRonlYS0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160066

Hello,

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Add MHI PCIe device configuration for Rolling Wireless modules:
>
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
>
> Share one channel, event and controller config for RW135R-GL and RW151
> MBIM SKUs. Keep separate channel and event tables for the SP variant so
> SP-only tuning does not affect other Rolling modules.
>
> Register PCI_DEVICE_SUB on QCOM 0x011a and 0x0309 using
> PCI_VENDOR_ID_ROLLING_WIRELESS: PCI_ANY_ID sub-device where the MHI layou=
t
> matches the MBIM config (same approach as Foxconn T99W696 in this file);
> explicit 1502 before the wildcard for the QMI SP SKU. HP OEM sub-vendor
> 0x103c sub-devices 0x8fb8 and 0x8fb4 use the RW151 MBIM config.
>
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h and use it in the ID
> table.
>
> Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> qcom/sdx75/rolling/.
>
> Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 122 insertions(+)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b636e2c23b4d..36e2b5ef8c18 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,112 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
fcun69_info =3D {
>         .sideband_wake =3D true,
>  };
>
> +static const struct mhi_channel_config mhi_rolling_generic_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),

Have you tested this? I'm asking because devices configured to use
MBIM for the control path are generally expected to expose IP_HW0_MBIM
channels to transport MBIM data frames as well.

Typically, the configurations are either QMI + IP_HW0 (QMAP) or MBIM +
IP_HW0_MBIM.

> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_generic_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info =3D {
> +       .name =3D "rolling-rw135r",
> +       .edl =3D "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> +       .config =3D &modem_rolling_generic_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_generic_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +/* SP (2099:1502): same as generic today; kept separate so SP-only tunin=
g
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_sp_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
> +       .ch_cfg =3D mhi_rolling_rw151_sp_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_rw151_sp_events),
> +       .event_cfg =3D mhi_rolling_rw151_sp_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_sp_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
>  /* Keep the list sorted based on the PID. New VID should be added as the=
 last entry */
>  static const struct pci_device_id mhi_pci_id_table[] =3D {
>         {PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
> @@ -961,6 +1067,9 @@ static const struct pci_device_id mhi_pci_id_table[]=
 =3D {
>         /* Telit FE912C04 (sdx35) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe912c04_inf=
o },
> +       /* Rolling RW135R-GL (sdx35), MBIM SKUs same MHI layout */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw135r_inf=
o },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx35_info },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
> @@ -995,6 +1104,17 @@ static const struct pci_device_id mhi_pci_id_table[=
] =3D {
>         /* Telit FE990B40 (sdx72) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_inf=
o },
> +       /* Rolling RW151 (sdx75), SP variant (QMI); before MBIM wildcard =
*/
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, 0x1502),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_i=
nfo },
> +       /* Rolling RW151 (sdx75), MBIM SKUs same MHI layout */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       /* Rolling RW151 (sdx75), HP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb8),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb4),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx75_info },
>         /* QDU100, x100-DU */
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 63774ae2bf71..e4c5eb9fa3a1 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -2644,6 +2644,8 @@
>  #define PCI_DEVICE_ID_SPACEMIT_K1      0x0001
>  #define PCI_DEVICE_ID_SPACEMIT_K3      0x0002
>
> +#define PCI_VENDOR_ID_ROLLING_WIRELESS 0x2099
> +
>  #define PCI_VENDOR_ID_PICOHEART                0x20fa
>
>  #define PCI_VENDOR_ID_HINT             0x3388
> --
> 2.53.0
>
