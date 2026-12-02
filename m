Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214462;
	b=ynv8i0u2O4GqdwKTNLF/ajmMJ/G8qhcV8aDhPvna0yt9xiCoym7NMG6IE5Wl4m9YPFeh
	 YTPN7C5aP6rEcdPvUs3tbBaehw5i/Ey9xWwioXUqJinwFWmrYWVQqmgFr/OneYg4ReRIh
	 S0v8iRaiPY8l8mMzYgw78jUN5++HY8rUm0TJkiB0hgUd5N5d2TN/Gbwz5a6c1JWzvhUMz
	 06b8igIMDHgTsYBr87396HEx28DuvTJtAWDJqTrAykm89lbtq4ehVMyz/DKH2mA6zroPN
	 1dBm58W/pt9cm6BlUyUF3x+f9D3zi6dkMI4yWCchl5psbkZsY8H287Rpqs9loD1lZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214462;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fUIiaZYEKtqsNxwzaSx82Z7PkAdjuHQQZYyniOSwhlo=;
	b=y2EALdCQ3ZmwGGD3AgxNunGOk6Q32dVwz7NMIIfxD8mw7qkpkVdGL2Fg8sQJNcDY0Kyw
	 Fhqd6/C89V2tLpU6h8vZ8yIy0rRGBxftFhYC7BMDzwPjaFMO9XutkVIhZDDm3g+KpFJ1E
	 bILk32yJ0+8bGTOEhluzd16Gm/PC+wfiEIwcXkObsh32hV3Em1ZtNmjXxo5H+jKWf4Chd
	 mfmOw2X84wzqztH9EWAN5WtvqFxkLPeYja77/NGCVneuVvvvliMneCSNnQqXEhJIYq1KG
	 3shXJNSPQxGkxynaqWGkXww7TJXDYWWflQHE/+Wz3N9u1y7ryych31O0xMCjsNfgcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bLvQDO94;
	arc=none smtp.remote-ip=95.215.58.160
Received: from mta1.migadu.com (out-160.mta1.migadu.com [95.215.58.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF5B606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bLvQDO94
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yDBL6U/E0BKn86eonaHeKAcdt6+wUUnxfvS/jq34Ugk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796214459; v=1; x=1796819259;
 b=bLvQDO94rzfaBEM9shnhfhdy+LnrOPoY7bsK78cT565jQQYCest7SNc1pHlBMvNBB65eS6qw
 Qt8Lsf2IWGWd4T2By02DvJVamOLj8T7Jfpvfeqc//+gnt+tRQFfjmyYQ9qAu32JnffQ16XgXIaN
 Q/vBOt7IqR359mGjmLqkrB/s=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 10d55ed048483db5;
	Wed, 02 Dec 2026 12:27:39 +0000
X-Mizu-Trace-ID: 10d55ed048483db5
X-Migadu-Flow: FLOW_OUT
Message-ID: <177b4e22-1501-4fa7-922e-628001894851@linux.dev>
Date: Wed, 2 Dec 2026 12:27:36 +0000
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
Subject: Re: [PATCH net-next v6 4/6] ionic: map the FEC type through a helper
 in ionic_get_fecparam()
To: Eric Joyner <eric.joyner@amd.com>
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shannon Nelson <sln@onemain.com>,
 netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Breno Leitao <leitao@debian.org>,
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>
References: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
 <20261125-ionic-get-fec-stats-v6-4-1ab49c729c00@amd.com>
 <6c1ae0e9-f03b-47d6-b8c7-0e4b2ba225f9@linux.dev>
 <20261201064727.77323-1-eric.joyner@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261201064727.77323-1-eric.joyner@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 06:47, Eric Joyner wrote:
> On 28/11/2026 13:26, Vadim Fedorenko wrote:
>> On 25/11/2026 23:22, Brett Creeley wrote:
>>> +static u32 ionic_fec_type_to_ethtool(u8 fec_type)
> [...]
>> this added helper can also be used in ionic_get_link_ksettings().
>> no need to respin for this change, but just a possible follow-up
> 
> Hi Vadim,
> 
> Thanks for the review. I looked at using ionic_fec_type_to_ethtool() in
> ionic_get_link_ksettings() but I couldn't tell where.
> 
> If it was to replace the three-way if/else for advertised FEC modes, it
> won't fit there: the helper returns ETHTOOL_FEC_* values, while
> ethtool_link_ksettings_add_link_mode() uses the last mode argument as a
> token that is used to construct another identifier name (maybe it would
> be nicer if it would map the ETHTOOL_FEC_* values instead, I'm not sure).

Yes, I was thinking of mapping to ETHTOOL_FEC_* values, but it looks
like too much to change, so drop this comment.

Thanks for checking.

> 
> v7 changes patches 3-6 to address the AI review of patch 3, so it drops
> your Reviewed-by from those four and keeps it on patches 1 and 2.

I'll review them again, thanks for clarity!

> 
> Thanks,
> Eric

