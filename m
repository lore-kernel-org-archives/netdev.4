Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452929;
	b=mwJAwnEsGzHLTW7jhVocujDJisrrJZkf0emPL+IxVh+7j5D8l5mcBg8tOvqg4pusjlCZ
	 jfiPZairlsRN57g+NEMCu+NeqoVLAiaE7IOL8TcgNAeOQE1QKPRQcU0yMsjesYyz3Aiph
	 b/NYPzfc6ap5LV2QuuBZWy4YpowzQW/L3w1niNbcYykxFoWK0ZOBqG7YEleSjv+/G2SVC
	 7waLF2/HWW0ekpx7lttgOCI8vQy4cX9QAyy308gxgBITqmeJGlB9nxeaxO1xXNhoE0KqN
	 7DpH1dnoG7l2Rzz49nsiOPwoSdSTGdfeUhetaLb45ohQXaZg10nqwRu+ZmgFxaJACyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452929;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=uRybtdCrWpyrBsJDBE2hfVJYy0L5b6PHEvbrSoF780w3VcL0Fky6RfHex0wAJLKh4sNS
	 5HBNaA8eMdHY3VbXZV3vsEZMVyuwpa0rKXr8lMsFqNsABNwHZ0w+4Lts/B6mGA6LyJBVY
	 GQZV7JocNKjID2E2Xzl3nT+KqabudIbBKiBH6HrsvRklqnOvJ10XM/s1E6uCasQBCsE9T
	 qVh+rB/QCwtpzRiqfZ6zQV76L30bwGk0uNiPZ73ud/aBRXNwvjP70X0AWhU5ElwkoSh8t
	 +EEjiBfrnzAzIHpTta+4bISlcVD2AOn5TjVa0al8gnbhnHI7/Eq245ke7Ey/TBInKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INH4UGmW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C4606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INH4UGmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=AM2GitTX4JT2Au6JlyDZKqtFXyNVlTkw3eF1h2+P7Rgt0MPZyW/5k2AFIZ2HxdPy4bGxzA
	jyNOLblVqb7ZYy1kOXkn0+Qtkz8L02+scXCr+XohI8T8+ergAC37yS5H0+6LP5wSBdV/+4
	OGVv4jfYndIK9rOonN7ubylZo66l2d0=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-343-xc-rpBPtOJyToYZLZYuFwg-1; Mon, 28 Dec 2026 10:15:25 +0000
X-MC-Unique: xc-rpBPtOJyToYZLZYuFwg-1
X-Mimecast-MFC-AGG-ID: xc-rpBPtOJyToYZLZYuFwg_1798452924
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdb38a4f5eso45353335e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 02:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798452924; x=1799057724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
        b=INH4UGmWMkf7+KbQ747eYCsaDP0h8bx5mjqGR8gdTKwRqI6j5wFvdzXYkt5yMuFBQF
         hbe1r68Nz+M/gdpmGigvCLkpTHAIJhCcDg1JFosf2MHfg7rTeH1fjfbkDflGygAPks9g
         G8voAQiU/zEds93SEIlAI1kUSGMzrLn1CisJyx2yWMjick883AUkYXiIw1DbCMn3u46a
         9V+Cw2/O54uTEeH9VufQOggAmMAgMkuDgicGTQQfS4k+JlmPXUZv3xQWEk8P40fjjASk
         0imPgBVjcRpA2b0XEMuVgE6cXMRiOgSnDNZjGKjC8ArCsnqqLwAx+PIf4Vpoiw2sy5xi
         DCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452924; x=1799057724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
        b=AoVLos3r4cBPlxROxOAdnLZAcp9u9uJtW1qwlpkXkbUw9zsw/3ikOaqYRKA6R/OHlx
         vw2j55SoSql4iaLiLxgRJzPgs3XhvLpCXAWWyiyoM1zNaOUV4hw7unG5Ec20QRkVAxIO
         rq2N9XHX4qFYITf5ca3WGjrK7cUUDYUJ69tv+v1CjgCWhKsU4w/8FXrNMqI/j/dyfqLp
         4AEtUDNnEjyBKqSInVUBJIuau+o3WmRTfCHF5Yk2Ws8IdLdL2bEogwirCVqIZZZeXWpB
         sH+bEmUMqQsfoqKiDGaJghZq5PNrHZxCrfiqFCErVbw5/xACbDqq89OI6+Jee2+B+Fps
         h/xw==
