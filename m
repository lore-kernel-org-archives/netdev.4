Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665963;
	b=HHrJUzk9MP0f9Ql6o4gzpBbC2F5Pn3ueZaOXmpIVPoXzS7viyuYus1McrbQa8dE/AtRn
	 GTvqlMMmpWSC8hj6kcO5EMEwNkTsIowCopE77921kDKVQl5JKwZNdrw1J8epf6rqQRnVI
	 NBt4G1tW5P0sonRcK2c2KGRtDl3CTSxHlS3BjQG/7wDRKnjSc/X7Xu4shgkGcshyS+stH
	 3M2PdE5mKGHk7D/1RSTNxu5sRSkf03LrqxBEq6S9kLrgfgg//c2SRhy0Gz35KyawHEpEn
	 lCEvk6GQmQ54GBUfSBKOm/FFC+zC1cbfru7uVEzmeywBxTvz3PxnoWdRBRKHC2boRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665963;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=aS0fe/0cCSrnteNS3pGBL47SOa+Q+cHpBBSu15RwW0RDuiRVfD1bWr3htBCHRcRaKBUy
	 q2dV5XY+sX7Za3YNuQKX1J1b9+AeLU9GZhdcPOJwgjB5ph6WhYk10sGbBnIGgvhp/tJIj
	 odz5xR8rvGjUFEC4BY6OfzdyAIuk/TcLrK1uUgXOkB8DCZ/K64qk0KbF3rk9scbX/jkYo
	 Jhb4gUi2x0772UoBt35kzDYXk6elUPtJ1j7XivWm5Wc/9imPecs6TGw5AU7pekuhGLbpA
	 nobaZwxUTnncu8y/OWGgGICbOSJyyiUL4DYm5T8TfXx9FH96udJCXbW+AWGV/VJGAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09157606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09157606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798665962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=MvFrTLPJtAu6JfMacDWM1DwALLbXYg+OyXG3yUHpesdHXHVS8vgD7DUgLsnV0ek6FzMOf5
	WEtus4/GeYDvAs4TeMHMh6Na2A2ENQgZu6KROISwgOnSs/5cQXvNhOgvLxt1REttcx6kxy
	RDyxevIo2cBTlc7jKJStwrdUeJQAczk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-410-dblhoAZJNJWPszEeXMzS0A-1; Wed, 30 Dec 2026 21:26:00 +0000
X-MC-Unique: dblhoAZJNJWPszEeXMzS0A-1
X-Mimecast-MFC-AGG-ID: dblhoAZJNJWPszEeXMzS0A_1798665959
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f16e3816a2so1514011f8f.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798665959; x=1799270759; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=dZ5QmMI0B64BRLjwGXQHxExkpM/RXSaoVVketJ21OdKVcRRl+ifioeBlDqGj26NeMw
         UGxsEWXUxj0VhnXWIM7MTSaFIQRBuzuTKGZLU4Zy4VvWzlHlkr+RmIKqBSZpAAIQfAD8
         0VQwI1MEHYboB3TEpyyVd7ustooiio+L5QdhWfOc/UkLE7RGvxOwu6dNpLKq8eGvSUrr
         fiCsqf9kIsCpfOSzmtKAJwDIrh5e5VHiEhsnZkJCor7rV1irb4XhYL5uyS9xwnEWRjlq
         C34+Y2KVoGJPYn1wZp/e8G/NCHQADdHaShFAbql5y1TXK5P2YS7hTUyKw29pbnPHYDj9
         SleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665959; x=1799270759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=BuMgKUg9Kzzkq6/FW4F03bFbC/qc1OQSjvFlOnpoAjubdWJJLynMZxdCVvtay4GORI
         IM7YWnSgxcQKyM5jl0totsqzYdwcyC4bKE0rVG4mC0ZOyjVWbu5TuT9c3j4dwL4P888s
         AF/h5/tm7MuSLj02aUr/tMIQrfqtWWI8QDqdUR9nqOPWqAveMOUbRfm2oH+j3XDHTz5S
         AP0+E6Lr0ZvMYNhbg+4aGe8a0b9U877RLS/Q5SeVbaci4b1KKmyxCi2LXZYoEaCsslvv
         /+bFPQrA2W0bqaaKyYb+nbONpvg5Nmr9x/NB6b3qvSyRAFcaRHHiYTz36+J3jCSxeyyj
         bO2g==
X-Forwarded-Encrypted: i=1; AL+hErEYATJM+Qq00FQog2mozi5DCeRPgdUQN2q3vNDVoGPsIhxRISdr7Lu53Sm+ZtYqKo39E+jswtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Bm9+NUiwa32FPapv6u17+WDl15DwSEkcgxDlx2IZaERe1jr0
	ZjdK+jzHOkeTRjnDn6cSiONffC+xmKzChQK7S31YbL9p7ONTFdGon5NREhKk3TTK7xRmiZAoId/
	PsBLFPYsct/wpW/ay+CvkWg4cxAGUIT8rlNiLaL5C7m2ACu3XrZmYIiLlHg==
X-Gm-Gg: AZFdTZfAHwtwTiUeKI6PVqFqEihV+XfIqYWTrVj8s745RxciqfTr/VqDJhAOieOJ7G0
	edy/YCenTYP40mzGGVJigRbkbbh/OPrpf/CHG4XF5bcar9dTTxxwFpA5mA4X1Ej9S4AEJ9YjUzv
	/Sz4gQDK4hLo0J+vKzK3pS06siwsygG99LPKKcITzhQCGuYLb1sfJYWTADnjB+PZiDooTfs8Lar
	+pBNZhV8y+1+iXqYI9VFQpPxqzJK++ZHqWL1LbQvgrhDPTb7BxnoX3DoGW+rwJHsyKZnjJohI/P
	w+5AsKpkL2QwuYWc5U9u/XGPkii5gDX8EVLpW6U7Bxmvw9/VtOFP2aTOG61LsB7m8l4D3WtXsMc
	3P+YZJp07OJP15NCoGA/JTWtZJplLM0sev1r4ShuMUBoEEIpYAJGN
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169877f8f.11.1798665958588;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169863f8f.11.1798665958083;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7425067f8f.57.2026.12.30.13.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:25:56 -0800 (PST)
Date: Wed, 30 Dec 2026 16:25:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230162519-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks, let me check what happened here.
