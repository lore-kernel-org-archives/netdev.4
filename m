Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610078;
	b=N8iBpTAbwjpdY+dEaJl+A5sQK33MBl6VTgbYOLEbh5JUYKL/si71PPn93pzY0Bf+SFsu
	 tTQF2R6kfxJOkFn45addcdYp1/Oa04D9bTRS2fzAKEpPLptVFBS2BJ2Cc59gHCsYoxxVZ
	 Hmbr2bRLxBM5UdevlGbhNERCkhUjjmzPQURoEdDO46Q39i1+q+/QR8NEmKDG53rSFPcud
	 kUlhjCA6/umDbuMP98BfkEwQ06TIGH3RDLiSXQ7VeUBPcylORsuCPv+hpz+KHVhFR/ZEd
	 qoKQe+UKlqoCQdzu26eZozGvmMcZVhBgeYgnGAemDLzGUdx9mArWSnwdXAvdXYnAnzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n+MaSY9sFrUjAS/knwAzIPp3cxybUnhv6XLk1/XjHog=;
	b=iE3R9x3CfyD+VEAzrQ/Sj8+VXC6H21lRdwwdcKV3FPJOyqskHPEolhFpYaM2p42Za9Nf
	 OT03GSPHWm1hBRoX+POPVA3JlGQiViP/uzvaMKKfg7DVmnnm30I6GJo4GyN3eYMCvBuXP
	 6+1UimVuRK5Dgmv2Uf93TNgFRRgBOZBe/1Vob+/MlBj2B5H9E4R+rJxbFFxJAgoB8YYq+
	 mI1Dj/RYdh70JvEE7ext4I2/oJbSSY7x71Pi0AwQym3jLGGoC0uc2RUL5m044EuTRdl3q
	 qopDYf3IgM0oxwn+YsDWeWJuClR3w2/rKhuMDMXPd9E4Fr0SOjuMp6AsbKVQOmArMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vFt4UwK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF5606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AF5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vFt4UwK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so16949835e9.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610075; x=1798214875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+MaSY9sFrUjAS/knwAzIPp3cxybUnhv6XLk1/XjHog=;
        b=0vFt4UwKHUCyS27WqAC3d0abcC2PTXzFvhVP6dweqnJlvc0CcbN5fY9uC2tnI4fMgI
         G+vtipa8/Ijl+mnCLpaqLjP9HYW9k4eunDXIgolFRp/l2q9iywhjlYpczynd4eMnElGB
         DuLsVN/wJJfqaj07O0x8B+YUkmHUv9vL4wcIVT1Kke4obquwMXplXNgrhO7EdUUN5oOO
         +CxmzbF2D+HMiwPQa3cImVPvJTHmRUWfs2pD8+OzOqjtcAx9T1f3H5i62xF9DYAPuiFt
         3OCZm1d88hRjWXQL9NDO9tF6IddhL6iUP/t41pRGFt3u8MgrcATJxh0CEAhVL6gSEb6a
         S2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610075; x=1798214875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+MaSY9sFrUjAS/knwAzIPp3cxybUnhv6XLk1/XjHog=;
        b=GvX1HBPLTRqPh7R6k9eUzTOabOevqY869FFlrdvzAO9gRNDBGC8/aBCxcUgYkLdZmE
         peiFrimjQVMLZs+p5wN+1qljTblq/xg05IfOosG1dz9S3FV4rDlm43ynYKEg1WPBNUnU
         YFfLu8X3EwtTRkLkEXFiDrW3kaJwvtVBD+nTSGuqSblkHRlG1X1mgp1c8ZTgC9kdtlFT
         wgPrjENIXI+f5efoOFl1tPIAkYIP1RKrP4qvP1ACbX0MnHrdEhDa8I+emt3zNz2kQ5gX
         4cUZa8BfnA5ECFh1MS0LEUQ3gqv4mS7WtYe1lfqrDsF0N8Chfk9oYj4LwhXopAW6w0nE
         czAA==
X-Gm-Message-State: AB4q+uFYfIQc2fwsK6ER+ocOQ8eBMlj3bOKFkdhu9JiQuqGVXpsWK/dm
	PUIGUHTnXaEJg5a5FZ50sLfxJoVMdV98QyC5TYLj+2o5hc3H9fbZ4AgV
