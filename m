Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659841;
	b=Cyf2Ziulx5gJaHm1BvSi9NTLXXGOMSxiZS6Ss8tXuJPT+xtKD7VoFOu6/MxB+8Xxvfte
	 33JJwRnPPMqSAzwJ951SAIng/NuktkkEx3mLpu0sHdhBBWcS+Bs7lErXzKXa+oiqB0Mbe
	 +Gh2tWyxwMJn0iMb06IczXRhMCgcYQhawyxDM2KC6NAZC26b+iRjJl0wdW2LysrpjP5/A
	 Sdo39FPUjsYR7aKttz08ibPNia+pndINEfH7KB5ILLZ3cTTM11DdV7BCT+RzagfG2f0v9
	 kOJRgaSbu2AR8tEPQmRvtAdvcTZOhAzqANI301Ua+5XQiz0yKaIELJs3ui0bO2d+Y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SwU3dWmvCHb6lirk5R9If1XAiefSJi04RdFbRNMfVtw=;
	b=zHfYMAIu8hJmjVcz0R7y0hpUrZ/booL3ElLpAOTcpuNgOZRBTbj9z7CPiCctfGSiUbes
	 77nkFHajI7OEMNcC2s+5fiEZoeDqNj2YjTFncW6/QDFU7VIFfp/xnoy0ZC2bkiSEYMDR9
	 zjqSxpjmTv5EVbbUgLD3M9k2feHXoCKAV2bYnpF4FKelFN9Wn5u78rdoN9hWffiUnnavb
	 2MntUhE25mJlVsV2bYlbzQiAiWGuP9uOA8CeKGHfIHgNJoTmwI3JBPVFUIK1/N6Pb9R1z
	 RlUT5VDID6QmGApgrxy3E1WE72kazByRx+snwOlcrjdb8IhAb7DiZ969kjfWSVTSn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U16FZ05O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30178606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U16FZ05O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6711F000E4;
	Wed, 30 Dec 2026 19:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659840;
	bh=SwU3dWmvCHb6lirk5R9If1XAiefSJi04RdFbRNMfVtw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U16FZ05OW0LGVupW8vcABaEjbmyeqB25Zz7JvZhwuzwjuCwbnajhe0KfynEP/3BzK
	 llK9c/K0sQVIMF+pN8aY7B0bKgUY8X6nCuosdxsppMbd17jdl2P3+iXv9ZhZvoWWrE
	 t/YmdHXY7OwBFc6gVSbqE2T/UgQgkMnVu01co801enE10x7G5xAv0YGC5HMADt8yTs
	 NOFZFoJ+RvxUstqEKKNNdbL6eWTem+ha3acRvRZyuO5ZDUYmRjGHvE7w2N1j/kFOjL
	 HZmo3BgnYsKRIYMjXTkEORozLM1oIkwi92bBY9ty/HlwGcTG9xRsupHw8y4DBJW+ij
	 QgAEaD/ok6AIg==
Date: Wed, 30 Dec 2026 11:43:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ido Schimmel <idosch@nvidia.com>
Cc: Willem de Bruijn <willemb@google.com>, Fernando Fernandez Mancera
 <fmancera@suse.de>, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261230114359.61b94281@kernel.org>
In-Reply-To: <20261230164157.GA1549845@shredder>
References: <20261213142444.4623-1-fmancera@suse.de>
	<20261216113212.GA1917794@shredder>
	<willemb.332bb7b19078e@google.com>
	<20261219063938.29ef2848@kernel.org>
	<20261230124838.GA1367402@shredder>
	<20261230070320.04e72f37@kernel.org>
	<20261230164157.GA1549845@shredder>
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

On Wed, 30 Dec 2026 18:41:57 +0200 Ido Schimmel wrote:
> On Wed, Dec 30, 2026 at 07:03:20AM -0800, Jakub Kicinski wrote:
> > On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:  
> > > We are left with some hyperscalers that "liked the idea" and others that
> > > "raised interest".  
> > 
> > If you mean me - I don't see any practical use of IPV4=n within Meta
> > today or "known future".  
> 
> No. I was referring to the users that Fernando mentioned:

My bad.

> > It's more that for me the patch set lines up with the general industry
> > scare about security. I'm not sure we're doing enough strategically.  
> 
> So far nobody said that they are going to run with CONFIG_IPV4=n.
> Distributions will keep it enabled, so most users will not benefit from
> it. They will only be impacted by failed or incorrect backports.

Ack. Only use case I can imagine today is someone building a sandbox
for an AI agent and intentionally trying to cut the configs down.
No broad-use kernel can compile v4 out in this decade for sure.
Chances are sandbox builders will vibe code a new kernel in ${language
of the week} anyway, so yeah, not very strong argument in the first
place.