X-Forwarded-Encrypted: i=1; AL+hErEPtmf6YmKOlRkqSzh9DRI7KUxkLQ2VUacJuf9YctEZ96s/AUAfwo42Eoe1J4yiI9NYz//kDww=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNMfUuelUys3flqMtebK3y3zm6k7Xb0YT2ZwG5hQwOkhZnNJJY
	/+ICu+razAOYF5HOYXMU3DDaZr8AFU8LJHwezHcdZdK4FLP7Yu0mGZbL0nAj/UnT+NBpjmoQb2T
	uVyukhB8q15wxzj2/59Fk8KnHf8FGTC3W7FPS+DoNLwDhFOPyRi4uBEplFg==
X-Gm-Gg: AZFdTZdwUU+uBi+YPCZ0YK9xXNXv/XlOoUyMIcMLot4WKfFjhRBGOXVowqTdWaqrxnl
	jobPJ6PKwr4YTyUoLNe6pKJWr6W3LwRocn+3XE/1poJQAMAiC3ir1S4VyewNqgFRulkKERg2eKv
	C9r+h9/rSqI2YbDm5SGC2n+vN9E/PGGz03W/Mu9h3F+Gz+C8GyoEhY3i7oQtfIv6MwSsogoJHsa
	wr0UoXp+dLP6N7mT6ZG/b2PY6WKCIiuCfxW7F2+pOdhMNsbqaqswaQieMENo7rZlRi/Xo88Ni9n
	00crMkFBOkhmy9c1KMaRVw14eJxHXQGgP8WaUYKfze5FMvmqxhBOEyaI4JgilLBqZiDQSnNrsX9
	5oYdNQOceJfzz4Zyzi6YXP4d2sDx/r/xyj/4GCZG2rvhNqbFAiZsYsA==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272586215e9.9.1798452924204;
        Mon, 28 Dec 2026 02:15:24 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272585775e9.9.1798452923555;
        Mon, 28 Dec 2026 02:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747141455e9.13.2026.12.28.02.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:15:22 -0800 (PST)
Date: Mon, 28 Dec 2026 05:15:19 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Guikun Yang <yangguikun19@qq.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost/net: initialize the whole negotiated RX vnet header
Message-ID: <20261228051338-mutt-send-email-mst@kernel.org>
References: <tencent_803981983647D9F9444561A4227F138C600A@qq.com>
 <20261023080824-mutt-send-email-mst@kernel.org>
 <20261024101101.71420-vhost-yangguikun19@qq.com>
 <20261024150815.36216-vhost-yangguikun19@qq.com>
 <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>

