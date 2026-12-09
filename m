Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796788703;
	b=rkazg1NVTqF4zRZR+u9oNeV115Iy5OIaF0qldNdkKrYqhVY8R9ceUvCwXGVraTJrXcHW
	 z+HDV62hX/dmKfDuaX2OVoQi6XPQGHB7NwVoVtCQXV51AkSUOkr7ihffpWUs6BuUjRevL
	 tr3RIiXnclPQ+Hzl7IW2oB6sjMxxkBJEUrrePZYWHXxO+BAjLLQVEp08vHh9T/jFE7cIL
	 t3CH8+kVf7d3FaP8ghxWz/rdO8DrmHEV0wL6xAclhLfas68HOF+FtUUM0I4aN+4WJsgCx
	 SERZbeV73ejlW7wN5998hDMfkJUt8w4D9Vs3BdNR68+sQvoKNvD8WQim4472qpDeFmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
	b=Yc+uN2sEsqetCEgYlMWkqva27YG9YAoZS/mwACXgHY0IwObgxqLlAD/6aYcTONYy24xe
	 Du7rG64c3jZNqXL5QAvoe5qfomL5xNr4YpxnHLsuZjSrjUgUQXP4qPVS/cEW9bBzZX4EL
	 XZ7YjXwKetn+wjVIloJACwte2hfXKvblfPe9j9HvNNoGvlVFtSVGiWaUFDFMek3+bS8zR
	 dQDh5UQNcewS9fc+QZXgpcKbuOJ279Lm41+Ow3heQEPkobk5SdSsEbRr4SYIOVv4XxkQA
	 3zzI5R2T3J8B3fQQOQK4ZFQgeAJcgAaZhxPcqz4LTAHWh3dxcH4p0jNa3Y81wCsnQPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77021606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77021606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dc7eb1442so511804d50.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796788702; cv=none;
        d=google.com; s=arc-20260327;
        b=ij/vgMy7g/RG13NjVgw1CCRWpl6Hm4S3RajqHEA5g6mj4OYq5E6LQjW9RL2NF9V0nN
         XnTnngPC6pI7/2dG5QP60DjklHorHkp9ZUWwxm2tdn1jXpMIolBVgb7UE6zbBD+qYRlT
         amTQQhWDEwBk1c3SZwyRgvoPu9lYBnRnJivqgxR7mQ7WsxEq6mpGYUV2ZJeYp4GKL2lu
         3BKft6H7M8Gk6upTcySGpGP+fgMFKOMWGaNPEgcIKbMmeh3X0TLnmcR/H598eWC9W+ql
         7vy/JpizFnG+XMsgEWXTDvkarxc+NdpY1hOjf4vJ3P4+DoV993/UCP/4afKW2RrMmKbN
         QgBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        fh=2cpiVm9XXeMdJN2Lry71UP0tHFyexyCfuKxhcLRY6kM=;
        b=ii+2EUSpDSJvDClnsixJvjlhtivgE5+EK3/kZ3zsdV3OE3oy1D/IU0hLEdDwmlIJ7e
         5WZJ5dVLreGI1TJSqKBC3dXb2lL+BzftpySou38wK3j0XNBCnxA98lz8j3u2jWCh4lw6
         17tT7FwouV1oySWvVyvGrhJh0M0vj544OnfQNyxTuWtH8KzKBX5pGJA3hik3UM977l5l
         19wrMLVXg0fQiaXgFJewTzwVcZljLbHRj85niijDEIsebcgYZk+83sRZ1FC45peHqtDq
         rNZgD3gM5wy22Uyjg5ZEcym49R8Juaf1FNKxOKdCCetdcxU5o65ciqiDMEIU08uAbeTK
         evBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788702; x=1797393502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=K51AlPUB5mcj9Bdm6xgQYBoTLfJ5BGP3PexddQFfqlYRx9056dOShVAAzR7m2McpzW
         B/tg0W+AWR4kdEDigCAjN5mDtH+R//DEXJ3/nyQdyue2VojYe30VBDDXlULW61mTEbsj
         LKPuTfmTDZg04OCA9hrV9D6FAZKf7C549CMLT0OUw+olyCeuyqHg7tQJ/vcwWYchPDWg
         RzsKBYWsRY9BWvELEy/HZ5hsslFIjlDugSEjVkiHGzg1G6nwcbT2D2fhxdcfwSMyehIr
         BBG2Q114tWgqDdVRLVr4nNkOYLx+n5WVl1Wyxj8TeGjA3r/lrH8OTUx2wNqcs+D2//ms
         s4Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788702; x=1797393502;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=yTgEadeCenfokaLSC4jMQkEiTbMu6P6TxY+e0Uyu8IenHFF57Bd2fIFTrt2o93icuQ
         qBSgJ48XoyyPbGP1RHYXA3G7/oys+nelDvAOaIQO3FjlgJcVK7DDXn99sLF4NqvT529R
         QU7eFlxo+bJW7epUJbW4UtxUO4riYJpowiadULAnq0g3BtAEI7xaFKxxNoh02UvM3Bgh
         OJwgX3JEIpmhWwQ5bme4w8uG/cUQw+HJF+vEJ2ShM5cL1uiq6mCX746y1GqWtEWhl7IT
         WixBtSRe5ZVWRjbRAzPaCMQ6Ln9R12AVLoRYCxyK+pAzVAjD4iyLOpWjpumqtBc52Lde
         1SWg==
