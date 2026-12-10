Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944373;
	b=nxgi5wViEUYXpkR2851Ks7sITjeAHZfJoeqPJEODEmWhbxi/s0Yj3D9XUXVDQqfDkbn5
	 lt4v9Qv9Ij4xQE0qU/ZezJ+c4OYMG7m8pB9nuG/uI2+7g1270aI531fU9MeF76kVtENru
	 QzqhTkPwmrGuZWZYtv9dejMZAAP9jVor4DzZxYOQWqm8u9LM1nYPn/TTB929R/Vrqleo4
	 3hNft+hOGbr2uFrWNfylM4m9Z+uUauecQv0191oR4HvInAATyEuLQ8ieIF1cmj6eWnsXF
	 IhEySBwj9ZLslPYgdGgNuciF2IZRNBK8z6t8ihQv6L49by7/PVbMuAXZ5tuVprXNBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
	b=ioGEin3DvL8pAvlIl5zRG+6BS8HQ3QV3DfZM9J1ujRtHpA1AZeeOH/grhf+iQdhlsKcx
	 5ERu4Lh6mE6MPOncpMofJQd5q7nD05QbAbztmO9UxrmEdvQDx564zd3eY/0w1GcWKImf/
	 4m7JFCaiJB3fk6s0JFrvXSKyPC4Eea6UjWn+zl30IiZ6y7YlQlUOQyH4GvuDre8sGyrcf
	 bYeUyVGojJ66U4+c9e9Jd6lYoliNPj/yRWrJX+woLCCFRtiudk9jHSLWXyPQdKBI6kSrO
	 TvTeVfS5eV9bQWTsIkFjzc+57VFbpmKk07wP9OS409zPb9JHt8ua/zfWsdLs1SMmCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1775A606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1775A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lgn2HUqW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso16898f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944371; x=1797549171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=Lgn2HUqWWbYro1zv86vDtV4+5C8yopfipVXfhSDupCrwSCfKuF+7KbqcYhqveem7OW
         Ttg6hFUMHBhzM+s2b+Dyl3s51FPBVbjmRLq+b07WZBaWM4SmMAfxRn/M5L/KY5V1XhVM
         xgZofBQgxlqzlR6u+QsRJiNJjYd4YPbg9cL+YdP45oOdsIrsU/WDPC1020ROp4R5GlAJ
         Zg9ugUZFFjERUEmziWc9hMMCDSt1NgjG5rOyqeb+ZJqwF4/SgKAtg/r+wjYeEf4wjaGD
         Zcdi3tBs0anXF9kPZyDk8r6OVmrFuglRKR+bN0o+OYHLBAF8+++gzRHtTM1YUPYDtZGb
         6ZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944371; x=1797549171;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzjG0rfS3QUQN/oCbPc7//iXz2RmxHjSObZAwmLfso4=;
        b=KSSkSDry3D8tw5fYGq/pg8yIuwqC4gjVsyaQbNNx8AfN/SG9pvP5/8frNSjRW8qCxf
         MaDOm29johufnu10HUKzjAxfhWVh8PwxAtrBKOrMe4KfqfMusTrtsYcQAg6sx24QdVGp
         6jpIKm+1UooEfpOp3yvpC6ucm2smizrHQ9fLFHwkCUkKMvuwVJeO8PquITbHm8XO9Txb
         v33Hanm1vT+QLbaDdH6uoahfvUMSv0INl4X0gdF+GOhuAP+TeYJlhNpkazWOJinSTsV3
         ucsrs6wBuP47C+638XkzpIyf/Pbaa8Q6zlqtQIypKdROViF9Q4d7UMVbGROjSI3I4Pt5
         /BDQ==
X-Gm-Message-State: AB4q+uFXb9ckWE3aTXvZPNGDrTGTqx3y4tTJQ+4dHWX1UzG1c1K11nFv
	XxHfIvMY+hLvj5AX05zRiseotKATvvyTduHEbH7p4kt3tUKRv+94hf+L+diCinMXVmc=
