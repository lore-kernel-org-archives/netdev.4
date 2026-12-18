Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564718;
	b=tYzFO+4BrziQDQPX70MJG1OatyrGzWIVoHzHmZ45w3NxKlTpQg5AhHOoJlnxo08jBB7W
	 tHcELy6zQbgqlxWHptqAgfNZrhpLracpjtU6NFMf7c3fw+J13gS+t/vK4vTD/18GPIOMZ
	 nblv+MzlBDURi9PNsyF3QtbREcrMbuUrB69nP3Rkp83t+ei1n5ajAM9FE9vIVfZP4+5xR
	 x7My3BYGbdMmshFLTGd+USEnWBmkMO/9wofXILn8STXoNLAiLwpulmV/2isSx3fn6ewHy
	 w+FoOshVTqmcp4mSyOu9Ro6jiVUpxBWjTGVEVU7SfMkdblllmQYSxwWXTRqCAD+XmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s/Osz3vpwWlAyZ/w5h4rAHtrijstYbLZt0zXBwIKO9Y=;
	b=Ig0AyV7IoaTSwtVEg0XTx//Nc/1eFrdrabYdzh1MwV4P50N9OQOhEizQoLpdykADD6Ij
	 ANvonJKqR6d41OobRDB/tt5NlAun9rkkq/bDWx71MgIe4yk3s5T9NUcTiypQyVVUUDTkm
	 /fwTlCWXzpw/22UA9mlb8DPyT9hkPv2mQUfvBqhKH2tvhcMETwRp+XkuNGeo1wob3jzrD
	 4xvyWjDixa8qGTFKvIrfhDkIsJwPWPqmBPIoBGzR1e1WwvlGR3VCvFzg7UPisq/ShLWTx
	 934ojHCDFRDmokNdvkvyjxQQrlk9aW9eM4rPI9RxAjX/PEIy3JNgE0t2oxrN1NgwyvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Lkr///3X";
	arc=none smtp.remote-ip=95.215.58.208
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E63606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E63606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lkr///3X
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VI1G8eejXNi8O3EQkZXuyyLYbFnUWde71DVDGLTJpRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797564715; v=1; x=1798169515;
 b=Lkr///3XhIZDR5y8+MLk+8/ecVTWReFBz0kLqiwzG4OZxSNlRqg0UbuRcuHvgkxg45ljA7p6
 zwkwJ6tZUGl0K8NHxVGgMtnbAoTuiD2rU9Wcr6rfAds78L5cmIS4FeBXWZ/60498TxqbyF2U8ce
 cyTo1mb0StyUTLIi8ip9a+UA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 42ea63a14cd17035;
	Fri, 18 Dec 2026 03:31:55 +0000
X-Mizu-Trace-ID: 42ea63a14cd17035
X-Migadu-Flow: FLOW_OUT
Message-ID: <b8987c84-d702-497f-97f8-326fb75838cd@linux.dev>
Date: Fri, 18 Dec 2026 11:31:45 +0800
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
Subject: Re: [PATCH net v3] net: xdp: fix generic XDP on skbs without an
 Ethernet header
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, Kenneth Lee <kennethbwlee@snu.ac.kr>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Kuniyuki Iwashima <kuniyu@google.com>,
 Wang Zhan <wang.zhan@smartx.com>, Martin Karsten <mkarsten@uwaterloo.ca>,
 bpf@vger.kernel.org
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
 <20261217111856.2eb3638f@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261217111856.2eb3638f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 3:18 AM, Jakub Kicinski wrote:
> On Tue, 24 Nov 2026 22:25:39 +0800 Jiayuan Chen wrote:
>> @@ -5844,6 +5844,10 @@ static u32 netif_receive_generic_xdp(struct sk_buff **pskb,
>>  	if (skb_is_redirected(skb))
>>  		return XDP_PASS;
>>  
>> +	/* XDP is Ethernet only, skip skbs without an Ethernet header. */
>> +	if (skb->data - skb_mac_header(skb) != ETH_HLEN)
>> +		return XDP_PASS;
> 
> I'm sifting thru 16k emails after vacation so forgive me if I missed

Welcome back !
> context but shouldn't we fail closed and return XDP_DROP here?
There is one exception: IP mcast/bcast loopback. dev_loopback_xmit()
resets the mac header before the L2 header is built, so these hit the
check on a plain Ethernet device.

If we look at the BPF prog as a whole, the verdict is up to the prog,
so here we can only skip the skbs it can't handle. That is what the
patch does.


If we look at netif_receive_generic_xdp() as a whole, we'd probably
need something like this (not sure if I'm missing other cases):

	  if (skb->data - skb_mac_header(skb) != ETH_HLEN) {
			  if (skb->pkt_type == PACKET_LOOPBACK)
					  return XDP_PASS;
			  goto do_drop;
	  }

