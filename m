Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617020;
	b=OER6v6WT5cuxkPhzv9UmTBB8nGzVBF1nqAA7V0QOaxLP9G3Xxfyly71Q6jQvmi89/wck
	 Ov+JlSgRD/Dbd19XR9QXz5yQSQZlMBIrjRWYoL8yR2q/Tha3+N4NGax7vM1Ic4hEs66eQ
	 jT4gG1Kl9Ns9KSdLgNRXAyCBcJyBwG11M7k82N2IVgQVlHQGiQMEQ0CuuGXPoiWw18ORw
	 70AptsXnipkEdbl75mtO0zgsaU0XDLRyBhHiQRiHJ1ZzsmSIgqZ9hjZz0Y1dnAaIPcJGi
	 ckMD5ZfhDBVAQZ9DytuTjGjoEZuhx49u4Dbx12tNkbWGyGWfd+tOsrGf/zKcB5gD5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
	b=d3+XyQconAblUj/MTMkIFKGnY5qXVGLdQ8donqDcroqj4i9W9639kqMkfGja65NDBYBt
	 RD+DGhZnr2M0iDf+O9UybaRH2l4EEME+0KzlpFNt6bKZOR7rbXIod/5GvCUADy3htHzr6
	 SlksU3DOcFyYyf1hlD/OFrUTxrUOMYyTG/weLgBTQvK/ABeyuGR6FkfRqIDG35aZcCiat
	 QpK2lX7LUmK84k6GoK2xIIB8gdksa1TU9cJWKIR9fyGaxHwKM75hiS1ZwRAGl84r6vh+U
	 DA2TcmPYDIQov7Zsumou+/2nHzdIwklB3dt/Pz73JEojc+sPEI3zwAe6OzafSi7q3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A0D606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A0D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b6fc6923f7so18916067b3.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617018; x=1798221818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=Kpmt5JvoOqhPwRznQvMxt7EeXsB92NjOs/YOIRnLN7B6gW5ds+pf3yYi+kSqFaBkEM
         DvneABsZcXr8MQAdGwbVX9ii5igU5MZkcRVfS4LXTDHjqjPqDou4A6YBoE1J/xWiILb4
         lTdg3NJPjL+lKmq6sSieJQ/6meo5TiGjk9WkR3ZAfGHCV9JqRc2dyGZXEB9KraiNq6P6
         UeTdeeAwWvRajhQv+NeMiouTvmG9GyW9jcuJ27dLLNpetrQULBmk4dDBx85abnfO29kF
         v7I8c8GY6jEDCv9Kx8U9dRFoMR6zVIGNAMlUmWi1d1ms4mry+/p95iqeN5+ltXbQRxMC
         05lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617018; x=1798221818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=RuWkODcZdfPxhUhxwzCMwTcVsK7vnGjgSfVunYxx21Lu8ZTz7MgEpwtUIS8CMUVTy1
         BSI84NRdL60iK5V2fnNE0wD5jQhHn/kfoOv5aoAtmua4DqjNbHbzebz31AyiMjTU/jwM
         jMsbQpE5jpghxE8DoFaSAKuehjpP4fQqZUtjw2K0vi2fTP0IZ66ILpCvfrdfaHUlnbi5
         +o4LpwPfyYpOQvBD5f02D2FFBJ5EbK6cQr0p/yHhlWCriLP80l07A1SeYzQfBszZiCsj
         /2iOsQzYY/B8tqfiO523d5SjmWMq9/n0OJPOAw7KgiNIqm+1cK2O7mSiymK7i6eMEO8O
         Wbyg==
X-Forwarded-Encrypted: i=1; AL+hErGXj0TCkRd8k4R11riDZLf9uk4t3KKOtziI3SdxkEDKoIYN5v9YJw292k8/99Egs1s9EfB79C0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZPvvYgPo0i+jUSOx4d0N6enJMk8846IQMQRY1VPuqecWGpcxj
	IJo1WYo9rmqGWtLH3LZMnP1n36v9TFwQ66grKS6+ficcuzoPJJJPTSPs
