Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113261;
	b=DmIs0rI1yXsakVboPfTDfs3ALJLh2q+f6gB/4OkzVTuvVBaA0MHgYYLYAONNcZkJabR2
	 f2GnueD3roMsZ+O/m1+1qkgVu97oh9Wia3CvXWDuupjcmdXFPkVzPKHcIglwlD+ikt9RY
	 5F5+29t1MLxePND57+ggf+S7P4oLiVAxUx1A+/4/HQ4viY4gIPVol8v6uOScM0cTkXemF
	 DX+JWhg236BeHgA2s/fwe+gYAqQnr1cIaUyes6PWIfDoTOsr4/u7hWLE3rSbtQzjJpjbI
	 GHE1ChHb7mGrFdXuc38Ew/rp2pTgnm09jiY9buPRM17hDI05qQESX4N07Gq0HmDFwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
	b=EfmAN4TZXIttMcLw9f5aLvUKH9yeXyby0/SSLF+ziakR1Nkt+yz5EyN9ocbILVBbegzh
	 AlF9kiwE+WwMVm2TRteWt35pocB4AZjTC4q3OroeGR9WASWHErlGTVAiiOesYNNaYgQU9
	 M7mYuIEXeGGVNeFSBR1Whel1vNa8jAzn9fitEE0Z9Y71a1pfAwQ3odD/pk1qD9qVPag+8
	 ZwdyfGx2WDSsijJzDdn09U/kmPyhzAZYzC/BNgf4jGCKXF6KAlRgiH6CEqL+wtNoRmoKR
	 2ODkwQux8U82Mnv8GpKWPQvM4nFZox5HlzfTWMbWk4q+fVs6/JUFjsl2S2fCMGs0w5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=clAwGzMn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E1606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=clAwGzMn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so104141515e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796113259; x=1796718059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
        b=clAwGzMnqPn9y+wdjQqn+PS/uPkjJRDDaAPIcmc3fUkaB0anFMOi/Pd9LmGRo/6PMM
         +dVYhE88gP98Lb6J7rPYkH5W4Ch8uHcnDQCGelnN2I9P+ih4SUCqR06VUpBbVkvy2gzI
         p7TuQhSgUqBK+VXhEt5LuqGLEFFBQdCdf3/43XIl8Vq7rXYg5gSHAqlrNcYElHbT6Br2
         yAWti9VM//Y/HBX9Ju1FoTmN1nomOqZnWgLi4eD+PTaScnCt6FV6WP8FOOA+2Vnvpg2d
         067QE/9wYKaFSgkWdOzmmhrFfHcRAgAz+JA8JycIGZAArSJM/LOwFdyhpbQOFqHIM7Ck
         3ajQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113259; x=1796718059;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzTfyHEz9/iTjeRgLAucXfVlJVrIETef6MQshJoqwtc=;
        b=hWc2XylkPSbdlZJ+9ywq3e4E7bmXG77qW+eHMNXm2tRt4m1xZDpQ9Ybd7/U4DdRyqc
         CYMIeeJEFCml+7ocTg9eUfIVGM1ZbA/EDzqZnNd47t41CNXEznzmbMAQVoxQqlCKCw/c
         GRG07v/b3C9WW5jWON0o+WI64JiEMiRgT0V693reklgyTMtzWHvbQruO2db1OQFNX9+8
         l2jiOjluffM0YBjXhZ/5VEhUw0u0+iLsRgyb1dBIO22lY9O1BXSYdLGDAgq07UBrAMRA
         DG3n6fvljRuQIOMgcCT3aXG4aHoZX7KAdXv/oqr3W2vwVPTQslqwrTbfOz3QqjEG8XG3
         8cIA==
X-Forwarded-Encrypted: i=1; AL+hErFk32Th53aj2kMFCuNlazc070nvpkXiN23r6V89xJBHDjt7l8EkDbs28WXzrJ7t60yWWRGz8A0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+xT7f89CvjWaKwh4dUvAIgd9ACB6v79BAswAvLjy1Hrn92uW9
	JKoGIlZsHJjD4FWIM+jHv6CoHK6R3RQJ4VaRF+NV0uba2Xoa0I4NXXA1dfsIxTqI/EI=
X-Gm-Gg: AZFdTZfeEf8SBhl+INonoGiRtFK84x153om6CEkJeajwrOKnm/TNcqFkVinA9BKFfCf
	qjvni4ARHnFX2ixMvonbUz7Mp6iwE2OJaznlEdlpNwSuWz8oiiwcUQVG6nZRhDD/UNiU5EiHYoK
	zZtJTq9AfUAlBN2uiK7JAX/sK/YNV2JvTRGsZIFdXWFD9skQuH/FJ+2hkdOSzIj3kYJJ4tu0SCb
	q10k7bpCWs8iXVz0rSdqLEuY+Gh1K0oAtDy1pTbURfNeEyg5lmGcbNu8I5rrTY1TYxTpA7rb0Xj
	Q7Uu7P5xyGzNvIC9LylTvNBHa76NeoiSJA/KxBbEl62OPrl1b/BZsA7AMFT9rSBShCD4AiFMjmQ
	8eFP0s/6Eq6+k+pcHEeJZzRMO8ll+um29esAR0udb+Xlucj1GcV3kF/Szhw/xlyG279l7Q90GDq
	linMAvLAed8y9y3z35ex8JqI6AagdemIyipTNVwQOJPWx/G4HznQyBawv0JaBIujshZWMsDVxNk
	LrQ7vExZ2D49/JkkcHKtLtZfAfSVEgyBED6LH50zxQ6YGpum9o/UGRZRf0ux5mCR7gEDG9N0d5z
	eR0ypO9t+ow581NPmchp2BzOmEj29svChUwJiQkrSXD9uvm0TGV7sdcnQZj/FrH4e1UVzDyxO5h
	O22Y=
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr156511685e9.12.1796113258749;
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm606143455e9.0.2026.12.01.00.20.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Message-ID: <37e53378-23ea-4366-99dc-bf1cdd79bcda@blackwall.org>
Date: Tue, 1 Dec 2026 10:20:57 +0200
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
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Martin KaFai Lau <kafai@fb.com>, Daniel Borkmann <daniel@iogearbox.net>,
 Joe Stringer <joe@wand.net.nz>, Kuniyuki Iwashima <kuniyu@google.com>,
 netdev@vger.kernel.org
References: <20261130182424.2879469-1-razor@blackwall.org>
 <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 05:15, Alexei Starovoitov wrote:
> On Mon, Nov 30, 2026 at 10:24 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> +	sk = skb->sk;
>> +	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
>> +	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
>> +	    !sk_is_refcounted(sk))
>> +		skb_orphan(skb);
> 
> Can we orphan every prefetched socket instead?
> tcf_bpf_act() does that for every verdict but TC_ACT_OK.
> 
> diff --git a/net/core/filter.c b/net/core/filter.c
> index ea20fd2..1f4641e 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
>   	ri->flags = 0;
>   	if (unlikely(!dev))
>   		goto out_drop;
> +	/* sk_assign is for local delivery, same as in tcf_bpf_act() */
> +	if (skb_sk_is_prefetched(skb))
> +		skb_orphan(skb);

This is exactly what Daniel had initially, I will just send his patch instead.

>   	if (flags & BPF_F_PEER) {
>   		dev = skb_get_peer_dev(dev);
>   		if (unlikely(!dev ||
> 
> Also imo bpf-next is fine for this bug.
> 

Fair enough, I'll send it for next.

> pw-bot: cr

Thanks,
  Nik

