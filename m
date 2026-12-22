Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933671;
	b=loREAWEjes2QvjXJX1aflLhDyId9vplLpB3Dje5WgPLlwUjEUwcdgrxkPNTm4QF8QF0o
	 F4Daf5NRAi8vx+lBpqIr/dqtCCEKzIgs+Am0dGc/2xTgmBqAD2j/wHMgHOnp1EkWqQqoo
	 Dze0hak71XDc9e6m6ozOvYUZ7MARf+N6tJioG96I1JQQ+L7vQkYSuZApGEZ6BpXvuhhNr
	 coLWJjV8l3hZsOVBUJgzUJJibMHejaljfLRtXgltlAXDEs9JmDDLV01le975hOt7eHEh2
	 6Oc/zJYPnMbkC9L9yea3nrHnkJs53ZQ519NMjrquVv57hWQL4FKheUMcXnLpW7DTk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JNxT0gKrrUGgANiq3Zq2FlY4sWCyL4TYc28u/19ntDQ=;
	b=vvGCRPR9uuuOi/Um1TvbAA1hY7k7Pe55euuYxoUC5AiBmWhGY6Kqy+pqIpMVBXnXdQc8
	 ilC7U7Q1XW7GwpcQX0V9aGE8OjJh/mC+ZpcMRRaZXjtpvs7PyU+dZysyhfOTJswxT0xC4
	 TMgewNi2mPIeRNpav1YUDiaA9cS1s2fM0okGJBdPl3b/zDCkXaDBzKRqIRSLjJtsi+VYL
	 9S0v4BJJNZD6JhN5dGNZTuX7TCf9GISfx4S6e9NYdnANpA8ysoqpUGj0lLyTDPIiGDlj7
	 7HbxM2WKg4UQU+CjqcB+qc00dUkJGy7nAGmqHTGaA12hPdhgSypVMoo+HdsB0hgMPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+tcQ3by;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DDE606A31A;
	Tue, 22 Dec 2026 10:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+tcQ3by
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869AE1F000DA;
	Tue, 22 Dec 2026 10:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933671;
	bh=JNxT0gKrrUGgANiq3Zq2FlY4sWCyL4TYc28u/19ntDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+tcQ3by/+d6n5yFf/my6H6ugzurex2iSgUa38plqYbbh0+ZXY2wevnHTNlV9Mdgy
	 bwA/6kMWg1qqe6520LIuLuzrZd46qArdN575pDMk/Wtm1OLCs39LCjp1Curxz0xA0U
	 n1nW4XSn1VCy7zT+6qKtP+X6esMDjonWLjEvWeRQ6gb5H8FkOmIUYxqNRwrd9DMhMH
	 L2dRCwvnF67USHkfKpQKhhlZw6TwsMbjAFLWb+Q3Xk2otvX4+c6rR/gBXrYKsvuRGC
	 S1IvVHTKtc9+ypnt2tP0P4No2RIZPyBgsfnYZLfncKVAXsuGQCV1T+V+dCFN/QNRlW
	 hK0WcleZXogow==
Date: Tue, 22 Dec 2026 11:01:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, 
	Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Conor Dooley <conor+dt@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, kernel@collabora.com, Andrew Lunn <andrew@lunn.ch>
Subject: Re: [PATCH net-next 20/23] dt-bindings: net: aeonsemi,as21xxx: Allow
 describing the MDI pair order
Message-ID: <20261222-dainty-toucanet-of-mastery-7a330a@quoll>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-20-f38c790f65bb@collabora.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-as21xxx-gen2-v1-20-f38c790f65bb@collabora.com>


On Wed, 09 Dec 2026 06:09:21 +0200, Cristian Ciocaltea wrote:
> The AS22xxx can swap the mapping of the MDI Transmit/Receive Data pairs,
> which lets a board route them to the magnetics in the reverse order and
> avoid crossing the traces.
> 
> The PHY cannot detect this, as it is decided by the board, and its
> Auto-MDI/MDI-X support does not compensate for it: that only swaps
> TRD[0] with TRD[1], the pairs auto-negotiation and 100BASE-TX run on,
> while the reverse routing also exchanges TRD[2] and TRD[3].  Leaving it
> undescribed on such a board drives the auto-negotiation pulses onto pins
> the link partner does not listen to, and no link is established at any
> speed.
> 
> This is what the common enet-phy-pair-order property describes, so allow
> it for the AS22xxx family instead of adding a vendor specific one.
> 
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> ---
>  .../devicetree/bindings/net/aeonsemi,as21xxx.yaml  | 24 ++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




