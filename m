Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597466;
	b=QRgI4JdlUwXyjVVSZNFX7XAONmzHZ64/5oVXfuWSzQG/XI0hYjHdg54mIZm0j58YI5Vo
	 jJDCfkYgaA9e9YTJ+EVtI2H28iyCV3WA8gLaCGw6IgkgzHf1OO12gWLF+fKnR8Ilq+P/K
	 s3/1VwaJdJS9LTkjqgT6FqpP3wuCM2S0YFIVPDEE7TuvogD377keesl+lqDAtG2UMvxJH
	 yqaFybK/6vSoHOfSUhNBz9MURVgh5BHoTGdVZgJVvNt62F7laxDm+UPw/5uN2hcduFIr+
	 04//hlkfO+36mCRHVOHZOF2Wm2/ISSkEKyjuxu/5LHndhwBZjDLCq9tLhLKn6qA9ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597466;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cMduy4PGvWW5NyUpfTziGBdnn70e/LTyw2UItMJFGHs=;
	b=R5jvcawU6/JHUJC40gHSY6fZIkAofa7ArYiT7HJQAVnbvesGCrcjJU8G2JhdZgzeCeLR
	 T0Il325NdHqor4yv3KhMpUqKPh6l+58TjPKQ/IyEN2FV8Ai6gBr7yickwSxzuAqFDBeC6
	 eIpoinmOSXInDQLgk3HQyJFtGEBukLn/WghGJjCvknz/IKiEptf1r1wi0XapRSvxMNMqa
	 7ErkmFG1DhWvKJh5n9jcFKzwop37KIX1OCKTD4IZQL1hR8eFbhn2OYyZc3m1wH0KcYOw+
	 kR3m4DCm7lZtjCohP2m0E7KpjF2MUWT7jf3q+uQnbuCQy3jGuEnsdm0ZBhrl97r+JkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBFNmikG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE3D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBFNmikG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2A1C1F000DA;
	Wed, 30 Dec 2026 02:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597466;
	bh=cMduy4PGvWW5NyUpfTziGBdnn70e/LTyw2UItMJFGHs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BBFNmikGNJtFIKy+Hlxc4/wZnKpkUU3m5X5mkSrhjqr5EO4qqA2bt+iP24XaQNF4s
	 x1UK5cP596WePmZ1QscCcZSJPEdEOc5WA839tMcUMZmvkTUrCcwSziIvmMxZXf1j2g
	 qMbqmKUn8Tkn7nGBmF5leHKjg2uNdCpO4HmDK4jQVvBF4bwPihjBQR8GLqRGx1bDR+
	 TujDuWz0G35CEL1K6l5nSxQ83e9WbUX0HP1X4KcMj1FxSteG+yJzVWE7E48R6ZMi9t
	 KEBbIPPCF2H3OD3KtMNWksZJq7jBuv3AJaUqJHvYKyW2wqEA1LLDr4rVmhzmINOBIq
	 CREtWgOiJcA1A==
Date: Tue, 29 Dec 2026 18:24:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] mctp: bound incomplete reassembly memory per socket
Message-ID: <20261229182425.27b38f41@kernel.org>
In-Reply-To: <20261223051740.632451-1-shawnq1@163.com>
References: <20261223051740.632451-1-shawnq1@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 05:17:40 +0000 Shawn Shao wrote:
> Incoming fragments are orphaned from skb socket accounting and retained in
> reassembly keys until completion or expiry. This state is not charged to the
> receiving socket, so incomplete messages can consume more memory than its
> configured receive buffer.

Not sure this is a real concern for systems which run mctp,
but I'm pretty sure this is not net material. Please address
sashiko comments, and resend in a week or two for net-next 
(remove the Fixes tag!)
-- 
pw-bot: cr