X-Gm-Gg: AZFdTZdCXXlRGKym8mjBYKAxC/spqRt54UxX8XoGFu2DONwTiZwWZrP0FENTH/6qD+v
	6Pj3T7rrxpYlKpbQv2CZiUZjKPlEemQE4DRCNZ5xX2wHg+yxicWEtiFJ5KjbNpqUvBKq13J5F30
	41omEbLaJVMba0JSp/q1XUuyX6swRPkoTtbs00yyo6BeKe3iGVAB5paUP97DmFwMQFyv2+4RzIv
	rNoy+0hm2jroy/xV11tY0ekct+UiT36T+EkeGrmWgo4gPCxnoYUi4irt++oqsiljFzq6PS1YGyE
	m8xrBdLeZ32jz6lorJIwZErXbMNhabIo+qr12o3Gpt+GFonV1nuylX/qZb0yx9VVYaG3tFCwUBr
	dcvOm7hALvq39ObVQwjM3GlxsWi2zWEx++WTdEW7saXgGsyjHbo3udSOXzDEYro1SPJZ/njCFg5
	HYGV8MMB9EBvtg2p5Pgk3NjJI4CFHOZPxqJCg3MG4nHKXhxJ25rwejTAuMHM2EtJKmQ7wUc6kZO
	RG9z/B/MZk0ajipgyJDh79Tk9HLEk+Iu58B0707ilO97ynDCOTSwT1YuwGiVQX3Nk7RAeLRSO0N
	ZuzcBUkj2t6hXYvFsWopjnWbSHdwO8zsWZ/UcbQZfkT8C5EJ
X-Received: by 2002:a05:690c:e687:20b0:8b4:f326:c4ba with SMTP id 00721157ae682-8b7d86ae108mr20049797b3.9.1797617017227;
        Fri, 18 Dec 2026 10:03:37 -0800 (PST)
Received: from localhost ([2a03:2880:ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm76373486d6.11.2026.12.18.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:36 -0800 (PST)
Date: Fri, 18 Dec 2026 10:03:35 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>

On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> vsock network namespaces let a host put each VM in a namespace of its
> own. A guest has no equivalent yet. It has a single G2H device that
> cannot be assigned to a network namespace.
> 
> This series lets a guest move that device into a network namespace. A
> new generic netlink family, "vsock", supports the command
> VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> by fd or PID, or else to the namespace the request was sent from. The
> namespace's existing ns_mode then decides who may use it: a "global"
> namespace shares the device with every other global namespace, and a
> "local" namespace keeps the host connection to itself. The device starts
> out in the initial namespace, so until the command is issued global
> namespaces see no change, and local namespaces still cannot use it.
> There is no explicit unassign as assigning the device back to the
> initial namespace is equivalent.
> 
> The command requires CAP_NET_ADMIN in the initial user namespace, so
> that an unprivileged user namespace cannot claim the device.
> 
> Connections that can no longer reach the device after a move are reset,
> so that a namespace which has lost access cannot keep using a socket it
> opened while it still had access. They are reset the same way as when
> the device is removed, so to the old namespace a move looks like an
> unplug. The assignment holds a reference on the namespace, so deleting
> that namespace does not move the device; only another assignment does.
> 
> Because a move looks like an unplug, swept sockets share two known
> issues with unplug and replug: connect() can fail with ECONNRESET and
> leave the socket SS_CONNECTED, and shutdown() and credit updates can
> still be sent once the device is reachable again. These will be
> addressed in a separate series.
> 
> A socket swept while connect() sleeps hits the same connect() vs reset
> race as on unplug, which is fixed separately in net. This series builds
> and applies without it:
> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> 
> Transports opt in through a new netns_assign_allow flag. Only
> virtio-vsock sets it here, because it is the only guest transport
> that I am able to test against.
> 
> Based off of Stefano's original series:
> https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> 
> Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---

[...]

@Stefano, @Michal: do you want to give this version a look or do you
want me to send out v10 with the Sashiko changes?

The only kernel change in v10 will be the tap device net (pick
sock_net() for tx, the device's net for rx).

The rest is other odds and ends in vmtest.sh.

Best,
Bobby
