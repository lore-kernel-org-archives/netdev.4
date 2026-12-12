Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088038;
	b=wBsXnsrhLUZrgCEUDTyanU5ZXSFKlQrN03NzYg8dMj8X5b4j+M9clCF16v33yKCN3W6r
	 SO4VPo86sVSZHHKl6XDFA5KskLSXgVgyKdgrfyGNQ1M56xqE+8qoxvyNXrCUpfAWoZvdL
	 kE/HkRVKQ8jbjXoPFdqMiuj+pcAlV9uk/HHi9O++VuKH8fiLBzfX2mqPeHKVlrlcUMgbQ
	 UCxPnhMhxjhru1bsmX598Cdla2m92lE2/VvHs+EuANJGCObi5rdXWFLIVKtMvTq/XWIZK
	 mNJRSgrG1CWz0bPJYFf/B08TUJPWx28obnKCi+Mhe/TQgKR1654zBSB77kuGxCF1xow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K6CpYSahmHMKA0m4HdUzXoT5MLhcbMoYdQbnVD3UX4Q=;
	b=NH7EDKmdAHFgh1Sk7N6gPq7h4W0kIPOX+VeUdel4K9z7M4Vtp5+39yBN9TS0Zljs5qgk
	 ZyfSQnC8tMVbh2lZ+IJAD7Qm9mIvYRPz94yiz2QTnJexYdU/a2uqLm5gTUARGCZ2YGe1Q
	 POZXv+6czFuC3PlHCesIcNsPnQi7NxlUuJfd/wYfLUEumproJLZyeHeBj6MnVakNDdmgc
	 n3kggMVXIhR04ZpIdMRWnHDowtZFrYvLEXxqvXlZo1AgqxDXEAL5Woh85387oMTki1ePn
	 A8mpYX0kR0NNtK3ZdKAQtZeclB3/RrjcHXTzYkNLwSv2Gf35WsJ5bKH7sNVAK7GZX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=DrA+I13F;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C70606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=DrA+I13F
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso1367821f8f.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797088036; x=1797692836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6CpYSahmHMKA0m4HdUzXoT5MLhcbMoYdQbnVD3UX4Q=;
        b=DrA+I13F2gEmJmsHA2rXlaoNpruOhm1T3EbwCpJAojJAgVJOKMPG1FxO2P7dO9SDMx
         F6PtamhgsjIH8LeP7Hp+v7gPwHHIh9QxZ5QyrHGCXIUDQeYaxjZ8pb+eWqBfppGwcrHb
         ECDN8CTJqWJCn0eVbf/rCE27hwo7hxe/3lWovxdppGTOzEo36A0ApEtx+/nAOAcgO8y9
         XI3hHmazoSkWxuDRFF9I5pYsTPpDks2li31uaKFW7LTVYBd5dlo3FlJcGipoZqhqMV5W
         CXOiaffULdYi3f+QeTTMQ7DuTYrKHRkpBTR0btorcIy8PlZsK41XeSDw0Px1GjZtAEZM
         Py6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088036; x=1797692836;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K6CpYSahmHMKA0m4HdUzXoT5MLhcbMoYdQbnVD3UX4Q=;
        b=zpGNBRCGi4+OFbsm8HGIT9ECmg/BbzBAmMiQW1/Tgg1PXl9axwMAsZ0E67E5Ld615U
         hzZyOfyxsXcqPIe7XNPOUDM4OUdm5hgqSux446VuvxP3B4T0LVKGiCBi3IkTHb7SCUcR
         1yVM4KCF1TagePeCXdNskIsuBg2wsv+2dNMVyOq+M6fDCyPk3DEmc389ZXFgHtjdhhOp
         iPigUE4GOShRnIFF3HQ4QHaJAn26M1MRSuvGaHjP21ZH089MoF+P7iiI9CzsOotJjrZa
         2N+MxoJZwOi9y8c8sCPe0R8ruTrpnp5R/DP70aFZyqUthBowLA5vejSEvCMvTCBgU28+
         u7Xw==
