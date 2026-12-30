Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599482;
	b=p75jmQ5ij4RwkF/Gv4Oj18iV9Ydl96thgXPpGA36ayneOIIunHYH613ZEjX1DeEQ9y+p
	 PxcuUd3mbiIOKA/mfvy0SFmVQDgI84LZzB2L+ZYdTvvBubPq3u7976pZzRqFWSk06FZJy
	 xopYPQSFaTJlqncFlXD2hUv09NERaAcaPLSjCO8LwFA/vRWLVc9ilYOqOPDhBYj7PzJIL
	 4pRPJa6M9iw+j1FX9EFBSANPvRBSSOqbpTYlkMR8XaGbUfbmPodNeBP0XHJwzXcC1C94/
	 BzN9ivtKPCQryJZesb7aNMFJRsz1qFZP2WUyp57g56154GNjIdtTy+eoZG2TKj8tOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599482;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iTiShcmQQigjhgxGUiP/Zmwv8iHWimj8KygAD9Rj5qI=;
	b=0ntyNO6iLIVvJOnNq+AbVAZJkAVssTu+YqSbyEqOgBdElJ09922V1Ft6NrUDAGkpZ9Dn
	 PWV89uxQVGl9aTT7+em/Yb69FqB95IQfnrgbiKEluAHxz8hqlCJduorHh1BU61Nd4BVR1
	 MEiKygp2u55EMBQh+vb9pWbUwunoYIro4m2Fd+8TKQAKCC1mlXTt6zcUPoY24KzaTJR/L
	 URPftymmJLgaeSwQ5LABEsdpAZUAhkeFzRMpd7BOE21rALJUP/c9w9R5URgr3zztumGk8
	 S8By64ZJEMLkTQgmaSoSwb2fVk6eUeNB38WFQb3jZ0Xzw2nx2rPf7jU4nx4RSLs9gPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdFnv3TN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F2B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdFnv3TN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389891F000DA;
	Wed, 30 Dec 2026 02:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599481;
	bh=iTiShcmQQigjhgxGUiP/Zmwv8iHWimj8KygAD9Rj5qI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fdFnv3TNjcR7Ow5ffDJXxjjSBpdZzP0f764cVoShWDNMj9U1siApAm8+mFrIMAFaj
	 naF0GfP0gK69gHp4gZzfK5rRozVHmwoC/LyYI/D7Z5b5VvM54NZ0xJvmZaFcue4TR1
	 GeS4AYB4ejXcsVXYDzX9hE9Ax2msFCdc49Re7GYqzHFx6zLAZPtHjHN1lykEHSdxjv
	 r1rJdKH8Bx/9wGDxV+v7t/0kFOesqbaov8NX2VilHHqaIukj0Q4j94agY3Ib8+dzqh
	 0a0xevgc4ltCN5t0SZrKAmpJUcJyfHARLz2GmuOHAJhOs9NVG3tBmK2CPuiCwS7G2i
	 nY6RZ3qrqP81A==
Date: Tue, 29 Dec 2026 18:58:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Josua Mayer <josua@solid-run.com>
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Russell
 King <linux@armlinux.org.uk>, Ioana Radulescu <ruxandra.radulescu@nxp.com>,
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew@lunn.ch>, Razvan Stefanescu
 <razvan.stefanescu@nxp.com>, Bogdan Hamciuc <bogdan.hamciuc@nxp.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v2 00/12] dpaa2: fix IRQ teardown and MAC handling
 on endpoint change
Message-ID: <20261229185800.2ba65742@kernel.org>
In-Reply-To: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
References: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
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

On Wed, 23 Dec 2026 17:41:40 +0100 Josua Mayer wrote:
> This series fixes use-after-free, resource leak and link state issues
> in dpaa2-eth, dpaa2-switch and dpaa2-mac. They were found on LX2160A
> while repeatedly connecting and disconnecting DPNI and DPSW objects to
> and from DPMACs with restool, and while unbinding the drivers, with the
> netdevs up.

Does not apply, please rebase and repost.
-- 
pw-bot: cr
