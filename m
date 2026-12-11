Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957259;
	b=RcRudiiKUcLliBwES6luqdWCxNd23NIWpAA9Auod40wQb1eIy5XH+a+V+bmD0kdk9GC8
	 odmkUYpzZFT47ZqD81q2kU1nDl41eOLJgzBuaCgjd6NjQqG/tKVtMCng6iPFtdJqokzIC
	 y6+rpfCnp0uHOomYY7iXT6KrRmNFQzDSie8g3/h6MiGUCfvckR+TlpevZjHjM0JpqckY8
	 X6PX71vJrU7r9jIcno3eXojU7yrE0znbr18Fs5qf6ogHJsQO3McEhbEVUEJHCaKkSehYj
	 ZxwD5kfeiMlJnGShqX4kp5aaKt/tHCv3uvXocXXWHbJVSzhYDSy1dxdp/OXBO3Of1DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=;
	b=V8DRiWsq9E8v38AIrmE1u95LJVmss9lB1GOqGswgewxzT/FvyNTtAA197lvFML1l4sCX
	 u2CPEGLLBeFm/UpE5jL38rqlzDNHYrd890PLAC5rJFpMIAnAfb/b4FwpHzeGsnIRkZF3G
	 gTfB86nD6SCePBi/Mc3rQRdMKbdztWCg0jz3RTlnJNMYnlewAmggruosci9nHhy9nu5Bh
	 NQDvxMrN2QamNp9gKsAePgLLXiPID9QyG+MknADH2cOmpDmt71GjgzvwNp91aLVAUZ+b3
	 l2Tmw7lLYbtbqfxqx1YysiBZPI+2xcnNxDMhku4szW+akYbDo1zDliVpY1i3DeDJ45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n9QGq1js;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AB4606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n9QGq1js
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91b937ecbb4so6750346d6.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957258; x=1797562058; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=;
        b=n9QGq1js+/1a7yexpDklpLeyw4X9SsoCzdkxdLVB0oLcz3i9dYiP5g28LLT6XL7W9D
         CbWYLUoZdhiANPCPVj7KGeWzIi7xPg//LNjb3Jr8ORuhdrLN8gcLJTgCyzvvQoHWWm3A
         esAoLGJuK1QEw/EJPAOML9AuAvmAtL3Dr2kQVOATxplmHivM580pQZHZ90apiiL6CdBU
         75GYEP7FEnaSb05ogIPzVTZ3OjJkFonCjA6EBrD4QpFsGpa9O9IXuXKtW8dupConbe/N
         deSpnkbquSfEjVr/Ak8yjHVYwXvnoSikZMcwwEhrWfURpbJQ+0cHTzOY3Lav2MrLsPoX
         bK5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957258; x=1797562058;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=;
        b=mAoh9H7GN9IScHkmVyKoE+OrSiuc6gSQc15gw300j9jKKEPMS1YnLKYo7iuCAD2jC/
         3iA7VutuIPvMKT/erxfnd0rPOGXKHzOtKuayCYi2y3O77Ytw4mKEjNeT3YT8DoaJxjsc
         mc5mtAR11v99WXu8BXfskzWIRmUh5QfHgMeVZ8Dpy8wtcpKcbuCfTi0r3kuFvrUOWR/Q
         4wRMtN1BZj2lOBgJ4eLSVMgHeNaEqK5eWD2QTKxgU/3sQVQCFnoULEI2t7gJgoWkTMKx
         c3yzZcJ2Rtw/qp0rXH+hJYBuCbxUKUn8aZrpGTuhqiEuf4UxfqE5na60qJHZV/dHj2Z1
         terw==
X-Gm-Message-State: AB4q+uEiS0rcDOJ0mdGLWMNILHwVtRFmZxJlBgksTKAt8Wdcy2trgEaU
	mXE/lUGKQnPRANiYYsPvwc5NNOMg3vDCQ9Jva1/1qaDloFMW0cMxqJw3lZzGuFbvPbStBDzrIj3
	tyzf0tTPuHw==
X-Received: from qvbmu18.prod.google.com ([2002:a05:6214:3292:b0:921:c527:e9f9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:419c:b0:921:6595:a2c6
 with SMTP id 6a1803df08f44-923e52d70b1mr16539696d6.21.1796957258127; Thu, 10
 Dec 2026 18:47:38 -0800 (PST)
Date: Thu, 10 Dec 2026 21:47:37 -0500
In-Reply-To: <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com> <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
Message-ID: <willemb.16ee6251f9e7@google.com>
Subject: Re: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Ong Boon Leong <boon.leong.ong@intel.com>, Simon Horman <horms@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthew Gerlach <matthew.gerlach@altera.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>
Content-Type: text/plain; charset="utf-8"

Lorenzo Bianconi wrote:
> From: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> RXC is critical to the RX path and some register banks in stmmac, so
> it is blocked from being disabled in LPI when we know we're going
> to need that clock.
> 
> During selftests, we're in MAC loopback so the PHY may enter LPI and
> stop its RXC. This will prevent the RX path from properly receiving
> the looped-back packets, hence failing the selftests.
> 
> As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
> software VLAN stripping is removed, the phylink config attribute
> 'eee_rx_clk_stop_enable' may no longer be unconditionally set to
> false, hence allowing RXC to be disabled during LPI on platforms
> that don't have any VLAN features. This is already the case for
> CONFIG_VLAN_8021Q=n builds.
> 
> Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Peilin He <he.peilin@zte.com.cn>

This lacks your Signed-off-by.

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> index df696e2c1528..41a8493cf9dd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> @@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
>  		return;
>  	}
>  
> +	phylink_rx_clk_stop_block(priv->phylink);
>  	for (i = 0; i < count; i++) {
>  		ret = stmmac_selftests[i].fn(priv);
>  		if (ret && (ret != -EOPNOTSUPP))
>  			etest->flags |= ETH_TEST_FL_FAILED;
>  		buf[i] = ret;
>  	}
> +	phylink_rx_clk_stop_unblock(priv->phylink);
>  
>  	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
>  }
> 
> -- 
> 2.56.1
> 