On Sat, Oct 24, 2026 at 03:33:19PM +0800, Guikun Yang wrote:
> First, a correction to my previous message: the AF_PACKET injection in
> that run never actually worked.  I took the "ifindex" from the ifreq
> returned by TUNSETIFF, but TUNSETIFF fills in ifr_flags there (the
> values 4098/20482 I printed were BROADCAST|MULTICAST|VNET_HDR flag
> bits), so every sendto failed with ENODEV and no packet was ever
> injected.  The all-0xAA buffer in that run only shows that no packet
> was processed at all, and the "payload starts at offset 24" claim was
> wrong.  Sorry for the noise.
> 
> I fixed the injection (SIOCGIFINDEX by name) and re-ran both
> configurations on 7.3.0-rc7 with a 64-byte broadcast frame injected on
> the tap.  With IFF_VNET_HDR enabled (plus TUNSETVNETHDRSZ(24)) the
> result is worse than stale bytes: the packet is consumed from the tun
> queue and then silently discarded, so the guest sees nothing at all:
> 
>   tunnel mode (no IFF_VNET_HDR), sendto 64 bytes ok:
> 	hdr: 00 00 00 00 00 00 00 00 00 00 01 00
> 	     aa aa aa aa aa aa aa aa aa aa aa aa   <- stale 12..23
> 	     ff ff ff ff ff ff 02 02 ...           <- our frame at 24
> 
>   tunnel-vnet-hdr mode (IFF_VNET_HDR | TUNSETVNETHDRSZ(24)),
>   same 64-byte sendto ok:
> 	hdr: aa aa aa aa ... (all 32 bytes untouched)
> 
> The guest buffer is never touched in the second run.  The packet was
> read out of the tun queue and then dropped.
> 
> The reason is a peek/read size disagreement:
> 
>   - peek_head_len() returns head->len, i.e. the raw skb->len.  The tun
>     vnet header is not in the skb; tun_put_user() adds vnet_hdr_sz
>     bytes at read time.
>   - With VHOST_NET_F_VIRTIO_NET_HDR negotiated, sock_hlen = 0, so
>     handle_rx() computes sock_len = peek = skb->len (64) and calls
>     recvmsg(sock, &msg, 64, ...) with a msg_iter sized for
>     vhost_len = 64 + vhost_hlen(24) = 88.
>   - tun_do_read() delivers skb->len + vnet_hdr_sz = 64 + 24 = 88 bytes
>     and returns 88.
>   - handle_rx() then sees err (88) != sock_len (64) and takes the
>     "Discarded rx packet" path: vhost_discard_vq_desc() rolls back the
>     descriptor, but the skb has already been dequeued from the tun
>     receive queue.  The frame is gone.
> 
> So for a tun backend, the three combinations are:
> 
>   VHOST_NET_F_VIRTIO_NET_HDR | IFF_VNET_HDR | result
>   ---------------------------+--------------+--------------------------
>   off                        | on           | ok (classic: tun header
>                              |              | passed through)
>   on                         | off          | header written by vhost,
>                              |              | bytes 12..23 stale (the
>                              |              | patch under discussion)
>   on                         | on           | every packet consumed and
>                              |              | dropped, guest RX blackout
> 
> VHOST_NET_F_VIRTIO_NET_HDR means "vhost supplies the header, the socket
> data has none", so it is only consistent with a backend whose
> vnet_hdr_sz is 0.  When the backend has vnet_hdr_sz > 0 the peek and
> the read disagree and handle_rx() eats every frame.
> 
> Given that, I don't think disabling "vhost + !IFF_VNET_HDR" is the
> right fix: that is exactly the combination VHOST_NET_F_VIRTIO_NET_HDR
> is for, and it works apart from the 12 stale bytes my patch addresses.
> The combination that is plainly broken is "vhost supplies the header"
> together with a backend that supplies one (IFF_VNET_HDR set), which
> today results in a silent total RX blackout.
> 
> So I'd suggest one of:
> 
>   1. Reject VHOST_NET_F_VIRTIO_NET_HDR (or refuse the backend attach)
>      when the backend's vnet_hdr_sz is nonzero, so both broken
>      combinations become impossible; keep my patch for the stale bytes
>      in the remaining valid combination.  The backend header size could
>      be queried at attach time the same way TUNSETIFF-derived sockets
>      are handled today.

Seems preferable since 2 will make us support more weird configs
we never supported, and once we start we can't stop, right?

>   2. Keep all combinations and fix both symptoms: my patch for the
>      stale bytes, plus making the peek path account for the backend
>      header so peek and read agree.
> 
> Happy to test whichever you prefer.
> 
> Best,
> Guikun Yang
