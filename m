Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664605;
	b=L8wkRUEUx9ooWZrbFiZ5VPzhOUNhV1krFDIiApnZhk2l16UeD9q81hwAMq7oq1T/IM1M
	 kiLS7ugpULRQls2a2eCI2IcS9sT/5I1BLPplhak0OtcUtGAfpvYrzeLuVSO7u7UmMd/eL
	 rzns5V6ev3I8Rnv4tASxdskYzjBbnmzbdUS5TS8KbAVnF0frG0KzrjMSMju++YkVRC709
	 8P/MiEL4tlOuXw2hKn2vWBR5pdOx9C4kbqgVGomGkEIefGWAPJJrBcDM67CmsEuDuJ/vt
	 vuXnslnfe7EumsjtnhadCz455tAYAyKC3UM98jbDEKFEpLlRkGYwBbHXBJQsPjZ4aBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t6bmm1dRQZRh/UsIq5Hy6Em3OfZ7maL7x523DD2kYQo=;
	b=PwbbiMmRylVLy4O+J4/YJRoRGmuhObcjTJJYfbtQPU/4KwPP14wfG0Dt7HJNW45bTzbp
	 o4DIxDkgYv7ReRKXyP3hgtzkxS2Tp+F9skgu+2fpaxwab4mgdraIb6tQf+O1SbHgBIsli
	 TOFqa34rT3yjgevt8Hvyd/Zf20VKl1kAPZGM11iYCjMwqWdaRjm+FRZKkpHgdBqMrigEI
	 UgUFl66bCX0LEdcY509ltCWEM3FhcmJ0UghXnYb2j8fILcmxrjV8n2/GlXyaR8l32c7HJ
	 c4lz1Bb/ddcRuHA7eSQ2Czdxa3HvuH9oY9qY8zexVRUEc1YynwiQG7f2/iwnOz+GAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6EsxLom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DA5606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6EsxLom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51BF1F000DB;
	Wed, 30 Dec 2026 21:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664605;
	bh=t6bmm1dRQZRh/UsIq5Hy6Em3OfZ7maL7x523DD2kYQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J6EsxLomJvCcGrZxUouWC1dZb3wcwi85n6A8oat1gETSXEYfEt1hSvdyl/5ogFj7e
	 a9uHpdlMj3rjSHjhnY4kNGOCBojYOILFSVvyrF0esmyKH5Q2IE86FLNlPRvE9POth7
	 vLpqWzz2QSTNnGoJpc1jKGZslX/arfyiBAhbdrLyHWhlbjxiwH2DbYb8SoGMyom3dF
	 NoYRpmh/OSG54bC/tYO+8dESuwV/3wRKMM/F3/7I2FirMUgjzkDdBy2ro88n144JNH
	 1aXL/T5BJFrRvbTyEmWAO4TxtgnqMFJrEYeO6p1VAWva6cJDgBsqI3wGWaoca31nCt
	 EHEfNZ4c4kaeg==
Date: Wed, 30 Dec 2026 13:03:23 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>, Josef Bacik <josef@bacik.io>,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
Message-ID: <20261230210323.GC2538@quark>
References: <20261224030047.407161-1-ebiggers@kernel.org>
 <20261230125648.50cbca03@kernel.org>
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
In-Reply-To: <20261230125648.50cbca03@kernel.org>

On Wed, Dec 30, 2026 at 12:56:48PM -0800, Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 19:00:47 -0800 Eric Biggers wrote:
> > gso_test_func() passes misaligned frag_size values to build_skb(), which
> > places the skb_shared_info at a misaligned address.  This causes a crash
> > in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> > when executing atomic_inc(&skb_shinfo(skb)->dataref).
> 
> No longer applies, please rebase on latest net/main & resend

Looks like someone else fixed it first:

commit dcf01c1acc95f3f9bdb8b6f951cc35aaa28b94db
Author: Xiaolei Wang <wangxiaolei01@kaihong.com>
Date:   Tue Dec 22 03:04:40 2026 +0000

    net: net_test: fix skb_shared_info alignment in gso_test_func()
