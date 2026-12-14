Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243496;
	b=Get/Cg0/b0WfL9aV5RqciH9zaKGsDcP2SYdWYSAkLDZ3v830uJLAG1UaXozRcQWbS2pK
	 J/ZS6edD1qFpTWLeYWiP3x58B7Bgp9n0SBLO5B3sKo31+GVB1hLvH+VY1GYcWOqR30oWC
	 jIAANAoyIJCaQG3fOOwX0+pP4qgd5Ok3ig7Re2Zwj2Z5g787KOCI1ba7X6YnT9DdQJDC5
	 3G4OP84qGv6+znymVSzYphpd+Y6tzwGGvXZwAxyP+Qc3sATelmyBoEOV3eEd76o6ZKqOy
	 fIPTf2eXBDnTm3nQGM9aiKfqnSLTv+Hd758FRfEi1MOmpIRn5BV7L7FqViQTze2gMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
	b=fOuJdOyuIbWo9mL66iIYiA5nU+wZmgH+RNtMC+eD2aCcAqIKhTY1d4PNs8gCHr3lmTAw
	 qGymdDsnB6ziaXm+BTUI+vOtsMnUQocWVHsRsRWXd111ps5rvN0L6r6odTKNGaxnuBwT9
	 Px1QJIP6O24K5oaAAbGX+Sc0rGPMQrNkkKMypfP2cS3EGrWFXC/xvptSZsHLU3KageUFi
	 uQno86bNCyv015GcwdmQioxL7P9JLIN84Vjc1ntn7NxJiplHQf2ymX2c+xCZyQZFgyQGu
	 gV/2n97AdlDxYzy0yqz2WS7PzTWroIH4bp5/rrPeHszyK4sK46Usam4rCS19bjjmWxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=kEUWmF8r;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215AD606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215AD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=kEUWmF8r
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2411072f8f.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243493; x=1797848293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=kEUWmF8rodK4gGOFfMVX8QlRhYbBfhUHL9tkNj7ZM4rdWXfOv09DVtPjFF2XchCb2l
         EMG5L0FXYyykUj7FMIzf8iU7wCiwV+wqEZgXCbWbJ7tJt0YJ+6NFtsHaq+fgxrxrODWR
         0QhwpauH6YqbhfgT2rjeJywXtRZI/sXAdmE1OCtao3tWo+TsgerF2jPACv3Vdi4x5UBd
         Wf/tHHIwb2Zn3xqRfm+fqxRsJVZvA1JwVHccpcJLQFO9TewY+HXgCjjaSxPc0nv7BX9f
         daXBb0GcQzK6iLsW0zQ/0exgVFbdlpv91S8jdTcb+DYuSR/djbBTrZFDNIE3DQEUy1s9
         qBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243493; x=1797848293;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=rbmAbWUN40rrH7UnhJfCQPMg/msXz9RattYgSdUZTRqAtNHqjG+8Yel/SGCh/b3IDg
         aneN8fbgFFf+2cFBlXTDAJ9fRI5NNffTFZxVDJ7Ai7Mshrm2nbwk6GMaECkVusvtyJHB
         XyHi5smx3wmHhb496BvMhcdj5ENUE4wTwY+Mf6PQCCfAI7VSRIoZ3YQruCgavEaJE2dg
         DtydE3z6hOh8nH47T5I4cwpgtb7vkKlP8HpKmzI2PKYWoDM0Iy6UarVPWYBJLduuhBT4
         IO/qgOnTO0wBdtCr8O6en3gryvXp8q7OpRDHRTFthuOockTxicXngGFFso1+i3MYkUr3
         4w9w==
X-Forwarded-Encrypted: i=1; AL+hErEbv2DHHrnqivtlQPmzmkdTUtUaA/WdtvkURj5++M5Jswi8/JCEGBQ7fmN/mznbPHC+RDuVs58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWF4kfwZneXN+Ml83+uJb/8r/q5++ho3H6VukXIJts9652VuV4
	PeYAgCJ+rhg1dpZuUoxtRFkhnjKsjf5r3aozoMkKNe7QjS+dMgUcEgVplaYQjlLF9g4=
