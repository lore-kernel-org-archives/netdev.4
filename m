Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511638;
	b=F1MvlrUcxb3C7tAEih0INs8rQjGMgiBdtQaxx3q8jX6KPM7kv64o3FkxVAVs1SDgKEeX
	 W0s6rdKxPK6uSyzpwsyFt17R7w5g0OWuQwvTd+leWU4Ei5D5O0yqOADT90svzp8bJ+y6a
	 YJAmmzkKQBegO3lQPj13tbzMRQUKVE2wA7DUHjlg6oh3cgF7u7T6OT2bSd96SSRx387uC
	 q82Egn7kUk4GLYHxnxSfNwCR30qVByDC+aHGeWNawWjKx8IS1evGWhYRIunQs7VFdx07y
	 oLmPBJ6eadm+Nr+wNIEIp1Hw2xjGF44Il2grRgPi27VdCQMSCFmGgvtsDGK8V5xM+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511638;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=HDoYpJdRxqhBJXwISM7FPIwKpvgZ+bYUL4SWBlQW12T+RkOQ5FiZptJiTSTn5FnCqH+v
	 eJfol2y+CtCMRqHzKvDtaIzjm5pluQbG/JC3+YQNq87nI/84CwAgdCgx7XoIK4GlQfJjn
	 ifX9rnEtjk5f+kTERCd6Dis89kf0Yqm/fSTWjZkIbodsQe7jTBw8LbgKmYfhAmhkNnBYl
	 eutMPkPs3eufg8j8O7vAS2wrxM2vI7QiUrOucNyHPA3m2AxWuHMPgVaTiFXI0n9oAWXgn
	 /huyDyK+8nYcAyJUpug3v0qohDnE1Pcq/iQSs8ncu90pUNJLo0OxITfKK6oPAiaCHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UhKyMaqw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CE0606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UhKyMaqw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797511636;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=FCDyG0DEentYsTXXrjcbyoytJn59/SJa2vyOaFau7zVy8mKJE3iJjSURWP2vZU7Zyw/S2w
	jQXBrhIxBaRnUgVJQfFGV/+z9Bg9BJpE/f9XS+e6ui9b5nM4WY9paNSX8oUWa8RmM6rDBC
	w/Fh1UBvoubHwH8zyLxqTm8EqwmNuPU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-94-m1lY2plyNRaM8ft5VmC2ug-1; Thu, 17 Dec 2026 12:47:15 +0000
X-MC-Unique: m1lY2plyNRaM8ft5VmC2ug-1
X-Mimecast-MFC-AGG-ID: m1lY2plyNRaM8ft5VmC2ug_1797511634
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso4546175e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797511633; x=1798116433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
        b=UhKyMaqwOnTk7ReWI8594z8/aK08kXfCctBhmCTQXJt6f2uhtIjY3CBww7jH1r2ATk
         zdKOQYiGarpHVqKqfeCV1VyMfkppjsfCYx3OthjljRUk0CJr0BQYrB6QtNtSiynCMR3R
         dIvcqGBezC2qYN7kbbSYJ45vJQZgfdn6aBvSd2QwAPvS0OkU9TVf6p+LfTmIYL6DDS3q
         PH76khzaxjzA6W7IYbZD4Hi66IoMPFRGJTCfo+YF1DC9COgwRvo8emNrnOpi1R5wx+hy
         4Av2otJpkj6WACqdNZrglfByvKqK3AiWGWgtFVFsloTh9DTMvlclvihXUYWHevBeAAN/
         8JyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511633; x=1798116433;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
        b=IM1t3EWDZZ6b/22M6F/vN/njCwUx/159DJVo5zn3jRmrCHYKDBhJw/Htpa1MIavDCr
         keTPtpvkSzzWfteUXXp/hhGU3rh7hI+NPUuTEDQotgUbEOEoWM0WE110hOZQyy/oJhiG
         ZzlJwqejdnAvDK7z4leHMLrkoyRzVkKjh7aRYAqnSGrNj8Q5ik4aQtsCrsDtJp+df/n+
         AR55VaB7kg6Vec0OdQnJyOmFc/2OyXiKTU1bcZtheXtWF163LhkmijXZ/3CVsG/9ZhV/
         agwN4DYpaQcTuaEgLta5GZYxHaABCOY/XJCy/3g/cnq31DiJHbUeg2UMZYvstRnL+X1v
         +Pgw==
X-Forwarded-Encrypted: i=1; AL+hErEh3Mhax8pq3efuFh/I5FIGzpyKyJ7YCOhVGfc9zoKdDqvNuxqpB3O9WnltQN/ua2z8o8GhKHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT20urxfLncEdgHD+F8Ex88N6XC5gRIXjUm/gMJLf9VjUXer2I
	YgHZ8k/aOEyEIaWTr3QlQoP3vPF+Jb/8kqS2J28+HyTlxaElyKY5l2gHlup6z6AkqtHmda0BsN4
	lalGBXbhYCIiV35rdVdzek9BLRirD8yXhuXe50G8r91/NWXWlxtf13cy3CA==
X-Gm-Gg: AZFdTZeKSdCEkWtES7Z1BHMi4BEFBN2LzRQ/iiwtth87SmN6EOq7LBW6rzYV+IoIvjC
	aheen3NF7Q2bfS4bjJ/vP1oZVbHeV962dUJj/nIB7XixM87v6YaG47jwr5a+Qy7w9utpd8DXqwO
	0XMvJ1l1pcFSCJkhBTpeU/IgpI+HXhRfguQ++9gXggmkwxgw8m1wlwm7QL6ixfVW0Eazf6t19u7
	TgPT8bNKS8x3H5xp93Pxjpsp0b3YdT09GOi2Q46qO4LGvTMlRu3K5A2Y3bcAGGFiHsOHy5bwvev
	1dNoTMWPWkbJPIlDYuSeuEzqAOwyJzCdBXNunWO9L5dN2ejgYaHoICFP6sBhdqt7orsxvo8sFWm
	sQc7Y9fBCNfMIH7xbWTRfSKKNL+nJBX3v+zQNO1N85DHPASz4fH5ay6Kn32Q0mKsR2b52EUiOXZ
	3z62FREEhtJiGZlrvkGrXwU2aPJQJ6QF2cqpBoGddsGarrnYnJfsU/Klo=
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27220085e9.12.1797511633648;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27219725e9.12.1797511633201;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm227683625e9.11.2026.12.17.04.47.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:47:12 -0800 (PST)
Message-ID: <0377b52e-3f4b-45c1-9677-cfeb2c7d4cbc@redhat.com>
Date: Thu, 17 Dec 2026 13:47:08 +0100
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
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: Paolo Abeni <pabeni@redhat.com>
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
 <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Content-Language: en-US
In-Reply-To: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:55, Paolo Abeni wrote:
> On 12/12/26 13:35, Alex Guo wrote:
>> The NETC switch keeps FDB and MDB entries in the same hardware FDB
>> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
>> netc_port_fdb_dump() walks the table for the port and reports every
>> entry it finds to the DSA dump callback, so groups added with "bridge
>> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
>> entries of the port.
>>
>> Skip multicast addresses in the dump, as done for sja1105 and in commit
>> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
>> The skipped entries still count against the loop limit.
>>
>> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
>> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> @nxp: could you please TAL here?
whoops, for some reasons I missed the earlier ack. Sorry for the noise.

Paolo
