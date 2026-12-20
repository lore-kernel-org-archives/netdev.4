Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733772;
	b=3tvtbruTBfvFnDy4CPm468p4gUiyRLAKmFfRLlj0UsurgXX0CQSODJRF0RWOsoXMp4Ss
	 xsJADk1Vn4B1vGSEM+4ZIzrzR7Fv1RyTfZUbJh9uza/pxl85q9CfzFIU8xWX3sJ0kQVXK
	 Eddd6dkhzkOtJBriyYDL5G6a8RbCAHwPkKYp6u2bwVuUFmeD54BgUvJz4ugJigRLH9uXD
	 PS+QMkkqyux4Sze+gtlhZojRw8ptrOCxoHMoJaul3vJeZx2fqfS8/xqH13IinAtp2VhWg
	 I6ORA7m76YeQdhp1BadSHdwSQ04pwaNzunKsRflMqqeD5lqkx6ba6eLxDXVnMlV0Ukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9B3UNisjwYHHnrH2B3LWQsTBylfFK88jtWLi36GIExI=;
	b=Hvz4H09L7NTTULcjNiwTxzjLiWqvGoAIC9vZSI64Ibf17WFw/Cj8nOHNktTM5/kM2syT
	 r17XCu+pUdTdZNveb53W1kgU1YUYXJJGqaQZeg2/Dsl/ec57MB/ukyjOEw1beGSMwDlEx
	 F5MRFhF3Sc0k8qadLFpf1ixJPemPjRx7Bswlv01y3x0nBSoHwjCRrrr2fTJNogy5RBoEK
	 +NPptF1x8KmJ7gzlJviews2brpNvgs7iMcYC5izsHDF/94N4ubtbfZ9txN6210H905ZqH
	 +T89l0UCn34TH6ECEwrr04vibsvMJ/impi2T7fIxmVngSqTrGRg0Fs+SjvCFSO3gXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkLLr40O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C43606A32F;
	Sun, 20 Dec 2026 02:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkLLr40O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EEE1F000D9;
	Sun, 20 Dec 2026 02:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733772;
	bh=9B3UNisjwYHHnrH2B3LWQsTBylfFK88jtWLi36GIExI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jkLLr40OiGXaHnAQBx5nWztl19W3a7SOgwS5MPfp2IO9gdgcT7x2u+MF+7SItujUS
	 7tQ+zSoSP17I6ys2d6T2vPERuoxza6O8iZExMfR1A5+72IONbJaK6Q8jQU9GLvcnR3
	 2ClJ9setSbnwiOmPza9lpd8TD4DZO0giwHpQ0YzaKy0m/5GwIiSNWyfiOjG5nqQRYB
	 iQMhJrKoKcHfniY7Z8oPnTg8A/ahvXkhth4Wk3sB5l8oZvh9+ZgCCswhPBrgH56hYN
	 KpH8sC9ycutSPjJvxBzC3CBO9SzcrAC7B2xY6/Sjjmfe5/wBmUESKzdug0vg/eqeiq
	 RJSBjRVskjUSw==
Date: Sat, 19 Dec 2026 18:29:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Kory Maincent
 <kory.maincent@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Piotr
 Kubik <piotr.kubik@adtran.com>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, Chad Monroe <chad.monroe@adtran.com>, John
 Crispin <john@phrozen.org>
Subject: Re: [PATCH net-next 0/4] net: pse-pd: si3474: add interrupt and
 reset support
Message-ID: <20261219182931.5c8fc6de@kernel.org>
In-Reply-To: <cover.1797515533.git.daniel@makrotopia.org>
References: <cover.1797515533.git.daniel@makrotopia.org>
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

On Thu, 17 Dec 2026 14:19:30 +0000 Daniel Golle wrote:
> This series adds support for the INTb interrupt and the RESETb input of
> the Si3474 PSE controller.

AFAICT this is v1 so all sashiko comments must be unanswered.
Since the merge window is imminent let's revisit after it closes
pw-bot: cr