X-Forwarded-Encrypted: i=1; AL+hErF3VGWYU81etsD3pnNRjTRt6JiMGHjJ50xVFkVGbf+XT630/yxxzWYd1jm9hxjpO8Hx+Yw8zek=@vger.kernel.org
X-Gm-Message-State: AB4q+uF25Hfn6qkYR5LZ+GyveaMlUwDuYXYoJ6P4lztzRTYjRlucFVDD
	4rqsJ3XoT3953xiscneVvnwkwbjcZnyCK5dIMYHVJpXd1kfRdWQXbmcWZQazIH0j91jV9qcVRec
	CQsKqGLc=
X-Gm-Gg: AZFdTZfH+zQvGfAnILNlmBgbiQjlrdP6uHb2ItxMaGtQgeXODk1axJo6u+3MulQYi9i
	x8WllLeHo72NcuKAuLDjtK9VBK0DV3bT6TLwo2wAUSN3akqhXvWuf9TnbDsYi+uFr+oT5gsT5OZ
	m/I8aXM8CZvI0ElHNZyw04U1ZPtwWsI2ieDI+jktK4ZYtYULOKEJWb7lGEdjdvmOUYAZtH6Vytv
	y+yFbhG6ei++V3yhKezD5ymS6suQRUl7HQkm6gKxldU/zy1Wlu9TWqUzdZyW2weBw/Fvkb3fakV
	C7p7oavz1ksIeHknQPTv7DbCLVyEfWi37i9868MEepN+MCRoP4XSrsxKwfZBe1OYUQ8U/Lpr64d
	FmXY0TvdNDnweJh6+Uu9/5A/MxAm44Cuf1a1kdfDDHlqbmS553AlPTO4r3L0zQkJ8lbS3Xq+vl4
	wzS15K7h11CI1dg2pRPgMbHxSv/AzesDQ3Kub572JDO7quTt936paxVXmttcz04mBBgFibQb6V4
	yBMlkdcQNgdf0NpEoDOfay+EE7KHQRNzQTyhNc2Tfu2huQ6bU/owBYvvwpVQKJ8ktg5zj5hRRwg
	Wj2k88C03Dqg7Dhi+ptijRZ8XORCGAmbBOse9Rny7Quu+VEikmmT2vPEqqk=
X-Received: by 2002:a05:6000:144d:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4e5597856femr2164849f8f.57.1797088035581;
        Sat, 12 Dec 2026 07:07:15 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm12108886f8f.53.2026.12.12.07.07.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 07:07:15 -0800 (PST)
Message-ID: <68d79068-2e32-45e9-9ebe-a6ff3d628c03@blackwall.org>
Date: Sat, 12 Dec 2026 17:07:14 +0200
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
Subject: Re: [PATCH net-next] netkit: Add software tx timestamping
Content-Language: en-US, bg
To: Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
 willemb@google.com
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 bpf@vger.kernel.org
References: <20261212085133.146378-1-jiayuan.chen@linux.dev>
 <b4bff8f3-143d-428c-9265-0acd6b6b8895@blackwall.org>
 <9e868153-3313-4117-914a-02cf0a7cb102@linux.dev>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <9e868153-3313-4117-914a-02cf0a7cb102@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:09, Jiayuan Chen wrote:
