Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265602;
	b=4WhrXHuUwz/ggPFvqQYZt7U6YryqbmZAmjiRpBRfpxUUEFhYmrA7t7vHqtf3ktmY2Emy
	 2Ufv49ieSLUvE6oahXxsKYDhPcMm559rG7y+ztE8XLqghrj1m697cX48iNfTrG5iPv80X
	 9z/HBnl0mDlEH8cHA1X1k7VCwhA2qZVyvqaia+dQc5z0Ln9MPgoZby7wF+e6MGKYI2lOg
	 dMk7cmZmK4I+KYLKX2r5un+BXuy4BM8ufbLPsPTkYygHFFBjZM3VrZD7uga8g+YRuvSZ5
	 g1W7bKBSvyLk0USuRFqsh0BuNVj7HS2S0my8aEdjCtz1e05fCGun1lSWfQK0s7vgnkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265602;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=rSPMpyEjF9Owrag1cNVQpqHPluJlUpY2fyiXMmR4X5U=;
	b=Lzsa4+1wjdtkSSsQ2dtvsWroKQfFy+/AvSiUgqQYxZSQc7AC+B39752LaHDJNbhQr237
	 OwgVhrgOvrhaacp5eHKt5Pcb5Hii+zUUgeG3TMBX8E1W65pBHiwI4M00tnhxAD0nRyLoC
	 37xts0tdXriPwUeBAabwVqRCdb+++0spRlkCw25olsqu8n3OJ9jQJlVI1j8fUllJEoGCC
	 Bz6N8kDsUWDMYdm5AF3QIM/xOeyOG/d0rFcFK1UOWOmCT6Wz1osVAmoldWfpVHVZ3CjRo
	 yJSKKNWZOIEH0T9X69tvfp0mDLrIr+IMdeL+4oicxNHkdN69jJNmocSE3c8BjCtCXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C04E606A32D;
	Thu,  3 Dec 2026 02:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C04E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A6F9FC92FC; Thu,  3 Dec 2026 11:39:59 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: netdev-bot+sinfo@kernel.org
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
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
In-Reply-To: <179626315509.3305.6607913790638974560@kernel.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
	<179626315509.3305.6607913790638974560@kernel.org>
Message-ID: <20261203.rfcv10-reply-bot.zakinko@snowrabbit.org>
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
Content-Transfer-Encoding: 8bit
Date: Thu,  3 Dec 2026 11:39:59 +0900 (JST)

Thanks. This is Michael's series; I'm carrying it, and the issue it
hardens is not theoretical and was not found by an LLM -- it was first
reported by Paulos Yibelo, with further variants from the people
credited in patch 4.

I triggered it at runtime. Injecting, through a tap with a
virtio_net_hdr, a frame whose csum_start/csum_offset point away from the
real transport checksum, a kprobe on __dev_queue_xmit showed the skb
reaching transmit still CHECKSUM_PARTIAL with csum_start inside the
payload; the stack then completes the checksum at that offset, past the
protocol processing that already read those bytes. With the series the
metadata is validated at ingress and such a frame is resolved or
dropped.

For patch 5, Chris Arges triggered a wrong outer UDP checksum with
non-zero Ethernet padding and I reproduced it for a v4 and a v6 outer;
the v10 I posted folds in his fix.

I can put these symptoms in the cover letter or the commit messages on
the next repost if that would help.

Showta
