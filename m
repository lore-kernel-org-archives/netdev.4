Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862907;
	b=VVuEf5X5Nhxrh75CerFCi02aBjI1VcXHI3sDTSPKpREZTguwWjTAHeTDZsu5t86MklZR
	 3I7eBMIPldg8zCw3jdgFpr78u6g5ONXdawBKeErSpNExvl553WNh9awFiTOYhLL292ndI
	 E6baLOOBsIx8YlydKmtQTRRh2i6vveUAYxICaqHZjLkiGmPBR3Ujv6nNTd4C/g74kBsxk
	 u/CHTprECewRfnyLNHEu+JJcxVU/ZN1onnoKbHdviwJd90GIKqszZf3NiJmnQ5KGMqkU1
	 A+EziVamPaolYdAifL9QTkXbbaCMd9BE17EX749mEjfSEMcUFwafPurN7RpSmvkM2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9XyxMuTFtlwf/zTe3rle2d2wpPcTHM3ullsHs/6OfAM=;
	b=LPpS6p6V52QPMwdx0oRSZSw3s9FCIgtgLZPfO6FIZGpf+R0GOGIfNpvhsCiumuKp+YFJ
	 FtvCDfTjAsXsBdOtOc95d0Zr7OyfVbJaCbJqPikPDAMvElXLPSo3BlwX5LW2tOzu8hiLP
	 ZuPQLlAlt2/uSJU1xoTAXs7RgZk7S1z/d1vlka+/QsAp3M1U/qvb2xmx7wrQkSyBBye82
	 RpqSF6+shvjTaP0edsSEW6k9CDrnKcJdiEtrz+eu/fe0hr1KJ73CVI1Q0D+dDlAy+78Ys
	 tUvZ8YZCYRcw6X7kbn1XzUJ6ILZN6/xCw/mRyfmv2hgyzaMRrPvK6+CsPE31zg4zlRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjfaISUH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p+kewYGA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571FD606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjfaISUH;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p+kewYGA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797862906;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9XyxMuTFtlwf/zTe3rle2d2wpPcTHM3ullsHs/6OfAM=;
	b=GjfaISUHeUCt32qValQfEk0WkfHOZBP8JMY42KOl24eTxAsZhABfKcbXNAbOyDIEqryOfb
	Tvs9SEqLLXX5+ttDKyVIKOsF3VPYUo66Uti8RmufAwJW83tIytj4NzflOZmbZRiUJrMw4P
	hrty0ZU/qHn/mNS56ziD64iFostJIXg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-541-1ESaXzaoOvudf8IOHOEgmw-1; Mon, 21 Dec 2026 14:21:41 +0000
X-MC-Unique: 1ESaXzaoOvudf8IOHOEgmw-1
X-Mimecast-MFC-AGG-ID: 1ESaXzaoOvudf8IOHOEgmw_1797862900
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ed53c7adf3so2066385f8f.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797862900; x=1798467700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XyxMuTFtlwf/zTe3rle2d2wpPcTHM3ullsHs/6OfAM=;
        b=p+kewYGAtXofyEZW8ZuHeG7aarIUiz4WBNvKzGJwz05hBSYfDmuiKnTeAp8AmuYyic
         XiY/GB1ls/PWMLzCkq3pGp74X1kfWhbhHbQ0mBldheOjZeGjxaGouljs2/i3cAauTdPI
         TdhW3lJ6Q8oPS8kz5m5TV1WQUnOXsRrREiSg6EVdH7AuZtwx5IiVUlFb2YIyFN1DIM5w
         Fbn0qkbLokW/rBeU8/YQJovBiD6vn/dduC2i/oa5cJWDthtAKp1WjOhLoXEh696B2UpR
         qYTOpfqq8RnxhpTIBDcKiDf7+zkEXGoh2IkRVwMoEr02WikekaDH/TO8bvLvKcw3YJFi
         O6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862900; x=1798467700;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XyxMuTFtlwf/zTe3rle2d2wpPcTHM3ullsHs/6OfAM=;
        b=I9t0pYJ5BauftDSaP179lYVAMCbydAz7q0z+nkX6qZ6lAIgzLQ1FAs0sWZI68wYhyX
         MrmcNYFzvt3FhkR8X4C+uldEIFgf1uVrsWkwuhHI6nnKryNsq9Wgg1+nmhCQc2oRl4Xv
         ad3M8jE9JNgNFW5FSho+LK+/lPKnStVPVzfg5YnDLEdQxLQK+feQlfggSb4FgH2yipC3
         U6MJSJkS2/HWuviD5SKPt+po6tqMLYGd0ns7bW5VdSG4V0d7iVZACzbUD5/XO7Ot8UVo
         agcwmFmnnHutT0XLWSHoQFCvp2bjN6W5g9NOXmZ1198ALxi8aJLrROrGoib+VttjXLHJ
         60jg==
