Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135586;
	b=pYt4EySl7a5UTl696ZLrIpUdfQTkVNrHGA2eB4Xr2K81gXuV5BVk7hSTjBSa/DptS587
	 9j+X9dI5ZHGvRF0rbrSctO+HkOL3e/+1MIEu9etV6no0Pjot7znOycWLaG/o1Qi85zEX4
	 gQdN2gTazVfxpAMokHXxdd5X2qgk06zlnhhFo1zbRH7KEsCOy5+3Cw3v+zE+UXoNp7Wtc
	 0ZQIq5Tkfwj9HiZj3kwzab/M1yA1hc/5mi+4Fe7Ti6hzsORUtgXySvQ+j7DA2cKhJUnu5
	 +Ika5BPapnkqM35rKLy2e/UXmEs5UTeK8Br8AJMcTpkVzK44iOVazk4IOVng1fG+pAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IhLvXTKsx1Y4ireDl09EupnV+h5onqnVVhoGZnF0oSE=;
	b=Td0Xnlz9Mc0JLNvRA0YWyoXUq3BHOx4Hvc21sJvKt0A7fMTgygqBLmTQ1qe5MGfVlBwc
	 Pz8pUcLieOBdoMbcMot098o1lWl9ud3FzfLSPSaFOaE1ro8y6BVv2JjKZrK94jeoiVgDY
	 qZx509GuGP//NyRn8JYyi6Xet1JvvYoo8d7tdLgTpkMIwciFrmOzen+MJ80maNclVCi1Z
	 IlKzZXnnqVpsMmT2XYcehm/A/KSwP7ZvKOUTRS8AFKwkBtUoJugpZQm9MZsYXB5inWJOf
	 C4ZGtN11tKbRHByMFo3tpFQwlY/nwkgddPgP4VUhEDwiC3KrHmKJ8Z0X454DUYxFuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="QeWl+/oA";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WajtwlDr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5294A606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5294A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeWl+/oA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WajtwlDr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796135585;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IhLvXTKsx1Y4ireDl09EupnV+h5onqnVVhoGZnF0oSE=;
	b=QeWl+/oAmPgrow4OtxvLwDqeHyx97jhCxO9HjWpNEt2FB0hz9y+p0M0+wMJaAJoR/yQxVa
	H9Y6EtNMQx2EKaloiRMwaZlAcdUu7yiOMQIj2+JahftFtax31QRwJ973bWQHEPHC3UsXQC
	o7Hb6niBV8tzlDab4pGyiOQolfrBOtc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-UohDL_HSOBiHHa_Ka-BmaQ-1; Tue, 1 Dec 2026 14:33:02 +0000
X-MC-Unique: UohDL_HSOBiHHa_Ka-BmaQ-1
X-Mimecast-MFC-AGG-ID: UohDL_HSOBiHHa_Ka-BmaQ_1796135581
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a17741243eso29619595e9.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 06:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796135581; x=1796740381; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhLvXTKsx1Y4ireDl09EupnV+h5onqnVVhoGZnF0oSE=;
        b=WajtwlDrMAcYDDOPRfIFM3B6ic3yhzo2N0GdtOes/CyzbcA7asnBc+SDO6WrDjQqn+
         wmXHOPNJlZbzbB8OqGfdmUILnER45ZrylWV1M6jgHXTPpa/mT0v6ZaA7VEsV3Qa1wzFz
         JlQQ0nors+/4jAE95OPKvtaasTFs8LvxwHzLAIoS5Tm0+zveo3QPQIpCk4c29j8WH6ff
         anLJG7tHGrGOwQ/K2B+Ovs2SwYZYelM8N07VALfYCaoe1sXHt+CPLuxECFz2BXB5CI5n
         tB1ptLCL13dnrks3ebKAUcQIKnFD3tXYR7OFxze4Oo6/mwp0IzzRHVCmSCwJHoKa3EU+
         BonA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135581; x=1796740381;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhLvXTKsx1Y4ireDl09EupnV+h5onqnVVhoGZnF0oSE=;
        b=sZoN3vyB8ehWigvNEwhUiTvCCG6ZVX5SFMB36JXrzg9gc0reOk51wLcBeaEMJKgOPi
         qrAlH11SLGAjXt8hJikS0yQvRaLz1CsdwKx5RpToUCgmXVOZEGGwFHdB0wQUd2JUwV+9
         GhnXnWQorOHAzUsLkCVcsZS9f6t6LtmdcLIizST5+v4lVkOiXmLN0jMBRR+j3pRSB/hf
         WsvpWxbFZJC+Bh4sJ5JBCEuO2ir9VBtt92xNlI2XxTsr4KAK+jGenISijcSZaaHtP7bc
         t0CKAQrvC9YRk3RdOURdLjLsauCk8kAha+zbWMlzNawnf72GHdMqTik74K2+eq3tLNDN
         Q1fA==