> 
> 
> On 12/12/26 6:15 PM, Nikolay Aleksandrov wrote:
>> On 12/12/2026 10:51, Jiayuan Chen wrote:
>>> veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
>>> a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
>>> SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
>>> no other driver xmit is on that path. Same for the SND callback of BPF
>>> tx timestamping. Traffic redirected to a NIC still gets one from the
>>> NIC driver, since skb->sk survives the redirect.
>>>
>>> Do the same as veth: call skb_tx_timestamp() in netkit_xmit() before
>>> the BPF program runs, and report the capability via ethtool. Traffic
>>> redirected to a NIC now gets two reports, one per device, same as veth
>>> with a tc redirect.
>>>
>>> Doing it only for NETKIT_PASS was considered too, to get one report per
>>> packet, but a redirect with BPF_F_INGRESS would still get none then.
>>>
>>> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
>>> ---
>>>    drivers/net/netkit.c | 2 ++
>>>    1 file changed, 2 insertions(+)
>>>
>>> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
>>> index 82e608e733d9..f076ab63c82c 100644
>>> --- a/drivers/net/netkit.c
>>> +++ b/drivers/net/netkit.c
>>> @@ -106,6 +106,7 @@ static netdev_tx_t netkit_xmit(struct sk_buff *skb, struct net_device *dev)
>>>                 !pskb_may_pull(skb, ETH_HLEN) ||
>>>                 skb_orphan_frags(skb, GFP_ATOMIC)))
>>>            goto drop;
>>> +    skb_tx_timestamp(skb);
>>>        netkit_prep_forward(skb, !net_eq(dev_net(dev), dev_net(peer)),
>>>                    nk->scrub);
>>>        eth_skb_pkt_type(skb, peer);
>>> @@ -353,6 +354,7 @@ static void netkit_get_drvinfo(struct net_device *dev,
>>>      static const struct ethtool_ops netkit_ethtool_ops = {
>>>        .get_drvinfo        = netkit_get_drvinfo,
>>> +    .get_ts_info        = ethtool_op_get_ts_info,
>>>    };
>>>      static int netkit_queue_create(struct net_device *dev,
>>
> 
> Hi Nikolay,
> 
> Thanks you for your comment.
> 
> 
>> Do you have a concrete workload in mind with this or actual need for it?
> 
> The need is BPF tx timestamping (SK_BPF_CB_TX_TIMESTAMPING), not apps
> calling setsockopt() themselves. It is turned on from the host to debug
> tx latency of a pod's socket, no change to the app. Its SND callback is
> called from skb_tx_timestamp(), so for pod to pod traffic over netkit we
> get SCHED and ACK but never SND. With veth we get all three.
> 
> 
>> Note that skb_tx_timestamp() is not free, especially if CONFIG_NETWORK_PHY_TIMESTAMPING=y.
>> But let's first establish for what purpose do you need it and also why measuring via ebpf
>> wouldn't work for it.
> 
> A fentry/kprobe on netkit_xmit() only sees the skb. The timestamping callbacks
> come with the socket and the tskey, so SCHED/SND/ACK of the same
> sendmsg() can be matched by (cookie, tskey). Doing that from the skb
> means going back from the TCP seq and dealing with GSO and retransmits.
> A fentry also runs for every packet of every netkit device, while the
> timestamp is only taken for skbs that were flagged. And the same sockops
> prog already works on veth and NICs, netkit is the only one that would
> need its own hook.
> 
> Regarding the cost:
> With timestamping off there should be no difference: netkit has no
> hwprov and no phydev, so skb_clone_tx_timestamp() returns right away,
> then one test of tx_flags. netkit_xmit() grows by 10 instructions.
> 
> I measured it anyway, CONFIG_NETWORK_PHY_TIMESTAMPING=y, pod to pod over
> netkit with a BPF redirect, TCP_RR 1 byte, 16 runs of 5s each,
> mean +- stddev in trans/s:
> 
> unpatched            17383 +- 601
> patched, tstamp off  17272 +- 566
> patched, tstamp on   15252 +- 609
> 
> Off is within noise. On is SO_TIMESTAMPING tx software with the two
> reports per packet read from the error queue.
> 
> 

Fair enough. Thanks for measuring it!
In that case the patch looks good to me:
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

In general it probably would be nice to have a software only helper (only the
second part of skb_tx_timestamp), so to avoid a call and the phy lookup on every
transmit.

Cheers,
  Nik

