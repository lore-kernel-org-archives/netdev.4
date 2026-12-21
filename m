Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893454;
	b=KwwJ/igjuLn5j5vHvKYJ9lLk8rI7gMTf+ZERIMMv1hLJlsqecPxKyNr4KDdf5sr1ueNG
	 HAJkdAYx1lDzYReohDnpSj/rmFHlFocmotL80oS4euhL+utIXEYatFbkrhU6MutAUkQE6
	 C6IisPHOWOEQileSw5CVmoNtiOcNWEOShxXUFMvLivb7B0CIaaIt3phMrrxtXRVYI6dp3
	 Tmmygi7ojsw1drELZtb1suUZB7mAOH/YxWs9QyPI8dBRhMCcTJkzuk0bcNi7GFyF6pADF
	 r18rbBPAFSHyWLplryJV0CGF72RvdmTBrIB9Y54H6vNrm3qVf/Evn2OgMYK0ZHX9c0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
	b=pkvUQmpXuh1Pgoh4+wqc9isJxwAcVQRfMJEjA4ITPxAIAMapXw4MWI5OMTOvy+E6rVds
	 Vch9eqH/rWlmziRbEq6kTbS87uchTd6G7TTK1F1nl2xZKnhkKeNpSkAVZJfZ718C1vIKN
	 A31XPfuj9Gcerfs50chhro6+x5mhwm6axXqY4K5/gUA7dKQF4vKJ6PQ0kkJyqmKa8inrK
	 l8N0fkGcLAZUo1chVt3nHDj32OLiHw3cpvcDCMYzG/L1GnjIRAOti3O5ehHHYT/+tZj8W
	 fJze4yfNm3GogTycbD8CctHyX2aaatSTXJ/WlWDYBraBjb52VUcdLsPtyQdZRNWTUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U01tjrHk;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E92606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U01tjrHk
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so66447a91.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797893453; x=1798498253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=U01tjrHkfxKN355Q0un++INUuFn21eU0uN0in3QXuZnimDSZcQ0EpBgzviZG2ouW5g
         xUutfd7AfQd4MMIwnCx8TNEHUz2sPJJggPRB+LwL8Jf4wR+Wad7HBaBh38djrcjgx+Ga
         SKMS3DYkQdSJ4pJY/y7QALS0ltvifIZNnFqYj8RiASXx+fQNQ5f2Ia9ViaaUjiNfalcP
         IfkRFVk8OlR6B4h1M42GJRe5OYwXUVwtMP0jKVByORGM0RoO/ivxk3F4YJNWO5dm4yUY
         ZR2nyAInxBUi9JWG29ASNtNbUvAi5CwMblVnrAwusud84BDuRjw27TU65NEjccqH5XRo
         ZlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893453; x=1798498253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=nBGSDgVPubnQfYquIOP/pNaHqxV2HXTK8Wsr5sR4rY+QHMQuqkNZkMrhS9Ew3Cv8o0
         VYThBqC/9H0Ua5B/JMlNZtM7O4wZa0uKFmd89RsOkEQf1VTIbdvaHavcJzhBW0nlnQwe
         XsUbLcsh5s0Vbgr+sK858nMtyUH3oCvoPHGiHM48Dbx13+jZItkuRXsmOeWDYjRXz4fy
         FbDhUvk/IFAtL/9kusw6bImvvluNNvyCc5RnEAemra4yqygIy+ka/zOFuRMpVjAVUHA7
         sPKIJgDCPhQleugg6a97RSV+xO1MEEKX4th2OMfpW3rORvodJ9rHBieq3F4qGBMtUJvp
         5WCw==
X-Forwarded-Encrypted: i=1; AL+hErEFDLdHucj8s+vJxyhmrzu16hbHHKqZHRSucgMvEGkthS7A+YMBZAF+0u8cREMGXur4zrO4oNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2XLQKuJfcG0xFIwNzoU/PQRXZufO9mApVGdtIrFTMuJcMfshe
	LW7HjUFCxmylV6gE/WZtfsA81mQ3chZtOuCW1qCe9a7X91kJ/ztPkVofUKccXcfsSQw=
X-Gm-Gg: AZFdTZfcXPddpyJw0iVu5T8w85WimhZKcgeQ1UHPBDUoQl0FPfLTZzGKTmAP8Y3eoPP
	R3psyzvS65B44xSmXsvVngZgmMz8VQo88TOlO8G6Ep8QY/0IJo5FkUVd23XNXDS2HlFEOtqn6Ot
	ixVBmAmc8gPcY9wIh9mGcZg9ZRkawzgM0xxRwlHmhEHY61xihSgJ68PtY/WZTkEbLIt9o/qhI34
	YH9k8L0ja3auT4s7e1rtm+tf4XHstGZKO0QXZFdqif9T/QR0ZqWFYGd3BDIoogNY7R0N9qP7IYK
	LGLAWXG5KtMiEeTYpZAwkSoYPeroaLVr5cn+tzlHcBWnM6/yeAK66Bo4cijiNbQ/2sV53jCLZx9
	DCTAyS9t4K6gamSAMxJeAfb/aRll+U6o0YVoGVf7NOuMH4ZjNYKNuhR6GNfxzCcoq4UWiYjU3wv
	EZHD9H5T5/Ip/u6zItoUQPZ2kklr0Ycpo6oL8uY0pzVXAk70MKeHQNUE8USgARWqDWAgJnikgKt
	b4t170PBo40qReMpvZdA8ydxz7qgA+gmce/7tOfbF6A9sExmiGEpsIbC14+qwheCwDa0acF47zB
	ghYKB+ZdYlKRqFG3HD/UPHqpYrxORjh5m8EnOdegKVpw3hi38l5Lo52Urt+uaWooes6k4mRhMkV
	MDM9WOc1QGxS7tkR+pGb2jqqNmk2jfJGHgJ/ctPIR5vvjGKxvHuXd0trBZ9/skVvuDn72LhQdX+
	x4urvxtDVlitB3uur95fEDVTtuMg==
X-Received: by 2002:a17:90a:da90:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3bbbb8e2bd4mr256300a91.55.1797893452977;
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm9719084a91.17.2026.12.21.14.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Message-ID: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Date: Mon, 21 Dec 2026 14:50:51 -0800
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
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 4:07 AM, Andrew Lunn wrote:
>> One step ahead of you :) I posted an RFC conversion to phylink (along
>> with locking, page_pool, and 64-bit stats) for net-next here:
>> https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/
> Cool. I will try to find time to look at this over the next couple of
> weeks. There are some interesting corner cases in the driver with the
> aspeed hardware. What variants have you been able to test it on?
Right now it is tested in the 2600 and 2750. I don't have easy access to 
2400 and 2500 unfortunately, though I might be able to find 2500 in a 
lab somewhere...
> 	Andrew
