Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023841;
	b=s5sU5ELebNaGZ2Ba/qPqtcI1xGm1yKMFn3HXjeTTtlUBUXQ8maZdj5Lyunto6MJWRXXf
	 oa98ioxKu7tYnnhFQbl1hu/R0sL6yYWCrfDO34xoS099fQH14aGhQhjeGCJliYwqgj61W
	 2gFu6SXR8yX4aARYUg6yKpPd50XeY2a4qEhgm6nRjlzfz+QgDTrjfaEYjG2EoGauAFqnn
	 LNzon2NpeP9eJ/5PMr+rzjh8kxHRYSNiVRs1yVtDNN/2sM9zHus0VokQmgdvuOHqMUKHM
	 UsVGaBQL22jDIjkr3TqNzFlREy9h5WOCxkn0KA45YoP/frz7aQjkv5z7J4NhfmOUdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
	b=isTEc/eVv2DwPsnaYTFEixqxlBIo4+QDIOIsRpd4dgwQeGY7WRi7AKZiOhCpSSykctH2
	 N1QR/UMmxi/V5XPI8+YrpQEqJD5laAhIbo1+BYM3rzCdHJ70aORADWqjLFmOR1CE3v+T9
	 xOyf92fXi7kPhci6XDPawBROWXukTbgUQsDEmJTZ8PiTy3s81F9qFY3Cm/gYC3llxRSvt
	 kxE3MfY7XwERt7l1e/DXoYkEzKfmGGLm35whJBUAKhzMJ1GMLeD0nu9ywL8XxuDjVhvDW
	 RjwqeBP7tJHhObDORhs8YYzL+Mm/mwFiRrnCDm9UnPDSQZQkDTl6PBOH4n9EQKDn+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+1EApL;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C885606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C885606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+1EApL
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so464394e0c.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023840; x=1797628640; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
        b=PJ+1EApLk4skG5tZcAG8pJ6p4Jz85n1liSKfI1g/p2UPWNeDYWWSa9tQVb8bUK2ykw
         EjOyKtVjC1MWtyQ7AZKN5SS+XkRS4w5S/y1weDtBk2V+UCI8k11DXKyNRlklqHEbineV
         OQmQflWzYbDKqd/ZDUmhNDk5jGUu9UdAY8kajWpJIXZfaXRZ0L/E1gyIkVdaVRH2QqPv
         fW6rZ/p39qMhj0UuLdw7X8sAq6VLir9DlZ22dmGMZTm/4ZsKqa+fo1VwpzX2w/9PccA6
         XQOZ+UFwR5eXFdhIe9RlQOQ4HMkzcOww6A3zrY1fx9wCEjYogdFTb8TP/G4O6g5EpLjR
         iNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023840; x=1797628640;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
        b=J2czHzGNrUv57b1VC7GhSEkopC64cim6XKBB62rDSyjbgGsELqNRg6J/i8r4hxLjm8
         gWyj53S+XBCw7BzwjRzcUt+yu/0+22OpsMH567KKWxpp+11zARid0t3R+uaRqcvyapBm
         tY/u73GBLTmOr7q85BwtoMuzQBxMQKlHssAxR7rK2Copgg7N54rlceHYHFYKdm/7MEnb
         Gr+nvibEbVORiYY7SxdRcejd2iBb0Uf81yvoCZ49v0iSKxvopHSz2oTCFokU0/wpVnH4
         KM9Ek/3lkpsj0yQr+SofdPF6bB2wcwETjvMA6uLdxM1SP5BAPnv9Tc9ZHhfl0PDKLuEc
         8RbQ==
X-Forwarded-Encrypted: i=1; AL+hErHOXWFeM8J9Z3YJGDdRRIcFMLQZq6yofM5Y7CrRWP8Id+moMZiuqYmsBc8gSy/8J7N2h9xhjHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfEPzOQPFm3YEdGg5HVMK9HWyXS5jY64PnH1sdEhj0FK0jC5Xf
	DQJ9N4LfhQhPvZq+GIdh+zhS5rOcsxaPjZ1p3XNdTAASpKM6c04A1Ckh
