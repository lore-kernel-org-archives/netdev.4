Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473494;
	b=jw0rR/MavIkYYmYPsFG5khNrzHp7U49jLTrtQ2Vyz+gOuAlq2IMqMe4SCtmLr5Pqj8Ro
	 5N80K7BbUdhkCWTvb+Mbsf5VxAv2fgtNBi2PXt/RsbQp6gZhAA3SnOYz0/7WFlwpjzRJG
	 T2+oTYEkDe1NvoVbDTgSB1bS2ghDnbKYFkJ2rHAsu+GjQo8EsAX1Db0PFEWGdf7LV1a5M
	 oJgjOUrg9+C7xlvtOSd/1SV2PPrpD4cp0RGFutP6C/bUszREDmwfi3mkJ5blQlza4XQ1H
	 jw9gzp/S/s1cUVEfPIBKMMtKA4V3nnQ8Ft/gpOZyn70bKJhcGbxaOmMPeTMK6Cwf2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
	b=Mob3ER/BEkqWsG9QazvATrLqb55LF92+mFoDkR0t9I6gUCwWtLAMsNl3whgPONuFKDwa
	 8ScHDCKMgLBAcuWC4fhXwUwumWb9GpOg+utfkt9V/uyPqtEkP4UOdBKKd9N7pvUSaBxVk
	 Xk/rpAT3b5kJTDpicpJjqeDrT0gB57c/dGpK1q/tvY+vdMXYzmFEZvxwLAp0qVcHUmHyS
	 mdCaLCvjGkyK+nh5GA0g8sjaPIaYcQ8jHnTL8FCToVvzjQGWq3cHBql0BGPPwp3LXxjXI
	 H0f5qjvzrthyOFvLYl4H9T/IJ080n5SMArQxuO76nu2tWaxYgyCBIimQh+z+m14bxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KToNh8ij;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A564606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A564606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KToNh8ij
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso292397eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797473492; x=1798078292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
        b=KToNh8ijMcnbB0POoHNW0YweuBlAzMbhEfOnb6S5MU1yvONN4PZHoOM1bnSyABnY7g
         ijOncEzE9r4RyP66FmAg060I30wQhKac0wXJcBZ5/ZxGgsweGkZ/GmUnoQ/oqmtJKM0i
         zlEhsTXnMK3cTSFG6sxcvm2T4SzbPCccB1JKEYRqLQPlsUZHaeEGKmNJ6+lvu1iKZRee
         0jrc50AR03DpXNzcJd995tp1PzpqZVPggRXMfmV5MxTdpcsXw31DMq4nEL+mNoEbPdaD
         ySrsiXfBJHW+0OpVzViuvuXkLeeOCGd1qNo0ZxuCTS2EaNcq8wBevVFtHLwG3zrotyGj
         PkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473492; x=1798078292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD9+/1NEO49ajLJUeGHAqDFsSQ93BBytbS9gdWyvtzA=;
        b=t8DHCHN0IfOT71rHyif1iKUhF3xdGgjKmwzJEKa7LidNB/QsVUAZf5pYV/hdPbnWP3
         tiJ1proFl4IA4qUKonS7dpsO7PliYntTTkcAbPVce/0dxqx8sI0ZboTEcj27v6Sp0xQR
         svlOm2A/wEx/fRy/Zn10uJECAwILtFacqgs6qedzlEjbkCmb8O/iNUCOwRBcc1Pn4N/2
         8MIyd6kqfEHItoiWa+DFXrVdlVcrznbJZ06kAAsSj3Jzv90Wu3ykK9YIh4yOoIxMS6kL
         djYAZB6I8UzyajLLjYb4+i/eYXZO4eB7vvXMmhwicBtw2nD/3HQvsm/+nfo3gJzka868
         YeDQ==
X-Forwarded-Encrypted: i=1; AL+hErHYHcwSh/JKQkyIZjj/rmJFZ5jmnZCr1lblX17k2bqNBZrdFnP2NZImPtIl6Ji3hhMQL0GS2vU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe4p/lUWJAQbdqIGfvHaNAjozgzStPoytQRi4nBua0klhxcVNG
	I/1tyKLJba2q3BVHBuNVLwiE9lRDz3U6HIg+hdhk3N0f38ONmW4c0Sv+ScmTQceacHc=
