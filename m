Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986726;
	b=jDOj6EOopnclywI1BlKVe8IEVnLD+0U9RpCeVzbZlEe/cNbcqFxfYdl+Nus3EfTs6c0J
	 lGyBeVo4FuHqWtgr9iDHAfP0GlxktLlsukVXp9UNkU92Y1+ClSWcBcWL6R2Y7pOGh3hFh
	 kSaHs3qo90C/BC6TSYdZH7RcJU1KTQgBXP7zizZpKshMLx3dfcao06tPXaTKoSTFtWDfA
	 1AayFQHDGSZY0M+OMY8y1wqsWG8ltL2rK+9P1nC0GQskIPlKl2WDbDbdp3TMF6uXe3ZnI
	 ugtjnmsY3OnXAZoms1e0geMJ7vlpKBWLZKKUTKZmC3CSItp1EmYQY03xkkIuuH//mig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=jC3WqRSLjueW8M9aTeKTXUkAheNrC2l/l3yAPH2msrAZk8kPPwrWIwAVcTbtfh4oEmmC
	 FVhRy7vHXnpWqMURCuVVCM/09fvzjmk16/zUdwKKOWzRx3qa5etcagOGAFwtL8O/uRij5
	 NpQWGWU+uf+SUBJ+oH/XAR2hxW2O5BttbVROH6Dx3cIptDKP8PLgr6tCybhn/uyYVFBjs
	 5/97VEsTg/2XsvHwBOSXv0u9WL/0Hd+AOJuVuEImFDQFJchTttW5Rx2/M3uZhyvI5wh/+
	 vfffyeUn3vsXq1a0fDninBUDNZyAT9YDm2w3IogWxq747BFBzUOFkUjO7gJdymGT1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRb8ALqL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A42F606A336
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A42F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RRb8ALqL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=n5OaEUyg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=RRb8ALqLLWAR+ZmSrpuqR/tYYlirEDndtqWvUgOfzM5H4jW2XGcF55soAtKBbZcC/iUhky
	OyHk26ZSw1PoFW8C+zgCp37XB/NQD6ry+trfvLl4DAnRE1HVmT42sueWXikiQhWrX1EWWs
	dd1akXYKC9SxZmv93Ua4Kn6WH3i1hXI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-586-jFPOGJs9MQGHusy_IWJ9Xg-1; Fri, 11 Dec 2026 10:58:42 +0000
X-MC-Unique: jFPOGJs9MQGHusy_IWJ9Xg-1
X-Mimecast-MFC-AGG-ID: jFPOGJs9MQGHusy_IWJ9Xg_1796986722
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so3678585e9.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986721; x=1797591521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=n5OaEUygLuqA7BOiANGw02G2QEtY9HamoUSrMzL2evnFqkUeJ3duZFHF3uSeiU2qpA
         Qk/9NqQqXhenyJ1CbAbKK6KQfHm5KADW7ZPydFvBstWrJOr8QVwcwlOoYLjTUR2cwV9q
         oUsmsUR7CUdq1xBwmWjWikLE6IStxp2dUHbIjpDZAA/MjSHYj4oLaK6jDm+JuAV+VU9u
         pr6TcvlLzPG39muveszO1jJxBi3S5fKmG0yCmrl/w38jw/Qhp/6Zdx5MLYRXc91/sCho
         4uc2Obx8685g8RrWrYLUbn2Au6JitbHe2P9LYQ65Xtna5USTk5KG7oooQvlPnmP+hHz3
         vM1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986721; x=1797591521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=kzhNefE0ba6r4gQnuX1tsdmpglSSEAHYhQU9/W8gPfTUbF0BQ5QByu1BLmCNbtEX7V
         9oEaYu4yFVTadYB9Gzu8nGt/nBtC7ElljSywno/Jp6/huwjycaxAQ49NhHlneC3Nc+X3
         8IbLLJoAGiBGDPWdT/7++W3uPWKNcT66944UoHMT1O1vaEwy6anP3d2pT1q54Zm1YtIC
         0+OLVPjsdc6asuQb+9ShSDU2N/2Al7YHV6it3n3cBEuhNcBClrMpfiaUaZBA/G7tkkbX
         CbA+xhtxIc9oYvuL4ZRy+r79A/7vOUQto3iHiGRHwdOInc1lNp1+K3KcJbv55TPn3I1Z
         fkSQ==
