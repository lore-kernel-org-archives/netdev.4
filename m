Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985362;
	b=RYQ0q/jHBTXwkPTdMJfaQYKU4EsZrKVps6oDNfunZlUcGpX/gjeuSPdgrwZ40dwBWxls
	 VrrAx3Iz6ePZwzA5DDmVe5JFFag4wU7cbolNibiFnlodOvOhBqD9KFpkFJyhk0xBy7XMk
	 6BeRXXIv4oLh/mydM3MGRpe3kzx5JUKCP5GBUQpxsfbDGWAL7PjPsKspq5vq9VqRPnxy7
	 SYqZvXP/wtNzF3sidadLa/jyHmuQL0NfY6F0SXB0E2hagoW6kFfEaT9X/XeOKyKKx1FEX
	 LHNGVbUgaQKM0fKavDS4CCvX9C2EOZmbwoydl5VMENsu5whyHbmoqk20/LZpgbOHzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
	b=Yt5cMH/sM9nTPIHjuFOBQ5kp13EYxqdJh+Cr7Bd5vfsuC12JpnNxoEPDUhZfvci43tfc
	 wUk258sfXep7WvvkO5FiOrrCL3GaLJMbegVHnqU9C1l9Whq86qck0oWeXYnjR2AT8aeFv
	 96UnfthEQI1IMe2zMqfYMxqMDC8UrTweCwzoiqqcR9FH03sYALu0DAx20WQBOeSVWvh0O
	 bDs18TGsG80XDKj3W6gdhV3hrtLuq8Q+ieoHMnFsIiOx3t9kE5hlRYgc0ISIHZSn+YPg5
	 NP+5DQ4WF2TVWmI+eXpwVITBJboNNdYCrB5merUDjKiREL2YWwisW0NzsoNTR05NCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8qLdSQd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anuvDQAz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC25606A681
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC25606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8qLdSQd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anuvDQAz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGYQ1484056
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=; b=o8qLdSQdV19z6YCV
	zpUg22taLY2MCQysPLSMarqGRCfqJWRByBdVTcq+17dYBoNudzUI5ZA1UWeVMS4D
	F4VNEDWli/dNAGkMV9/hRkkL+DOqw5Mmps1CD/eFcOM/TwaOZJU2KJlMNzNX5JkI
	Qn0OAnRkLSUErxe0yN5LFS9kFwuJrALAzRHyfCH8rvaKq42KtJ1ZiUt0CHo/LJxM
	pvUsFq3BEL80zcymtM6WR82f9FT7RjLJpsMUGYCBwobQcgCMKcwV+ZM3FQEbpP6r
	q4b3B2NJoLj24uBd19UdSvWDYCtr0LSGb8Wow/tqibNtcFIzgZYtvN1fpQG/xqZb
	4cmlLA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgvvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so991261a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985360; x=1797590160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
        b=anuvDQAzCYjjyPViM7PXiZv2rVrk7q5164LbxKt+2SbLYFk55DBtePd2qlz9OS9gNX
         AKGqgGnEnogiP5l0UN3HYT/JDahEEGOLmT+2kxxujHDhiqtdULobBAR3SKw2WACGEp71
         5WDi6Mix9FSnLFLONm4egd7yGzeZGUSmqweF3xgcAJxpXeEQYf4mwzvs0oKrWiTHA3Nw
         g3e2duxDHPJ9zyTycHL1AZB72k6hq9q6wyhMo9eJ8UjnexXQzZYk30/pfXDc/SsGndMo
         XMDbmaIp8+LdratfymTHpikB4UMjA2Y9apEB8nMS+R8WfRrwg3axysaYR14QMLIvrl7Y
         P7iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985360; x=1797590160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnOxLyMvQXajhLL+ngS8H1x8fCkI3PWHMtmDfP+mY4g=;
        b=sSMvDHly3V19TBhhn84EEEmscSQwQDVYN4CWSYXHXBFvHdVoGAJDNFr0H1Sjt6RW/a
         uQ2WLdp1urDe6ClOFuvzHuTPKT7lQDlh3UerS12/YIySZ92m/FOTmvga5gMDIsBDYsnS
         1wsP/CLGnJM6WSRi2N41KXycy9++tpT6cZFITfaozTCEUvHCvBi8zTEusmDhFcGX5Hr1
         7caEnhNDWXTkrJVCFIWrt7MltLTODkpYR5v22qKpbnfFXvFzb/g1dKlcoz9wEroopljM
         hp3zahb9jS3gtLveVrZQGpk3TXB1gu6Whd9IlPIYIRMagB5Q2rDP05VY6Jpd8f/Xgrma
         4WWw==
X-Forwarded-Encrypted: i=1; AL+hErF3O9kGBgO9/WsspXnrDjO2yylCrXPGAQBaoRTK1NOFJUO0C91SBtXqi9YbO4EtspRhcJODqrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLpidF2O7Lpqy832/YpurgXgkwdBNwNu7PHNiN9AkZl+pGK8aW
	NT1HID3MUGLu3Vd6O+Udu65qL68EHmvt6BKAfxijteXeeORPnu7Epqj4TzD93CuA4LN7d+dLgvh
	AXPtIG84utf3nFRLGOTDzhn6oI85A26Exil7ZjOusk06LVR8a5GB0r3KcRuQ=
