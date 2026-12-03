Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261956;
	b=azsBMrXkGoycOT7i1rbUSEWoC5EkQifV0pOOR8SAeH0FwwGowApqvUN/jMaZyg9e/Aly
	 rvflb0uYg/QbIjSvPhEoKpcF8BvgGL/h7y3QCaiKEsiOuA1v4LCkVnbIneFLjv2KEA4Vr
	 9yaCktiM00PWqclPcl1o/qgRp7+c92m/NINDWdLfUkZujBqi1JpO/QW+wBWjzr7IsL6Ke
	 ULD6lide5kEjvunPHHk3/auKrPjxEaCM/FQbRZ+hROnustxEyQDKmaO6Hv54yi1p3PX3d
	 BjiYS51UIUMiaNuGJPWbyNFn5exZAoJYZ9YbmrnfIR44VvvfDrNdZq16jrAA47yuJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Date;
	bh=7uiTLiZrKx8b7dXoxCABwr62tNZOaAZnIpbqwRhPOEs=;
	b=yFDVmAWViOFRWSa1DEK3kZyqyXl59vLyula2V3ktpbHrBBun4UsQLS7FKdqoRrnQiZmL
	 FUDyARSbt7g6Ce77Svn0JvESgwvjbhaYDXi+OJXAD40zCmJi17iTt9zKr7nw+mIYwx7jI
	 3nzc3qBCigrMI2tFgpvneRhfeH2M93sJEo6HC98kQefZ+8onJzMZfDSDsWI8+APZsK5gq
	 zL6FnCB9WOjAh7j0EPg4vUWPCH8vs+iehVuVrhijFskNF9e/CcG/fdbUYUCa0F26KMNHe
	 3pel3bzBO07neXh0goiOs+S4csfcj+uTXMMKXDgu8sM4xny3i7pY4jKI9otvhUmBPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123CE606A32C;
	Thu,  3 Dec 2026 01:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id AC1E0C92FC; Thu,  3 Dec 2026 10:39:13 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chris Arges <carges@cloudflare.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v9 5/6] net: virtio: compute the outer checksum of non-GSO tunnel packets
In-Reply-To: <axB_NPcujvScN_OI@20HS2G4>
References: <20261202.rfcv9.41657.5.zakinko@snowrabbit.org>
	<axB_NPcujvScN_OI@20HS2G4>
Message-ID: <20261203.rfcv9-reply5.zakinko@snowrabbit.org>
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
Date: Thu,  3 Dec 2026 10:39:13 +0900 (JST)

On 2026-12-02 15:06:38 -0600, Chris Arges wrote:
> After doing some testing, I found that non-zero Ethernet padding causes
> full-checksum fallback to product incorrect outer UDP checksums. I was able
> to fix my tests with this change:

Thanks -- you're right. I reproduced it: with non-zero Ethernet padding and
the inner checksum completed in software, the outer checksum comes out wrong
on v9, v4 and v6, and your change fixes it. I'll take it as it stands in v10.

Showta
