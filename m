Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244108;
	b=yWoDtG1zfOD3dagX1dAPFrAsJzblm7q/SdMF6k90bmahRO7w8aKBrpJDRkzjN8ClEYFi
	 88x6WzEcu1IRsg0/gzMcCuVscdZ+NSNoGUiO5gCETjvMeBfNZJhkyHob39w0VwJ9qNItu
	 pAVVy5VKvDDYPonYzLaQcmsFIWGdN9MgJj1egdtZIitkmzZTXE+9rw7DAELgX8HCVuAZb
	 S4PsB0QiWtoLTd58VLmqnKnEhXCCoO0BGoXpSYE0ehZVYnUCVhzl+Z+2fwofRXUVvlvYa
	 drPrH+gK591/qCjWsz95ZhIr/jG9vw/FydYzQaRBXWokL24McCwdeH+NFmHboXpJddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
	b=PQP+RTXTtWpTk+8kkk/9KJuRS8hiQ3DILO3yiI/KoEGob+KJBeO6q1Z89SaYEGWKD2ZT
	 RSRol0ehtxjd6318hO9iQ5Z78mR0erEY8GYhOA62rqeUK8Tx/Pc9zhJnXDgtV5wLTPgVJ
	 FWA0KNVncnWxF27mKKhKDUItYu4iia0L64VuR+vnF+l8IXw1zJs1rfmQAnMeizA9Dqp+M
	 LK2Mvf3zHCBIRZt/g7qeFjUEUxnrExm2v+89/D06IDkxANbt3L8FRZEaf9bLDSoHkm6jR
	 6v9UzHsnkq/+9e4WWiGySGkgJJDuSGj4U/mic5VHLbxaixwYseBOVh5PRBaZ0xzqUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fh2VJ3gW;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7BB606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fh2VJ3gW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2230998f8f.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797244106; x=1797848906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=fh2VJ3gWNXyrQjOnGWV4jHkkSFYn76FuSHPABTFMqASIubU2cEoAdn5c4EGSktlqeP
         m5+6QVcUkdfOvdp/wAImtRrTWwPy6uz6fQXfiK54QpUpLL0fwV34xDeR8DIzANsK2MSR
         7M2PQFg8Xsc7vexv6eV4Niz5u1WPQ8KMJ7rU70a6k7sONeKqAUXLpsxHhN3e1e14nmOy
         u4uNHOpxgO1VvbZtc/gXTCGlnb0EiZ8Ds4UNVlUT1NKyq5jbWVbixNGiXLhFS8qrQojO
         7njCwDuR8szCmYB/lbCNokoa3NHLywmjIOp5+mWfJCYZrelRlOPmW16AL5rADfMFKhKL
         RxJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244106; x=1797848906;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=M91JuHpWMxhZAFKEiJYioSRuV3hf1WvSRjM8nI/v1/RzFEpBn3IoDgmn5V/t2hW6r7
         OgJD5RkOAeHhTegfsGjTC9pMF+9UwrI0Gha0nOo9NjX0ppGMJgE/d7JXvgdYXSbfHAv1
         vkwjb7jmcHV4kC0DvTn4eh3KDS/gDZ3riuc3/sNZ7L4oqiR1k7s9IaKKoZtY0nbBC8t5
         GuNk3gdTjDzDhb2SSNL8wrjUuJ80dRIp9Efs8NQxm4uZjuMsQQqwRVU7GzrUcFe6C7SE
         IXH302k/mnozONayLksWhMiKadFyOv41OUOsOUQgUeSrp6BvmFl76OSc6pMXMevekQnp
         xvrA==
X-Forwarded-Encrypted: i=1; AL+hErGzNKH5XS2nIkhDtErMY8ntvkJo/JEJbkGJ2n9w180XAnme64KmdCicQuxWVqJFhxcyxd7BjN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIN72KuAyW/Ycns4J/f583m+u8KhBZlpQx/uVOmq69JA/G4o72
	OE3GNrNRCGi23hctUW+3M+O8S13s3CBzFxTF/Kj0Eysv63GqYYmuavDJf6GD7FNyBhQ=