X-Gm-Gg: AZFdTZfcLHoDA6EhPJqw0C+S+M0sKoxPvRqweTrKWU3p9hQZnsO2gY9Ov9HRmDSZbzb
	x+x89iXDdA8+jDyWXtd2l0yX/2ZXomUvxXejWOv7PniGJn0z3rLk9k864wFfepwL+GnPqoHAaru
	7uALO1m7npVqj33wtBNoT/xwIvbgthyQSMNHP1YYlwo2GJiTI5Wt644/MMf5fCeGnuYDN1y2EfB
	gTqVldRRB6dI+QxQ5P7BcDdw2WB96LdIERdmw/LvMTNUF/h87kxXGEXGGzg8tY1wmQbAqSpAQUb
	arYqQ4sSTssnI1WWSisT47n7zIZwpxWQ3CLnkrdrb5LqsuvqMOwd3lKeEnuSy+TrJoNZOxfyv1j
	ceaZpKYrbelmT9AcivRwphXRuKA0W1x8z2SUNpFTAVmUgbLmSpEVh5SWUrOErMhQHUeYVJlwXZE
	+VyEbn0K2EgN10z2O90xd0XBb1fcGC7OOnYlUVjYFnWpvNK9YvQipK/4krtoQU8JhTaZEaB8E4J
	GK2SCTWmVe8ucDVfsyQfvzBPYHzcgBQp61x9gz0cUO6h4RSuzu4Jw2M+uFGFzsX3owqC2zAih4c
	MRFNXNt7919lUq5PzGKVrnjL916eM0dLGz5x32JLXyw49LVNKQYMRDMsdM0=
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr8641607f8f.35.1797243493272;
        Mon, 14 Dec 2026 02:18:13 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm8500751f8f.20.2026.12.14.02.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:18:12 -0800 (PST)
Message-ID: <a93fe25a-e455-4a31-af17-cee167cad4a8@blackwall.org>
Date: Mon, 14 Dec 2026 12:18:11 +0200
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
Subject: Re: [PATCH net-next v2 1/3] net: bridge: mdb: notify switchdev only
 when a group is joined or left
Content-Language: en-US, bg
To: admin@wizle.tech, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
 <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The bridge notifies switchdev of a port group not only when it is created,
> but also when it changes: on a replace, when an IGMPv3 or MLDv2 report
> changes its sources or filter mode, when its group timer turns it to
> INCLUDE and when its (S, G) entry is blocked or unblocked. A host join
> that is replaced through netlink is notified again too. Each of these
> reaches the driver as one more addition of the same MAC address and VID,
> while the deletion comes once.
> 
> So the additions and the deletions do not pair up, and nothing can count
> them. DSA counts the MDB entries of CPU and DSA ports, and an entry added
> more often than deleted stays there for good. A driver whose multicast
> entries are keyed by MAC address and VID cannot count either, and when
> two IP groups share a MAC address on a port, the deletion of one of them
> removes the port from the entry the other still needs.
> 
> The MDB object has only the MAC address and the VID, so the changes do
> not concern switchdev. Notify it only when the host or a port joins or
> leaves a group, and send the changes to user space alone, as is already
> done for the offload flags. A replace does not add the entry again, so
> keep the offload flags it had: user space gets them with the replace, and
> an entry whose offload failed stays so until it is added anew.
> 
> Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_mdb.c       | 35 ++++++++++++++++++++++++++---------
>   net/bridge/br_multicast.c |  8 ++++----
>   net/bridge/br_private.h   |  4 ++--
>   net/bridge/br_switchdev.c |  2 +-
>   4 files changed, 33 insertions(+), 16 deletions(-)
> 
[snip]

Separating membership notifications from state updates makes sense.
mlxsw already refcounts per-port memberships by mac/fid so duplicate
ADDs matter there too.
Can we keep explicit REPLACE as an offload retry? For example, add a
permanent MDB entry before adding its VLAN to an mlxsw port.
mlxsw_sp_port_mdb_add returns success without programming the entry,
and adding the VLAN doesn't replay it. Today REPLACE after the VLAN
add installs the entry. With this patch REPLACE only notifies
userspace. Retrying only entries marked OFFLOAD_FAILED misses this
case because the first ADD returned success. A retry should reuse the
existing membership without taking another reference.

Input from other swdev folks would be helpful.

Cheers,
  Nik


