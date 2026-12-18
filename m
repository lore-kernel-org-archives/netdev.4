Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584114;
	b=Z1YcdXkm3SZSVFvLRHvBY0lq31J+Pm4hv/K2E45kLKXKFXTTtnMHF8wXBUVLXOpoQi1P
	 +WClrbnuVonHJxCzb7ZX0627AgrGEoI/WZoGWvQlTGt9VAtO80B4MJSMGoisuCwuskNyZ
	 B/+4hps0CAAH+HoFRNwZ9vxmSb6XNnYx9ODtgFeOwgN8ro88B++LInX+LMRnNhHuN7I4h
	 wc5MFo/loeXob3iOC2QY1lgNxBVoqYvWjg74fr2DyomWCBTFWlCxLqBL7D+/Bo6Mvww8k
	 V6NqTrTIZKOp7Sh/pVLN9VviTZjDScHqbf9bRTXSginoGAB/Zq/qNXv+W+JZIhe654g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
	b=TW5NShSMWT65fxJTalpBDR29nb0PdujrjP9lkw+532nfuVxdJ9zJo3CwYbJlp8I1gURk
	 ta5kV4bvnoqWR7iZgLM+acYm5/GD13tR3gCILFQeJWPvrJAMViHL5xk2oVHthdH4xe7sl
	 HnZncup1DHY2LRp/SEGK9ppM7NbvuYlOdRy85gLlB0PmflzpeMAlRvEIzlj8yRFXeuAZL
	 fS9CYGP4VLuRNZ5H1O3Q94PrSksHUNz1+DIncTi7uv9smTnP7XCkT5O/6I1ZZ7lRN+GU4
	 rDl+EwwjatOsFDktLurYbFvsZEWFJh5FSJNWO5jjcQhN4VjqHnB8LrYUF4Qk8m6J2rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js+YjEX6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32845606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32845606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js+YjEX6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4Tg3189002
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=; b=ZEWf34xy3YyVJbMZ
	5600mAzBz67uJWpi9LfKbgpgOhVbJkEO82gXqSOMRXkzBblvOAiWWJRZ1OsBCjsh
	hxUvhBFyfE92a8iC0sbyDso5ujJ9mYf3aRI20gU71FDTdKN7WlSnAmdkzZu97CJ4
	9RoFTT5pqgq1DEOOZnVzS8fRJBBTRiZuXfCdhgCC4RfiG8yeADy64cpg8XZajrjk
	FSg9VLzOA1PeljnSa+s9vNaIYqmNyYxoT5Biw48JL6n0HMYAVuj9YtzVigSQbbsr
	6vX0mIz+Z4cp2zli6GEFbLtjliJZtj46yOklBEQBL4Yc0+b/SuOH5vRm4nrn692u
	U9A5KA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313cmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so549331385a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797584112; cv=none;
        d=google.com; s=arc-20260327;
        b=rBOG53f5vLwPwFIVwD+2J0fIKX67y433ZU9gtWXqzPMI25BBbFCKIgs4cSciQ6REkf
         8IZbtfUDcPns/hWFjoHDF6PA1oak0SCewEJ9qNl8aOPFpQLM6xGn31OcxTTB2lVxyTbu
         V5CaBte0Cqiy79MY+ozcIVRN535tPvV3zVGWgOT0Yu7KwnfHJffOfv5HG4FfxoLLk3YW
         28+XOQDPLGqTSNiztT/xVkv3HxSFzNCIGyGhKwNnVaDWlggBq6vTvQYkrMdu81u8C4Ba
         7XouK2UdSfM0VudALPaK6O51CKbcAGotLymDszgamejDUtlhV1TIeF4wCbAeeKzMIa6j
         2VDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        fh=xdEo2eT7Bdoe/g97fFabgzfhkL8IRLpPtwcyYNQCvcg=;
        b=nT1lpClm4FG1shNB34LI4IimGMcIetL45aCtUbEgnwqAcK/RhBCpQ6bSDU7z/0Hqq/
         1MfH3ZgnNM4fB2F7jrKzcAi+MsBeb9RPghO3/LyMearkJHmC4pJ1Q59EArK433kdQCNq
         MqD+Qy++GVxWrbhTq8EXsaP/rS+tsgNg5ArtMvdgXb6nc2YdYPl65C/Klz8cUvuN3rK9
         2hFN+gNxPmLRREXfF/YgtfU9PuPHb4tpCTMJ8nbmckHPEW2R5ZwLSWjyCn2eV4bU34KF
         JPuk5sdxRSHBWATj7ii7N7ZnwrImjkoF7X6b0leudOAdTra2pJqZacElC9e/9RHgLUmN
         lDPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584112; x=1798188912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=Js+YjEX6aSEY68dFv1xfIokdjCWqoNjU9bwMYt+a54NsmMmXaKdyAWPWdAMJSnW7tL
         jAcNBzrnSV+g/yCjU+/uS3PNYKcKV6myEm7AhQP1EOWaNnqo14beRIxy3e+IPXGnFNf5
         LziPvuq/i0JpUTkfFhYfiFUbKXsHXjZGnJpS+Ovx8IVaWcGnwKYAC3cypl0u/zFmmc6x
         sK5XB/1OvOQSEOnsmQAAEcVnTZSQuJI/TMo/3cfRDFG5TClF3+yAmkpk3MSPdSsqE4v2
         mOyL91a0qKDTP57yLnJvxTMwIhQVCHn/1EhJoImYjWogYd+OmFYpKikPLYWV79hm8ZJo
         h0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584112; x=1798188912;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=IlqbYZFIGyavlPdR+108DvthzgiMf3VeZgBtrWfo076YnGrraS/lckmxDVve9WFg6e
         meFj5ad0JTq0Ei+7yC4tVxZxjLQg/A3juS49zqwjWv0JdOuRbhjEZieKiaFcau68SXpM
         lghRkUAeLTIJkF+OvibjZfsc5OkM3WV4j42stjDp1mMK6nnljobLSdXrthXRRhLrHFU+
         MCx0v4EY1K8WO2XVJyWpmz9NA3vsWbWaQT/LjTlz/moXH4uW5nsLES4YObjkae/rGssA
         TpIwjm57E5KQUNrY2CIUgeM4RM9tX6xvxLwnyZqFz7ZjMf/Fi1tYUkvWpgWblQknwVEn
         gRUg==
