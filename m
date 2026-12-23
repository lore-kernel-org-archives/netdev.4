Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062987;
	b=SzWnO4r8Eev9T74eLHykPicBeq1hR4H/zWPNcYSi5B/97YMyYdhZX/yHcrclsy54s+Ln
	 ltjXxWvmMUbZjXP8eDrIQG3shDmqE9HXxvNwAYzlQ0yEent2BTvCzixDPgZG6a/XoXvTH
	 KOspgyaNrflS/q7bNRtedqxVAHObegRJcLzpnrE49R1csgYRAU1vU2TJ0WYb+u3DfF1pK
	 RZ3Cc7u03K4mV9I8bZHJqVx3pTiReUEZnODDbZPp+opC2eWG3LelJYHivMj1wVfS5k5g3
	 mszU9ZV9m1Te3bO0lr/bKobiBVssgrQZdqXfAqJ3cukQDQYV7944FxdXhC53OUVbbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
	b=mn9hjEr+s9GARxFElsF8nHj3u+yqfsKeCKVnFcSzJZu0XDAGktCY4h7N1zV6eCxGYJ01
	 EeSFRofiVVymFaCjq8JKjEm/1VWBIfMBM1+JLMEco/IwR1Ra6cnsuKj0ZXfL0gHqRo9MW
	 eHlLceAK8VIDaUY3oO3f1viggworA8tHoQo0NP+bUXj6n0WfnXh+5sBBsSoRN+7+Kbm2D
	 tUbbxudbO24qwSEAn1Lzadm58SLpqCUCT4MmZjYl5dj985KpDZcLwChzHQfyk0jhUP2HK
	 Ts3Hn2cvhTW2+nCt+2bWVXvMRA30YkyqiYxLphnP7yRn21DW3lrjNv61+mzcMbaSBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/g23oaG";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12E5606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 21:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/g23oaG
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55eba406428so25325131cf.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798062986; x=1798667786; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=q/g23oaGFgJkQFNEBjTHV1DB34vpRAds/DjP3sj4u5AIIhFZX/qNWY5rS/vgkCzfE7
         ZxyXcdFB+7SFdet+xDfgPE6UkKoeQ9z0MG0IephepRxEpFvRcZnCfmDu3phPOyjedCvh
         w/jTRglW3kyQUuuebl1zCl8FoDimHWkKUK13HGHr2vzWRV0veMQjZUcxkBnXyZi1azeU
         7VOKpC0QOw9jeNU36JN/p4hyi/nLO+qWjqRZUqS6zxsCMUe0jwOGarp5RYZX3/AuVGq6
         gWivuPmAE/GzGBvZwDDcX95ZPQ6ONmOthTTZ1VSjGSJeispOlZ27wz8QDmceVbnxEUIC
         IS/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062986; x=1798667786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=XzvC/P/2/kSWC/PsnuOZ835ceujNZq36h+wWhQ/gSXLtFyADifIq4unnaczioN8NV2
         9p+258BhAALRpe0/kCTZnvJLXyMDWIsEcM2qMKot2US0WA5JR70uJpyaJLC32s+wH0/J
         Tp5HiLfzNThQX9I4Hg2QYSXYf85YlHvr1RJkHMiCrN2HC75K2hvkO/ck/VVSu+t3ertY
         5ORZZhqlcQvHXr84iyM++U+L86SLnZwPLVfsv3tTe/Pn8osvcrSlvrhnCwjt88moMrs/
         U6lDUGNWlGsZc8jjDC/1zNMV0qHZ8sfvKZ1bvEmSW7u1nAf2vSbEFejdD/Za44IB8xJz
         RAuw==
X-Forwarded-Encrypted: i=1; AL+hErHZpHMgU2eqTNrndX5Qx0J0HjAoOXW2e3E5QxPBCz7fdQFKT+ZMW6nnozQnHwsw8jQvOt4TPbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxG42YvaMi7VZvYveYGefvM/MDDzobAXjPk+vjuBVdkYgGytso
	teLbOMlFMhAa+FVcDlD3wvcF7zl3RXV6ijiZgxX8s9JF9NJhp1JgfUgW