X-Forwarded-Encrypted: i=1; AL+hErEzdCmt5pHvtm00nYBnmsWK2UrXa7D5h4DT1HxcJXDJozPCbrgXqTvHGdwwc9G6S7saLLF+CjM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y+zoWkHpc27/gfpPrCW6JK8SbUw0/tldoBHipgttyq6/wzmL1
	GqQAZdqYuS4zDmmlWV8j+nqiRwvqolDekYszBIQRSsDoGjufzt8AroIigJbxMdvRZvONTzg6gum
	MbnMFn4ef7Mze5+Ff8UAZgk7luaC78HEdOlO+t+awklS9Wsq4uSjFmb2nhA==
X-Gm-Gg: AZFdTZfGkgbdvKipSqVwVfmVomCK8rruR9r+7H3d101kzwRhTMhUWMnq51kkXRLDqNu
	B9c13EyfHEg5FigQKKqzhiRogfLzHJmGZ/V2b2HmXYBUuGw/DnHeevx+BD1xD7REo29xjWaIEnG
	2xZ/jk8b00IonQm+nOfCBCrV2zDxXCokrSy/RY4kuSgKAg75yP9Cu1reAUJe+E8dBa2wKdD3JA1
	syp2Y2KTFXHyZ+yCrc7bd9LM5MLEYzbJBr0kPkNV36nPlBMY8+m5JmGBjCd5+9PcZRqVnkDYTYa
	DMG91G88ID2TViZHZndNVfTjXwE+Vjqgnk23CEg7XJM//29dkCB5Stm5m2jiEpIYnMxxv+q6RSt
	1RABpSzEWL2+GveVhEzGOSW728Cd1CF+kectH89pnl6u9ACa64xhmCQ==
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22428115e9.15.1796986721483;
        Fri, 11 Dec 2026 02:58:41 -0800 (PST)
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22427715e9.15.1796986720985;
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm38437615e9.0.2026.12.11.02.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Date: Fri, 11 Dec 2026 11:58:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Bryan Tan <bryan-bt.tan@broadcom.com>, 
	Vishnu Dasa <vishnu.dasa@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Message-ID: <axvXL9RvixeF1Y3Q@sgarzare-redhat>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
 <axLn6cRuGGSMBisR@devvm29614.prn0.facebook.com>
 <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>

On Fri, Dec 04, 2026 at 08:06:19PM +0100, Michal Luczaj wrote:
>On 12/4/26 17:18, Bobby Eshleman wrote:
>> On Thu, Dec 03, 2026 at 05:32:16PM +0100, Michal Luczaj wrote:
>>> Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
>>> vsock_transport structure"), which constified the only vsock transport of
>>> its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
>>> add multi-transports support").
>>>
>>> virtio_transport structs are immutable, move them to RO memory. No
>>> functional change. Value added: less .data, fewer options to take over
>>> function pointers [1].
>>>
>>> File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
>>> Sizes of .text and .bss are unchanged, only movement being few hundred
>>> bytes of the transport structs relocating from .data to .rodata:
>>>
>>>                                       .rodata  .data
>>> vsock.ko                              0        0
>>> vsock_loopback.ko                     +384     -384
>>> vmw_vsock_virtio_transport.ko         +384     -384
>>> vmw_vsock_virtio_transport_common.ko  0        0
>>> vmw_vsock_vmci_transport.ko           +352     -352
>>> hv_sock.ko                            +352     -352
>>> vhost_vsock.ko                        +384     -384
>>>
>>> [1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable
>>
>> Thanks for following up on this. All LGTM. Sorry for letting it slip
>> through the cracks in my series.
>
>Great, I'll wait for your series to land and adapt this accordingly.

+1 in thanking you on this ;-)

Stefano
