Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688908;
	b=ZDOt9uHBUEECXNv/sMdOTuTl9Luq3DlRyh7Jc1edmC7LZLVM9sac0VPtIZQ0XyXIUONz
	 T4YvGyDDzN/hufXmLdvWOjSR+KBkW1ILd/6TWsgUa3kWPQAgMLTQJjcUgZyd9JXiwC0fn
	 lVRaaJXrB7B/QFcJRtMr8HYL7DRW+fjWxfeEz5Xtch8iqh8lWz/XE4L48bGlYmCHBPqxF
	 1BSUrtxYo1Aps4ps4rCkq728Fa7G2mPAkm2GcAfss8KkHvOMKhsU5z59d43rZyWVNvUcE
	 YJVUVfFlAHCL2VrlyKrS1ehEJsDXp/eJPBzRdy2upa4f85bsi0UhHU8rLthBSXxAbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
	b=At7jT8JvTul/leQDPwzUjLYdVoTOtwH3k6NyagCpIVHP2G7nnrsYCCJJCYqqNqQGwqk7
	 AOEbv3QcoUe/Rij+QnFbXKeowGMtKlhGbMnxenqkHTf51/V0wrS2r7BzD5zSZyAxTeks8
	 ecRcjQUDDWmKer+3D5c67tyEwdOqR85BBmS+c9uoZ1uMkw6mlZeefD/PRJMsf/0wQWwZs
	 i6mHBi7qPQo6AQD6g/RdV0HoBvsOI1UtgZcTxDScWrJssIR03SMPLVBezPAm+ZRJO9ll1
	 2QqcIy+F9i1M2zT9IY7R4aLFLeZ+FKDqpdR9qLpgtqi9J70LCuH/dYpHZWGdQ5XIxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoOUn+ps;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5BD606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5BD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoOUn+ps
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e5b2b411cso28673821cf.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688906; x=1797293706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
        b=NoOUn+psBUZRvfwqU1ISSKK2KLM9N3Qmr7QKxHmRXTflaw6rC0hG+tUDxfD+LCeYvB
         LAytWlq2J9KGZCzZxFNs5w6aEe/PuP95Ug/ZTXKXcJtpQO5Yq8WPbp+vYEhxS6poKYii
         wHXdc58Bxx/sb0aXTeQ0PUHmTf0dfIXjZ5OIsReCh6nEHAWmSOfI3qBqSsMfcBkAfkEx
         gnPZsY0gCU7tqjBkWQ2wCwvL/JY99jfc5Q6XaHig/fQQSn4qfjMbXcsEf3GPLXGzi8Mu
         0Xjg+UcZY5fEVLFDLi1ip46an2BYIL9CSovqIx5u3btNwQH750k1jm6xPhfARHN29nIg
         6kJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688906; x=1797293706;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
        b=ywQJ4pm9AKBBWNNyuGJu4yf+SZDpzpiCTbiFYssRMprNaoQ/0COTvLZ4JDeZfocEyM
         fa19+1p9T76YnsNjp6k7g9ytZLWxkS0G7a99/RVtIkU0pud8QwH29Lcc8D0l7rwjMu7R
         dMwu6bdTr9njttByTKzgCnJd/r0a1zwlm5z2kCvmQ8o9airkWvKf/BwdjMlx1zf13GkS
         pWJrhWQ1RBY2MIB1NecslFp+UUafDoL3S8kFZpGzHT6y/1hZojx4ll32P+MmlqBOb33Q
         9At8usXQGJlD/Iv35WbwSiwR83JuZ5Yi9jrt/DzUbChwJdm1ll8xmCe2YUSKPuKeCbn3
         pXVA==
X-Gm-Message-State: APuU4Z/YFO9S8UYkcX2x4eoU17pOrnS09H49gNf/E28rfbADrs7LN6tn
	4z2R1tbpdVk5bfmY/s+ChVLkLAmZt7DYErffM7n+xiR5LTOl6Dyiv9nhDtWZPBgCau+nFvj7Vw/
	umw5vEnE44Q==
