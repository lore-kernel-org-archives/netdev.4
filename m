Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534053;
	b=AuT+vXLh1BY35NiOPq6lV0pZJArCy4gUankrlyLU6BxWeT3BTdKqPAuc4QXLKzblrGib
	 RMcdygyWK9Egu4uz/OJPy5QfkrAH5kdeEBYvNdRWN3vXjQKXPEhcC/YPZ4aDBNj7K8FDN
	 xDMQP0jjldhzn3XpfEm/ijo3GvlLgu+4/z9ATC72iw5G5luKMoX/Cx4vV0s6WKNieZp3f
	 Y8lOsSDEBohpA4Lvax4jxnayUS12t3JVpxUYXDaAOdeu6mXPzox9B7HeqJPt3GgRuw2tq
	 gGp5CbcPfIzGalpyQ71QnKqley/Q6rm6v3uHd/6ynpX3/2KBMqcCM5xOOgh2tGR9udQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534053;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P6lldKkNFJbxWcFDVxVlQvyPe0acxUZ2yNNh1O/3udg=;
	b=JFq4IuYsfXFALiXBMr5+7LRuKZbq3El732XXPqYmFjPNDNf7F62Clf5gtXQiLbH9E6oc
	 yHZp5FW1UsdQ5+eJWIeBqJSVM+7AtZGGqtoyVL0JtQ6mp16IG0NGaOzHsjNKsgQB5Yzok
	 OaRE9u8iq84OCgGcKm0RmiXT/+KSi9mfDVUbgar9mTMRaIbT+F8eW13RgBb4LLVrs1JdC
	 YKkBRHZpHpK66rlUVkvhP9+p4N7GSBM1dyFDnyap0TcDsMMez3UIaQBdrAV345mbhCj+p
	 JaTcK1ztXKbdUcQgBflkVL/SUfztz/wniAlZ5PV2KLj4u2wyd1Lpunrh4RVBO4J8vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Caamyr3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA9E606A323;
	Thu, 17 Dec 2026 19:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Caamyr3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603A11F000DB;
	Thu, 17 Dec 2026 19:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534052;
	bh=P6lldKkNFJbxWcFDVxVlQvyPe0acxUZ2yNNh1O/3udg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Caamyr3fAmIWGE6TF/rz+E8iyXQNbBvqLs1qsxibFvXC+wuy3NhYrbvUXuyTAvCdt
	 6YZtvau+ouNkqTtjjfaaefphx+CZzwAYrA9F2fUgb/+W1dyWWtwL6SDiKbfppdAyxf
	 wAVICAP5nx4+I3MkKwplTo6RD7rEWppnLv7oAuOjBQ1Ihc1K9fRbbb+A40toNkLaDK
	 YKK09xDUNvBGdwag04VBTebjVkrq8nQKx/5tXBtFUBw5dNFILS3Jz5pSMlQGiV3P5k
	 c7LwNEeBTOF1Nkusk1ugpGBz+GPwXZvT4Gck4QnnlR3MYR9bsf3TjcwCl+tEutHnSd
	 o5/T3Bzo2CxMA==
Date: Thu, 17 Dec 2026 11:00:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Evgeny Ostrovsky <evostrov@amazon.com>
Cc: saeed bishara <saeed.bishara.os@gmail.com>, <netdev@vger.kernel.org>,
 David Arinzon <darinzon@amazon.com>, "Shay Agroskin" <shayagr@amazon.com>,
 Arthur Kiyanovski <akiyano@amazon.com>, "Gal Pressman" <gal@nvidia.com>,
 Michal Kubiak <michal.kubiak@intel.com>, "Paolo Abeni" <pabeni@redhat.com>,
 Eric Dumazet <edumazet@google.com>, "Kuniyuki Iwashima"
 <kuniyu@amazon.com>, Shai Brandes <shaibran@amazon.com>,
 <linux-doc@vger.kernel.org>
Subject: Re: [RFC] net: ena: use tx-push-buf-len while tx-push is off
Message-ID: <20261217110051.70d76f7d@kernel.org>
In-Reply-To: <20261201082848.4513-1-evostrov@amazon.com>
References: <20261118041238.14396-1-evostrov@amazon.com>
	<CAHfVqdVw9OQ4OPmpLp4pJQhFw_9E7SLwNDjYXYuuGkU95=gGdg@mail.gmail.com>
	<20261123181346.383390ae@kernel.org>
	<CAHfVqdVkTOYR_1So9S4pQj+xvvpoJG+qFY0zW6eOFuUzxBiigQ@mail.gmail.com>
	<20261201082848.4513-1-evostrov@amazon.com>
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

On Tue, 1 Dec 2026 08:28:46 +0000 Evgeny Ostrovsky wrote:
> > > All the new one tx-hdr-depth ? max-hdr-len would be more logical
> > > but we use "max" to indicate the max value for a param.  
> > yeah, max doesn't work well here as the driver inlines this fixed
> > number of bytes, even when the packet is shorter, the driver pads with
> > zeros.
> > I think the name should highlight the "inline" attribute is it's a key one.  
> 
> Agreed. We will add two attributes, the same way as the tx-push-buf-len
> and tx-push-buf-len-max pair:
> 
>   - tx-inline-header-len: settable. The number of header bytes the
>     driver copies into the TX descriptor ring.
>   - tx-inline-header-len-max: read-only. The largest value the driver
>     supports.
> 
> We plan to add both to the ethtool uAPI. Does that work for you?

Sorry for the delay I was out for a few weeks.
SGTM. I think we should wait until new year with postings tho,
the current release is about to wrap out and since I was out
we have an 4-digit patch backlog to go thru :(
