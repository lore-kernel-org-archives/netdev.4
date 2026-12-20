Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731912;
	b=WDKVGT8kj/x78ZqnHyk2rBExh6nChs4XfNVDQbDwjbGDWC4xvEX6ROLaeF8miNCh5zhH
	 1/dWQM1f56g3XuZq09pQMG3ylWHLXkc/BJB8Wp+/+CiiZo9vw3p0jIHDyRcmgYzKOzNxu
	 PBmFx0xvZtpU2QV+27Luj5hr/xVnd12F0e1l3rme59VXnNkUgycl+FLvvcnEjl0+YlcBj
	 EdefK13lpixjYkbfIIwFcvJLihrQmnYU76iWk88GCN7d6jofbgANV0bq/FCFVgH5K0PvG
	 Iu+xbcFGaPy7A1eL4AA4ouEBhvfAwUBWYuzWklx3OVpkOVuz4HAsjkao3f+SMpcbEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=21lgsmtHRJ6q4ODB/z5TLgphcCgehkEZ2EqX78S1dmM=;
	b=uK2wd7HSrqSb4q4n1FWyHw/Zan2lNJgSnrMdcDNhm32QnW0tB0EYXUoMpyYuFvExM8zQ
	 +T/Z/jRMGD/A1twP+aLbgDdQ/3ZQJptVlBb7X2yaou7i7iCCcOa7lN4wIT9TUaKP3l74E
	 5xJiLA/WwYAyZwEzwUba9gp9BoGzebl7ggc3/ov/1ywW3vaaTnL3+RW+0CwSSYqH9QNaS
	 IsR8FRDrWqyeQU/o5gNm2eOFKtE+/9tmY6F/iYJ8b8EtSzOAu+NYlxLBj7mZVmSi/TTUB
	 QkApemHnzUYEV839iptTqkklE+cNVYD3WAEgp1m6mFaQxcx9iqNJPnpI++ZMR/SWv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QScqdSIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811B0606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QScqdSIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67F91F000DA;
	Sun, 20 Dec 2026 01:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731912;
	bh=21lgsmtHRJ6q4ODB/z5TLgphcCgehkEZ2EqX78S1dmM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QScqdSIMRDFfwVt5UZXhmXO16yMTX2frVxm4FODI9rbARha0mK5WASslU1MeQKAmw
	 SFf+ngp44zr0d99FR8fLv5qw5d0Cb9TDXnK1PhaJHSvpCZHkiXkIWyS6AateZxC8NE
	 IwFL/0aLjdzRisw3k/i3qhkvuKL0vJaWZfdjWyLSoueqb0XybRMhE9ZX/8MuLw1438
	 qSQDwOah0itfNXKGIj3u8fnXx1UHMfniTTOXGWc+GFkd8StsEUBJrVi9eDRd+hSKS4
	 aFX8zIJC76ohVLOcdfzDQFGm6DA+SQ04mDUvDuiS5E4QME6WlEXM0Zs1ytzQ70AD1C
	 WAVECL3VPzUNw==
Date: Sat, 19 Dec 2026 17:58:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Austin <alex.austin@amd.com>
Cc: Andy Moreton <andy.moreton@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Richard
 Cochran" <richardcochran@gmail.com>, <netdev@vger.kernel.org>,
 <linux-net-drivers@amd.com>
Subject: Re: [PATCH net-next 0/8] sfc: extend PHC support for EXTTS
Message-ID: <20261219175831.61fa928e@kernel.org>
In-Reply-To: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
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

On Thu, 17 Dec 2026 21:52:01 +0000 Alex Austin wrote:
> Extend PTP hardware clock support on sfc adapters. Add support for
> external timestamping and convert the gettime64 callback to gettimex64.
> Whilst working in the area, include several other improvements.

release is closing so no time to rebute sashiko even if it's 100% wrong
let's revisit after net-next reopens
-- 
pw-bot: cr
