Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845579;
	b=oFjb2mxgdJAxBqtUVR87S0f+xhOH+VXl48v6jE91CWx1UJZzLs/gujHU7hgTxGL1KuFs
	 CKXvfmvOodPt9g473eHNAkn9gS5bI2Gr7DUenPZFIYvYUXQbNFU9Dnqyq7ML+XSxcYYL0
	 mGjrqLkUKcAqK77tVE8NnVKncjGR01UW3RgaFEwUxHL1MlvazZKeSW0cdZyBVQHMUA1gp
	 ODrz7pRU9mTGXAtvdafg8vxYpm/Ve9GMjApWmBZFxAd5BsYXgk330wRmeq7wTGbez4YwW
	 WX0eGpTeY7P/PxvdkkT1rJcO/7AES8L99V/LgOZSUF5lZePMzFg0pLR8yFdP+7MpFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845579;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
	b=drm2IW6eEiEzQLH31qVgbDVqAh+9JwMr1AZ/4vt2UJvl1bUvL3L9XJONLdVUPdpeF5ZV
	 K9pY9aDg9qG+jka9B7hQcVVo3zrsyz7Qpb+XXUaiQRO56dSqm2O1SSKcc5pfvvSxp/foM
	 ghSsuWO4/vVJlAH8fEGL8pqVl+q0znu3QrlVLJGvqa0dc6CA89OU5Pf1FWwMBZ3b4+4fm
	 Xh3YHiPFHECVXoP2vSO2QoHkBW9B975JRn7Gw7L0ezrzuj/u56bfkyYzWPjtXQg52bZUt
	 Jz0PLTNACkHgBKLOHXnHUHn3ZLQmtcTvGRumeWbgN1YkxoM7CWmj6aArm1bCrsTW4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FjgKxMYl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pcaPmJYZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AAE606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AAE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FjgKxMYl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pcaPmJYZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797845576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
	b=FjgKxMYlN5VIxS78iRJWlRTTMgD7WfD/0RTaftqqZHXjbVVywU188FD+wzOhWdED111Z6O
	znjSkGnbillIJDm17Or3FOwQ9a61ITc6G09lnmP5j1gXskFyQkSMAe9DVd4higIo/opgTZ
	70eyyzCpLrULSkMw7mm2cUwVYvEmv+4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-Pu35ZP7hOSeSJBTVpk33iA-1; Mon, 21 Dec 2026 09:32:54 +0000
X-MC-Unique: Pu35ZP7hOSeSJBTVpk33iA-1
X-Mimecast-MFC-AGG-ID: Pu35ZP7hOSeSJBTVpk33iA_1797845573
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efefd7bf4eso286811f8f.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797845573; x=1798450373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
        b=pcaPmJYZJmTVczeCfXVcg1Vb4JyVJ0qXPNNsZJuSdqqDvC4FJAQ+gwdEe5rIC/SLNG
         CdZnwMeV2OfIve9CiSbkji0cp0p/iSagmjl/T737CA+ndVfDvyj8bZ/Di59iLTZxQKz1
         2WFfHN3OZ9bnbF8nbIdiPKobrsLOAw3I+YRSisYczPymyxgsAudU3Z8KVreZeYoWUjmJ
         QvsPOTRi1+4aZKSa86WDrTQopnzFt1Pyv193cMQ4K6buHlnUftvBLtVYZGd0KDi7CODI
         eZqbHL7eTR3FDDjM9OvY3gX0m9a3PyutBG6jkwrjhJ0Y0qOw5hKdGrAhc/8Er9tUN2Tf
         b1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845573; x=1798450373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
        b=STcogxcfzwU3h7tWGKZIjps2waDiQSBXPLpl+1vPIGIsagVYef6a6zZphn42QfP+cW
         n0Yx36r4/CYx8MqQ3ViMKw0UwCtl0r0IY3elFw9XZ7uZxc3MuLcVOXvlFTUfOfIDAcs6
         aOBifpjZu2TwRNWma9WgFUaS0kO4PIgHS9+6XWcxPI3zjoe5X+yv4k2RaeE5B6SB2q7C
         QpmkEoLPYidA6W0Uns4GX6GDF3u8u+qrKjdG8YHp7ZLo7BmoB/V5WIwiATYpD9q3kKUy
         T6Mi+JZYRfKxb71C+ZLwS+yxhyyxtRMlrzq5/+6VpDa2eksKLkZ3agOAD+bv4hQ+P5fv
         8kzg==
