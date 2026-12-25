Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182869;
	b=Pu+qBVfp3qxMwo8MbHepK8103mbzlc2eUtprwH4uGtcDuHKKcs4DOJyaQlbrDvz9wLqX
	 Uz+r6Iv614RiRhKNo8aQGBpJ3cGK0IAcCNUac0Z6qClT1d64+aN7QOFFFEvP25PYcMi6y
	 p6hdXZkq/eCpvi5O9twBcWO1x+J063qYFtFIP/Cr/nF9fuQLwT5rt1Lbw67E2txVjXO7W
	 YPUj8bdtdTgN+pvPhttT5HG23OQXU5Glbwm3MMU1qMWI1m6Oc+JfUlFmHz1cZZjVIDDw1
	 CCbtwDUck+vG7q8jbqrtgrDSR/GRFAq031Ga6paySK3F2Go1IKA26axnyTy5f3Xu74Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182869;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:CC:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EpUgNJB/RjIza9mHGKqESSn8pVwvAghIbuzMns7hBnI=;
	b=H+5up/rwa3/MeCgsoNuawzulGlvky+C2JdHOwN5wIHlBJDCHRYprRf34YjlBeNYYlIKw
	 eJijqcY7QhVWfTusFsvLfolE4lIbKephO71HnX/6nhIcgrGzdw8jttYsppqL5WfcDpNKT
	 O1uFtHAyeBnJKjh+/ru3hOp+TFagOoP9x1cfEkna3IM15KV9nYUnCvBQzvugo4xR3WkaR
	 OJmy38i+eB/+ly5bOZWT1jk2PzDqmAUGlkeGmMzZbKexVRdhlvHDjRJNaapgGebTWCpVg
	 b2vOKKoeD/kixa0oLFEaJg+iIbH//qvo6pya1h4ya/6ZcJhIV4CBfkm0MnOD9fR7PlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="XaLYT5/4";
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71B8606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XaLYT5/4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=EpUgNJB/RjIza9mHGKqESSn8pVwvAghIbuzMns7hBnI=;
	b=XaLYT5/4rQTh69KCgCV7Tq3g+pE3ZYKxejYL2V/R2ddfD4eTMq9Khbl5TFbKfUXOmJEL3RXeN
	psaD0uu8bmFrlWoW022PKpVFfmJPYegHNDktfh+d7E+9bp102hl7KJD6oM++NjOgSEVhEVHvj3L
	80V2Eeq1vRKe2wwHTVEkgeE=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jwcPp46jJz1T4K0;
	Fri, 25 Dec 2026 15:12:46 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 2EDE740538;
	Fri, 25 Dec 2026 15:14:19 +0800 (CST)
Received: from [10.67.121.233] (10.67.121.233) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 25 Dec 2026 15:14:18 +0800
Message-ID: <d94b9876-ff23-4f3a-8b85-a90f067b10fd@huawei.com>
Date: Fri, 25 Dec 2026 15:14:18 +0800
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
CC: <shaojijie@huawei.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: hns3: fix double free of skb when padding a
 tunnel frame fails
To: <weidongw@illinois.edu>, Jian Shen <shenjian15@huawei.com>
References: <20261223-kbug-l3936-v1-1-93254c5ca4e1@illinois.edu>
From: Jijie Shao <shaojijie@huawei.com>
In-Reply-To: <20261223-kbug-l3936-v1-1-93254c5ca4e1@illinois.edu>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo500018.china.huawei.com (7.202.195.199)


on 2026/12/24 2:15, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>
> hns3_set_l4_csum_length() pads short frames with skb_put_padto(), which
> frees the skb on failure. The error is returned up to
> hns3_nic_net_xmit(), which frees the skb again. Use __skb_put_padto()
> with free_on_error set to false.

Thanks,
Reviewed-by: Jijie Shao <shaojijie@huawei.com>

>
> Found by a static analysis tool.
>
> Fixes: d18e81183b1c ("net: hns3: pad the short tunnel frame before sending to hardware")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>    drivers/net/ethernet/hisilicon/hns3/hns3_enet.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   drivers/net/ethernet/hisilicon/hns3/hns3_enet.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> index d9583fa0d102..74711a922e3b 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3_enet.c
> @@ -1430,7 +1430,8 @@ static int hns3_set_l4_csum_length(struct sk_buff *skb, union l4_hdr_info l4,
>   		break;
>   	case IPPROTO_UDP:
>   		if (hns3_tunnel_csum_bug(skb)) {
> -			int ret = skb_put_padto(skb, HNS3_MIN_TUN_PKT_LEN);
> +			int ret = __skb_put_padto(skb, HNS3_MIN_TUN_PKT_LEN,
> +						  false);
>   
>   			return ret ? ret : skb_checksum_help(skb);
>   		}
>
> ---
> base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
> change-id: 20261223-kbug-l3936-b040f2f06ba0
>
> Best regards,
> --
> Weidong Wang <weidongw@illinois.edu>