X-Gm-Gg: AZFdTZe7G0FqLhyCSXZlU4zz+3AgzH2X3v+NtoebWPMDAJ7JczdE7N2mhpasZeVBLe2
	iBoeL+DM1dEtd0pHrx8ssh2Pn5CXM2adpvHkNzRx5pic1Kcgayqvurk6h3Ql2UyvgaJxGpdJkC6
	s7a7vV0R9/nQ9zXGhe05AgratWc93gVkAXKbDlYJI26guOu+uTDY8vOotWZwjSVrCAmxoK7kpNI
	2CLOJesMzKeNUOmDMWOlwYQs8Tp6nPHBYbpLRoosg9WX4sMvawK71CcTXpJoTmhI157FUDiIfvg
	YAt+Ra82yD7jp1Jl3bcYCls9NIZvVEIZe21wP1InY8vqgZkfrnkjZVYigR7goQEI8HPl2BfStKA
	losCp2ruLPzMMA0eItVdzrVPpkZ1zUrNSIcMll6uEJgiyyDnpD3cEkORPf+1K+R+FsRpCjsNYn5
	KAjMoprVRJtgenkRvBDSsiils/rSjF8q3IV175jdbEEeFzgShqjuP6LVz6DIFWa8t7RqBEBxm7i
	xf3BI36LSNHkdhPbMawxNtfRjaqeJbO/LRNE1JrcMRk/s2WAc7mU/1LoQxmT/whPEaefH+QTz1D
	KeDikVY/cdO/ZTzPeYlo8viCtCCPxzRBqrX9cvqxREM0y3rPEDy3WyampEfeCagdTLydxWZjHFc
	m54EBaHZTUUG54kxZx1N0XD3ZQ+1wzjyP2aIVLnUIKPHoX/qSDFy2DK7MLUhJfDY53lHAZHM+pB
	84WtGYDtg5w5Kt4lIAaPL48HMt4Jzfo3c6csilTNEPms+gOmcOKlL/hYVf8nQysJJ0tCVdGA==
X-Received: by 2002:adf:e19e:0:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e336e1ecb7mr1244832f8f.0.1796944371374;
        Thu, 10 Dec 2026 15:12:51 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342817050sm1448452f8f.44.2026.12.10.15.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:12:50 -0800 (PST)
Message-ID: <babcfcc2-d354-46ea-8719-03cc1237b95f@gmail.com>
Date: Fri, 11 Dec 2026 00:12:48 +0100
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
Subject: Re: [PATCH net v11 1/3] net: hsr: segment GSO before per-frame
 forwarding
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-2-xiexinet@gmail.com>
 <179693874249.3148.8660209847134149057@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179693874249.3148.8660209847134149057@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> Is this RX cost for locally received TCP on these ports intended?

Yes. Up to v10 the series turned GRO off on the ports. v11 dropped
that patch, so this entry is what keeps forwarding per frame whatever
the ports are set to. For that reason it does not look at the port
type or at the port's features.

> The second case is HSR slaves with NETIF_F_HW_HSR_TAG_RM. In-tree these
> are icssg_prueth and xrs700x. Both also set NETIF_F_HW_HSR_FWD, so
> hsr_drop_frame() takes this branch:

On icssg the four HSR bits are separate hw_features and off by
default, and ndo_fix_features only ties DUP and TAG_INS together. So
tag removal can be on while forwarding offload is off. hsr_drop_frame()
then does not stop the frame, and without the segmentation
hsr_forward_do() would give the whole de-tagged aggregate to the other
ring port, where hsr_create_tagged_frame() puts one software tag on it
when tag insertion is not offloaded. It is not a sensible
configuration, but the kernel accepts it.

The cost is real: plain TCP received on LAN A/B is segmented again
after GRO. That is traffic from a SAN on a PRP LAN, and local receive
on ports that remove the HSR tag in hardware. I have not measured it.
The commit message only names the cost of the hw_features change; I
will add this one if there is another version.

> Could the out_drop path in hsr_forward_skb() be changed
> to count the same way?

That counter is older code and I did not want to change it in a fix.

-- 
Xin
