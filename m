Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488895;
	b=AjhrHpPCZ+IXAgUZXko5QgusMEZ2KgM3QYxbmpJrK0V1xNybLa/6AWPQ49kd9awpInTX
	 6Qj+/laZTgKm+oDDP1+7smncYygGhdK07vEtl34R07J8RlSSveVE7WBKmpAgyvGo//6M0
	 kpTeevBIH1xCyxq609/FIgxdm8morqIJ06Rt4j3asl5oYWDzC45whyhyahdEfNNneA9Un
	 yXh2DuK6QlvCtoTCqsrr+w/bfateUzK0gajFS2hjbNnM2/fXFZd/yBLTIVZh1vlVwPMLL
	 ibmfqtldeXYikloIYs27UFt48+MkvY6djqthbNvuWafYdUc7/QqFBo3SW9/QM6SaKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
	b=QWX/luF9lISXpDEQjCrm6EsRom+X/R60GP79JykglbODvUB25FmD+eh6Z6d0K3WFx7Ic
	 z49gWfCCBGE4HKthjSJOMfXe7YvvdaZIl+03HcwtkeG9pzdlU3baEtWh5liHaOWHaCqbg
	 i9WOkI2sLDdmkm077RQjnokhzG0A5oApusoxdeoAaUJpBqJ/92K8JhACr2S785/gA/oUY
	 ETel/iMK6hQ63J78fO0NHH//VhVJbFZnWqxE4ADy32q7htqgmyyQ1RvqnpnnP+4h9D4up
	 H+L5LHcCoulfUUPxRLAqNstUZtWFxcBqlOcdGdto1wIUUZHPQZ3+2lKmnUqkBFPOtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mX7x4Q6S;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E13C606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E13C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mX7x4Q6S
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so8721461eec.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488894; x=1799093694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=mX7x4Q6SVN7aoP5cv4ulnvV2n5SKuktbMQQ4qavh5a0Jily0pWcr2SyIhIVNhbbdFU
         /iR+slAtx6/nxnvGS1zv4nsUUZ2BbyihpQX0Y5xo0hNGGk1ZfP36i6Mc5vmghOjlpKcn
         /rLMTSkjziU/BUuMxJmyzUpJwDRPjKLgXfolI2MtFhXHLZVhYfFVQfywVm5tAz6bGmpn
         oHTA9qKSMamMQvrAYGOoYPYPLALCQ9Ol+v11y2wsI0iVYtwEnSN6moHhLfwsHnKipm2o
         2p59n42UuW0xGSrIaugUmJl+ThTIIS5YViV95WKQwsK10zJSaG5RbdKaGMfL3v2YTJ9V
         EPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488894; x=1799093694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=MhCyNCwOctyv1hK73OW0zO4sHs/5NGord7TaFKQmCvF9W0LQWfxTIs+cnIApUGQEUE
         8k2dLZd7Hkgrse3MVIp0llzoQKB7HP6iiW7RtOjmJnlcaSh2/tJ/H4qCk8RcYz3yvzTz
         7oXUY0Ltmy0lH3hnpVIK0npH95Xp3SPjqtVKA2qLHHEZBFlWVTtAheae2O6EYFKtTMBW
         yUuERTQINzZ0pSHnMfOEwSBg9oAIW1GrQHUD36qWwfvaPu1DlztZpUgAHeOqeaQit4Ub
         6l0mFeuyh2/h0VFe5xgCu2qffycG/u21s3xCGvVDwas0R3hSWOejq514HDryHm7X6jCm
         7LAQ==
X-Forwarded-Encrypted: i=1; AL+hErFwhaU6U2mUhbIWctFz/75Y4WVNajilDKD8WIIppM+ucVGU1JKvQ23FQqWHwc9k1X0oAckhrRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ3+4MjFBU8swEhYrOcnR4sgbPtdhGQOGQwWEYZvtsN7QkihOQ
	8+80nAPnsKr2ZrtoZ/2tUMwRO2qNew9/eT4ygEOochRhJmkQX/2eyYu2
X-Gm-Gg: AZFdTZdWD16HPheX0wp7vmZ3c/4lgIuYvpu+4XNGCu6+8U+A3XXgzbw3oqcDfpYwzoA
	9cZ/p9y1b0DJEqhQEohklyWqX02e4eQTEoMvVKE5vg5GvzgQzwPHuGyTXv0hsFvrig8udDfycZg
	3c+7SYMKy37qu8syJbgXPQegmitqGsPtvAPdcbqiECD2wWjPZk5Bm3rndt25yQ+XkeRGpqczs4t
	RH/VNbGIiQJcxlnCESN+QTXOFEkrdbePe4kZ4CL1rPmsaGXS5eqoOKNWTXzBnVhS5vFYFEJqsk+
	H9IS8ig3CeF22ME0cVZLd7EdszJeTZWLhSoYm3BT+XhCcWvNfGS4yux3Ntl9e+D+mr9fcZWBzo/
	FjMztPMSG3DK2WJD52RbLmWilo8mtewAgvaiskhR08B1oYNLCMUQlKijZc/Ow1mbhe28LFuchJx
	jrheD3hbPERcqZt5cznr/cRkk2GjxQcbuA3U91vU/kD1trXPyMCMphMhgsmMaqqe4ZQ9HDlNlQo
	XV5nuFFzKpmolvNlrmGgPvl9fJ+KDwldmtOWz4I6M3z4FAwWyKs+ExHAC5Oc6fw7O/usi8GlMY3
	+rpmy+0omoxL5XqBDxcXwE6Y2ZC9QNM94yw4a9nh8zC3eY8bFKAPX9OqpELNTkbFbR6DLS0T5PT
	369+SxD/qMBCB
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr30645751eec.4.1798488894085;
        Mon, 28 Dec 2026 12:14:54 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:3632])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm66011424eec.0.2026.12.28.12.14.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:14:53 -0800 (PST)
Message-ID: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Date: Mon, 28 Dec 2026 12:14:52 -0800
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
Subject: Re: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
> receive_small_xdp() passes the full buffer length as frame_sz, but
> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
> the packet into the skb_shared_info area and build_skb() then panics in
> skb_over_panic().
> 
> Subtract the offset from frame_sz.
> 
> Found by Sashiko. Reproduced in QEMU with a program
> that grows the tail: the guest panics without this patch and passes
> traffic with it.
> 
> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>   drivers/net/virtio_net.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c315963..2b58b7e4f059 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
>   		page = xdp_page;
>   	}
>   
> -	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
> +	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
> +		      &rq->xdp_rxq);
>   	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>   			 xdp_headroom, len, true);
>   
The bug looks real and the change should fix the issue.

I was wondering if instead of subtracting the offset from buflen, can we 
update hard_start in xdp_prepare_buff() just like we are doing in the 
merge path virtnet_build_xdp_buff_mrg()?
Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