X-Gm-Gg: AZFdTZfTbkzjT6WoSko4udT1Xyk3+zh8jmJcN7qI/9/xhfCH+s/7Pvx8AZ0M+1+0QsV
	Ym8PcRLsZrOmE8u7ACada5XkAwpdcn8Ocy9nG/CfbKvG9nG0OzYekbxo1OPmP4g0GW25sMz/WjO
	w9S10wKVtoBnyKvaBfdBLyuF5hQOh/GRHpt7rqEGaYVlGUprdT4n6NN5ZxkSy2MarkeU2Jpwp/P
	g0er0wN1+2Iqvso+nX96aVlB9folPdLUzMnoIPB9tG0W5/IyP+rg9PMyKy5tploMYMUYOgNu93K
	6foQI9kUKu62/mewbPEW6ZFsh/K0zSmgEJCoyNyQJA/ZTAXMlz7RHtrnM3I7dmkl50L1/SAcczE
	Aq5eFFfYkA+vrfrKK4zD6PdpDN/O4CdL7ScdDt0aQG1OqKKja3SYFX5F60nxPtyLG8+chcrneLB
	bHXAT3+/yT/+Ob90z92AUbzU7KADqdTjn9N9A7V1uJd2U7RME9a/9q1AVBQ8pPw3DH/PZOYdiMx
	8p1hoToOQzVvEmG/Vl/vVxmIG6lxN6jco0DCyxBBNs6fn0j5gbdE8pCW/C7XaaYG2HC6WmZocS3
	3BtBN339tJMUbXxpcG0YpMnBHHqDlSb9hJ/gk7dRxLxkSa0VdMGW5rqzPFkwY5ZZTC2/r8jBnld
	NPN9Rgf5BrfcPKdWT4rhIK4DCj/MENYSoOFZUswCaWI+JLzzobAcQ/yosjWy+uIYeAzmZ6+YDxL
	Wn6EdINNVmpBTP57M=
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr268902eec.12.1797473492164;
        Wed, 16 Dec 2026 18:11:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm9298358eec.18.2026.12.16.18.11.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:11:30 -0800 (PST)
Message-ID: <bb3c1b59-c0ff-4b05-920a-d523341805be@kernel.dk>
Date: Wed, 16 Dec 2026 19:11:29 -0700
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
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
To: Willem de Bruijn <willemb@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com>
 <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
 <willemb.305a5f8e2693e@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <willemb.305a5f8e2693e@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 7:09 PM, Willem de Bruijn wrote:
> Jens Axboe wrote:
>> On 12/16/26 4:08 PM, Willem de Bruijn wrote:
>>> Jens Axboe wrote:
>>>> Hi,
>>>>
>>>> This makes the qrtr tun file usable for nonblocking IO that is asked
>>>> for per call, which is what io_uring and RWF_NOWAIT do, rather than
>>>> only with O_NONBLOCK set on the file.
>>>>
>>>> Patch 1 is a fix for an existing problem, poll never reports the file
>>>> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
>>>> for a read, and sets FMODE_NOWAIT.
>>>>
>>>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
>>>> ---
>>>> Changes in v2:
>>>> - Add patch 1, report the file as writable in poll
>>>> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>>>>   and why nothing is needed there (Sashiko)
>>>> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
>>>
>>> Patch 2 from v1 was already applied. Please resend patch 1 on its own.
>>
>> I'm confused, the reply to this very thread was:
>>
>> Here is the summary with links:
>>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>>     (no matching commit)
>>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0
>>
>> which I took to mean that patch 2/2 was applied from this thread, not
>> patch 1/2. Then I ask about patch 1/2, and you want it resent?!
> 
> Actually the patch that was applied has date Dec 7, so was from the
> first series. I committed that Dec 14 per CommitDate in git log.
> 
> This v2 has Dec 15 as date. Not sure how my apply of v1 and send
> of v2 can have raced, such that pw-bot can have sent the above
> response.
> 
> Good point that a resend is not needed. I applied patch 1/2 on its
> own now too.

Great, thanks!

-- 
Jens Axboe

