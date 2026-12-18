Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607374;
	b=CDYJKzfayeQvfwPI2mNUueZAgIgf6tRggVTjVmtWR2PbkZaKGAkQQGkGioSylLFOy4Yj
	 WxEifnZJljisUabX6zZtLGhZkO7XpfefKHHv2qwd64rNgGe8p9L9bJWgEM2DATOJnskC0
	 HpeRRPfw8/y4GxCEE1oeD9WIxXN8obJmJU+ij4Vuiwbrc3aoIsw01GF42Shr64DlqNJoc
	 yI7njq6aIPMYotuk47hiR3MQfDu88RhNOfJZCTPZfkaRo+7++7AqvcHJI1y/+wst3QN/z
	 4P19JdIpVgcWbUlHcCbKCONuG7d1hUrgvDE2irMExW2m5wsFcEsa7CcJA2e9ki2JVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y9RN0Qf2Z2whzzp5+Mtm/FBCGggkUasn4SCcn08tLxU=;
	b=rONhSFz7eJTi6hLqcv6A4fCG5rwekCq3NK70teuijKZ7J8d4b6ELqSlEn/6EpQRJkSS2
	 54VTNbrvCyW1NfnqTkCJky9b2fyR0QfgMIXouIe9y0F6jcyRLEoLR9kNlkdvLAemaaUzU
	 N1zYyzPKn3nVbJWqcLznbx3JglO/qmGI9SI1/VH4cg2UjtNi2vQG76tcd1Tic1rcOa0wE
	 GRCoYV2JxnGSNWlBICwSKpeLkpDjrK8Nv8tuO/ujGZzvXYsP0cHWRqCIQY/CJtYg0KXdn
	 kIEmWriJdZ2roTqZ1mNk7OJCLzMMlztCcUeqT92Y70lwVEqV8auP460sUz9fnkxOEcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtZ5Kkpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2ED606A69C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtZ5Kkpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E71A1F000DD;
	Fri, 18 Dec 2026 15:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607374;
	bh=y9RN0Qf2Z2whzzp5+Mtm/FBCGggkUasn4SCcn08tLxU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DtZ5KkpwQjkI6ETMHGrxiWF/REwZ6uxJBq5/2D133Jhpq0CKy5rD+zvvruZD/W4i/
	 Qho0BXov/SwZN/sWiZr1getHi07lBdBaegxCrSHpsfqXP5gcc4uZxjc5cJ8H6tl2Cj
	 XI5Vb69rGc9vY1mU7ya6GNbkwlVRrlmkmgFJamBieM4zVnLQ4/hUBB09AG/9vusrZE
	 sBwQiMiz5nCL0bGCId8dzfbCxjNkSrpYjvoFgPTs0UDJgw4yg5noTXrQKJBHb0ads/
	 xAqWnP9I00q5q1/Hz/xZ2NW1TSP4KeBmB1EY2f8ECiiG2+az/dQdE8ky780zlNAjja
	 ATMpmKzKxp/Ag==
Date: Fri, 18 Dec 2026 07:22:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev,
 vladimir.oltean@nxp.com
Subject: Re: [PATCH net v7 0/2] ptp: serialize requests and stop active
 EXTTS
Message-ID: <20261218072252.76acba0d@kernel.org>
In-Reply-To: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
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

On Fri, 27 Nov 2026 11:20:35 -0800 Ahmad Byagowi wrote:
> This series is limited to the PTP/PHC core. No driver change is needed
> to apply it.

Looks like patchwork archived this series because it wasn't processed
in time. Could you please repost? some of the maintainers were on a
vacation so the patch review queue grew to crazy length :(
