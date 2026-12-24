Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119956;
	b=fvIduo39FfNreNmId4CYruSTAq8nLw7oQnTZOGyO99daGV9dJft8EjkDJZl5MnF2UCI2
	 /ArlMzbYYULGCRYhQMLcfcCr4swhG6Ds6L43fg54wegY2oJ9TtB2c6AZBx6gmUYI1LfrK
	 tWOUcMWVITOpdkytj8Sh6dJABgVipVlNjjqmP4Sx4SSw2bjqesN1zFzcEbaaf0bwLlVwN
	 QwaycDHJ/nHLF0YYSRdqwo11u3ftdTZob0tYxQoQGUNtDooVWWLloalb74YVbsZV23YIp
	 /1fqsWW7cSStqyiESQgqLTNyRdn1TfPxFKgShaQsnIKcooUoU2Xo/JAsIub59zJZSJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
	b=OzEvfwwoQ/TMryo7Y2j+OVxOI/4+tfY0O+Nrw3xKyv1TQtcr2DkC1s81DiYSVI4ozwi5
	 4RCXbAEd0b3HNQlBMlsv70Lm2567thfnyeCX4H0YCtcIi0BY4C70g1Drc3lcUba8O6rnO
	 roGK7EdXomVrSWkcJTUU02+pM9LDeFZ6kzJYF2GO98bL+XaLSs/ZCscdnGkqN5o1HbOvK
	 3ThRIXFFCgK9zQhi4YXl92jIV9CJPvJexMRcLifzJ2/DsHXyzrJVY10mVMx8mZnWzjLDW
	 P/r83zpwBuLOE2Qi5ZoWCCD+86cT8uXkzRsfY0v9KdD8+GefSceIz5gQHB8cVmgnkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C07606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso18880225e9.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119954; x=1798724754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=rOyHn1FTMqnlvQjzt9QniQte46rjdbl15vVcioBVxGg+R27nCUO5FRVFMlTIrFXX65
         I/xlJY6G7f5Nd2KYFqzQ2nBDuBbkSDg4xrtIfQbwg3JOAXbdF6O3u6zNTsdXguhOnxZ0
         lfT+2OodIPSnfqBNKxrvk9C1a1lsGZkD0RA65YcoUIVo3165Ab6VBtmX29ccoV2WlOyv
         /O+mo8s1DsJc5lCH5RBiy6HCyNU4MZ+cgxiPtGB0q4eb46JTzilu5qv6odj/SeyU4twf
         aJo8X19haR9HTrf7ATqNLEuJQiHRdhRjXbAAcc2fE6G3ewj/R4hu0irRgWR0pFWEC/m1
         B+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119954; x=1798724754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=iUwyTW+zggSgbFJf67Ay07ielo9jVzR1UjzolPrJ2jkG7lBKCp5QvW4Sa3uHZUkQZZ
         qGN2/xdARzMiPgI77LuB+PEbOpr/3FF/tl8mne4cdU5YX7yhV6hkZDHrwBkqYb3nTlRO
         krHUBFQhD75/oOJn/JcmXcsTv8/ACrIMoSWkEgPZCaCd3xitIwn1r5U5pqDaV6486+Qr
         pznG+ocL1xu2m8bItyVNRBcUf+F5BC4IYUFOWMhgLbeUNFe6VwqhEDkKgn+Ii2Cn9KcZ
         WUU7JPVR/moQcFfA4I4kdpk/191FZb6S9uBfI3aPnBfGuCkC7n3O4mpf2Z4dZyD6jH5a
         U4hA==
X-Forwarded-Encrypted: i=1; AL+hErHErAg8i1p5Yqe8rQ8ixJehiTVEU6Xr2DemibeiJkKWYfPimSUosLe1YdIDudaLV1qYqAIKfnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVS8zyyAPjH6gqVSdfB+u8bGuF4Vne2MUnIrHIoi7psBy7PDY6
	D2S84lDTT9mWB1Y7p2Zjru57fgoqVbcW8aCTNW0LqbfDZyXKgmxCmw+A
X-Gm-Gg: AZFdTZdxWS+KGJZn9EZXru9pq7WfN79SHgtn5Y6Vne87GZITHkdSUcz1n/ZkSBvl7WM
	RQrKOjrPYfdKwbZQH/m4jN0iDYGEIeVZOVtnDLDOec/S9u3kFOXDoqRnOe33im0OTPUrMIRNjB4
	cXq/1qPoeMirknliSv10BRX/AHtIHBxEmw96oiD+Kkhr6MR0eNB/b20S3BDStpiMJALxXah4wjO
	vVHeE/x/M6dZt+2lPSlOBcEchBn0Hcbq0JUtSgVbsQfPo8TyLnulNn09cx/TyQRxgBE18n9Fazj
	JEddpjCOxfnPAnBbocwM04eV72phQHw4mKfqzTiub2Jqg4r8AbpnNxioiZkkRhMKlWm8CHMa1CH
	duOlDfkpfM70Tfi9G0ZXU2WcKQY8+dNZxJpLfUQ+d3914qexgbgcsUegMKCk93ZTQ0wbPnl5Z9b
	6E1DhGerh9yPPdEMygRQHgB3dqgYyNr5j+IW5lnlOrKuh4W9CiRyR4dRCD9aKboa7jHOnT1hWk/
	hY5pqysgUvXQmbZibscugFhqLw4E0sLF9vgLZFn2IFs0Al3ZeBD4L66HVp6JF0jWwvVLS3G+UUe
	McxquqAljwuzPoG1pTq+DlbgXmT3yuidOFXJaAfBVbRpuvGcWpwHoyYG1A6ZMYYMu4xe55cWg6i
	H2Jmql4WAyjfN5xgvF6N7veY/gifR2TGQJueFMbX5Trus+swYLQ==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr167290515e9.23.1798119953536;
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm429378095e9.14.2026.12.24.05.45.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Message-ID: <ad13570e-f560-4312-ab80-135707daa7b9@gmail.com>
Date: Thu, 24 Dec 2026 14:45:52 +0100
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
Subject: Re: [PATCH net 1/2] ipv6: ioam6: fix entries missing from namespace
 and schema dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> ioam6_genl_dumpns() and ioam6_genl_dumpsc() take the next entry from the
> hash table walk before they know that it fits in the skb. When it does
> not fit, the walk has already moved past it, so the next call continues
> with the entry after it. One entry is lost at every skb boundary, and the
> dump still reports success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds entries over generic netlink in a new network namespace, dumps them
> and compares the IDs:
> 
>    entries                 receive buffer   dumped before   after
>    1500 namespaces         32 KB            1499            1500
>    1500 namespaces         4 KB             146, -ENOMEM    1500
>    100 1020-byte schemas   32 KB            97              100
>    100 1020-byte schemas   8 KB             88              100
> 
> Fixes: 8c6f6fa67726 ("ipv6: ioam: IOAM Generic Netlink API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>

You beat me to it, had this one in my queue for a few weeks. Thanks!