X-Forwarded-Encrypted: i=1; AL+hErFS4/z4x7ny3coRRSGGu2EVvf7+V6d1m5DNSzZAnKM2Vmv+iGMCepyMxgMUigrqwZwJ8EzDFZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlv1jKLQBubGTbdXvKnYKTeKTu/GrwuCKuQIdVyOqWLG8AvQVk
	3brBAKCRGWnzOKuWPJC3gtuG2C51MNWtn93b3oISGt7PqczkdrMHTVZI1uQSCOJSOEH0CQkq6ic
	MI67xtyb+uqAcOyaeRtF5MJqCg8VK2fE=
X-Gm-Gg: AZFdTZcc+Fvg0OWhzBqVq0yLm4mTsKszkqB8KjBNtgAoicNRRt5ZUIyCbuAyWRJG8Vs
	CXuEI7AGiH6NBVYgCtzRSuhBxWVt3DNjxWnNkSGLgZdYKeMK4kJUmMMTM/lyNgUdDa2udUkZWsf
	j4m0zGfAKKLKJOcU7GPvvwcMIqywlm2wHurs59p9uiuDL/BbT8CwTEb8VdcPdsLKQ7kmPPLxgIe
	rL8lb1Ce6YVqg/giFgm9aJGGPO4u4aYmYj3XXon27iPSkgXr3nxxnaB1kxGac1Lr4LjI3XHE2bw
	pKabgMfqZoLbjiYCPh+AHrhUogsglJKYFUXXt4qEM/UtN9gYgpoqyhGzzkwss2Ld5KrrXbGtaI0
	u9ChAgMcDJwgybYaK4vPqyHQekLfjbpllq/9x5g==
X-Received: by 2002:a05:690e:1906:b0:67d:bb23:6312 with SMTP id
 956f58d0204a3-6802db0743cmr759655d50.33.1796788702421; Tue, 08 Dec 2026
 19:58:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <179678470348.3148.12969625267797208673@kernel.org>
In-Reply-To: <179678470348.3148.12969625267797208673@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 14:57:46 +1100
X-Gm-Features: Aa3M54r9vSOXT_Gi1QKg6wE4obwszRBmW0DnuZicmr4zh-ceXwAGMbawufamChE
Message-ID: <CAGHK07ANOT5D3_TE9_x8LpqOmBcBbpb-DPEdMjpquFVxR2TB-g@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: netdev-bot+sashiko@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com, 
	longli@microsoft.com, gargaditya@linux.microsoft.com, 
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stephen@networkplumber.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'll respin v3 that checks for non-zero txq before modulo just to be safe.

pw-bot: cr

On Wed, Dec 9, 2026 at 1:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] net: mana: missing zero check on num_txq in mana_select_queue()
>
> --
>
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *n=
dev, struct sk_buff *skb,
> >  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *=
skb,
> >                            struct net_device *sb_dev)
> >  {
> > +     int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
> >       int txq;
> >
> > -     if (ndev->real_num_tx_queues =3D=3D 1)
> > +     if (num_txq =3D=3D 1)
> >               return 0;
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> > -     if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> > +     if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> > +     /* The queue was recorded by another device, which may
> > +      * have many more queues than this port, so wrap it
> > +      * into range like skb_tx_hash() does. Also take ethtool
> > +      * txq changes into account.
> > +      */
> > +     if (unlikely(txq >=3D num_txq))
> > +             txq %=3D num_txq;
> > +
> >       return txq;
> >  }
> >
>
> [Severity: High]
> Can num_txq be zero here? remove_queue_kobjects() sets
> dev->real_num_tx_queues to 0 during unregister_netdevice_many_notify(),
> before the synchronize_net() that follows it. netdev_core_pick_tx()
> only skips ndo_select_queue when real_num_tx_queues =3D=3D 1, so a value
> of 0 still reaches mana_select_queue().
>
> There seem to be at least two ways to get here in that window.
>
> On Azure, netvsc_select_queue() calls the VF's ndo_select_queue under
> rcu_read_lock() whenever vf_netdev is non-NULL.
> netvsc_unregister_vf() clears vf_netdev with RCU_INIT_POINTER() and
> does not wait for a grace period. A transmit on the synthetic device
> can therefore race with removal of the MANA VF. net_failover has the
> same shape.
>
> Separately, packet_snd() and tpacket_snd() hold a dev_hold()
> reference across sleeping allocations and then reach
> __dev_queue_xmit(), which picks the tx queue before it checks IFF_UP.
>
> With num_txq =3D=3D 0 the early return is skipped and the fallback arm
> produces a non-negative txq. txq >=3D num_txq is then always true, so
> txq %=3D num_txq divides by zero and oopses.
>
> Before this patch there was no division here, and
> netdev_cap_txqueue() quietly capped the bogus index. That makes this
> a regression introduced by the wrap.
>
> Would changing the early return to num_txq <=3D 1 be enough, or would
> you rather guard the modulo itself?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208024238.1413089-1-jmaxwell37%40gmail.com
