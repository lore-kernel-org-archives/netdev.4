Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696853;
	b=P7+3nCngOO1a3qB4xPZvjPD9GeemoBUwYNb8wmFxtCCaV0tO/kMvsSNTaB1hjxE+E3Fu
	 Lwjis926IKilrTeZrcDk6VoUPl1s00jF0rqj+eg+Ddxm4tysBz3HpOo1pow4Lylv25nXa
	 5eEBw2x2TehVLvWfjtD9+oWifvH+C3mAFrEpF2yatPFrlyuxEvBXVMqYXOwHgdDlF9liI
	 SR0B0UAaqOtG5Dn7qn7IuvUbXinvx0uOGgJAPRLFBGRHB/FJMj30dmhM66rsfB6eoX8YD
	 iry5jQoCZgMV96TUCO2pCtjB/q6EJaAJlbFOS0s/Xz2ZF8WMFMUvRsIS4U++ztT4bPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696853;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:User-Agent:Cc:Subject:
	 In-Reply-To:X-Lms-Return-Path:Content-Transfer-Encoding:To:From:Date:
	 Content-Type:References:Message-Id:X-Original-From;
	bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
	b=yWhpqSEkZ+sSxwQvKg+/Yrw1t0VsxA6+QuN9d/wRX9tyXnOkgex9v8YbR0E8VXLPIBJT
	 atJoWmBkf0mxtpP700/ONF3aBgB7TIbhFfC1e+aH28w2dc+77YtRL+nsg0mzDTeieV9z6
	 9qXVm8NQq2mKJznjuAUkSLf7yzw7qMKfyNbrVS2ieZwZxnEiDbeWCSjvk5cHaU7UbFtW+
	 Lr87821k4hRjuzcifNK7DWd0uqUPROlhyc37A84qWm3E18gfxfcykeLZCFXgqzgus3pjQ
	 Y/mOQDW8p/eROzKp3Yhzf6rzvex1PYF6/QVegLrt4M8Eyio+2CE42zEN+AHW+PvMSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XEL8MhvQ;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57F5606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XEL8MhvQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796696846; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
 b=XEL8MhvQR6hXBCGQBrLtN2JSFReVa1Ck/pzOI5N6zYNZo3eCaaU3i4jBPdFxHWqVA1fDHW
 og0YuOL4eAWA9KkW4isXgk0fw/mITmfH6QihXz6ngoeAH0F2pUQxPTInvS0cCmbI4EQc0/
 WWMcEQsP075ptu3EUuIh15B3q15cztYyyCIuUU4YbB46A7oeZXHHIoCcXx6uSAohlDyDS0
 oQaNjthLpxwM7+iKRxYUoxFHi8Cp2SS+t0Y+ZJuz0ACXqfzdKnavQvmNYW6t8vSCQk1QDc
 fDIA9cU3EZdFKrEwycdkrBdMusDfGUmL0YJ1Bfm92DtzNuip56FKcOcK+ZAqYw==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
In-Reply-To: <willemb.30d4ad4cfe4a3@google.com>
X-Lms-Return-Path: <lba+26b176b0d+3fb046+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Willem de Bruijn" <willemb@google.com>, <netdev@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue, 8 Dec 2026 10:27:02 +0800
Content-Type: text/plain; charset=UTF-8
References: <20261129020508.70428-1-zhaogongyi@bytedance.com> <willemb.30d4ad4cfe4a3@google.com>
Message-Id: <3efaf039-32a3-4738-a016-88814bc2aa36@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>

Hi Willem,

On 12/8/26 10:14 AM, Willem de Bruijn wrote:
> Please also fix the same pattern in tap_alloc_skb() and
> packet_alloc_skb(). Separate patches, but as one series.

Thanks for the review. I'll send v2 as a three-patch series, with one
patch each for tun, tap, and AF_PACKET.

>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> This was introduced in commit ce7c7fef1473 ("net: tun: change
> tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
> af_packet and 37dfe5b8ddeb for tap).

I'll use ce7c7fef1473 for tun, 37dfe5b8ddeb for tap, and ae6db08f8b56
for AF_PACKET in the respective Fixes tags.

Gongyi