X-Gm-Gg: AZFdTZfRJNJH/43QhOUcuH4HdzyEsZUgDaovmkp+a7i7qwHOYzzaERWajCvYdBsdw5q
	pHU3IzoNW3sZ9AftCQqEurj925XnBsJOUcNw6A3R76/dbjOlFv4epl3f8yF9xIAWugjwFh3lt/H
	mN0oqEbOTOhoIr1d/w78MVjY3cDpYQEWWp6wwUH925h1ReAGIplyyPp4SG33dfJdtw2wqMtx9Ga
	CrAWrCM/STU+h4M1ocBUnoa1Jd9uMxgFxfL8Ja98G4yUyFbYjyEnsstIIVoMx/gPMeSEC4lFYDx
	JPkVnuIfXNKGl0bYRXxA8OgeB7Kxngjs7u8k9+m/ZpWTsFSpOK1qTDLE7WSgsUvH+0GAIiclvcs
	M//cXN2l7giEmwCEnBZYV43Vt9X1nfrNu8Y9dhdYe6s8F2VdPtVzFMvXpxL5e8A/Bs6Horzu9Ji
	e85CctRjA=
X-Received: by 2002:a17:90b:5348:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b8ba1c5b25mr1902524a91.1.1796985359639;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b8ba1c5b25mr1902496a91.1.1796985359125;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm1466076b3a.3.2026.12.11.02.35.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:58 -0800 (PST)
Message-ID: <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:05:52 +0530
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8Ug5dfMdC8JwCfKtNYulC8sLpx-1uifz
X-Proofpoint-ORIG-GUID: 8Ug5dfMdC8JwCfKtNYulC8sLpx-1uifz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX4J9VV12a4axP
 5n/CqvoHID5UJjJo0Ex5n5oaPIcxRnmH8XYtOMNixByhJJdJkIPBT0W6fqDmJEeUrF1cTgSptJM
 2PLbgw6fPqyCciVcjXUoocUA3h8eayz88fKLguCXr+712NiHcG3vn5AR7AYVJMcrdWaTlFhLwQ9
 yvBKQ9cv/ElNJJ6h0mkyTjPrA7Hgjt71H9cUf6Kzj4/u8rnmgGy6NO7sdxiPFCMCy1x+Etn60NW
 ampFOa+CvH1+MGSNQZ0O/p0ie+yqQyN6ch8ed+zMV0Kaxqniuna356VgbMDEqfUaMvgkRbBAv5o
 iHV0Q0INi4j41MAh5B2Dmm1gA8+PbLy791ORJFy6rl6z8hfSVUtxzKERgJru2spI6gLeZ1PwMEa
 2kSzB702lu1ifWB/5429zcwxqYbif5/GLZ2p6xjm0vKG/WvLhyhbBN4aHQXqhKUmhzyFfCGI99v
 2BxLfc2Gmxt9D+AxXng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX9hcKIJ+1cvlg
 Vp7/nE6oZUxGzMqUlKyeVlXgZQnpas9ggMAKDeyskwl4kOueP2e6nKpbivufnD9NKxeHXaMM1kY
 u/O82YHGgmq9Utyzk3UzyQ90qfcbu4A=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd211 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=CsBGyMJPVU6AzPlr6FQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042


On 04-12-2026 12:52 am, Loic Poulain wrote:
> Hi Vishnu,
>
> On Thu, Dec 3, 2026 at 5:11 PM Vishnu Santhosh
> <vishnu.santhosh@oss.qualcomm.com> wrote:
>> Newer modem firmware can use QMAP to carry several data connections over
>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
>> bit 1 is set in the signal byte of the OPEN command it receives. The
>> driver always sends 0, so QMAP stays disabled.
>>
>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>> Remember the bit for each channel and set it in the OPEN command sent to
>> the modem. The modem always opens a channel before its network interface
>> is created, so the bit is known by the time ndo_open() sends the OPEN
>> command. Firmware that does not set the bit is not affected.
> How the user side knows it has to use QMAP/RMNET vs using the
> interface as raw IP.

Checked with our ModemManager team on how this is handled in userspace:
ModemManager selects between QMAP and Raw-IP based on the multiplex
property in MMSimpleConnectProperties [1] (for example,
mmcli -m any --simple-connect="apn=<apn>,multiplex=required", or via the
driver default in ModemManager).

When multiplexing is enabled, ModemManager configures QMAP on the modem
via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
but does not switch the channel away from Raw-IP on its own.

[1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-glib/MMSimpleConnectProperties.html

Thanks,
Vishnu

>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>   1 file changed, 11 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> @@ -32,6 +32,9 @@
>>   #define BAM_DMUX_HDR_MAGIC             0x33fc
>>   #define BAM_DMUX_LEN_FROM_DMA          0xffff
>>
>> +/* Signal bits in OPEN commands */
>> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
> It would be good to make the name reflect the field this bit belongs to.
> Perhaps BAM_DMUX_OPEN_SIG_QMAP

Agreed on including SIG in the name. As Stephan pointed out on this
patch, bit 1 of the signal field is the dynamic MTU bit
(DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
using QMAP and 0xffff-length packets. I will rename the macro to
BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
MTU support is added in the future. Does that look fine to you?

Thanks,
Vishnu

>
>> +
>>   #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>>   #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>>
>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>          struct work_struct tx_wakeup_work;
>>
>>          DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>>          struct work_struct register_netdev_work;
>>          struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>   };
>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>          hdr->magic = BAM_DMUX_HDR_MAGIC;
>>          hdr->cmd = cmd;
>>          hdr->ch = bndev->ch;
>> +       if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>> +               hdr->signal = BAM_DMUX_OPEN_QMAP;
>>
>>          skb_dma = bam_dmux_tx_queue(dmux, skb);
>>          if (!skb_dma) {
>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>   {
>>          struct net_device *netdev = dmux->netdevs[hdr->ch];
>>
>> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>> +               hdr->signal);
>>
>>          if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>                  dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>                  return;
>>          }
>>
>> +       /* Use QMAP on our side of the channel only if the remote supports it */
>> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
>> +
>>          if (netdev) {
>>                  netif_device_attach(netdev);
>>          } else {
>>
>> --
>> 2.34.1
>>
