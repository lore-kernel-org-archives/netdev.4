Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364020;
	b=KctN2vQcfrUL57qx8raFY27KdLrYbPqTuZugh0+t/iSCqzrmPvRisyoE7I4R4HdGs6On
	 dZcRbSVta5bKaIsu50Vc/ELCfrwgomrd3cNWyeo+Iu+lO8E8A25bbk8N5iMXmbEwrgKNJ
	 m8BDeW+UjFjRCRMrBeqjgTdtO84cXftf31vkFnzA3h++yIQyo1GqocklV4MdZ8hpwppu1
	 AdQi9mGWGVegH5EWBlg7PIfrx6FIPD7nM/SKYJoTIh27bENgiCnMNIi/q7rC7gw+P+ddu
	 lH6PeEpw04HqUDN+yY+KfzmLYLCvYaSZ/2kYKky9wXl4wTAeI/EFpqTlOGCJizPgSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364020;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=qlfsuC+Xtxchc8KM6721ynH7DckKMcBz6yiGwcxPRzk=;
	b=fm36x2whGF2zC5Xmr1FAsq5yWvfBcS2GoH56Dslt7v3Dtgr9g9Blj6HNVv6Q8Ti+ITZm
	 22DDyfMT+QrH3atePeOZKNM84VUAP4yhHOFlJJlwlPzUWuUNhf2naHivElD1rVDv5W+s9
	 TXI0u/jVG+Q+uOZwhRU8NmiOZUpmSEHe3wO5RXv3G5b0GkoNJFzBjs+Ttk7tNvM4/0Ss3
	 qL7ZWW5ZiMD61fS+pJQeX7VKxAG49MhwXbQFHoLjsJhbJd9m4a4xUKhizckaBQNcH0N+E
	 i9+sqtFXHWx1IppmR5aHkxIFwdecrlIO4YIJXCAHyCtXCYM6cDDl503JM6jCtfRIfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BEP2OLZ+;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4C8606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4C8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=BEP2OLZ+
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jpncT1thWzNldc;
	Tue, 15 Dec 2026 20:46:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797364009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qlfsuC+Xtxchc8KM6721ynH7DckKMcBz6yiGwcxPRzk=;
	b=BEP2OLZ+T2C5MKniZJ4DqG+aYb9On3eun2/pIHKZ/bHBmM2teEtpNfNdEcLjOlPcowAmmt
	26L+pb3tGJiQ15MokM+1tMF3OejRYjUWpEwoqb91FXUogz4rw4QXJpHM5J5mCM1FO7w9uX
	rPk8J0XO3F2gR+TekDJf5ncBpuzsSEH5SLghkr9te2M+UK19JVs97SHhnkp/xm8aRDIn4p
	QGazLSqq8/XpDOSG0KF1/ATski+uaAMf4pecOOB+4MvpNTgKzXleH2dyVTs/WmIjsRegA7
	CUWpV8TDMxCVp8rKOBSvX8E67leprZZhkqabJJWli7PD8+zHmMQfpYUU+XrXYg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <778dcc41-dbda-4c48-bc6c-ad3cca390f6e@mandelbit.com>
Date: Tue, 15 Dec 2026 20:46:47 +0100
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
Subject: Re: [PATCH net-next] netlink: specs: rt-link: add the amt link kind
To: Omar Ramadan <omar@blockcast.net>, Donald Hunter
 <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Taehee Yoo <ap420073@gmail.com>
References: <20261214212153.1957916-1-omar@blockcast.net>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <20261214212153.1957916-1-omar@blockcast.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jpncT1thWzNldc

On 14/12/2026 22:21, Omar Ramadan wrote:
> Describe the amt (Automatic Multicast Tunneling) link kind, so that
> YNL can create and dump amt devices without a hand-built IFLA_INFO_DATA.
> 
> The types follow amt_policy and amt_fill_info() in drivers/net/amt.c:
> the ports are big-endian u16 and the IPv4 addresses big-endian u32.
> The set is IFLA_AMT_MODE to IFLA_AMT_MAX_TUNNELS, the attributes in
> include/uapi/linux/amt.h.
> 
> Assisted-by: LLM

AFAIK this is not needed anymore (at least in netdev).

> Signed-off-by: Omar Ramadan <omar@blockcast.net>

Other than that

Reviewed-by: Antonio Quartulli <antonio@mandelbit.com>

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

