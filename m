Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991407;
	b=05GTWgCHoZEZInSRbAQEe81QdHrWO94N9bKIYPNn3f48i5bOyOTbVCD2L85kHpdL2bKq
	 q6G9EO0Cmyd8tlSx0nMQv5uuVOdKznjN0D+lMSnnuW+3u9rU8M3gxs08aSxNBqulND7N0
	 9gHd4C1xAKLRjiz+UMUCYeujZVU2qwDeGHGMMumpuwk7g2YfifBROv46ynEyoL3ynLVCq
	 QbNRqE2Za2uhmfcn2fpsK4QjHwXX6zuQY2ifk0Kb/q9+WClTrrtXEwyPF3SDJU9J+qlBl
	 DWpuGQgMCsDQKr+rGubUY1wgDy34Juzf+0/ES6BrC8Ew3e7acOSmSQM0RDhHEnZuoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
	b=gsOt5sC8hNZoeZadVa+Zuq073ixuIRAvfAoG/+qJ28Fs8hBYKSdXkkHQn054e/PwxWOr
	 wBQABMfqaOuuz/oLQ1xspYZwtBv5paEmLgoThCAVzqTFxg/o/7bqAuZ+XqUL9vWgJjJ6t
	 L1WzHDGdB3pTJI7PGbOoLakpXmQHBt0SlwStCITGHOQtNtlJYPCvAorg0Gh3lh2wLyOpP
	 7bSbCKHLgr3C8ws6MW17eDmGg9BiRCifCpzEzp3eE/pTpoAn0Nf4KssPk3vEHY5sj6vrr
	 +KLJVqRR3DoXOz2/59jQporQ6OfrKQaI7NdstoWHa/q+kjbVKxAguM9npRWhg/7pUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEKRsJiX;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DBB606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEKRsJiX
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91e7fc8265aso10255016d6.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991405; x=1797596205; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
        b=UEKRsJiXOtvuARsgTxpv5m7GoDLCRr1ZOPD1dnDN7uNNOwPMdRgnq+NWd1NaXN3v3B
         BOeP3pIu22ckEfNkSq21orwNCop6pzXEUQgkjPek6ul0IlsZdj+nTJUIR7q0sLNMXiQJ
         UJEw/SWFwYaluFQueEAtYC59V9xGFYsODWs59/kKvReeW1gge6vfyICqtRaovZiAlFbl
         UKIPx8QIZXirTl4xtu+5IymHSJuQpET4wP0gg1kUSp2LR6kgfmbBZXU5GSb8kiGVgSeN
         qjJIJaa7FkmhQVA1Qjy5DaSA9sskNw2WcjdmI9qMrLo3AiLHMVNyXgNMUwo6S6FWO7Sl
         Vo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991405; x=1797596205;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
        b=nYXsg1XaXakJlKYP2JjeSblW5Zxo7sJoO5ERgYvT49/5kCuuvRfniLXoz/tCo36fFX
         /yN4piuSMHk8T4+cRKysTWWDWvbM5EPGF57nidiNTWJnv9LJtwlYBm/wp76mqYRe1mWt
         fHWpvE9U4jN05WuIewzTZzJUjpSwXBLQ5nQMrIb8Nr852VzBMJKchvrJ3ZEDo8J+GAoC
         pER5G2B69t03gGJO3zv3bJ3+o6bX37Ywo4ajTc14wTDHEdW/AwiwmTiSKW6W7XCkYvKb
         dL9hTQ1Qo1EdiyJKpOBv0V1o4Uv0Ho4Ieea3pw8/iqZOrojFiu3cLHUXLzON6XBq9qXU
         O69w==
X-Forwarded-Encrypted: i=1; AL+hErF23MigQDdt42g4Afc/bxkUSXFfOgTTr7MoMKQGnIAuVeFpajua9dsJsCbDXZRLRc+wKjnY+nY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q0m0WxsT6q9xDkVWFRUxVMwRGthPFgXS1QvTeVFVMWLMVqXlN
	oif2ZYUdgu11V56ONbV38rFaKhQksGdsZ0rPwd0xpVjAsvSm7nTflWC3
