Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566784;
	b=UvtKh5CeO/fIdDUOHUSf4oW1yNZXiJx35ZHU+AlTkGg5rwewZNWkCD70nb03WdpGeuwC
	 6qPrk03RXKphKEroHUKFRgEc/QKXSxh39v5KqV/pxaiCjyDpaLxklLYuO9Z2b1fPl+KF4
	 GysFFcctJfVm0f79Uy6MNQGXt5SvVazi0OFSO7Y11fzw5zrWi8crfA4y5CJz+L3Zjw8ke
	 ipOvF5ch1ahubFJAcWaFTOsELjGKqMYnxDZFI+vzkgfLa2nNFCWK7DOk95crhmhP+v9GK
	 +GtwhJD93u4aQ1MkziaNOwxEaGuRo8WAAvXAZf+PJYqaZyTx0PYuYrmibulztXeWLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
	b=upv++ydSvexEfrAB90QSWL8VQgMQWQUlQgzoS73cDB3RQcOMXSqMmqR3bv1ky8LKDOhT
	 jepZzFZ8hi2CIGpdFzQtRZlrJK9y4SmlaU2SwK1Idas6x1j1YGDJRBHJFL3XGwmK1Vu5t
	 R1yskM8IpHdA4wBpmC/yoVgb3nfuWOo3VgCyABgdn81Pbu1MBqRayobrmNuorr7V3dMXn
	 JHrXAYGH5t7+sG7+UY96fTWuAQPDKveJpejKKY0ZpOtsY1IMvAJIcwuftsYrf+HuprnUQ
	 iZSZmGzeY1VQmZrAa7squnbo0LueNrdCz4vnXJ9UYp/vnObStiQEcVHQhTyD2pMcv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAbmbg26;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BECC606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BECC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAbmbg26
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1388822f8f.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566783; x=1799171583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=MAbmbg26AzhuDOIutiu4bO7I7DEW4y657RVlnnPyTT3XSFnNVWNbdX2r16i4fM/+0G
         5w3JXCvzuUuAa0ygDiDB/PTWUyhnmxQNnoWA4ftfo4Z4f+8Am8g/rUHv+9xCqYUo+A6e
         ZEDIvSMhWCuyQuv3yIU7Qo34cVGzUeWwqDfK0msN4PzVO3MUrCFUFLsdVmIS19K46HqX
         anB/myBOL+reMzCs05J3ZHV3L48Go5VT3lneDTwXocROgKH8vSpdCijpjQ13bl5MxvDX
         kdsgpm+QOeH7bnaUqjI33q3sJ5aiF87hQQmt0PHQqm7EZWZLENDHyziULMtv+hICVOfa
         UWKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566783; x=1799171583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=HxHNwuvdfqUFJ4hLasuJe9bTtm88M0LsuP/qMO6kDXhsLfaD7Bm+M3EB/0oKF51Rgx
         S6KSKjtwc3MdrsrAd3YNRkkEzAhFc+/USEj/yf82SXg31uad5fLUKh4EdxPcBDEaEqfZ
         W05c0mOs1cmCY31YaXDOgzudVuY+vByqJaMD1zjtZ2pH66vomrhHtj9l4yYb31xChTZy
         0nzMLPTmBg4fZLA32r6zrZv7kEwm7kjLDyyqkOSnJokOLsuGmeMOL1KXwmjXr0mEeWZT
         BRttDr/eO8AWLzYTsu7o3Fgt0xjptmrTyQ3OKj3zVfJHvQx+g8hK2MOf6mMfbyW5gPEU
         sTaw==
X-Forwarded-Encrypted: i=1; AL+hErF7Qe2ejO7Ap2q+JbpLdSI68tdz+FG+jj6mrqW3dUp1CQayAEcjT1dRKis1uDZ5zWjuunRTRsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMYOtHSuP+JE/gV3VGqWXjVZzxvW52OEdEhD1StSlRvgNOK3+q
	0lpHDs0D5D7bgn4nB03On+DIzh9yM6XoIXCN6r95ADvL5xV79kd2gLE/
