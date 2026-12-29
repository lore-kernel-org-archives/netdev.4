Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539041;
	b=lkFGH7LPTlPAFcGzBlbcsZ/m4bChX8cFGTccpbcL0KfTLn+2fSO2CS5APTTAxgmMj+Lq
	 Fcmh+RJNK8NFhQxJI4gTT3hmBAkdviyhBo5Tjp/w6hfFdc4R2BX/1n7dN0UsrrZHHVcJq
	 Ktjr7rKDsUU+Yms0Qz24HVG17owb6cDuZyuDvvaVsRFHEp4HTQZd2t7cr3+dhU/rnEGRC
	 vF4qONsUrdRQQe97IeGLVmpt9t9mn79cAF8g4RgPOmGAVTakriI48TTrIOpySgEbUUePH
	 add/Tv2eHkHOifYzL9Eu7bEJyy4dMUUY8FSspWYGS9KAPxhlr9y+e8BQo6CWQPKJwtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539041;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jnok4Y2Dh+oTKu5N+Cr5B2e6jLb0ycb7MqdiVLispVA=;
	b=LnfHBgIyiAAZSBRMVurgpJEKI+b40nu/7rGR3bGKAG/QReV95dwmva8/DA1tdXXMHZan
	 BxH0v2l/QZCzHesmK/PzNoLdgEs/z8naIzp5+C/GftqOHh3Kas+4cjsBOeL3oLjBVTPIW
	 47YRszYCrSVz0nBR6v1s23/SLze1V8uLJBH69zsstJ0zBO1cMM76xLNmQNwf8lt3awBfZ
	 qddBjg+dvadEwtX2/cGqeEy0vRXiUAer2i0Xp7T7dWNP3PiY/Qg4NXo/Fvyjgodg/fzCE
	 EnIc9fY8R4moPlmBiGsGStAYP0x8ymFYuzSBArE3c/BTC0mryfk6QmL6YZLgbJrQXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=sSlsuMhF;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5BB606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=sSlsuMhF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798539038; bh=aDHtl/SvGBUSIgQ2zqO1BcozSYD6ESCYLKT0gtn9evc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=sSlsuMhF/apWuFUoHf4EP1f4kC7X0wy7wac2vJE76XCEp3O0pEH4vcMUAT9gOegMN
	 8AJTSeGnyrdni6RlopP6exWdBwhWMBML/8AR/kZ3QEMOit6S7qmXSTPTqBoixhhOtf
	 PBDTXzItMvh5iqY9bybL2VktYE9iHEvBhORWw1m8OV8CrLLcB7jsPIHnHvUNSxYuXu
	 DGMVGGCpGrrCVtXxEyCZY5qvxOJ5OgAKjtf3A4IdBngYU9G/eGYZwq0S3yUeouPC+G
	 q101Ytj4xUq7xhHyC4OcK4+GtEkwEWnXmo/HPpZhyCeqNAS9L/alUQTaXu1gvfxjD2
	 dRbdJV7/KLJ9g==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 959D744C01EF;
	Tue, 29 Dec 2026 11:10:37 +0100 (CET)
Message-ID: <dfc49d67-a405-467e-988c-6c3fdf1cd6d2@corp.free.fr>
Date: Tue, 29 Dec 2026 11:10:37 +0100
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

Hi Sasha,

On 12/28/26 15:13, Sasha Levin wrote:
> On Sat, Dec 26, 2026 at 06:30:03PM +0100, Alexandre Cassen wrote:
>> maybe there is a joint effort here.
> 
> I think it makes sense. How do we move forward?


I agree with the proposition from Jianbo to get the XFRM fix first [1]. 
I will propose a dedicated patch to the ipsec tree (no need to take it 
into you series so)

thanks,
Alexandre


[1] 
https://lore.kernel.org/netdev/150cadbf-a9c4-4639-9a67-6dd62c6cc87e@nvidia.com/
