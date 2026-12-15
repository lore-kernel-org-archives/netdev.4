Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351787;
	b=J+andICeFLWteQOfSkfffB5n5vXLMHi3jFrDzXG7JrS3vVau2iA2k7zZlRnldIdFRSwC
	 j8E0PaUZgOSAO6+xK09hrNIoH8mn3SuoxZ6GFdGY/u9JDv/smwAhzxmYd+76R+EKYKqT+
	 GrmgGZxlCsDrtds7xlTo/rm1SUlqHKixVrULYFOnxh5TzzzWaI+IlNtLrcwTQrYEkKvi5
	 msxDb1Y+KzM0H4DdK8dukVZWXBExw0LXwP27+Fi3QOGqrOGpAOIkV8BKNfpAJTw5aKX0G
	 NwYiZgjI5x+Oa96gcdui36tbQRrZXAPp3376Jzl/R2Vc0wJQjuW24C7ZEUUUnd+sRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351787;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=TF74EH0+FJtP5xZrWME45LItbNtu7wtO8HZbHIU+1jLy8wtxLivc7BlR91dxIHEJ2fPM
	 HDtm/RVlOPZfRe12DipmGMRCch9jRNy9UN52zS5T+niYgtUZCs8RMLFsqmk9ECQFdg+mN
	 Cfu18QY/OXtLKk9pwlMas0JYqE0VHfMNmQvaQMw+OAvVMbS3U538Totj7DKrLvgFRLPRv
	 fZXisjspgFjF1AaGzgnqgYuFJEECOcHNnaAbpiD1UryP0jycreOwyjca0SdXNUAIoPrBA
	 XJX4A45jBv3e+4noFMad8c0PAKM4E4GNTBJ4gPZoFGt7TbFlYxBWSyuOZZ504Jn93pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WE/vLqXe";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RlQi3VOO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D3606A339
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WE/vLqXe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RlQi3VOO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797351784;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=WE/vLqXep6/MGUcVmHJZF5z+yRsjvRafcsHv9a7OXlMbpnyLPVqR0esjHMUkKaOXpuXl01
	zsDg+1TKtvwqsGVgx8GxVI8JZVQMzdxdNQPuyneElP7xkZm4yhqQayWIwlz/lMUjzAQ6/F
	kfGJJHq+05fpLPH3BA1zGHr3wXQnvPM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-C6_nMk04NVednqsVyct3ag-1; Tue, 15 Dec 2026 16:23:02 +0000
X-MC-Unique: C6_nMk04NVednqsVyct3ag-1
X-Mimecast-MFC-AGG-ID: C6_nMk04NVednqsVyct3ag_1797351781
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so7270055e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797351781; x=1797956581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=RlQi3VOOvN1l0+yywXLDF6uRF9mG8P/H0hQpZ7R1uoP2iATVx1CPZHsQ3PEHq4zHUp
         6q3QT8LOSZzFRXtQhMl1O6p4bfSxCKZ2CrpNJXxjQeisHnprMtW5KaZuiK2abQIlSu57
         3LMcNeRlZsX9wLI1wnO6etgbzbolu3HXpFWsxCCYSJVOWweW2DKBxBcxE98+axLfFPYG
         Wg0oTOywrZrkmClN+pHgli3aSvmpELhn8nflXzuyXh8Z+4sEGoAkSsw4jb9usoC9diug
         XbVMR9FbYDH9OxQEknlZoSgFF2nv8tkyUPIs863zuYV4/x07JjeRi2q3ZZdyNd5s4M0F
         SCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351781; x=1797956581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=W20hqtnlZW/rlYPFIKAh3DZWMOygp8Tk8Vayx9ZVtDPmTrc3nw5iEqE1kXPhf9bA+h
         igd36GtZEPqlkxFAPlPoIxA4vUgNJkmiOzOo0NkgsRuJ893TE459HhXvk7WVl7mK/tka
         kt4RNNPSPTn6C+asXAeMC0wERbScmoPuid2KWvVw5Q+OYHk9zLas2rVH7CxeyIHdX9RF
         Vxqdo6j4O0Gh+T8J3M73fNCLvGoBlF4tHfxph/N/nk7RCPxXA/i/xXL8ullkHJSEx/fN
         sIimA0183GKKVn22l3SuY+TiN6OCdQD/Mcyc6sVy7Ywne6JDb5fsFxEl0e0Kt8rqlkxO
         u5mg==
X-Forwarded-Encrypted: i=1; AL+hErFEYEfsVh35SXN1aOL1TrdN54xKSd2jAQY7MIFr/x8WkqblymkkQRsd++/h4VIaQjmX2yuLYxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7r9x+z0b7cS2ja4aLNUQdNz0pdQk5h+g/P3nyymcClz3p5j1X
	SwoEtPhruulzhAc4huDp3DURkP057I9HfYuq68bxKLDo73fk3yezF+nxOhlsMjzWdJ0h+qSSk7J
	44ywQOnSk0pyhLf72gHXuzEiO1zvSYD3oputLtOzioovssaQ4EgTVoag8oQ==
X-Gm-Gg: AZFdTZfkSiLYYFXJpV4n6joPTIZ5bmj8nnU97dn5FZrMAPUe/aKrgYBFzb+8/QHCSqD
	fNH0EoubCmuuzetxFafWCgUWEt6lYfnFJRdVyx+pvK/ZlJWOQeE5zjXLrNV7LH+LKl0ZkXTF/AP
	Y91m059VXV6NZu8csbicXf9WE2KQhei+6IK4c5wsQBpPr57nSIUF/ouPLxYQvDcei9v/DEDFsW0
	ylQXVKEtgQ84X694KCtQFRLLCk3O8osC7RvmM7FMn6H/yBX6N+E7hVzoR1cHSGBUcm24N1PCjjg
	onqopOeEdX5tCj/iBekIIetIcNmaNbhlSVBdDOX6QCXnQQII5r9iikXTekzwa6uiJZHl57Tpihg
	AXZ9G+IiJVq7tq73AvkEIy/ch9hflxdMFnnoiFc4f3FYAAru61ip8RV1loqu79nkL
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51313005e9.22.1797351781289;
        Tue, 15 Dec 2026 08:23:01 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51312395e9.22.1797351780718;
        Tue, 15 Dec 2026 08:23:00 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286deeasm708915e9.3.2026.12.15.08.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:22:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:22:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayFn7OQ7GudPFapx@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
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
In-Reply-To: <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>

On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
>On 12/15/26 03:47, Bobby Eshleman wrote:
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
>Right :)
>https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/

I saw this patch briefly this morning and told myself I'd take a closer 
look at the ML because I thought we'd already fixed it, and in fact...
Thanks for the link :-)

Why haven't we merged it? To send it to net-next?

>
>Note Stefano's R-b. I don't know, but maybe you can carry it here.

Feel free to carry it:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

@Michal but since you sent it first, feel free to resend to net-next if 
Bobby agrees. Or at least we should at a 

Co-developed-by: Michal Luczaj <mhal@rbox.co>

Thanks,
Stefano

>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> ---
>> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> ---
>Something went wrong with ---?
>
>But anyway
>Reviewed-by: Michal Luczaj <mhal@rbox.co>
>
>Thanks
>
>