X-Gm-Gg: AZFdTZfuQaVXmG0NpbOpOQnWebSr6VUf3DFgqq18HSSy3ra9dGQ4P+bRKSJLEVzImLb
	JYnNREWFImJ9qzDCyZt6aUpegCawK5WtmH7cZ/MwgN5mPoVuWMwEmrTkjOOkgmWW1RW4Bzv7Zs0
	4Pb2Lan8jKMjVLIAXwSHW22GqtlMY7gZuUXOZR1Y4o2+0eyssPdHBa/xosBHbUnTOgEZ21IKoFn
	WPzYW/D0GLvRysOpRTm2eTOOApXpGdHRuRZkgccvPvjNJnJQP5zEMErAH+wTCZH2knQ7dX+kmYd
	HyOj1jpYdaHvWzLKgmJ8lcaO0raiKafO+C8U93I8GtEmxxWtorIqSzI625kAEsLU2bFGCx1TKhs
	i96SNXjFpAl1dxYHvnWTiSwNQJKFrNQQoS9dqC3YkD+75QQWLRgj1IpBNZWJuoY3AU298PjSyQJ
	382oLRV6uOELXTqmcQkI7hM2yec/+4sYSlKqBaLCid/00ofVWFR8s6cKsxn3sjaYpnrfXSVArtQ
	pxH9iL1LBdsCcWUlG7aryCZdoK5t2UXu6rTG6+3BqwxKgS3GnGeBcoTgOP9lnFxGI6TdQBJ8fZc
	SkfnIKDzzQBKugM88shUNoRvO3VJ1VAuzA==
X-Received: by 2002:a05:620a:2682:b0:94a:ce14:df79 with SMTP id af79cd13be357-94ae6aa0b3fmr364927085a.5.1796991405266;
        Fri, 11 Dec 2026 04:16:45 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3fdsm20030986d6.10.2026.12.11.04.16.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:16:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 07:16:43 -0500
Message-Id: <DNHWAEEB964P.2T97L7ZV2UHEZ@gmail.com>
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS
 hash fields
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
 <179698941606.3148.4300978971225346464@kernel.org>
In-Reply-To: <179698941606.3148.4300978971225346464@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
>   hash type
>
> --
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/e=
thernet/meta/mpnic/mpnic_rpc.c
>> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
>>  		en |=3D MPNIC_RSS_ENA_L4_SRC;
>>  	if (flow_hash & RXH_L4_B_2_3)
>>  		en |=3D MPNIC_RSS_ENA_L4_DST;
>> +	if (flow_hash & RXH_IP6_FL)
>> +		en |=3D MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
>> =20
>>  	return en;
>>  }
>>
>
> [Severity: Medium]
> With this patch the user can configure supersets of the 4-tuple, for
> example rx-flow-hash tcp6 sdfnl (l4_fields | RXH_IP6_FL), or the
> 4-tuple plus RXH_L2DA. mpnic_rss_write() was not updated for that.
> It still uses an exact comparison, flow_hash =3D=3D l4_fields, to decide
> whether to set the packet type bits in mpn->rss_l4_hash_mask. As soon
> as the flow label or L2DA is added on top of the 4-tuple, the TCP/UDP
> bits are dropped from the mask.
>
> mpnic_rx_hash() then reports the hash as PKT_HASH_TYPE_NONE, so
> skb->l4_hash stays 0. Every skb_get_hash() user (RPS/RFS, fq,
> fq_codel, tunnels, etc.) then throws away the hardware hash and
> re-dissects and re-hashes each packet in software. There is no
> correctness problem, but it is a silent performance regression. The
> flow label case is the standard PLB setup that rss_flow_label.py
> exercises, so it is not an exotic configuration.
>
> The software path already treats a flow label as enough for l4_hash
> (see flow_keys_have_l4()), and other RXH_IP6_FL drivers keep
> reporting L4 hashes in this case.
>
> Would checking (flow_hash & l4_fields) =3D=3D l4_fields in
> mpnic_rss_write() be correct here? Or is there a hardware reason the
> hash should not be reported as L4 when extra fields are mixed in?

I went back and forth on this after local sashiko run. The way skbuff.h
describes the l4_hash field made me go the route I did:

    @l4_hash: indicate hash is a canonical 4-tuple hash over transport
        ports.

    PKT_HASH_TYPE_L4,  /* Input: src_IP, dst_IP, src_port, dst_port */

However the way skb_get_hash() is implemented suggests that the l4 hash
is less strict, and could perhaps not include the l4 ports at all if the
ip6 flow label is present. I'll hold off on respinning for now.
