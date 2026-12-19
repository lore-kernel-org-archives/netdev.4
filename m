Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691220;
	b=hPf8NRG4bQeZDoM5XPopSamXymD1WS8+6+x+cMqv/Mf4I7RSCfXqYXdcZH7qmDCIbpo2
	 dyIjdpWy6YDskauvCTRFY0xcyvVABfA3LqKUSnRu9SZLHUWtYlc32mh8d7FUNPh6whyih
	 ROPKFwo7V194YjPMIs8ZJrUT6Ytz8eoyS7DT7eiTo3wMJQRNTJ/Vw4HmoeoSO2QjdcIQ4
	 Xf2R4f/ffpc2Rn7orp9dMGI6hd6Ub1rvbDZx4csPz8pSlZLVLm9RHCMI4aCT7xa/pAMyl
	 ZogP2gtFwfaHlyuOKwxwGGSEwvCcZjcxqIpNRVwqyjGnEvxkgJpyLRmfyE/Qj8MnF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691220;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zsB3u83/AzM3iuGthZlY+wuBOpnyDiNNOBw2MdnFLto=;
	b=0M/ul8QtvicM/m6M+LNEjm7MlKNOqBstpBf8EnNvJR2/iDDeZB/FH/+2IIslPRCpw1Is
	 ga62HNYEfgJpQfQHGD2rrmltEUegNat/5OZJMhvykQRSk5jmOKznMldO4pjYTIjYtIgGY
	 rfhLGKvgNW+qEqE3jjKv0EpxNKEIW0pTJkWYrmTQaVouiph1jQnlBkHOv5go0ce2Y/Zuq
	 xnWG51tD0Ji/BmgdlEpHSLmhGsx52se3d4RNW4q5dF/paYECHVit0yWLEsORMR/8OViSS
	 3NQJAIb69MMOcPl7H7HkWWw6wELyusrlLEEmDK4Lo1oKmQ3glY5UkYvp/zZ17l6m8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt+Ijtdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1EA606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt+Ijtdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280351F000D9;
	Sat, 19 Dec 2026 14:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691220;
	bh=zsB3u83/AzM3iuGthZlY+wuBOpnyDiNNOBw2MdnFLto=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Nt+Ijtdh1xpd6qk+e7wYRUEgyDAfEQm4fabpCO3Fy81G30M5AIrLUTRfwI61fHy2p
	 lbkD/ZOgKOrZu0tACEPdqWvEXIjQUbYvP/rXAu5poHtcsghKki8LlvOJPSpTSutI4l
	 usMlbmvvsQBUNb96ErMEmmxpu5awsPN1xXqwOirHahsrYjVNReKwckCxRILMAvwL/s
	 oX515sbc4l99m4Gils+r4+sY1JCqddroj/XaGBeqrLfIaskMHTFXBDqwMNuc3pz0E9
	 INbqnoULCPrgY3N9Nj0NNgEz6CI3Nr1kpEXFu04LH1emO/U1vorewB1xqr8dmDSVFl
	 k9PR5mW9coRnA==
Date: Sat, 19 Dec 2026 06:40:19 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: Ido Schimmel <idosch@nvidia.com>, Fernando Fernandez Mancera
 <fmancera@suse.de>, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261219064019.141e4eca@kernel.org>
In-Reply-To: <20261219063938.29ef2848@kernel.org>
References: <20261213142444.4623-1-fmancera@suse.de>
	<20261216113212.GA1917794@shredder>
	<willemb.332bb7b19078e@google.com>
	<20261219063938.29ef2848@kernel.org>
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

On Sat, 19 Dec 2026 06:39:38 -0800 Jakub Kicinski wrote:
> On Wed, 16 Dec 2026 17:56:43 -0500 Willem de Bruijn wrote:
> > > Not only. As I mentioned above, this series will most likely increase
> > > the number of failed automatic backports, which will reduce the
> > > stability / security of existing systems.
> > > 
> > > Is this series motivated by an actual production use case that cannot be
> > > addressed otherwise? So far, neither the security nor the size argument
> > > seems to justify the churn. TBH, it looks like the goal came first and
> > > the motivation later.    
> > 
> > Thanks for asking these questions, Ido. I've had similar concerns.
> > 
> > This is a significant amount of churn and needs a matching utility.  
> 
> Are you both objecting in principle or due to the high CVE count right
> now? The fact that we support IPV6=n but IPV4 is always there feels
> a little backwards in 2026. Maybe we can set a timeline for revisiting
> the refactoring? Certainly doing this sort of reshuffle in the LTS
> release would be slightly helpful (so v7.9?)

P.S. since we're wrapping up net-next PR and there's no consensus
I'm going to drop this from PW.
-- 
pw-bot: defer
