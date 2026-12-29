Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566466;
	b=zXrLqWBdksiTlsOlSl1NeE3Ruq/g1r+wh5kiQmhGmtBw+j+/r4KuR1tV4oZ4OCDHJt9W
	 Wo7/OdRJUrq9S/ZnacteaoZm+I0p/yVIXS8XaFPNShvz/2m+o/EsoQILT/OLix2tEKDZy
	 z803dBUZjum0b8K4R04ri4yKe665Hnxy4y77uT5XaBwTXjlX8XnFuOZzRuqBziDDx73ie
	 BpvwU5/Hw961On398gtczglFATY4mS3PamwXkqi5ebJnaU3tJOrjc5WKX7WqO4oLgpr/+
	 q/nfCR5apMgP0aE1nVkvgG1+1VUKbQ7O5Z/KLpO4nMkzY2tiiGC2rzOjbQ54B8S5H4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
	b=iGDjlQ83JrAI3BScRV5bmCerxkDd3h3mxqOf5BHrL1E4fgPyRNHiHnqh55WwGQH7HjST
	 rkD7jjdsOlDeVLdk23Ed7pREeRR5Ko5j6riHvR2c4cQrQ2erx+lcF1p5JjKYTip5s64iy
	 ucDkPZtHaEgcH3OPsvh+QwNfGT688/CnF0X3l4TPZw2f03IJiAu97n2njaRR3bTDi7N3A
	 j6wuuHV9YzM2dU0sM2jB4XmEFqnupNqB4kthvhw5XqYxky/ht3h11rea+2liqSGejjYiI
	 eJBTlqVQfEyxNOnxWe0iuFnFhy09uVWLQofMQzRAC4OcojP6v8ImQkC2o/kcrSV7DZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MF8+eqhy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3216F606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3216F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MF8+eqhy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so47048475e9.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566464; x=1799171264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=MF8+eqhyI78fU7tiP86Tiwi1gdzYFxB3JMuuV5MT+gzrxvbNpLhB2URQxW7uLlMHs4
         aRGtaXi0g10+WmR8NnSfZqFqYEhiagk+U9lrGqoMjGun5AujJ3RTSs8tjrmB4w7boBM/
         lRLSPasmkkYApQLXP4kCuqE6AyEz0LzN1ZpLQw/0Q3C0Co3L9Hv9pLnwUYeoGdwmiEfw
         nonjCb0zg51xhsp7S0gkziZGeyHG3NcT97iGikrBUhgPQTlx6yFJ4/14zKBD4IC6yTVT
         cY3o+JuSHWDcDLM/YT5G03nlBL+8Z1zIvntZQ5NMue6lvonePuP23t5vC2kZoQYO/1fI
         f61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566464; x=1799171264;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=UQzwyu0rfvMbRvBjtv8oiKWTn8YKQ2o6LKPNgSh9PPrF5lsUP9ItbqOoZ4SkgRU3yJ
         vP8U6CUvoEGGwRRYeGaWZi5xt38z/Lqm4/+kh0L/4hjyJm4PTfTTuIGbC4YvRiRSLuV8
         dfXAcfqNcze+s0z/shq1zWUmBIZOeYx+2KLsOsh2C6sJVQgFecnTeKO/W0+s4wcJvKEE
         96CVcXehvReWljWOzNjYq0OydUfpQthznSb2hcFbHips1xhlgX/AuqZuOPo5FKtpOPuU
         Pw+VC9+JQYuMyJDwT4F0AmT4WcE3rRU5pJA4TVlu4JWXa4StuucIg03r54yv5+XJdNly
         nZVw==
X-Forwarded-Encrypted: i=1; AL+hErG3ygiWoKtmjc/HBan/qNh7BL/cxT4ZinQ5n9hG2A8pA0tJfpNEmKsYbGR7YN65DmRsInajsHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgMOYm5ZMug4mTfWbk8oOFSGXb++/hvz8k5rdlnl0YciYdOuXE
	7ApXb0MMtWhvkamV09sBnrZmKJAoiizXNOZw3p8LMFON8Cd2CuLAedPr
X-Gm-Gg: AZFdTZcQcmqQBj3KI9FsKw5vo/yP+cc5rD5rHTI0pi9oEX5U+ountuzJTOYKf9hnhEA
	bR9tVXf1/P3qgDFYUfN/aJclw9mn7Clca8rYUjpGN7ZGg4iSVZ9ipaWEbfQsw+lxUY2VkAPv17R
	XiFG6BO/NupVvLDqxRft2aiRfXEPz4XHGUhUh1UPSF8MDUfTiD4fdq+wACuuz31Cj2fu+fTqpm8
	k1e8IYpiyojkIw4if8Wq8tmaY9evOYOU6m+rygJIwJRUayOBb26BBS+VHm5RBx+GZEa21aanzIN
	S5/qA7FaIVXV7XmpaM82ZZx2wfUfvTUozYu6WFHLMfoQ++xg2XfKFeBIcs973ONOBbpp+j78Yy5
	B1T/yRq2jHgYs0VwkXXyJ0jW55xOdoijOcYsE8qKPGVvUAuCP+r82CWKxpJVnU6abeH4l5rMVC0
	Zm854Wb0ZPHGW5U61M8SN11i4vUGneV44KmcBoCLqZNBR3ccJW6iGaQwqkN4AX9RNn9dnjr86RD
	SksulKb4KjqHJ9aHDqerSjKStqGwMb0cM5k7FBbV1fzrVIitwOotS/Gj45WQ6bmBoMYA4bNaWf8
	2IgxaEzpc04OXt8fv06qPV2I3Qz0IpG8aXJL3msRtD7V/2jE9O6mc+1zbFvb
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr349745945e9.1.1798566464523;
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm495078125e9.0.2026.12.29.09.47.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Message-ID: <21547b5c-995c-491e-8a30-f2f204b0cbcc@gmail.com>
Date: Tue, 29 Dec 2026 20:47:41 +0300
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
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 21:05, Jiaming Fan wrote:
>> vhost_net_busy_poll() disables and enables notifications on the paired
>> virtqueue without checking that it has a backend. The ring addresses are
>> only validated when a backend is set, so vhost can write to a ring that
>> is not in use or was never validated.
>>
>> Skip busy polling if the paired virtqueue has no backend.
> 
> Does this mean that when the paired queue has no backend, we also skip busy polling the current queue?
> 
> Is this an intentional trade-off? It could potentially increase latency for certain workloads.
> 
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

Not intentional. With only a TX backend, v1 stops polling the TX queue
aswell. v2 only leaves the paired virtqueue alone and keeps polling. I
did not carry your Reviewed-by over because the logic changed.

Thanks for the review!

v2:
https://lore.kernel.org/all/20261229174537.576145-1-omermetekaya0@gmail.com/

> 
>> Found by Sashiko. Reproduced in QEMU with a backend on
>> the TX queue only: used->flags of the idle RX ring is overwritten without
>> this patch and stays untouched with it.
>>
>> Fixes: 030881372460 ("vhost_net: basic polling support")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/vhost/net.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f76..0be4981a344d 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	if (!mutex_trylock(&vq->mutex))
>>  		return;
>>  
>> +	if (!vhost_vq_get_backend(vq)) {
>> +		mutex_unlock(&vq->mutex);
>> +		return;
>> +	}
>> +
>>  	vhost_disable_notify(&net->dev, vq);
>>  	sock = vhost_vq_get_backend(rvq);
>>  
>> -- 
>> 2.43.0
>>
>>

