Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297828;
	b=3BIo9/DL1EaHX6+wrQqCmO9MO++tx8ssX3WagJ46jafRIIs46KfbjWnuiNMT35tookwv
	 FomkVvMdMEgwoG64FU2nHEdChoc+zRyTkekWl4f7IiaMrUsmzKeOIMCqwIcTurKefMmOw
	 tOKD5yMyd8Cw8gjbNHbJFSOV3bB4OzR7PYRUitUBHaQ8qWkKCpNPozb1931O8Yvs51GV4
	 iarkNf6dH3y4iZd6uFpvmQlimNpu6dNw0RaRd9ieaacIvq73ysttQ44dq5czCpxj1Yzx+
	 wi/RfWZ9Fg+A7bzFvF/r5oBtjGQ2ucqzYxNKttMoa9Tmi8x1tzdnQOzXIDkWH4l3w+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297828;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=iyoGvWWaGvxp7eO2ufyrVdIKEJXqRyj49XPPCa9vlWY0qGL7n9zF8FUwvWHPVAlm5ifL
	 hG3hm00H42KJctcUFE8xVCTG/7D8/2StZcm8v1b/s/9lzJtDthF1LkF8nJzIZZgLXM3Wd
	 rXgkHj+OLZxfdbDnByc5+/6iSW4TCXmH9KZPiIqMRUbAF9OpNEdGCdlxYLwD75jbY4lEL
	 0bwdI6T79Zd5FogOVY1rPwTIoqkl9W6zl2lnIvpS2UzImX0UBiJ+RBgipNj7/tkPjTJM+
	 zYdKlS40Pn/AV0zonTrG8kEErqBWDtDqCHFcL3K9eoorrn698ziOYmL0opxMudEqWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB8606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AB8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=RTh08kddMvRlvhX31hsUvy4WlwNxGzwZR8s6u71+KDJU2uY0dk8ONdVXoFIJEj5U9oOwnM
	7ScP9T/Q2Yr6RfrfCBOvebFcZ4QMafZz2lYvFEuIvOFVd/hJJuD9eBXQKhOD7mLKuGxVeJ
	COQgVj1yNGO2wOiHksiflmBjdEnvfFA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-584-2Yg4-53KMbeJD7LldCATAQ-1; Thu, 3 Dec 2026 11:37:05 +0000
X-MC-Unique: 2Yg4-53KMbeJD7LldCATAQ-1
X-Mimecast-MFC-AGG-ID: 2Yg4-53KMbeJD7LldCATAQ_1796297824
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso110003925e9.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297824; x=1796902624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=SZHW0gMFSgw7TrjR/jbUALryKGNFuLcH1gafVqChzsRoS032GTr6qaTzlLkbhSQQDZ
         5Ed7m1lYWd6EzrMo2kQcoA2od3+45vhsA2OeyfYjl6wFknv6w1OLbMhRvjuI4xrmNfSD
         wrkl/U7/JZvH4jbO3h6BQ9Yq8ueHNR+rb42BLOAFiORf0ckUdJweY//rFbNYxjBa0Mtd
         aggt5oCz21RrraUxz4Vu1s7qFk0CjW9jMfN0ndjb7v8dgx5CFKr/xefbR5xFcVOXflCc
         K5yypjwxcEj3A4ACqceMPBK4AgzZEbyWHQQVEzVAvVNmsHq7OUbAmgZ6FIxXZ0vvfc1j
         OQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297824; x=1796902624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=bDYTC3whIb0qjzeMJl4DVxUT5j7QtNXUBI5EwjRUILZfa/PswYoCxAk/759IFcbl+j
         N8A1SdvQB4Z8sfwf0jjbzILL3AuW0PIJ0x/KSWcJmEjtv2ssl/7uAbFQDV2ZROjYqYMT
         WPr0xShzzydAiJ5o1QVNW5AAO5Y5I7mjdD/9GaTaHEobx0NX0n0241Glbt4X9tU+VeYT
         CKO3eTvaWof4rkC6zT2v+1hB8bi2zpqGexpkU0nymrow7CAB/f7M4prAeHHNerrHlYlX
         1gBJcUIN58hSNaNiCgPl5BgJJIdXiN2HKFqwCq7rKi99D3ztrWjqUsK3bFIjaqKgQATX
         4mVA==
X-Forwarded-Encrypted: i=1; AL+hErF63JE28F/2eM9wzNJbUdT5uwNKVs2xmngKA9kVo3RneVGdi4mixUNccxqRNB36/dvkK4/aFVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t2Cf3mxvCSxA7v+OJ3JnkQo1Z+b/d9pu50Gd2iTLHtqFmaENj
	L8Ok52ht+xUlb5Ws8uebxQnTweWHA+7U967y8y3J47WVGGMvGzC2iC9kG8pg5DPjmv9wTihJEjc
	cN0SipDX7PcNVEBGZd/u58JMVm1nb7sQSKjSehfUGFv19EnC/sbhfAOvn2Q==
X-Gm-Gg: AZFdTZcix6Igi+hZ495GZfoOHJdHSGMSyAcRvJa8XAkARBxNU3pd7vqMGuPMwQ+pova
	jk+YENagns7XNjYD/LgBF3pMppVWqNCDvQybUqchajjRcurhi0AVqKirMZu1Uz2fkkEmrjr0AkQ
	AWguvGfo3DinSyPWSoHJSHkRQR0GMKLi0tE3iAIHgJsulfFIV2dGQxS7TO4BaGB7aAGVUUt3/AS
	MjMs8cigwGNgOYavWzxMBg8uIMvkqXAe8Zius5MtA++ig1wSuPV2hWP1jmkHb09mlLj+onjh5xo
	ulqtetVY8V4zSJSaZ/k1lQatTeQn8LUzRZyDUvxGfzb9TepIEXKAXLqHPewMab98BPiqoDI49TS
	C8RdpMrptZDWIQDuV5kVbCQ1ABeRe8S1iabcPY66BgQ==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859510f8f.23.1796297824049;
        Thu, 03 Dec 2026 03:37:04 -0800 (PST)
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859464f8f.23.1796297823555;
        Thu, 03 Dec 2026 03:37:03 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm49534321f8f.12.2026.12.03.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:37:02 -0800 (PST)
Date: Thu, 3 Dec 2026 06:37:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: fadouse@pm.me, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203063642-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
 <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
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
In-Reply-To: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>

On Thu, Dec 03, 2026 at 12:59:58AM -0800, Dongli Zhang wrote:
> > vhost: reject used ring batches larger than the ring
> > 
> > 
> > is in stable now, and seems to be the most comprehensive way to address
> > this class of issues.
> > 
> You meant mainline tree instead of stable?
> 
> Thank you very much!
> 
> Dongli Zhang

No, I mean stable.

-- 
MST