X-Forwarded-Encrypted: i=1; AL+hErEIGNv7F6zz/Ihla8XEGtgfFONWgvt036iGPkxhLAldxRqr0eqxfPXWeRkIMEG6Lz7P73UbomE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR06o/oBO7N2Ikt9OKgeW9tUc32o2lnQlB9UJKcl8vXaQh7s73
	u6yScaxEey4NAu/lyPixyNHHAw0ppjbAg65C0FK5cRqBBlKfAqygZUml6wX4qnDRWZDxGPb+N9G
	nFp9KfJOk/mkPDsM3EG0pXp0of3qJndJncTdskEYmp01mhaqFwzuf35CIaxCbaX1y72nG2ntnoY
	F/mD3B4dKAnc22QSR3ARxbezSRjDPBmZ3juw==
X-Gm-Gg: AZFdTZcsUXqEc/Z2A3P3JeowbABnTBWDJ2GhlGHzq5aEPLlN3sGB/3PjEDKtlmlv8v/
	uMPvSTONziDn81Ep6boTtim35hhKAigE7UBUSzppzTG3i0lJHufYuTj9kV2pnpcqraUbe+aX/na
	KyBHv+Ol1M6upq+GG/g9KN4wzNit4rm1ZRe2qrIT7Yxknzw7GjcX/zGTjsBOKZ8pwuP9+jRe/wq
	ri5Ulg6imocP2Nb8QDOM9mxNDrNzaEIGDDEgIS1QdJHoVakOUpsv2IYK80evxMXBZdzwV4RLvhT
	8gzzACTnDOzQxhysCHE2myQFgwXJQ/jBty6wrNU=
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id af79cd13be357-94f142062c8mr869651485a.81.1797584111430;
        Fri, 18 Dec 2026 00:55:11 -0800 (PST)
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id
 af79cd13be357-94f142062c8mr869648785a.81.1797584110995; Fri, 18 Dec 2026
 00:55:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218013857.65431-1-guomin16600@163.com>
In-Reply-To: <20261218013857.65431-1-guomin16600@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:54:59 +0100
X-Gm-Features: Aa3M54qIvTgldOSFrg0WNBBth56jEE4FKFVvs8hSR1BfpG_Gm7Ax1Gkflx4qkIg
Message-ID: <CAFEp6-3cdWg_YK2bYYW_o6RXHqYwUWwms_h+LHEpo8KwJq6wJw@mail.gmail.com>
Subject: Re: [PATCH] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
To: XinCheng Wang <guomin16600@163.com>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX4l5ui3HR9x3F
 WvAsos+fJUnRqyUew79k2ESuaVSi6zV9WHXhu+y0OOYVttAGbACupRXxSe9HYOvDvTU54YHb+Og
 z8dxzNii3IMs3DK4LsjX+oltfY65lT0=
X-Proofpoint-GUID: -awawOm3V7jTdaHvuuzYBe9tg25RENmW
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24f4f1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=Byx-y9mGAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bnkzCV7JIXeX833MFYYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX12UBBmVuM0X6
 bYxOKsawjsey6/FZ0IdDrY2gdUrzzBxm2ejQRyQnm/owpCGULGLyH+xtRYbnGdqL7mh1A+ICL1n
 u51AvtaiqUJgK8G/zfzBLAzbYf7+IoGKtEQwEbDLMGXtz92SMcoGuVQvgPDPE00PJ9qg5Hcu7jq
 JroECFyvpecvpjLiKMDIqz2o5p3/a1yO02TKzLcx3yXbtiPsyNUH/D3CPJdTkGU12rYxhug9lp6
 gXL6Pqv55vN7X24PgBLiuF4Ph3JZjjf4/xKLkoRMZH0gGBvyKi9jkq2vX1fp/l9KpyeJ9y5Z3Br
 H5uE8TzJ95Yu5hwJL4KLi9hRAV5U3NAT7uQkFyTUjHGYvwUubpxSt7bfTccUeuCnuYf6Gi522NQ
 ifU2VQECIysBC6y/fBO4S/sznqsBdWgeublQYxVx5psEzGuAE3Mq7zXFPz17JIwDBIPQxwrE7do
 IN+xMljk9lMLo+MHglA==
