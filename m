Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469094;
	b=B0hdarn/7mhCOoU4cwBEEg/SrukqRELpNxsdsPbzn+r5H3lAGrlEl4+4EIGmKZ6KsYOa
	 rGrHdjlaBh8/MV4ePA03k1LzXXBGqB3f0QRnr9OCJ9PVYleY67q67U1cSEaFcuagiVa7Z
	 aSsG0qUwPbg/5YoYEA9UEKZ60WtuNAYdwDui9NFu9XxmoLLewnbwAv3nSra1f5OSzh7ok
	 OXaaqhfF9bfsggH6fkpX7Fn1F6ccWRG95fLBo6MvTTb6oGIckRURfusdubPUeaJfCGXG7
	 CT7vwtV1elgR7fHUOCPShOVF7mFmrLM4H7CgKP0lupN6D5powTe46Oo1hXtWycEZ+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469094;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RJhWtRZEdrGK+xXyVV/XVp71TsF8BxMBtDs+8FHYjNo=;
	b=qXD29f7OwSFAR3wHy4FOelQUX2RV8sxmDCAorJvVZf9dhbfFaqOPpB+02FVIcgMMKv3f
	 wptXAfV4X6u4nBlfpOH9KHlRrN44vPK9cCxypwuE2lpNo8zcLQxxF/QDTy+/VemaYSYru
	 VBg85Y1XSKb/iLUF163hGsATEYUsRiKFU6v01u62xaCTdFSc/tdf79517fpJvB/vc66t1
	 SdsSlO4D3DfwNi1/BW28nsfrfHKc2vxWDGJizLMFTNPZvbB+R7i5rgUEwEm/J4cA7PT1q
	 W7EYoxgLW0nD7c2/YpUMvR1uO79EffVev+3VA2V0FaQTkNRtG47oDtYBe84cZreV/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=U2eCW1ty;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED5F606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=U2eCW1ty
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798469091; bh=uzm6vyEPDkCpRdxLiLMUGqDk5uhYOObPHVUtTdHiQSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=U2eCW1ty0iAFouGQKG8B9ezW2OnptO4BUk61vK0fr6aBeJt15FMmgZJkc323sWlMp
	 vU6FTSkr8C/+MKObqDYtk0+G/m6uKmkSQ36FWoyHd4I2GRpouiSEXS+cStCCTXF4CY
	 Jp9mxgWTht0nk2VQ9fbMvX9HSwFMiYsxYBS57BxUfr7txxcY2fhc7f4auiDW+QRn3h
	 dQI6286YHicP+YMg6Ff99mYRcD86LFu6OtRIqNyoSZHmOhc9PvaZ0ZXDAeqCz8WYst
	 vDsELtwTkrNZxhumOaa7b6gB0dG+XXJqxiYx2nDNUQ/XZd3BD9cuMVhZHjIsa2hN6n
	 g0RFunHXsp8GA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 9573844C0111;
	Mon, 28 Dec 2026 15:44:50 +0100 (CET)
Message-ID: <09bf27f1-1c24-4f78-9ddd-023ac4ef37fd@corp.free.fr>
Date: Mon, 28 Dec 2026 15:44:49 +0100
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
Subject: Re: [PATCH net 5/6] bonding: serialize adding an SA with a failover
To: Sasha Levin <sashal@kernel.org>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Nikolay Aleksandrov <razor@blackwall.org>, Leon Romanovsky
 <leon@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Jarod Wilson <jarod@redhat.com>,
 Eren Chou <manbing3@gmail.com>, Zizhen Liu <pointerliu@126.com>,
 netdev@vger.kernel.org
References: <20261225031758.2043429-1-sashal@kernel.org>
 <20261225031758.2043429-5-sashal@kernel.org>
 <6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr>
 <20261228141321.337443-1-sashal@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <20261228141321.337443-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 15:13, Sasha Levin wrote:
> On Sat, Dec 26, 2026 at 06:30:03PM +0100, Alexandre Cassen wrote:
>> maybe there is a joint effort here.
> 
> I think it makes sense. How do we move forward?

I just sent v3 [1] (to comply with sashiko)

you can take code provided to be part of your patchset (not a pb my 
side), since it is based on your series.


[1] 
https://lore.kernel.org/netdev/20261228143421.2496980-1-acassen@corp.free.fr/


