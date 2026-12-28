Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492986;
	b=NL4VBlSlTAmqS0dfjPX92BFFpO5BOTuSDjyyD5tlehTVZ6bH2EYZEBPjqO2JQFqxxXsU
	 Sbn5hjMyPzGRyPFbRHsAU0k3kopDtP7Bkafq1wl8Wb6lz/lQNzNsHzFHuz6niTd8aec5L
	 +hR8Ofy6NATkwYJeQc18nHFv5o6ceRjWGXSs2gY38yPNovKzF3bMvhgcckZ2EXvQh8Bh1
	 0nbuKcxflWl5MiOBZwGMDqJMpWgM82hhpO4xRmZYQJd9aBc/FC+qkY3E5V8C/NrBdQfo1
	 HLAqSJM9s2jL0hq+qsp2wM81tzwlLbUpHA/XOpYuu4BHZNVkn1AX2KonhpSiO02XdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
	b=L4vVuIw3s5QB96FpSDgFL09T1ReFlxqFDz3xJ3OkcHErKr8Kdl3MBJv6dwWJSLdTDXTb
	 9QiyntFIAODBLd5pxMlU/drXmlulZ1AGELGlACLDHBz/Dq5f1Pg21V5kmi8Ok9dzSsDqz
	 0OoniZc4ah0UJy+x/78op1NgWjvw4P+MGelKw0Uv4tsIvnyt4O2jAPiXu1Irvdt8jKrdT
	 EmPcty4l8I0icrmKae2KOuOMuOobfj/d8bdSPS2SC/V3MIbKDX9m/T8SFh6CRhw1pW392
	 IQ4xFxmt4mWG43wNOOAY4KFp5V0lvm1weagQZteFCFOF3IBmD3VjigsiLdrZVLz2iXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6n+fwp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBF9606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6n+fwp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16f23042fso484442f8f.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492984; x=1799097784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=Jn6n+fwpNWUGwDv7Uc4owPOl9g5a/KseB9HXSranUVOhgz3GIp/5aiFwlxTka0hv19
         J4XxcUKsMxIhVzRFAMkkPJdv1xgIclKLHdaB7SS+NtDZ95qOEvkpTzYttL+pLll+LT3P
         TEmfSXJjrPipCPSBrgnwl/HvrCjo4JSGnvvSRRNKe7mTE7m5Fog96IriHEsBKqw0d9XI
         eiUqRHEtbf50j94UnUWdfC8I4ekxHlgAQeaA4PoXfLJEfmLR29XCH86qsz1rPXJVmB0Z
         L2Fefuf6TRqh9noTzO3zx+QmqDaytRDZ8GhPce85qqfMsZFujlCS5xv/2s1h0D12SAfv
         yXjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492984; x=1799097784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=zMgpPyLa/a2nyR1QNUCE34ZS5DkBDMUSvGa758Lua3No5NgjYRHq9Ahm/oghJVh/fx
         G5sUy2dZBX4/1l2MZkMdC2Wva3axaJsBbbhMBvFG5hH5qFNkQjVE940Y8vwp4BeNGn4J
         dOnT0zu9J0u5mqSao8VIuU03Xc75TbgoOSvc4EBFmPdY/T2iqzcW5gYPj+Xzv4h38UeD
         v/rmhkSTIZ+1Bv7GDOacFgGgl7vL+s8Y6b6FxBpfDFmTm7NtaKfZH4eLazjfnnPCryCL
         JsO+B1TBu4jIyVEzEZ6OwTIkp2Fg5I1j8oLNnARL7+6CGTNbSXZilblMCbVhEQAxLsGw
         1qyg==
X-Forwarded-Encrypted: i=1; AL+hErF1lL+S6iFWlSzoWo5AtEfetXaz6rIMDv2UB+cPNLOfGwZIrlMdACP0kKZREzMYTJPfiN/tm6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcpjxB+1yOPxlOIu5+lA9llmOxBzmESm62/HnMjlJB9Snf7htC
	Q5wbX4JwadbRvU56JoQrGfv3VUwvlXAqL3aqs6GZD8RENukuHlQ8FEUf
X-Gm-Gg: AZFdTZclGIe8+CzNiccrTspNLxL6wSAXLxESObyUqhj1t1lna+cGBsnPS2/6QUsaSXm
	kq2VAeFUOF7WDttA6a0Pc3N+/FE2aiW9N3+BHZV0pOl3s+yo4jk/BvzxwAuKrUJui/AfKpT9NZM
	pJpYSwto6QDGbOaaPJfqcYSXwyNYOgnJq1lAd9e7wvZuzf8AqHnyRwdzsue6eBRcJi/cG3ZNMAy
	PPKr4Xl4LGpJ7NnyLo+uYrw1uwjKDaeuS6HaVrishEj5lVoy0GG0BV7snLwXFkjinwk3FjzLkWr
	+2Je7rp+1JJUVOpJdJ7zrTzyG3+lOuop0q3dJdc8cGLQgfD28+rMOQc1s6sjAP0FqJ1FsX3N4Dy
	RdjeYQTDb06Wn46TP+IYz66mE9X4LcNa3pHaGF06Z9gF/Klx3V4X6qDQGIww/EC9I0Hny2aqiaQ
	tB6mXmweeTeOkYbcLfXL3OnNEf8JX9Gv5PjWwoIRf6ponu1KqAz7Ddmi7E9LUgK+ax4eTeLyxbO
	mkNPC5Yu8oOk8/oKsOtnv3yWj/KD3EzXxYvojXNwYfx05KL0/2jcVQ0pkOtFceXFOhb11GYz8aT
	IiIbo/4Ktl6eudhf+EGdXylkSJ/SngUGTEmHyXhOf53t8FahBWbp8sosCQwbe7TO/ApJ+0LhBwr
	w2P2UUfY=
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr30579621f8f.41.1798492983969;
        Mon, 28 Dec 2026 13:23:03 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm38856755f8f.52.2026.12.28.13.23.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:23:02 -0800 (PST)
Message-ID: <433a123c-5a60-4dbd-af2f-112eb67a1ff2@gmail.com>
Date: Tue, 29 Dec 2026 00:22:59 +0300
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
To: Mohsin Bashir <mohsin.bashr@gmail.com>,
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
 <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 23:14, Mohsin Bashir wrote:
> 
> 
> On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
>> receive_small_xdp() passes the full buffer length as frame_sz, but
>> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
>> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
>> the packet into the skb_shared_info area and build_skb() then panics in
>> skb_over_panic().
>>
>> Subtract the offset from frame_sz.
>>
>> Found by Sashiko. Reproduced in QEMU with a program
>> that grows the tail: the guest panics without this patch and passes
>> traffic with it.
>>
>> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>   drivers/net/virtio_net.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c315963..2b58b7e4f059 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct
>> net_device *dev,
>>           page = xdp_page;
>>       }
>>   -    xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
>> +    xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
>> +              &rq->xdp_rxq);
>>       xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>>                xdp_headroom, len, true);
>>   
> The bug looks real and the change should fix the issue.
> 
> I was wondering if instead of subtracting the offset from buflen, can we
> update hard_start in xdp_prepare_buff() just like we are doing in the
> merge path virtnet_build_xdp_buff_mrg()?
> Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

Makes sense, thanks for suggestion.

Cheers,
Mete

