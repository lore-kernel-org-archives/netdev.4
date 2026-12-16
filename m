Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431048;
	b=bhaMPQzF/gZfDdMB3exiMtYO7iuQDc53AiIWNoYVh2r9sd7bSOGbDGe3EuilwWX8Y38E
	 lafYoPsIWLIdk21F8uYr+VbL46NUd3Ba9cML4bLDNq9XGnyo29HoE0g3mUtUJjbUxja8t
	 38gu9DlBCDvB6fvyZlKifgNe80WqkHU03Wb3WgvaV1aT1CwEnxTBWnRLVgLXiXMYbhEgZ
	 TD8Fp8WoYFbTlB5eimPqMR6ii+10xKhV/JsQ8LF+RS9KKjFpEHHd0DQa1ZJDdAdmxx/QR
	 cwqPrKdEqEPIp96IDnBjtWcBE392rWYuFbMpFbdKZpixOo2+z2tnpHbigN1IHruuv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HMpmfLjvoDGEHSpkLwgELbLwU89EyM3ocNu665IhoxE=;
	b=uSJew6mLli6wmyUQFQay1jegAb4TxOBGXmMpbjg6sANBFJaOHm6aI7+RvcJZjoWi3r0h
	 3lXqODspEQOWvW8kSqledMh6NPlNugd8xZ+7TIMz6YBcZ6wnFL9QujQYBgTy8ZsHuM7dE
	 P5kDIHm7YDJXtM4lMJ5m59MZOzuBz3sH64gOdcszPcjK8vQNQpHsraeq/iDpjtS1hPX4j
	 33LvqbTX0tL90Agi3AljZ2H4qGXfLM743Lp6j83WaFGFTNXThNfR53OmcvB288oyoJiCK
	 T2rKwAUWyaygvTTgEU3F5gVe+wGm9wb5SKy+HKIHgqFMl31xzPjhz2h23Pj3RFiBxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTGwSx2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D1606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTGwSx2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB76A1F00936;
	Wed, 16 Dec 2026 14:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431048;
	bh=HMpmfLjvoDGEHSpkLwgELbLwU89EyM3ocNu665IhoxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VTGwSx2kNLo6eFG0zm2k+hOe/jKb7Ir1cGtXRaAckYq+DKN5fhtlCDNu7za4ueACh
	 Hiy/NoaocgDqvfJuu/1wGqmnLasEdmkkMJTl7tl4khouZg8hmiMBRqYB6r+juvhmwS
	 ezRWfiJEJa7dNfW5zvcx433YPODQBEgZFWklYqN7nw4T4aT3XWe+IzxYACO1EIUOKf
	 NAkLhsmGztOwfrSKSxXRY2QBcaVuzip4D5CnJJFqROn91H5+2AVX3FRUFj3hpiGhlF
	 1CDIBpr20VMxr8qDQYuss/461eRd5MxKxahYmySrJH6Fut/0iG4sy097gKyyBPkMcF
	 ZA/5bJZs62eNw==
Date: Wed, 16 Dec 2026 14:24:04 +0000
From: Simon Horman <horms@kernel.org>
To: Andy Moreton <andy.moreton@amd.com>
Cc: Alex Austin <alex.austin@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-net-drivers@amd.com
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
Message-ID: <20261216142404.GF192805@horms.kernel.org>
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>

On Wed, Dec 09, 2026 at 11:05:04AM +0000, Andy Moreton wrote:
> Vendor support for SFN4000 series adapters ended in 2014, and for
> SFN5000/SFN6000 series adapters in 2021.
> 
> We do not have these boards in our lab, and do not build or test
> these drivers. Drop support for them.
> 
> The second patch removes the sfc/falcon driver. It appears that
> there are few or no users.
> 
> Signed-off-by: Andy Moreton <andy.moreton@amd.com>
> ---
> Andy Moreton (2):
>       MAINTAINERS: drop support for sfc/falcon and sfc/siena
>       sfc: delete sfc/falcon driver

Always sad to see old hardware get to this point.
But time marches on. And the maintenance burden is non-trivial.

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>


