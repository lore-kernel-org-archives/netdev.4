Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329106;
	b=Ua3NIiXZgO4lz8C9DhV2WDDQEfPW0mPLGxf3ds20hSUJofev3g8IBe+36cFgmFbnFJN/
	 wHxV2LbcZFlmtvVMsVRr3VrYa3VIL+uFwE0/Id8IOWQpFvBVtoMHsA57t08aekqo1c7wf
	 lb+R7JtlHde5uEsaU7EdYWeJb8+TDd3x0spCY0kfp3Eryr5mUYWvsaP53aMDE7p+UZL/F
	 w/sj0Df/tEQyMNpF1Y4wo2tGhUpY5rr0t3oyF2z934dXmCGWlIz2H09Qpes2Dg89rI1sO
	 tlYoB0Ov9UjGOV3uLGJPvl974Esv5Q7fBsptxDRHlVtr8bdTclEojWNzTmYukQuf8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wgqM+sxjDKYlhKoUMrnDmfdN/7vrIwKWi0GVeD+47vI=;
	b=n79Y8D3t7io9VVJPra03bQM3Ig5UF7GQ9sMp9RwB4OBltupte/fPAH7OLPkmIXl7wLFH
	 60pdqUZ8I1kb8bu6vmn9L/CMis3mshzzXYmwFN6KKMxtSkgwaj9q3Mx1aky1tJ+CjVf2V
	 iInyuJITQbwJIBFMpl1LJR4W9q1XKfMrrhhi2CwjN4L/k3/anle13PJJr6Ka9X0iXNWij
	 0NakR0SY9oPlw/S1zNOZr4xenwywZ+ywmYge0wgkV1iRPQas8v6AATnL3zLmVSBdKejEr
	 KGMzwp1ZlFDPaXch9AV81uM8o8qhMT7P12e6UrszzaOaNKrOz7zTFTXLd+Jq1IX2iRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRCskj76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F49606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRCskj76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3055A1F000D9;
	Sat, 26 Dec 2026 23:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329106;
	bh=wgqM+sxjDKYlhKoUMrnDmfdN/7vrIwKWi0GVeD+47vI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nRCskj76s/LegwwJKdCfU7t+TRbEdJ1xE+EdfX/oNwfhNm/T8HL+DDgdVwLTpm0OW
	 o0ltMlTKWxpi4rZjKufxsEP0YXAQV2YKD+pvlmMgJSIIcZ8dtkPmvfAFQ5WLBf2S2E
	 9ZJu9UOf//VoECkFdo0C6yy/yRv0AckpGiyA63Or1YroJullWu+sdpDATh8btWAFal
	 p0GGdx2B/yJniWgOAqwTMMYoKZ/1SLgeNdW82p4xTgXo01l20G5gRJvQ1+v/zakNjU
	 UfwJeR/lDjHokLftUCAFofqU76kI/f+TlUHGZocqW7nKQL9HeguzPDnDChJAJR0ICo
	 DGCHRH1tHDjag==
Date: Sat, 26 Dec 2026 15:51:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: netdev@vger.kernel.org, horms@kernel.org, MD Danish Anwar
 <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net v2 0/2] net: ti: icssg-prueth: fix node and fixed
 PHY leaks
Message-ID: <20261226155145.55b1e4b7@kernel.org>
In-Reply-To: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
References: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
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

On Fri, 18 Dec 2026 12:27:38 +0800 Yuwei Chen wrote:
> Split the device node reference fix and the fixed PHY unregister,
> as requested.
> 
> v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/

Your submission isn't threaded correctly. The patches should be in
reply to the cover letter. Please repost.