X-Gm-Message-State: AB4q+uGLJEr9cim+4WATfbhZltdO9hVbFl7KG5YIlL9e/UOdLA7ygWWa
	z7hTryRqoRswSxIBzm0vH4uA+H4rHl3acsuEsau9VhpAw95ehzhIB2SsXQ8YE7A26KXgS+pgTB1
	GXCt+3H1wAwWsErAFEbEabD6tjFS9ye3IlJtWcD9lQhLXyfsw/zrgNFPtBA==
X-Gm-Gg: AZFdTZfrofHIdnTPmHV1P6aevndx/VcMcenaRHsSO00PbAwIsZ/rkT2WEvJQ+Ut6GVB
	/LaoLHkrT+4UdxeEJx64mj9A6qbjJUNJuOsRdKTc+d6aMTgP9Q8UU7awfdbC+gLKAdwpW/sToSK
	wZlP8kwfFu0z8N01IbV8aEv2HqzhNplyLpLvOFFYhkDSLD+lXxX5ROMi1RSiQtIlbPZVWW1CcGH
	zt5rw29VutIgqH6mqQUSUr+lB3qndDBCHH9rcs+7I300q7KJc6tKUVLeP0EuEZHZxGWpVj4s/oZ
	wcPkFWJT93vNtVtwUDgDMwMlNuHPFtYC53EmIiojCD4Ou8SpduZzZorvWHjvtMF7/Wv9DDJDcPC
	EjlaYoOOl/32qi4PGI+pKQivxfTFJoR+VAEgIRNCgO7EwDkFb4VWEXTnS+HwO+nGLp6oxYmVq7x
	TXSHw5rrkAanzIf7PEqCvGu1tzlnfnikTGVl6ezjtt8SH6liMYvD3Xc3c=
X-Received: by 2002:a05:6000:2507:b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4ef959de8b8mr7931667f8f.42.1797862900289;
        Mon, 21 Dec 2026 06:21:40 -0800 (PST)
X-Received: by 2002:a05:6000:2507:b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4ef959de8b8mr7931627f8f.42.1797862899721;
        Mon, 21 Dec 2026 06:21:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm11937292f8f.0.2026.12.21.06.21.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:21:39 -0800 (PST)
Message-ID: <59156bb8-4337-4f69-ba93-321216016da6@redhat.com>
Date: Mon, 21 Dec 2026 15:21:37 +0100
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
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal
 to destination port
To: Enno Richter <enno@nerdworks.de>
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 "David S . Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Antony Antony <antony.antony@secunet.com>,
 Mark Gray <mark.d.gray@redhat.com>, Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
 Beniamino Galvani <b.galvani@gmail.com>,
 "John W . Linville" <linville@tuxdriver.com>
References: <20261220053559.16002-1-enno@nerdworks.de>
 <20261220053559.16002-3-enno@nerdworks.de>
 <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
 <20261221134157.14895-1-enno@nerdworks.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261221134157.14895-1-enno@nerdworks.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 14:41, Enno Richter wrote:
> On Mon, Dec 21, 2026 at 10:32:50AM +0100, Paolo Abeni wrote:
>> A couple of questions here:
>>
>> - On top of this patch, is patch 1/2 still required to address your use case?
>> It looks like that the problematic sport/dport pair will never be picked with
>> this patch.
> 
> No, for the OVS/OVN Geneve (UDP/6081) + Libreswan use case specifically,
> patch 2/2 alone is sufficient: once Geneve never emits sport == 6081,
> outbound packets never match Libreswan's -in-1 ('sport 6081') policy and
> dst_cache is never poisoned, eliminating both XfrmInTmplMismatch and
> XfrmInStateMismatch.
> 
> There is also an explicit trade-off with patch 1/2 in its v2 form:
> because Libreswan installs the unused 'dir out proto udp sport 6081'
> policy on every OVS IPsec node, patch 1/2 ends up bypassing dst_cache
> for all OVS/OVN IPsec Geneve packets even when patch 2/2 ensures
> sport == 6081 can never occur.
> 
> Patch 1/2 was kept because it fixes a separate, general bug in
> udp_tunnel_dst_lookup() / udp_tunnel6_dst_lookup() (affecting Geneve,
> VXLAN, and bareudp) whenever any real outbound sport-selective XFRM
> policy is configured (e.g., 'sport P -> ESP', 'sport P allow' above
> 'dport -> ESP', or 'sport P block' / alternate SA above 'dport -> ESP'),
> where inner-flow hashing can otherwise poison dst_cache into cleartext
> leaks or policy bypasses.

