Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763965;
	b=3SwqduTsroUab9N4kI9+OwVTeDxkOPnUCD0y37rLJeSiywbDoYvG2Glp5TRerg9FwJvz
	 JXGD6JBSsbBeqmkPfpSEpNCn6dlvoqd2fKcglRrQgHY6vyTVz57XaxE5vgHOXJs8wAtNI
	 xwVgZRFbxX/3RDXO9vR7yCGkXdq/dGqfl8TPYbiE3UBbcWMfz5jUz2QHclYsVoIMTI5uq
	 A3ZxkqgaXtFePaNUAuIzsHpZ2jImEpgnKU0kZE3H/gDkTU652waHh8xrH9DnPd0+GXw+S
	 0SHbIw3FEiiFSE+Ypd5JxeQ3llyu+Ls+3N42SRFz4OkEL0WNmjx3SvE9iKp/+9nMlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
	b=RTWoXEn6VA9Dsf93Zug3zqNTasRvVvyJNj+ylMPW1rAlQX5I+5/HBOKsyY41d7oWBfDp
	 dDbbV+Bf/mDb9ohu/hB2jx+VyuBQgo3rwCY9aBkQOS9Xi7KsRT7RamxtxGpFNARqzlo5H
	 gWZQVBAkTiYutjw0fHaC79dCq4PeL5l+sdiuyGbe+4avV1pcGE4cn1HnwSBFYDZp4JUFp
	 wq0u3RxVLdF1O780iJXq6WCIoc3ubeILa7HrLjIz2PPsSQviCOoz5hX2ZZsx308kQaoCk
	 NLMsdhjQ7i+FUvQDotxWDp9CzTIU99yy9/SlpS14rXFGf/ccvfn0GuPjYCSkDJm3+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dX2gzoCp;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598B606A686
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6598B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dX2gzoCp
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-952cd9b0194so1660808085a.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798763963; x=1799368763; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
        b=dX2gzoCphKZQ+XLIo7inpsbf97ijaqv61bK7DaOCuIpAi6HilGaT+um7vNzmGxgJv+
         75o5nwJDwfpqAueno2R5AdiwkeDtvoQ/bhOhDs0FTQFJMj8SPqU2MKLhWwOK2WXtvTka
         SFef2bJ4Gd4m8MTSN+b3OHZxii3MPF565FIfy07xmPxZACuguxO88h7EiFRkocKZVo3b
         iesdOqAYxQEeO5ZcUusPnfbPJdbGh+p5U668NVMFFgKmBgTCtT9m5UaS+owD8jjVdX7q
         OiUtNNkSp8B6udWzR1oFXkH5BqfKge0Y6G1Nh1dFodTBkMTpCxdmyt9uLovR/YXDQIT7
         ME3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763963; x=1799368763;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
        b=iriLeoadu7pBC5IswuJcYQh9FEVGnrqaKPsAe+O3Ya4mJhs/P5KWg63ovytbQV60fX
         UOU8hMqqW8pRMo3Dpcjd9ION14DoFosNXuTv5F/5XGsNXDbLqA5/0PlNrpj2/bLyL9PF
         Jy5YYLAYsDbk2HYK5LqpMu3/nS9Zppokc0at0ZkKJ6gO8nUTV9sKnFbWJiJZHGDNeVew
         qbTqUbDf/Z+FeuAYCFSEOcxsS0NxOHtsMUavBNFibd7W5dnjFQrz4TXZpuGQaPOTIOPN
         9NGL4yrlQ1ZQuMlZQaqfXI68sB42hEakcZQRCD2H4L5TOzzbw+KJTb1kKtzPvG3E1enp
         fWVA==
X-Forwarded-Encrypted: i=1; AL+hErGX5jmBAHs3MZfdqMUWISbZYz0wuFjOZpjKTYm9WN9q9DpHif0rXf5Aqre5vL/j+VC+L1KHvBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhgEplP+Kx3+xJ3cuqJlwDUJx/RDkBDerThV7kGkZEYwcJBWeU
	VZS2Adf+LRER2wh/p4oWDHFhAxmQqWMYOPurP9hJJ2ILc2dECTTnpGVuhbB7Ltu3jfpGcyxOXB6
	e0EYm57u5XQ==
X-Received: from qknrb5.prod.google.com ([2002:a05:620a:8d05:b0:93f:1d10:d404])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:44c6:b0:949:5708:3cb1
 with SMTP id af79cd13be357-95625d1ef02mr5558570285a.0.1798763963146; Thu, 31
 Dec 2026 16:39:23 -0800 (PST)
Date: Thu, 31 Dec 2026 19:39:22 -0500
In-Reply-To: <20261228124217.1137271-1-tariqt@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228124217.1137271-1-tariqt@nvidia.com>
Message-ID: <willemb.1f2016701d8d6@google.com>
Subject: Re: [PATCH net 0/4] net/mlx5e: TC, Fixes for flows with more than one
 flow attr
From: Willem de Bruijn <willemb@google.com>
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>, 
	Jianbo Liu <jianbol@nvidia.com>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	Mark Bloch <mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Shahar Shitrit <shshitrit@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Content-Type: text/plain; charset="utf-8"

Tariq Toukan wrote:
> Hi,
> 
> A TC flow can be offloaded as more than one flow attr: the actions
> after a sample action are in a post action attr of the flow, and
> extra_split_attr_dests() moves part of the destinations to an attr of
> its own. This series fixes bugs of such flows. They were found through
> the Sashiko review of the fixes for the re-offload of FDB flows, which
> are the next series, on top of this one.
> 
> Patch 1 sets the mod header action in extra_split_attr_dests(). The
> action that it adds sets the id that the post action rule of the split
> matches on. With no mod header action the id was not set, and the flow
> did not forward to the destinations that were moved to that rule. Its
> mod header actions were not freed either.
> 
> Patch 2 frees the mod header actions of a flow attr also when the attr
> has no mod header action. Patch 3 and the unwind of the next series
> leave them allocated on such an attr.
> 
> Patch 3 keeps the mod header actions of a sampled flow. The sample
> offload freed them, so the next offload of the flow was built without
> them.
> 
> Patch 4 rejects a flow that has encap destinations in more than one of
> its attrs. The encap entries of a flow are kept per destination index,
> and every attr counts its destinations from zero.
> 
> The bugs were reproduced on ConnectX-7 with no fault injection, two
> ports back to back, both PFs in switchdev mode with multipath LAG, on
> a kernel with KASAN, lockdep, DEBUG_LIST and kmemleak.
> 
> Regards,
> Tariq
> 
> Tariq Toukan (4):
>   net/mlx5e: TC, Set the mod header action for the extra split
>   net/mlx5e: TC, Free the mod header actions of every flow attr
>   net/mlx5e: TC, Keep the mod header actions of a sampled flow
>   net/mlx5e: TC, Reject encap destinations in more than one flow attr
> 
>  .../mellanox/mlx5/core/en/tc/act/mirred.c     | 26 +++++++++++++++++++
>  .../mellanox/mlx5/core/en/tc/sample.c         | 15 +++--------
>  .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  6 ++---
>  3 files changed, 33 insertions(+), 14 deletions(-)
> 
> 
> base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
> -- 
> 2.44.0
> 

PTAL at the Sashiko findings. They are reported as high, but I can
believe that they are all pre-existing.

Even then, you may prefer to respin and address them at the same time.
Not sure, I have not looked closely at what that would take.