X-Gm-Gg: AZFdTZerusFqZQOJmq8176lVvfiwWXuakCMmfPUyLpAIWi/4ZLoywWoeZOsBBUIFuxH
	lrnkSDdWcI5U+gf/zR82gYwucotdTmDRFgAAEK5DF8zNQ1bJdH5EaEKoizxIATORMqHZ7dBNBFx
	sYzUzxapj7elTJkDBWd0CJBosB4KLE4NdhdgPBSsBH9af13C9jVcZmRce1uetcWtrgpM4q4aXmW
	InIhA72Hloh6VHrz1F772Injx41Uy17xTKtRsUx1qtURhA3b9bjqUvNmJyS/n7vKcxP6qTAGo1d
	kTLvWy+QdMyMFgv5PfrrZe36Lbw4v/mHL4TN8SrVfknEvLMw4lmAraPd0b9zLisNVdUGFO2lvlW
	osT71jwAqaOP2vAMIChhd/1vtrIMStc80NfW779dofdksOxV3PQBEBnHXYIF0jB3f8S5Ink4hHK
	3BGnXrbXlE829avVmlGYqJaErqMHbyHIRuhmbkX0hA+jFGgG8GJPk27QY3DMwKaBTs1lk0jcCvT
	10EAgvs5H8Xj7oZr4P3C9E+f8qnWm4L05On1d77kDkv4Zn99BFeucPs+74efY1S4H/6tzuicBqy
	L8eEnnyaTlfG63w/0JUJNLc1n6Rtl4fOfGht7MVe7X6GC2x3vKFbqhd8Pgs=
X-Received: by 2002:a05:6000:1aca:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4e557100470mr10205419f8f.1.1797244106390;
        Mon, 14 Dec 2026 02:28:26 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e646d48d00sm9256548f8f.0.2026.12.14.02.28.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:25 -0800 (PST)
Message-ID: <f407db7b-8702-4665-aa7e-a94f32a0c349@blackwall.org>
Date: Mon, 14 Dec 2026 12:28:24 +0200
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
Subject: Re: [PATCH net-next v2 3/3] net: dsa: count the MDB entries of user
 ports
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
 <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> IP groups that map to the same MAC address reach a port as additions of
> the same MDB entry, one for each group. DSA counts the entries of CPU and
> DSA ports, but passes those of user ports straight to the driver, so the
> deletion of one group removes the entry from the port while another
> group still needs it, and the switch stops forwarding that group there.
> 
> Count the entries of user ports too. The bridge notifies switchdev of
> each group joined and left, and replays them all when a port joins or
> leaves, so the additions and deletions pair up. An entry whose addition
> the driver refused is not counted, and its deletion on a user port
> returns -EOPNOTSUPP, as it is not offloaded there. An entry the driver
> fails to delete from a user port is dropped all the same: the bridge
> does not retry the deletion, and the entry kept would hide later
> additions from the driver.
> 
> For the same reason, a user port leaving a bridge deletes what is left
> of its entries there. The deletions the bridge replays do not cover an
> addition that the switchdev deferred queue delivers after them, and an
> addition replay that failed partway is not undone.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   Documentation/networking/dsa/dsa.rst |  4 ++-
>   include/net/dsa.h                    |  5 +--
>   net/dsa/port.c                       |  1 +
>   net/dsa/switch.c                     | 65 ++++++++++++++++++++++++++----------
>   net/dsa/switch.h                     |  2 ++
>   net/dsa/trace.h                      | 18 +++++-----
>   6 files changed, 65 insertions(+), 30 deletions(-)


The alias bug remains if the first ADD fails and a second group with
the same MAC/VID succeeds. I reproduced this with dsa_loop by deleting
the first group removed the driver's entry while the second still
reported offload. Replay can also undercount when one queued ADD
suppresses two groups sharing a MAC/VID. mlxsw's existing mac/fid accounting
has the same ambiguity. Also skipping DEL for an untracked key introduces a
cleanup regression.

The flush also runs after BRIDGE_LEAVE on join rollback, please flush before
the driver leaves and account for shared-port references accepted during partial replay.
  
Two smaller points - reverse-order teardown can be quadratic under
rtnl (also flagged by Sashiko) and the dsa_mdb_del_not_found comment
should also cover a user port DEL after a failed ADD.