X-Received: from qvbda13.prod.google.com ([2002:a05:6214:8cd:b0:921:d44d:4ba5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:34c:b0:530:de54:ff67
 with SMTP id d75a77b69052e-55e38d63476mr160670831cf.50.1796688905723; Mon, 07
 Dec 2026 16:15:05 -0800 (PST)
Date: Mon, 07 Dec 2026 19:15:05 -0500
In-Reply-To: <20261130090742.154894-1-18983559317@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130090742.154894-1-18983559317@163.com>
Message-ID: <willemb.a9a9e944c352@google.com>
Subject: Re: [PATCH v1] net: qualcomm: rmnet: set ep->mux_id before relinking
 the endpoint
From: Willem de Bruijn <willemb@google.com>
To: Binbin Deng <18983559317@163.com>, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Binbin Deng <18983559317@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Binbin Deng wrote:
> rmnet_changelink() moves the logical endpoint to its new mux bucket
> with hlist_del_init_rcu() / hlist_add_head_rcu() and only afterwards
> stores ep->mux_id =3D mux_id.
>=20
> rmnet_get_endpoint() scans the target bucket with
> hlist_for_each_entry_rcu() and filters on ep->mux_id =3D=3D mux_id from t=
he
> receive path (rmnet_rx_handler -> __rmnet_map_ingress_handler) without
> rtnl. During the window it observes the endpoint in the new bucket with
> the stale id and returns NULL: frames for both the old and the new
> mux_id are dropped until the store completes, and the plain 1-byte
> store races the lockless load.
>=20
> BUG: KCSAN: data-race in rmnet_changelink / rmnet_get_endpoint
> read to 0xffff88810287c180 of 1 bytes by interrupt on cpu 0:
>  rmnet_get_endpoint+0x3e/0x80
>  __rmnet_map_ingress_handler+0x74/0x370
>  rmnet_rx_handler+0x159/0x200
>  __netif_receive_skb_core+0x2cc/0x1680
>  __netif_receive_skb+0x19/0xa0
> write to 0xffff88810287c180 of 1 bytes by task 81 on cpu 3:
>  rmnet_changelink+0x312/0x3e0
>  rtnl_newlink+0xe27/0x15c0
>  rtnetlink_rcv_msg+0x504/0x630 ...
>=20
> Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
> CONFIG_KCSAN=3Dy. rmnet0 over a veth uplink configured with mux_id 1, an
> AF_PACKET sender flooding raw MAP frames that alternate mux_id 1/2,
> and a second CPU flipping `ip link set rmnet0 type rmnet mux_id N`
> between 1 and 2 in a loop.
>=20
> Fix by assigning ep->mux_id before the RCU-visible relink, so the
> endpoint is only ever visible in the new bucket with the matching id.

This considers readers of the new bucket and overlooks readers of the old b=
ucket: moving the plain write before hlist_del_init_rcu() still mutates ep-=
>mux_id while ep is live in the old bucket, preserving both the KCSAN data =
race (now against rmnet_get_endpoint(port, old_mux_id)) and the window wher=
e both old and new mux_id frames drop, while leaving the invalid in-place R=
CU hlist_node re-insertion (hlist_del_init_rcu() + immediate hlist_add_head=
_rcu()) unfixed.

Not sure that there is a clean fix without waiting an RCU grace period.

pw-bot: cr

> Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags for =
existing devices")
> Signed-off-by: Binbin Deng <18983559317@163.com>

Commit misses a target branch (net-next), which caused the usual
patchwork checks to be skipped.

> ---
>  drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers=
/net/ethernet/qualcomm/rmnet/rmnet_config.c
> index bed6f63facf2..0cecc2a80e8a 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> @@ -330,11 +330,11 @@ static int rmnet_changelink(struct net_device *dev,=
 struct nlattr *tb[],
>  				return -EINVAL;
>  			}
> =20
> +			ep->mux_id =3D mux_id;
>  			hlist_del_init_rcu(&ep->hlnode);
>  			hlist_add_head_rcu(&ep->hlnode,
>  					   &port->muxed_ep[mux_id]);
> =20
> -			ep->mux_id =3D mux_id;
>  			priv->mux_id =3D mux_id;
>  		}
>  	}
> --=20
> 2.43.0
>=20


