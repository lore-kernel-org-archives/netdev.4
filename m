Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646839;
	b=YOd6f7EoLzS1OfN2tCsg6MkKthsSGcfrhXeIaabq3Mn1C79Tyg1EN4Oi6XOrQqOeLaPn
	 rgTVCh5Kq4qsI5T6vbzhRBtxb4QlA31VIcuqJ8QbFiiMEflY6U9yQKjXW231e3NS7WDsh
	 hGFolKKOi84ITpdbQ6AF6lNwnNG84DxZIhXcrm+TXb0StfMqgH9iH3HBl09JstFDwnYUm
	 DTn9yS5ny7uF+XUS8sGaLg5uG0BFty+ZAjP1b4z0emCpt34XuQGbGBh8MXDMnjUT9Ftz3
	 ilXSHDYcVW2LBpsyUZRxeLQDpyMgIBwNtckFBXELQm/DDz7LskQBCTr5kfhhnNzGXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646839;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E4ue9zy6e6PU5PTsfqiMeJE3+FhZwnOIoxsGiADLndc=;
	b=NwwlckujsVWXMurBu57II/DXZJciU01mbpofHwLvbJHtAN98eJgsHyzfTxyrB+jWZNbs
	 bzD4+w2khSjsIZHyaRPusEDJWH1q8WVlLOCd0WL4+Ekq04PFkqdyoX6iM9ToKMSZwB6n4
	 YAWBBet2eeOkecm1q6XLhXqoHTu2p6ElTBueLhk1wvZS3fZn5aRpjtv3yR7jmNdz2G9Ua
	 WWNH709kJF4+rUmuofcVocoCHtRSF0QW8pR3kc7AgltdNdsVJPQ0riwIF8cCwY1Q8N1n+
	 mMb2os93GhtcmpoV8fP3TOOEwtrZXxNJQ5CWGWRMAjtZZbLRODqQa7ayl2s038SkJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af9mB8tA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94214606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af9mB8tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4525C1F000DA;
	Wed, 30 Dec 2026 16:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646839;
	bh=E4ue9zy6e6PU5PTsfqiMeJE3+FhZwnOIoxsGiADLndc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=af9mB8tAh5BspePjNtkJIgowcvWbhu1ofEAQxJcXKhgAe9fsjHpFeNgV0kd0rkAPv
	 nl+j4dlFFX5Hd+NiADCb1Ako9o1UteFPHzJnN/gVR2pJoI0QnyX1iH2Wq9+IV1vdy+
	 Ri3IxF3eyfL/SSGFrnLUp+GGjjA3ZvKfKzTYjmb4TZ0t/NdLk1Ie3cXuPuaL+91Z9W
	 i4JKiwsyJrlgu7XVw/eSB1npDb88tR7fAAVkJY0Fojt2ER4rXfgyM4E7Pu7Elm32Q1
	 8Iq3RX4nVuGWFGMIOHkwX/hIcFGM4XvpDI+OuJv0DC80ZsbmOtHe76ut/6ecYEjGHE
	 R7MBs/kJ6c2Cg==
Message-ID: <e4601f4d-d4bd-4712-a1fd-7381a38fc50c@kernel.org>
Date: Wed, 30 Dec 2026 09:07:18 -0700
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
Subject: Re: [PATCH iproute2] ip: lwtunnel: check for the seg6 HMAC TLV before
 reading it
Content-Language: en-US
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org,
 david.lebrun@uclouvain.be, Stefano Salsano <stefano.salsano@uniroma2.it>
References: <20261217174111.160273-1-stephen@networkplumber.org>
 <540f36b8-d691-4231-bc0c-6b33de9bb9db@kernel.org>
 <20261224030039.e8c36a1e5cf18684987ee874@uniroma2.it>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261224030039.e8c36a1e5cf18684987ee874@uniroma2.it>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 7:00 PM, Andrea Mayer wrote:
> This is a rewrite with sizeof (the helper is just for the sake of
> readability). It is not meant to change what the code does.
> 
> If you like this approach and think it is worth it, I can send a patch
> for iproute2.
> 
> Ciao,
> Andrea

Hi Andrea: Please send a patch. We should have clear documentation
behind these values. Thanks,
