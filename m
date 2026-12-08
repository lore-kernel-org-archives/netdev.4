Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746779;
	b=IECDHH0s+uA1Xj6igEjC7xO9uiOUU8dxgM2yX6JsH703r3/tco6ZNMa3BY1EoYrnmLyu
	 Ekk/QuW7zTqgc4aujBT6iGhjEzgKYJRHeNs3TT15ySO9TqXI8iDVH5mFshlOk/4/TdrAX
	 6wRpNfI+sLNDiZxFjgSqcSesLAI9mF5zj7Kl4Aj5O0+YwQjW7QaVwsxI0t9v1dHc2T9g4
	 7LUF1ab+ON6kQhTwSAn6DgcZsKy9qF7vE1TbOES5tm56CzN35EvBiJr8CY3ffx4AHDf9d
	 ufl3PbnYHpn+9HhBKJWkjPbIP5y3+gLTM2+N21t/XRRPC6++9JX08v5ucJwg/6MfxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
	b=zWt5BjNe2dgLcyfLcibCBLGWTbn8ZFlUfJimIR/wiqRl/EwobgbsDYFf+ZZSIQLpk2PD
	 TijTNA2Eok6WxCo7Ahsjnbl/YL+q1KfOCa0oVVxQMX2jZRRjBNyJeSLtnt9xXHv5clwA8
	 gg1n7rbawz3I8CAmu/5O5zMhZrRq4hEawyJEPW8qL0R/8/2BvXWGe5taOnSzVXkw/AtUQ
	 SCUgHccGaM9iTs+mdFq7iy+sJk+JLP656Uakvp6O10TqDJchzMtvyK9jnLu6Vf7OHbBBL
	 Kvt3g/NhM8z6XOZIYmhAInYx4UjtYRwi9d5TuYqhV3LSUs0vq6Cpm0m0vRrHRyvU5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEF+5NsE;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C412606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C412606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEF+5NsE
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d62b80650so124084031cf.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746778; x=1797351578; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
        b=QEF+5NsEYOTffI42JF/Y4Syr52aw0a4msi7h8tzHV2HQIF8J2A31oFpCwybiu9fY1t
         jMMH6siRuBr5OfjKR4k3usOIlQ8Xe4k/QKIWXDeCxvm6rRDfOxo+ZMuKUt6MLn9qhA2S
         iVHrl3npHUNAKJi+Gaa38mwj5r8EPfTvZ9qYSPRC2MJ7/30llde0cmowP2eFxfQC0SZy
         74WL+6uCo7sJcX00IuTKABuc1NcFUU4ieplbNCqZNr8VMB0C/EqcXc52M3Glsoax+bQG
         hogfYe68In1IHcQaUQolLwQIdvubBvoPX5yj1XzCKxiufXsNU45KPmFUeUsUh68bdfvx
         tdvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746778; x=1797351578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
        b=KMFWuz/KwsfznwLLuX5EuUujbAd/x8xAwgp9gpy2UStorBi+G59iTzvb4x+ywD4lYR
         ot3uP1w4K+N4WazN8SdzS8rJtDZu58r4rfGEH6zmD2pBLH3jdbWaxxayPYBiAkM5HR3U
         Tchoqhm3ZMGfgbfMwxsInSXCd/6/1cPmZTfPVs6CuYGkkP95elFid/6ahePP8xZunvxT
         bo5HOXS9PDiEmdTPzRrvnhaYUXZ9AKeQ+XWTjUa1Zy/bQXiwBS6ZwuRkoeGIcJ+F6Pit
         2/6v0qS5ybtLfumrfxqrqAfCqDcbJe5hdnBVoenMYz0wV3/f3oUB0oYcUOg4O+74o9iw
         vvvA==
X-Forwarded-Encrypted: i=1; AL+hErGl9vzyepu2phLSzyWTAt9zdM+2+uSyJp8AQEvpB08AHHExNKwWqCQdPu45xnWpuUH4mNmZu6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p9zSXsPJVxCKi9YN8USF6k8lUFyFkbtT7Jp5BISBTPtQVsVxa
	IFiP+ejwPMQHgaCvksxQFp3/HChxzNxo8Qqa76MNawMUvsHZGJ9Mu/K+CjIfctOi7Mte/LWe8Pu
	6TPSREH5ngw==
X-Received: from qtxu13.prod.google.com ([2002:a05:622a:14cd:b0:549:43f8:a436])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:40cb:b0:54b:6814:ffd5
 with SMTP id d75a77b69052e-55e38d7efd3mr207544481cf.48.1796746777977; Tue, 08
 Dec 2026 08:19:37 -0800 (PST)
Date: Tue, 08 Dec 2026 11:19:37 -0500
In-Reply-To: <179670014294.25670.8244957379947486146.b4-reply@b4>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130031453.15554-1-mdshahid03@gmail.com> <179609503866.3146.730672463716113079@kernel.org>
 <willemb.2289dc378a528@google.com> <willemb.11a26608d0051@google.com> <179670014294.25670.8244957379947486146.b4-reply@b4>
Message-ID: <willemb.37fac705eab8@google.com>
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
From: Willem de Bruijn <willemb@google.com>
To: mdshahid03@gmail.com, willemb@google.com
Cc: netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com, tariqt@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com, 
	ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

mdshahid03@ wrote:
> Hi Willem,
> 
> Thanks for review.
> 
> One clarification regarding your review: should the discovery and testing 
> information requested by netdev-bot+sinfo be included directly in the commit 
> message, or would you prefer it in the cover letter / patch description?

If there is one patch, no need for a cover letter.

It's best to include in the commit message itself.