IMHO such change (patch 1/2) is a layering violation and should be
avoided. AFAICS vxlan avoids the problematic ports pair by default,
and both geneve and bareudp can be configured in a similar way, even
if it's not the default.

> If you prefer keeping the two decoupled (and avoiding the dst_cache
> bypass on OVS/Libreswan deployments), I am happy to split them and send
> patch 2/2 standalone while handling patch 1/2 separately.
> 
>> - Do I read correctly, or setting a tighter geneve configuration would avoid
>> the issue, too? That could be done by supporting  IFLA_GENEVE_PORT_RANGE with
>> iproute2, or switching to ynl to configure the geneve tunnel.
> 
> Yes, on kernels >= v6.15, setting IFLA_GENEVE_PORT_RANGE to exclude
> 6081 (for example, ip_local_port_range, matching VXLAN's default) would
> also avoid the collision.
> 
> However, relying on userspace IFLA_GENEVE_PORT_RANGE alone leaves a few
> practical gaps:
> 
> 1. In OVS/OVN deployments, genev_sys_6081 is created directly by
>     ovs-vswitchd via netlink (lib/dpif-netlink-rtnl.c, passing only
>     IFLA_GENEVE_COLLECT_METADATA, IFLA_GENEVE_UDP_ZERO_CSUM6_RX, and
>     IFLA_GENEVE_PORT), not via iproute2 or ynl.
> 2. IFLA_GENEVE_PORT_RANGE was only added in v6.15 (commit e1f95b1992b8),
>     so existing stable/LTS kernels (5.15, 6.1, 6.6, 6.12) and enterprise
>     kernels (e.g. RHEL 9 / 5.14, where we hit this in production on
>     OpenShift 4.21) hardcode 1..USHRT_MAX and have no netlink knob to
>     narrow the source port range.

Does not sound a compelling reason. Even this fix would need backporting,
and in general additional patches can be backported to stable (or distro)
kernels, as required.

> 3. Unlike VXLAN (which defaults to ip_local_port_range and naturally
>     excludes its IANA port 4789), Geneve's kernel default of 1..65535
>     includes its own IANA dstport (6081), so any default-configured
>     Geneve tunnel over transport-mode IPsec hits this out of the box.
> 
> Avoiding sport == tp_dst in drivers/net/geneve.c makes the default safe
> for all callers (OVS, Cilium, iproute2, ynl) and backports cleanly to
> older stable kernels without needing UAPI or userspace changes.
I'm unsure that patch 2/2 is a good trade off: enforcing a given
behavior to deal with a specific configuration does not sounds good.
I think we should avoid hard-coding policies into the kernel.

Additional note:

 > diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
 > index 0ab729f05..a381886a5 100644
 > --- a/drivers/net/geneve.c
 > +++ b/drivers/net/geneve.c
 > @@ -1379,6 +1379,26 @@ static u8 geneve_get_dsfield(struct sk_buff *skb, struct net_device *dev,
 >  	return dsfield;
 >  }
 >
 > +static __be16 geneve_flow_src_port(struct net *net, struct sk_buff *skb,
 > +				   const struct geneve_config *cfg)
 > +{
 > +	int min = cfg->port_min;
 > +	int max = cfg->port_max;
 > +	__be16 sport;
 > +
 > +	if (min >= max)
 > +		inet_get_local_port_range(net, &min, &max);

The above fallback to inet_get_local_port_range() looks like a new
feature, and a quite strange one. i.e. setting [5000,10000] as the
port range let the kernel skip 6081 as src port, setting
[10000, 5000] will yield the same range but without such skip.
All undocumented. Sounds quite hackish.

At very least the above needs explicit documentation, but I really
suggest pursuing the explicit port-range configuration.

/P
