Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198537;
	b=0O0Itpc3YrKm+fHJ5/rNMyz2lodj6PWv12wBmOaFTsjTIoR93vPdJqS2yQxstzX3r7sR
	 dL8m3OTcYBYW9wLSSrsNaCpimMZDgYWIafTCFS+N3HD0FJFRJOc7JRmVruA2nWa99cozn
	 fDX1n6t7sH2y5RxqEkZ0DwZOZpBQT/nTXu6ULN7EGlGhOQ3hQC9wkzEL6rNoW/8EI8nRO
	 wlJ4zn1vhKFKEfdKAnE+PBtyLW/Qk6xiQZ9tgnfJd0g5KAmPLFskule4YXJCSgQ9+I9Nx
	 VSIk6h3bJsiE3gz79Mb6XCUjq38EpoLIJcaRmh/UYPof/SypDFbAdeIFS64PrwRDS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198537;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ser7kFUjYBhJmXDIMFe6/zJCoLo/Us+AvmWb9ELohvA=;
	b=JYVeL/Dfc7HksI82BWGiGVKMumpxq+8VtX4aCIMk+F0Q4qkmT7b3jof+Ql1jf2NyiU6Y
	 A5+HLrjRbGFNZxBaoWZJJNhBXGdA8gDggLBjkXAxyIINZEwaoGKK3i3yVeWrlVifv4Pu0
	 7V9IUZQ+OWLbqu6XKePwxb3gsWfyde93pMpqN0WUDCk1BJC5Hr13jCJXjKOf6eK5nshAp
	 pM7VF2pq5qvWJRVAEZkot4naWP1V7j2wXEMazlo+Iwy71+qPgbDUfTG4BEkCFuAiMzysZ
	 6HePgC3epvm06FdoaOHwkttFqsjMa2AirCGbIjlcz7KryJw6jvhK4Sq44UHcdGshxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b6mbS5ta;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FFC606A327
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b6mbS5ta
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Ser7
	kFUjYBhJmXDIMFe6/zJCoLo/Us+AvmWb9ELohvA=; b=b6mbS5tacHs+4MtrnyTy
	pndzFegMAJW6mLlyVSH5InE9lbQbR+1M7CpQ1ROXeTa820nWoBsDdIwhmN9xfOTz
	SimjtJvbAXwQ3VFR5D/48SqRes3zEuP1bealDYzFQyeMLt1vWd9L+42cTcZ3iBVy
	j7xkzJHKRHm3K6HyOgtJdknusVlZOjjyesvdajU9d9cx86sTjMy56YeoSk/cyrRf
	kwW3HlMYpTHDjLwjWGn0ghnLG4LpQDlYGhCG0fQVTUrgV9GZ6fHKxaaLI9hefU1t
	YikJzUFpkz0FEYxRBcqsCzKAUQxqRo927jbQto5oQ+YMenr/lGjgvJ3/pytgPWts
	Dw==
Received: (qmail 643810 invoked from network); 2 Dec 2026 09:02:11 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 09:02:11 +0100
X-UD-Smtp-Session: l3s3148p1@bc9nD6Jh6rQujnvT
Date: Wed, 2 Dec 2026 09:02:11 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Lee Jones <lee@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>, brgl@kernel.org,
	driver-core@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
	iommu@lists.linux.dev, netdev@vger.kernel.org,
	linux-pm@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH 2/8] i2c: pxa-pci: use platform_device_set_fwnode()
Message-ID: <aw_Qg_UBqjKAygvE@ninjato>
References: <20260720-pdev-set-fwnode-instead-of-of-node-v1-0-2dee93f42c54@oss.qualcomm.com>
 <20260720-pdev-set-fwnode-instead-of-of-node-v1-2-2dee93f42c54@oss.qualcomm.com>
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
In-Reply-To: <20260720-pdev-set-fwnode-instead-of-of-node-v1-2-2dee93f42c54@oss.qualcomm.com>

On Mon, Jul 20, 2026 at 11:24:49AM +0200, Bartosz Golaszewski wrote:
> Prefer the higher-level platform_device_set_fwnode() over the
> OF-specific platform_device_set_of_node() for dynamically allocated
> platform devices.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Applied to my for-andi branch, thanks!

