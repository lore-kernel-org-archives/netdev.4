Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907424;
	b=pI7+kpRTkO9CZoFwwQu/EztDVe7uXeM7soQUTRVn+xd33yEZZGzscmlcNtM8FyVYPfT9
	 ErDSurDvEBUG1FDA0l5I6oObR0NWBSe/jgn+acC3/kV9NLCpPLsm/ClaB2YcQ3AAL6bAQ
	 +KmKPYM1PJPEfo1pJ0DPev7GWMdUW3dvSGMpsphm3VDo0ONqo3Vk5x041DkxKVh/7nHTu
	 EsUtE6iA10V5tsUUrsTtLlrrtiC0s16jVj6M8zNAsw/AXUs36Y1jwZTJamqgdMAgllibo
	 toND9y8qcLqrpLsMi0l0uUaBDHn/pZblXesIHhZE++9zlbbhgjq26kz6iRo6is60Ofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jgz1y97yPCFA2aVtO3cYo2kxeHUoFTf1tRIEkZjS7uw=;
	b=YsvbRI24NCuLNMFKSH3gjsWkWxcEdkNIyu9tMUtZhGx0QcXSXgec7K61kJk9P/SEAIXE
	 haS4jsO8+ywC4fKWhElezvEbKqlidgxpgexxMpCFnFa7UPN2OaLCxp5JA+wOilnS7XkqT
	 7Tdt/k1sEOqLnJyyuyZLguXtG+MtkjmkQ/zvUOgxJXdnfIPWhvqgioTXjSoRgBT/Olosf
	 uae5YMbQf/nDdcjY/uXBVwrGnUDMVZFrLM4dhBuR3/PgeGiIkN56C6UDWKmYjPwDIjFbx
	 XbFZjPhej2x4enKrKGnRDpiFIYwEUlEd67jA8eU6qP/Wi3i2fyGDHydGZKLs1dQIh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0Xd7rEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9574C606A31F;
	Sat,  2 Jan 2027 16:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0Xd7rEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6541F000EC;
	Sat,  2 Jan 2027 16:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907424;
	bh=jgz1y97yPCFA2aVtO3cYo2kxeHUoFTf1tRIEkZjS7uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T0Xd7rEJc6ZHXPoTM/a2pMgsr2oZ+lxKcPcYI79lXvbLk2Fh6io72PqWykuuEvo8Y
	 2amEf4Iv6I39bzK/fomPOXNQSon66WRraPw7qiMooq6y44KPB0okqHe9SHPxaoWYPv
	 CoGyApmjEWfOoVrM1OXzg3YwWR0/eSSTNtnQFkcHV0DzYRBy4dnzYnmzYIlz4Jh4KY
	 Ukn3K7f/XzpuirTvZdhBL0472pQKNF1LvkXbi14L8HJ/SoyiICpjOCY560VPLFkyYH
	 NKbtQmMd3RDfkR8nPAZRijVMwYviWiXlettLqyBbOUUUbmngQBLWhT2pGwaYAMZkZO
	 fS+DCFw67u4KA==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	Jeremy.Jean@oss.cyber.gouv.fr,
	edumazet@kernel.org
Subject: Re: [PATCH 6.12.y v2] inet: frags: prevent acceptance of partially authenticated reassembly
Date: Sat,  2 Jan 2027 11:30:02 -0500
Message-ID: <2027-01-01-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.578-1-liu1298662399@gmail.com>
References: <20270101074558.578-1-liu1298662399@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 6fb4e32f2ce3234ae0c416872e911706a3484430 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