X-Gm-Gg: AZFdTZeuIXRROKf7dBKJ+eDzRPHCddve0yJLY5P4WerVYgh75yBNSMRGAyX6UXoSGUB
	5PGD5VbTMMQci/Ig85TCZ0fEvqL6YipapMUKoyVP42BfihAANR5aJvV8aJ4dPLFAuzVVdUnqMux
	euyKrIo5aCGlXjd2RDS8+LO1JYftBPaEAaMnA1jGBOlqPK6LxIPPKIMby0HjMvgjda2Ubj0mUMD
	RQFey/UuTkn8jP0cd4JBSXDCTXIX05j1Ke+e7QztlmCUdvrp7kCK5iSDIy/1LZFImtvDrLWeVV0
	nqyfY7+OQe+tuTFwkya0/uBoVyZxvoNjzSj4Uj4DHeH4h1gkooR+LZCKkOxNFnjB2y1PhIWdW1P
	on57kC24sRjV+PV08xflgxmU7mHyEcJTzJZA2bmVRiKvd0crcH1tbe1ZJOdQcBsy24S4ykWG/vs
	YdHOnyAYXxA/lztzIWdql1uo2QNDPK0WJwU3LXQ4by2qH/DoT6pCq8NlUEnMRpSqCROnYyIKyOq
	AF1E4wsbQ4htccHs0YYhWb+x3RwQF54nBttzqt7U2EjVdnqhC3nsGMbv+76JVoIOF/vV2g0Ok4N
	EEjzVPZq/lZWxInJm9mDxwMH5/VBKGeRZaLZR0vpmOKPOWFpqpPjoknl9bgcWVJV5WnkVfLnGAM
	VyeFdAOOY+pUf89H31rtnCPWRFktS
X-Received: by 2002:a05:600c:350e:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bd9e124c57mr109193995e9.26.1797610075257;
        Fri, 18 Dec 2026 08:07:55 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:857c:16e9:3771:5b9f? ([2a02:a03f:a75e:9a00:857c:16e9:3771:5b9f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aecf5dsm53462265e9.5.2026.12.18.08.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:07:54 -0800 (PST)
Message-ID: <fe9712e1-1ec6-4adf-a678-c788a6764519@gmail.com>
Date: Fri, 18 Dec 2026 17:07:54 +0100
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
Subject: Re: [PATCH net v2 2/2] seg6: drop the packet if no outer source
 address is available
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 liuhangbin@kylinos.cn, Stefano Salsano <stefano.salsano@uniroma2.it>
References: <20261212135354.6310-1-justin.iurman@gmail.com>
 <20261212135354.6310-3-justin.iurman@gmail.com>
 <20261216045732.91ef3924acb9ffe7321e798b@uniroma2.it>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261216045732.91ef3924acb9ffe7321e798b@uniroma2.it>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 04:57, Andrea Mayer wrote:
> On Sat, Dec 12, 2026 at 02:53:54PM +0100, Justin Iurman wrote:
>> When no tunnel source is configured, set_tun_src() ignores the return
>> value of ipv6_dev_get_saddr(). On failure, the source address of the
>> freshly pushed outer header is never written, so the packet is sent
>> with whatever stale bytes were in the skb headroom.
>>
>> Select the source address before skb_cow_head() and skb_push(), and
>> return the error before touching the skb. The lwtunnel and seg6local
>> callers then drop the packet. The BPF callers (bpf_lwt_push_encap() with
>> BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action() with End.B6.Encaps) do
>> not drop it but return the error to the program, which is why the skb
>> must be left untouched on failure.
>>
>> As a result, a local sender now gets -EADDRNOTAVAIL from sendmsg() in
>> that case, where the send used to succeed.
>>
>> Fixes: 6c8702c60b88 ("ipv6: sr: add support for SRH encapsulation and injection with lwtunnels")
>> Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
>> [snip]
> 
> Hi Justin,
> 
> many thanks for the v2. The fix looks good to me.
> 
> One note on the commit message, the same point Sashiko raises. With the
> source selected first, seg6_do_srh_encap() returns before touching the
> skb when no source address is found. But for BPF_LWT_ENCAP_SEG6,
> bpf_push_seg6_encap() sets skb->encapsulation = 1 and resets the inner
> headers before calling seg6_do_srh_encap(). On error it does not restore
> them. Both BPF callers in the commit message reach this code. For them,
> the skb is not left untouched.
> 
> That code in bpf_push_seg6_encap() was not introduced by this patch.
> It comes from fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers").
> The seg6_push_hmac() case Sashiko mentions is also pre-existing.
> I am looking at both.
> 
> Might be worth dropping "which is why the skb must be left untouched on
> failure". WDYT?
> 
> Ciao,
> Andrea

Ciao Andrea,

Agreed, I'll reword the commit log in v3 so that it only says the error 
is returned before the outer headers are pushed (which also answers the 
Sashiko review). Thanks for looking at the pre-existing 
bpf_push_seg6_encap() and seg6_push_hmac() error paths, I'll let you 
handle them.

pw-bot: cr