X-Gm-Gg: AZFdTZcpwRD+mWdElybAXHMBKfiOpeyVZ8faQKGb27wAsBciAZ0Xq9xnO7Zd/xhzvIc
	hwPAjJ6SaJDbtvB647u2AbzYCLa3zCuD9a9HoBAWgPpJD0vjW/tm8gTyMKFSdlsY3mOHcyK+r13
	x4e3Nbg/w+5usrmCdyz3xnqkMdATa9CG2Ng61eKOZ7YkR16ufQBWlfsqaXZsBnzusQl/lUmQmqf
	T2FA7JqaQpK1qBP2MW2tHqN3YfxAuoLeVdI+aTKQDz8+SYQ52ZH5A+pBVzSAw/FJupw1vDlA0Mh
	kUNAAGG6EWbeHDRhKEk4NCiN8jJDFwquSNNUqsrT2Q4u2dlXniPQ0z2/wKrFAK6YArdX/uceHoS
	9JsWozPRADX5rHGyx10fwV/L2rV9w80j+mTg1asmg2Dpa2IjMwFwOsBuV3WetQPjGGzoVfb2NuH
	/EWs+nPumGeqrCQJGY0JgEzNcGyZoJ4pQrIvssMn8MJIfiCXcob9hLM96ntnwWFfTNHbHnEEwx5
	9xj6dl6hLLzODr7mhkvurQFv14PwDcOwG2CQ9oYPGdAlqoZOYGyFr97g0wmMyoKuBqC8dvYVMsb
	gyNvniSF5Y5F2H7Eeov7UTiJMHsoAsOk+biwdWzx/Pd8DaF0
X-Received: by 2002:a05:622a:1794:b0:560:856a:6bd6 with SMTP id d75a77b69052e-5608f4d7fc3mr109157391cf.46.1798062985730;
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Received: from localhost ([2a03:2880:ff:46::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm127942411cf.2.2026.12.23.13.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Date: Wed, 23 Dec 2026 13:56:24 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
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
	Willem de Bruijn <willemb@google.com>,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayxDiGC89y9PwsTo@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
 <ayjsifAxj3psIYX8@sgarzare-osdev>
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
In-Reply-To: <ayjsifAxj3psIYX8@sgarzare-osdev>

On Mon, Dec 21, 2026 at 10:13:47AM +0100, Stefano Garzarella wrote:
> On Fri, Dec 18, 2026 at 02:40:44PM -0800, Bobby Eshleman wrote:
> > On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> > > On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> > > > vsock network namespaces let a host put each VM in a namespace of its
> > > > own. A guest has no equivalent yet. It has a single G2H device that
> > > > cannot be assigned to a network namespace.
> > > >
> > > > This series lets a guest move that device into a network namespace. A
> > > > new generic netlink family, "vsock", supports the command
> > > > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> > > > by fd or PID, or else to the namespace the request was sent from. The
> > > > namespace's existing ns_mode then decides who may use it: a "global"
> > > > namespace shares the device with every other global namespace, and a
> > > > "local" namespace keeps the host connection to itself. The device starts
> > > > out in the initial namespace, so until the command is issued global
> > > > namespaces see no change, and local namespaces still cannot use it.
> > > > There is no explicit unassign as assigning the device back to the
> > > > initial namespace is equivalent.
> > > >
> > > > The command requires CAP_NET_ADMIN in the initial user namespace, so
> > > > that an unprivileged user namespace cannot claim the device.
> > > >
> > > > Connections that can no longer reach the device after a move are reset,
> > > > so that a namespace which has lost access cannot keep using a socket it
> > > > opened while it still had access. They are reset the same way as when
> > > > the device is removed, so to the old namespace a move looks like an
> > > > unplug. The assignment holds a reference on the namespace, so deleting
> > > > that namespace does not move the device; only another assignment does.
> > > >
> > > > Because a move looks like an unplug, swept sockets share two known
> > > > issues with unplug and replug: connect() can fail with ECONNRESET and
> > > > leave the socket SS_CONNECTED, and shutdown() and credit updates can
> > > > still be sent once the device is reachable again. These will be
> > > > addressed in a separate series.
> > > >
> > > > A socket swept while connect() sleeps hits the same connect() vs reset
> > > > race as on unplug, which is fixed separately in net. This series builds
> > > > and applies without it:
> > > > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> > > >
> > > > Transports opt in through a new netns_assign_allow flag. Only
> > > > virtio-vsock sets it here, because it is the only guest transport
> > > > that I am able to test against.
> > > >
> > > > Based off of Stefano's original series:
> > > > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> > > >
> > > > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > > > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > > > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > > > ---
> > > 
> > > [...]
> > > 
> > > @Stefano, @Michal: do you want to give this version a look or do you
> > > want me to send out v10 with the Sashiko changes?
> 
> Really up to you. I'm off this week, but I'll try to provide some feedbacks
> if I can. That said, it's top priority for me next week to review this or
> v10.

Sounds like a plan. Looks like it'll be this one since I missed the
window.

I'll be off next week, so talk to you after the new year!

Happy holidays!

-Bobby
