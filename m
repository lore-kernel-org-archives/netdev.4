Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354749;
	b=IICeUP81jnzcSAMQ6fcKpUJPVbggFrVR4n8WXzNw1m357oU4ErAgmO3EtG3qlXTrM4Oq
	 GkgCuNsApjdzH/T/D2pQxRn0bFdVOQ4bq85uxewf49MkrSUfyTqvE8tG8iiMccQvvhUSg
	 voKiCxqRQAPKR/DNrQqc3QBCd5WHO0X2EkFnKS+7mMmc45ET8oJhWAE9kdOPpe/D4e9h9
	 kLbLl2eN677RudbuTO1+Te5TWAdfKPP7Uxw/iOnJBeiVhjpJHXX2NFI9VsvXOUsPi6a+N
	 QFwVdSnYjaK3cXZygzKsqzQQDKvBwrVtk3sBd7pAmuN70AZp1QdnqiSA08aeFwGxp9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=d55aFYQpG/Iml7QjN8J+XVyJftsOZRSsk5MW67nhgLS4pb/iUEV1Hm+Uw5BHJkFiRPKv
	 h70L6nKHr11soJptK0icAI1EVEM5TihljXujQ2TJDiAiAi4pZTPIU2ciFiO8mgkjrRBev
	 LKt5effqHHCsGN6mnciEsXNsR5sNT/72cj4nYoggnv3yBAUVjzk7iqrxxUHW38vSt5+3z
	 L2FarjjGNB3W7JhwTa0d7beN+x4BF3sG0Rq/Mxy6qRaIj4nOVJDdfunf3K5R0lc7vyWhG
	 XR+4AM5QtcIH/rVzkrbE7rpedWjCup2Vau3G1jO6b9NCD0ph1FhQBv2pnKv8HdB4W9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJIcK1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371BC606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJIcK1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B461F00936;
	Tue, 15 Dec 2026 17:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354748;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcJIcK1GDXaRcqFkfL6t1t6s3Ik84LHm2GiNIoyiSuIP1invFqeA1f6ZKjSfsvyZs
	 FEZ6pLtStZKb1iSaxkFmXcEuTu0/KeS8+2TiIwuluxdDQ7sZSilhJ/21eEj5QWfYSe
	 ENsbn5+JEQf0tSL8dZ1LuDgfejpScLU05biOmBDIja1AdEWc3mnVTAQLUewHTNNQfK
	 S1CfoxN6rHKOHCJrbrkdd76DzGjMmsTw7gkZ02ek0jMRhi5sKqZ4SF9ze1RJ+WLwpn
	 EOvTRsPY4ldj8zpOZ3Hwpnd8bmX3do4jBTWhXIQBIzQBsn4xEsay4T26sRP++lSb9e
	 vcboFAv5Zcn/w==
From: netdev-bot+sinfo@kernel.org
To: Sasha Levin <sashal@kernel.org>
Cc: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Ying Xue <ying.xue@windriver.com>, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: free nested messages that tipc_data_input()
 does not take
Date: Tue, 15 Dec 2026 17:12:27 +0000
Message-ID: <179735474745.3294.11951880397350958677@kernel.org>
In-Reply-To: <20261215170802.852106-2-sashal@kernel.org>
References: <20261215170802.852106-2-sashal@kernel.org>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