X-Forwarded-Encrypted: i=1; AL+hErGOpFUCdN7ENwunRFbxiJbSFbm5BqfHTxTuy38rup1Z2JJQHpGJPtN5u8Uwakw2DhmHDs84kSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZWi/QVrK6ucUafzEgLPFiEjgXkozgIi7rGNDKd8sFvCUaAriK
	sHsPK4EJXjBktyUyxlJu6ddWXuAopFyu8dRX4lw0E/k9xmV/rL1gDOUmMjOIO/OD1MeRFwenicI
	M2HkHklDIlkdD1kKf47lVJKMxxuYbai3Mgmu1Et92p1TDuLNM5IZdld6Byg==
X-Gm-Gg: AZFdTZc0MxiO7/gV+Rhf3jC9SMPDLZ4tR/yuvtTrQTmkt5EIWMVPYZV2NfqAaDAB5Vj
	uYFlWmfmarHG/LOteH+wLrbqLgdMNkS4LNlTYhI+/YqTP0ikH79Vmksf6m8TIHrJ+tW53zHiNDs
	aV7WeY2KeeisZXyL/lrVm1lEE3t3Hpul9zOmesTw+epYeQQ3zx39y8mU6SXPa9K7T+iF6rF+rL8
	YNzxMwpU2qmYpJv+zV4qhG2EtA+hWk3/aZ1hMVP9C8byaJHtc0ajiaUjDT3BbmBLPv1WMJxoPuC
	IHgdiSg6kFvAdjhIDK4ozw49YdziNhpLxwas0Fr0GTC3Emdu2+PmKmDLTo9Tu996EvfqCkgqIhV
	I+rmgq1x2hC67qdbltuX0QsiOFgqxBdMDyCJTTUyWSVdFfVIli3y1wW8TjXy/GEH4Ksxi9ziz8+
	U9GbvAbugmFPJl3yNA+45HM69TdC0m4pckWFUQPcWZvPNHb5W5htovjYQ=
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr2848187f8f.16.1797845573180;
        Mon, 21 Dec 2026 01:32:53 -0800 (PST)
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr2848133f8f.16.1797845572775;
        Mon, 21 Dec 2026 01:32:52 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm2945373f8f.31.2026.12.21.01.32.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:32:52 -0800 (PST)
Message-ID: <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
Date: Mon, 21 Dec 2026 10:32:50 +0100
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
To: Enno Richter <enno@nerdworks.de>, netdev@vger.kernel.org
Cc: ipsec@lists.linux.dev, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, "David S . Miller"
 <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Antony Antony <antony.antony@secunet.com>,
 Mark Gray <mark.d.gray@redhat.com>, Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
 Beniamino Galvani <b.galvani@gmail.com>,
 "John W . Linville" <linville@tuxdriver.com>
References: <20261220053559.16002-1-enno@nerdworks.de>
 <20261220053559.16002-3-enno@nerdworks.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261220053559.16002-3-enno@nerdworks.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 06:35, Enno Richter wrote:
> Unlike VXLAN (which defaults to ip_local_port_range), Geneve defaults to
> port_min=1, port_max=USHRT_MAX and therefore hashes 1 in 65,534 flows to
> an outer UDP source port equal to its destination port (6081).
> 
> When Geneve is protected by transport-mode IPsec with bidirectional port
> selectors (e.g. OVS ovs-monitor-ipsec + Libreswan with equal-priority
> leftprotoport=udp/6081 and rightprotoport=udp/6081 connections), packets
> with sport == dport == 6081 match both directional XFRM policies. Across
> all four possible equal-priority policy orderings on a peer pair, at least
> one direction drops every packet of that flow on the receiver with
> XfrmInTmplMismatch and UDP_MIB_INERRORS.
> 
> Avoid emitting sport == tp_dst whenever the effective port range contains
> more than one port by deterministically advancing to the next port in
> range, preserving per-flow hashing and packet ordering.
> IFLA_GENEVE_PORT_RANGE,
> Fixes: e305ac6cf5a1 ("geneve: Add support to collect tunnel metadata.")
> Fixes: 8ed66f0e8235 ("geneve: implement support for IPv6-based tunnels")
> Signed-off-by: Enno Richter <enno@nerdworks.de>
A couple of questions here:

- On top of this patch, is patch 1/2 still required to address your use case?
It looks like that the problematic sport/dport pair will never be picked with
this patch.

- Do I read correctly, or setting a tighter geneve configuration would avoid
the issue, too? That could be done by supporting  IFLA_GENEVE_PORT_RANGE with
iproute2, or switching to ynl to configure the geneve tunnel.

/P