X-Gm-Gg: AZFdTZc3dSVDh6Hz5Pp6JazF7XR1gEx+eS6ZHS7nMWuaqI7/aqMEOLkqM3t5bTgE8hG
	3kvUNy/ae9k2fajDIkgYh7DZJ0na+7QXL3dCP7vmKjy6E1iau0VYanJUSSFyRCghFfUW7ITvokD
	tcOjsjkIbWCWN5ASEmIrUNvBLkABuu6bK3il8/lNW8h6/KuHiQM5No2aXveJDM6VyQODQIKV+we
	4d8/nHIu8FaoNHlDDdeAu6NcxF7641J1ODEFGHxubbhVN1OF+VbO6/SsnBZMfscm/RW1Duq7l3E
	Wx3Wa25JPZG7eCCAo9TqTNx4GV+DdAEDecKkERHGBE3Xm5rbb+Jftae9H+L4qqlTIPXjjZ4Cx5m
	5hO3BFVTKUNTACPqSwkZIfpsdmXL/Am8qMRZlwadxLvyh01xTrX6Co9FCJKXW5jow7XeumqGceC
	uaZ4yVyMb/Rcwml6J9F7vz9quC0Zg1n80iR1D5mGB6qIyRmmhKvO5PxV4sHcF9NRADJX+foFJb8
	43LoYKqf67UpUHDhqOgphQXEWBlW0Nf9NvLjscwg5aWPHei75CAggU3bZLS7kbtrvTqS1v2ITVL
	h91F/bbTKleypj219zKsN2SL3Q9c1DNziY18r/twxp7v6tbo7JTDJ1LvjCmjfRMXN9nLIR1wLEG
	FZPKo37MqldHRy8+vUWqNfSOj19bjiESS4g==
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr3291529e0c.2.1797023840141;
        Fri, 11 Dec 2026 13:17:20 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c4cdcbasm197616e0c.4.2026.12.11.13.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:17:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:17:03 -0800
Message-Id: <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261211123044.4037985-8-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-8-razor@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> @@ -6771,6 +6782,7 @@ enum xdp_action {
>  	XDP_PASS,
>  	XDP_TX,
>  	XDP_REDIRECT,
> +	XDP_NEXT,

An AF_XDP prog that shares the device will do:

  return bpf_redirect_map(&xsks, ctx->rx_queue_index, XDP_NEXT);

That drops every packet. XDP_NEXT == 5 and action_mask == 3 in

  if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask)))
          return XDP_ABORTED;

Bit 2 of the flags is free.
Should __bpf_xdp_redirect_map() accept XDP_NEXT too?

> +void xdp_clear_redirect(void)
> +{
> +	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();

This will crash when a driver runs XDP without bpf_net_context.
'ethtool -G' on cpsw with rx traffic:

  cpsw_set_ringparam()          current->bpf_net_context == NULL
    cpdma_chan_stop()           drains completed rx descriptors
      cpsw_rx_handler()
        xdp_mprog_run()         a member returns XDP_NEXT
          xdp_clear_redirect()  NULL deref

Same in nicvf_handle_qs_err() and in mana_poll() from netpoll.
A prog that returns XDP_PASS doesn't crash there today.

bpf_redirect() and bpf_redirect_map() overwrite the old target anyway.
Pls drop xdp_clear_redirect().

> +	if (xdp_mprog_uninstall(dev, mode, NULL)) {
> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
> +		return;
> +	}

An error doesn't mean that the driver still has the wrapper.
ice drops the prog first and can fail after that:

  close(last link)
    ice_destroy_xdp_rings()
      ice_vsi_assign_bpf_prog(vsi, NULL)
      ice_cfg_vsi_lan()         fails, xdp_state[mode].mprog stays set
  BPF_LINK_CREATE
    xdp_mprog_attach_link()     new_chain == false, no XDP_SETUP_PROG

The attach succeeds, but the prog never sees a packet.
Pls clear the state on error too, like dev_xdp_detach_link() does.