X-Forwarded-Encrypted: i=1; AL+hErFSaQXmpv1JdD+wAnJEP1nIduOGdXLptv49GCl16JQt0cWO0/SSLyhZPQm/ZX8QqOSLmIsvp/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZAe0XUvIlg02FJzgseg8RfTFvCMOfe0MUujovJs+HuHDnVJLS
	Xu4yRBIq5WaF/G1zHiu+79rmuXnx9m7FFd3/0aDf3NMra0cbIQWPTIVYBKRMO+nX/RCFHAUs5Zj
	NNwjjivI+RdNO/q9mTi4fxPGDxFktj//DJbI2F65z+RkI1XaIcH01QoToQA==
X-Gm-Gg: AZFdTZeRjaQurRQUSfvhvI3epTYQEH8Axr1i/tKUm69Lc3ySIk4qjM/kx4XmzGG3mg1
	kbEWC+vpiUTRvoF8Muku2t2dCAIthjYHP6QKjzFEtZ2BKXljfY8a1js/ed7yHrmH5eUJf7TuI57
	5Ukf7asx1txL4iM2qbIMHl74C2xGBDLKnV1m2+DSmxX5GdKFhf7WPnhllYJfoUmFrl/7UEXxrbk
	z1Ea0/y5QjH8mlNytYnqgYm/UXNQ2Uu/ACoVLzoKqCYSqa3QPReMfEgiyhnwntkq9G+C8HzdRXB
	R6JJMgTVgUq7/pKYy7KNBwlWWbD3VkbemL3w9KlyLFUIY3LuYkGE6wOgRG/T89t49M/S9uWu5c2
	G9dKPKCYP1Bz0HdINGHkdSj2u3mvL7Rg8SLa3IcSiki5Q2EWFp4ZUYgpofV75Vp5PyWX5EescQa
	LNlRKGqt5sqnkkbg==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr697286985e9.7.1796135581367;
        Tue, 01 Dec 2026 06:33:01 -0800 (PST)
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr697286215e9.7.1796135580767;
        Tue, 01 Dec 2026 06:33:00 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm70894724f8f.50.2026.12.01.06.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:32:59 -0800 (PST)
Date: Tue, 1 Dec 2026 15:32:55 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Ren Wei <weir@nebusec.ai>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	arseny.krasnov@kaspersky.com, vega@nebusec.ai, caoruide123@gmail.com
Subject: Re: [PATCH net 1/2] vsock: preserve receive timeout across partial
 reads
Message-ID: <aw6_gV9bFE3yO_EQ@sgarzare-redhat>
References: <cover.1795587333.git.caoruide123@gmail.com>
 <e8c2a7015710acbd5fb1832fd03659414465a399.1795587333.git.caoruide123@gmail.com>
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
In-Reply-To: <e8c2a7015710acbd5fb1832fd03659414465a399.1795587333.git.caoruide123@gmail.com>

On Fri, Nov 27, 2026 at 01:19:13PM +0800, Ren Wei wrote:
> From: Ruide Cao <caoruide123@gmail.com>
> 
> __vsock_stream_recvmsg() passes its receive timeout by value to
> vsock_connectible_wait_data(). schedule_timeout() therefore updates only
> the helper's local copy. After a partial dequeue, the stream receive loop
> calls the helper again with the original timeout, allowing a peer to
> restart SO_RCVTIMEO with periodic short writes.
> 
> This was found with LLM assistance on the Vega platform and reproduced
> with the platform PoC in QEMU as an unprivileged user on
> VMADDR_CID_LOCAL. recv(MSG_WAITALL, 6) with SO_RCVTIMEO=1s returned 6
> bytes after ~4.8s while the peer sent one byte every 0.8s:
> 
>     client: recv(MSG_WAITALL, 6) returned 6 after 4.816 s (timeout=1 s)
>     RESULT: bug observed. Finite SO_RCVTIMEO did not cap total wait time.
> 
> Pass the timeout by reference so the remaining time is retained across
> partial reads. This makes the receive wait budget cumulative without
> changing the existing blocking behavior. The seqpacket call site is
> updated the same way; it only waits once, so the change is mechanical.
> 
> Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Ruide Cao <caoruide123@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  net/vmw_vsock/af_vsock.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

LGTM, thanks!

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

