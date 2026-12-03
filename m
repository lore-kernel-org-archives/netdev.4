Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=TfKjg+J8NsEm+XnSYSwjqmuz61B1EQWwzxog1ZGNdx0NQSttc3qJ90gGSfdPdvgojPn9
	 UHsbrUTNg1S2psYWQh94AIv53bJ1OjB/bcdeODJgLyFeesJ23YM6S7N7+3Wt+JIdYLbmi
	 hgM8xxEiqPdQScMSpBbZypXyLvwvbkp765d7VvQx2sNgJbNC8HXoH3wA4DWGvN7LliFEF
	 XWbxMeeu/gTd6dizZK+HrR45eWFUZd97JKyApHlGccaLUBRNPid9+N9J4IhVzkK1rCX4M
	 06o5KYFVPAmBWLS74HDoSoaZu3QzYplNWWDhfhvfWjQDDKl/r+5C9Qj+aNDpf3dp/Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=edk0b0h/1l/yEkFQhNc2XinRu6ol/EmT4rSIJ3/n/E3L4qoMb8KDyhrdHEMlJGT6Lg7j
	 jqmoCRcczTNMXwyNMf9BA0CJMnNcVKGcdNTc0gkoKm0hXgp3Z4rQ+XxCe8HCv0mmCXU3o
	 0J1XRWzVKOnQ5RdWNXCSI3eaovd5qYNGEVe+4XZJ9ZqtALtshsTU9mhu07RshF4xEsk0S
	 3+TI9fqCHL3bYQVAS7QjFJx42Ndu3EB1nkOVhYqI2LWEFXsS1inVftClhLV3vm32Uv//5
	 jpPfk5enI+dqGzNpRCVUwf8YHH6pR13O2t0+TjsdGj2Ncn90XqgyYTPcYZGrGljUstg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A766606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A766606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B354V4F2611449
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78cvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b502255651so222367727b3.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=J/OBf6QbZhh+1Tv2igZZkoPcuQob0qoY4nZNhnIqOHG2ugG0w5zI+9tDPc57pkPRrt
         QgM1FPVcDv3AEeM7TgASyHhaxBTMopvsfrayckfYxZTjc+QDMjOGG9krQigna14efsnt
         h10rIIy7iZ2yuNqK9Xg7JDp83BUCqKI2zLE6JicrTGQH3pPNMgtYXj6YA7OuNGj2U1Du
         ipSV/vaD4icfOG4lgJze6E9F8b/AhOkHgYVtlzKvJZZvwE/4onDKR7q75LprzMKTx1bf
         mWLmQ7wuCCA9yKYbKWGx79y6TgmoNrJoa4y0G499SYlE3t+mLwTcE6hdFQ/4JuzU/QYj
         lDnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=AXpVhW30KfjKNL3Tq0HxT0xdtBojlZwVRWNuFbYfxjM=;
        b=hML2+oKVgn+UQOVYIv0xXmHcBL/PB+k9PKBN+v1JF4jkyvGRS5YslUpEGANCDXiKtG
         cJtEDhjr2wRtwbPW7O/t3qNYSme7RaiLxDRTsqXidxhjPVRkXn3XXfeRLwj0AyJn/7Gn
         xDJ8f8Um4buIICVtdynib8V9Y8XvgX1ysi/MTFhRif+GPkXkPXA0RhGvxUKu1N1b6tSh
         4jxV1SKRQbL8tQWKHWp+VplsnU30d4mfemwyQZkYKpb5gxMUzT5M8sveciSQUIjaRXma
         REUsxORWCDGOD5bRjc1VJdooLx+jSTDdVwmvgUuyXXpEF+7//9+07uP8TVPEUbIaACH/
         T8Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=QZ62BbrZKMeBGyXfU4Em5QVwQUn2ZQQ23d7UKd5oB4rANmsOeAM4aeITlgRL4v5Jim
         0Pcvcsh/Trhh1ZOATTzNxsho3f6Li0cCg7X8dJ2WBe8xHHLdNpdozqnmcMVGL1/RbscO
         ZR/DFGQ/iGJj1dwbWOm7U++0OLn/4H7R6sbXHknsaoepQSzMz1rsZWjx2fVwJ735aefx
         /lJSsRTv8KOXtJGVTgx2vc/toUPATkhzZQ7idpp3r6Ygm1u5SusZxjvM1UGuahjwAHU3
         HxJXVs/SNYU1GA1fI0j8xG0odDl7GtSTH9TvdtY8vcxM4hTJ+aeQs27MtDVETQ/A12wt
         n5rg==
X-Forwarded-Encrypted: i=1; AL+hErHWU98r7h71foWmr1pZuR+zvZOyZ8nxOp1V6jtmiE2ZO0lHMRh55nZkWNgtNc9GnZN3MaUM6d8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/imOW4meXZdIZ0IYiSWsM4U7xCdINax2EKhQaCs/in3tlyooy
	hsUquyEvRR0zNII2jv5EInyNZD/GmUOiQxd+gZS6O10OGrmlr0/ylcpG5a9OCt438v9M2YD3czp
	LeN3TWvGCSCUCtzgM+viiNcJt52j09BkP5fdLS1Qnjt1GT2DAbAmby69vCXiKc5ttaplDipMFZz
	+5c3sTTW2wNyK4cGo8Md+mnZDBibPLDUg5uw==
X-Gm-Gg: AZFdTZfTpBs3WVuX6aKrZPv8lnQ9ooDG0aKefrI2d7KrQOIlcXdQ0MK1NoQ2uil5Od4
	Kgt4f3AmAf2gqH0NSg0f6nmDff47GZzokwEotM8VLumxqJUNljh2FwFZjYl/oNbXMztk+Kt6QW4
	gktfyoqjRW62nGIvC+6wqbBhqKNZTsk9M/rLBZCf0/Dv3PzVDEXE0+cIUi/Q==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062418d50.156.1796280266855;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX/kBYN28+C+ZH
 Nymn9wrqdvDpn7dFANm9ewAY57kfiu3/XKdNBQsYHkY8SWG8Q8rcBJYG9kyhKQwyNuY5CIWnPiO
 vZOQ/Gv0eW7fS7dxv8HYRXJcAYUOZTbAds2ujsx4kUJLbmOCjN805cWvuGaf+1rLw02nfSyCHvr
 2ZVXmgBqIy8wNP6DdM5UXRsJ9uLAaDe8aHNZjq5eIrmOni621f1+P04+wUrZVKA0zH+yZzDe5rB
 aLhgzj4yAO5USV08lkCcKUfLW0uArQtDBr1ioGhSS3di0dO6OPh5OQZr8UQVtlkn0/D8sDCeHSq
 oXoT2dfUGBKmx0g42N7pOZaNlvTue8N5YBujWrddpzyqA/G9RvmmZbOQO7u9jVqMyW3WDL2C/gP
 B9SKs7I5fd5Wjca534+lXHVpNVjB+eMP/tu23PKrBe65qf/tVNGJy1y0QaKxjw/LKYoAbpeoab8
 6q4D5b5Hl0uKG7CMZCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX+bjmIuP+mGzU
 3Hv2Gjr69LumU66Mucn07VVjPQp/3DMpPQ52SYaoPCCDmNz94VreOI5GUhQHiAcqJ+cP0UjXQuj
 YhM/FrGJ5YVpX2mrGQUFZKGMCWB1Jnw=
X-Proofpoint-ORIG-GUID: M8gXdJchu04kJZ8TjtwyGYkVzgG5_xsZ
X-Proofpoint-GUID: M8gXdJchu04kJZ8TjtwyGYkVzgG5_xsZ
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