X-Gm-Gg: AZFdTZdPiehI0ZTRZWZCl40ImbJJlRZlyAnUZcKQ3ybGBmPXzZtv7NQng7QRIasZO4w
	paNpxJbZy6JhiXglRyofcrhS64N6VQqMhRn8JQfrxYoxRQw4sl8XEktAP6kfHRFm4geLVBHNU9c
	3CQ0I30SSifgakj+53wnlcSAmGeEtCjh4me4RKKi/PYNTeraw0mkk98M715/nSVkS6BemsUkoOT
	G+m4+2nn5gP6IQbQimsCrMlc/KDpwlzJlT4voO93T+RsX7LFEzTWKKjyB6MMigJcpYPTJ2K6tHE
	D/1WleFJRidTzPW+KYlcT/pBONxmP4Z7AY9k132e/6ZOJsRymrk0EciYQRb0B+ZlnV3dHxx9Fju
	6igefseMYAYBObMkg25tHT/CFK3vO2zgiHdrKheJgqYCOkKLVljj4nXm/zGGur+Yvw5ViR5MZEX
	QRJRDpczDEk8AGwIuI9GeJVs1pzpDdRjXHnFw5c3vY7aXPR5aT04tGhZp+vhdgTt8d9yOeb1aYO
	snodtCIketUPxhw/oHyrlDDMkTF0ekxDkz6tmrTITTokzWYEfpaMAaunkxt9a0SZaDVuj0GzS3V
	3fTkK+rIwKp/wiS/2aa7RrUry+wd7NUeeylL+bwS8pv3uZpu6poCVM8hx+vj
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr379597965e9.3.1798566782634;
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm814855445e9.4.2026.12.29.09.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Message-ID: <f6a42e8e-4085-425d-8b8b-6ac28298209f@gmail.com>
Date: Tue, 29 Dec 2026 20:53:00 +0300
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
Subject: Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for
 XDP
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Dust Li <dust.li@linux.alibaba.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 20:36, Jiaming Fan wrote:
>> When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
>> has to share the regular send queues. virtnet_xdp_get_sq() instead
>> checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
>> case. It then picks sq[curr_queue_pairs + cpu], past the end of the
>> array, and does so without the tx lock.
>>
>> Test xdp_queue_pairs, which says whether dedicated queues exist.
> 
> What if RSS is negotiated but MQ is not?
> 
> virtnet_set_queues() returns 0 without updating curr_queue_pairs. But virtnet_xdp_set() still sets xdp_queue_pairs. 
> 
> So XDP may pick a regular TX queue and skip the lock, race with start_xmit(), right ?
> 
> In an RSS-only, driver may incorrectly record the number of XDP queues. this might be a separate, pre-existing bug
> 

Right. I can reproduce this with mq=off,rss=on: the regular tx queue
stalls even without my patch, and v1 oopses with maxcpus=1. v2 adds a
patch that keeps xdp_queue_pairs at 0 when queues cannot be added.

Thanks for the review.

v2:
https://lore.kernel.org/all/20261229175058.577998-2-omermetekaya0@gmail.com/
>> Found by Sashiko. Reproduced in QEMU with 8 queue
>> pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
>> __free_old_xmit() without this patch. With it, XDP_TX works and KASAN
>> is quiet.
>>
>> Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/net/virtio_net.c | 6 +++---
>>  1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 2b58b7e4f059..ac87a87574ef 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	return 0;
>>  }
>>  
>> -/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
>> +/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
>>   * the current cpu, so it does not need to be locked.
>>   *
>>   * Here we use marco instead of inline functions because we have to deal with
>> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  	unsigned int qp;                                                \
>>  									\
>> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
>> +	if (v->xdp_queue_pairs) {                                       \
>>  		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
>>  		qp += cpu;                                              \
>>  		txq = netdev_get_tx_queue(v->dev, qp);                  \
>> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  									\
>>  	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
>> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
>> +	if (v->xdp_queue_pairs)                                         \
>>  		__netif_tx_release(txq);                                \
>>  	else                                                            \
>>  		__netif_tx_unlock(txq);                                 \
>> -- 
>> 2.43.0
>>
>>