X-Proofpoint-ORIG-GUID: -awawOm3V7jTdaHvuuzYBe9tg25RENmW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035

On Fri, Dec 18, 2026 at 2:40=E2=80=AFAM XinCheng Wang <guomin16600@163.com>=
 wrote:
>
> QEMU Q35 fuzzing triggered a fault in fsm_state_notify() during modem
> shutdown. If the PRE_STOP wait times out, t7xx_md_exit() can unregister
> the CCMNI notifier while the FSM thread drops notifier_lock to run its
> callback. The next iteration then follows the poisoned next pointer.
>
> Hold a mutex across the list walk and callbacks so unregister waits
> for both to finish. All callers run in task context and the CCMNI
> callback can sleep without modifying the notifier list. Codex helped
> analyze the logs and draft the fix. Testing was limited to x86-64
> driver builds with W=3D1.
>
> Fixes: 13e920d93e37 ("net: wwan: t7xx: Add core components")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <guomin16600@163.com>

I think the commit message buries the actual issue. I'd suggest
stating the problem upfront: The FSM notifier callback is invoked
outside the notifier lock, allowing concurrent unregistration,
possibly leading to a UAF. You can then mention the issue has been
reproduced with QEMU Q35 fuzzing, etc...

That being said, the content looks good to me:
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wwan/t7xx/t7xx_state_monitor.c | 20 +++++++-------------
>  drivers/net/wwan/t7xx/t7xx_state_monitor.h |  3 ++-
>  2 files changed, 9 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.c
> index 091d7cabd630f2b4607ceefb8fb43a2b0e29bd78..7c1dbd0db136f29ae120f4509=
e8d69eb7f0316c4 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> @@ -57,42 +57,36 @@
>  void t7xx_fsm_notifier_register(struct t7xx_modem *md, struct t7xx_fsm_n=
otifier *notifier)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_add_tail(&notifier->entry, &ctl->notifier_list);
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_notifier_unregister(struct t7xx_modem *md, struct t7xx_fsm=
_notifier *notifier)
>  {
>         struct t7xx_fsm_notifier *notifier_cur, *notifier_next;
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry_safe(notifier_cur, notifier_next, &ctl->notif=
ier_list, entry) {
>                 if (notifier_cur =3D=3D notifier)
>                         list_del(&notifier->entry);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  static void fsm_state_notify(struct t7xx_modem *md, enum md_state state)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
>         struct t7xx_fsm_notifier *notifier;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry(notifier, &ctl->notifier_list, entry) {
> -               spin_unlock_irqrestore(&ctl->notifier_lock, flags);
>                 if (notifier->notifier_fn)
>                         notifier->notifier_fn(state, notifier->data);
> -
> -               spin_lock_irqsave(&ctl->notifier_lock, flags);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_broadcast_state(struct t7xx_fsm_ctl *ctl, enum md_state st=
ate)
> @@ -629,7 +623,7 @@ int t7xx_fsm_init(struct t7xx_modem *md)
>         spin_lock_init(&ctl->event_lock);
>         spin_lock_init(&ctl->command_lock);
>         ctl->exp_flg =3D false;
> -       spin_lock_init(&ctl->notifier_lock);
> +       mutex_init(&ctl->notifier_lock);
>
>         ctl->fsm_thread =3D kthread_run(fsm_main_thread, ctl, "t7xx_fsm")=
;
>         return PTR_ERR_OR_ZERO(ctl->fsm_thread);
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.h b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.h
> index 6e0601bb752e51cdfc348e443a91c338964ccb0b..60480e168f5d7d30d4ffd83b4=
8f283b91f7446ea 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> @@ -18,6 +18,7 @@
>  #define __T7XX_MONITOR_H__
>
>  #include <linux/bits.h>
> +#include <linux/mutex.h>
>  #include <linux/sched.h>
>  #include <linux/spinlock.h>
>  #include <linux/types.h>
> @@ -94,7 +95,7 @@ struct t7xx_fsm_ctl {
>         spinlock_t              command_lock;           /* Protects comma=
nd queue */
>         struct task_struct      *fsm_thread;
>         bool                    exp_flg;
> -       spinlock_t              notifier_lock;          /* Protects notif=
ier list */
> +       struct mutex            notifier_lock;          /* Protects list =
and callbacks */
>         struct list_head        notifier_list;
>         u32                     status;                 /* Device boot st=
age */
>  };
> --
> 2.34.1
>
