Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786528;
	b=ANYNDjMK2CMcQCk3IPiowMHAsS1g6Fx12EfVPMv5Axi+YctXGWatZaciJTC6piyk3+cW
	 rvf69gR30dbiBlo0VVEh05S65qGd3pJYJ/QmVpQrM4eJGrtPyYuU7agwdPjumlD4dTHBn
	 nkpSelATh4NPnnG44tYP2QRtm1Bue/DS7U8gWSakT7ya7ybUTxym+bBm0G13C3Odawbl2
	 G3SZnO4KLii2I0/W2RqzJekJ+mW+Vk97kI0n6RpPeLN9RemC6gJBYAh4H6qyJDw+lppnw
	 D5wcp4onzPX9XXgnvbtBOcq92To41N5wyFhClEyw2dfcB55rmXXCE4ac7x8uLq7SBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
	b=ip5onxknL+a0dTyHJcsXVgd8aKMWT0ZZlB75m/RkIJPaGtuRQqbGqZc4564Z+vTTh/Tr
	 h5r4z/nxGnRSRnhveNxuI00MA0JLpaclwK503dgzmGLVsgSw9daxfMOQFAlUNGLwbXvZX
	 F9kqNsXFNma7FCDqx6E/qcdkTbFOVH/JFrfPyOd/m5kyXKDQl9Uu3+WREuCDW7jTF/e40
	 ch7qF5eq/BIcVGK00OqR3bSj8cFADXQRac6qEi5RfubVwrAY2FFOEzGNbcaF/P3VoVz1g
	 nC8ScVkw34sqhjOXvRxUENgtoIXSWe9I11uvESYj+AU5k4tucNe+eCEwA/teI2N0+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB76606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB76606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so949846eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786527; x=1797391327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=q6er04hqJXxIvM6t3fl/1CYyb68UBkBGeVXoJcajDVHx9g/F7WGMFrD4WjMPtV82pt
         Sh2umQHZUD4GrHdwxO5d2LCCAtEOkbxGf9ux/uJa5XnEIz9iGjV9/QsD2V2Yuxs7Db2P
         T2Q+LdpjaAV75xWqrHyAXaIStbsCe1pi7BcVI7U8FZaxXdwUdWYWNJF3t2Z0CruU3zRM
         62EsDz+2e7yap3/WgnVO0mTsd3an4KUkhncEcpxrTXPvCjgJN9wRcee22f/vgK0YzNMa
         3BQ4vpjOWaIIJsIBnlMoOHYbYM+bnfwQFvHl98pJP5yQTNZZxDsSKm3/Bz35FImG57cn
         uUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786527; x=1797391327;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=gmFwkYhsv695o3Zt/ij93PQLWzPG/veWVnzLXAt7l5xLsySUiv1zwN94l+Z+9tGPUU
         cSZgf53MpJLOnv741jQwFLscmhWiIMDntifjegAIkAoaqz+mZC2gHVwF7fQwlwMZ0dke
         LRHiwf554jTKGPYMpya951+dCW21cEmidURx/HC3cyD0jcrcvvFX5I1bGWWE3tJyObDR
         cjda6ESzEge2is6Nu+HJxbSKl1J56cNYkMP4d1Tjy97L34gG0VSL5vtz/M0bb4CAweSz
         ONoZOJZEyEpiNuCAk5rHsZEjm9CNvvyv8PfpmztzLDOrIgekQCO5+ZEjJsH6phO2F2iP
         On4g==
X-Forwarded-Encrypted: i=1; AL+hErEeMFAdxuUmxuS9Dcclm09/cUSJBfZxD/i8Not9Abd/rXRiUDuKRH0CDzqAUQ7NTjUphchXrf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU8k/6nkgkcmiiedR22wvoPFvZGcTJrWdFhfjZM/SshrtxATrY
	0LKk03oEH2s5yDmLMaiX67QEd9wrX+b6qyzJ6DNRojy3ctzlCCyanpZQ0HtBsuVCfQQ=
X-Gm-Gg: AZFdTZcEQ0SOHmybAEffC+tPHgxP6Tjs48591RuW05HcWmjKpu4kqFhwBosCmB5qTUX
	bxXsl8GvRw3U1OiHv/zUICBi0FSewsomlfnYIDYKZwmh88/lJGcySXcXNClW6qROYSx8kILDUTQ
	2sbH79OFJClRGwU0Uo+tH9nTuz5ZC32xSq6HGcUjgIRp4AYldXqtWOIwoDb3rmJYTf7gl/IH552
	QlYdL8UwvxUDZykFhjuLqDy5zgc49Hayn4Jcn61uU8m2MNCg+vkJl5C+iRh94fKXE9ADnVb5IGz
	v3Z304mA/J+k/fSDjXV/PAIGrzqgZ5uwKiCBVSaalA6BBGVV966WkHxMaVczcxMsPldO1BGFz7i
	coTqmXdqfWL+IIRnXRfGQY6D5Mk9CWoXLB+zWdxLelb5/NBLMOq6EtlTb58OGbhd7JKi54gyEi9
	v6WNiV9ERlIOdjWawg53SHul7CmAPojQPVqNX7PrpZW0NgxijME4vDsVdxx/E0L5OKDdCyKJA/4
	tXhY1Vnp05RtnraRUUblaVtjxw9OEir3csN+dfHKRgfC2NuO6toXGIu4ktJeQaxhcUf29KByI8y
	E3TGa6tgY6B2hBLN5AvIsjj/A76WbMozh99fVHM006Eu8X6KYHa3Tl2a70RzDXpkBVK3aPF5z1o
	8CbltCU0eZO7GLefYBXRwR/XNdDxh1554ORZDWpGmtQBPzMhp
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr1284465eec.0.1796786527603;
        Tue, 08 Dec 2026 19:22:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
References: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/zcrx: check the DMA address alignment of
 large rx buffers
Message-Id: <179678652608.15559.2115083885193596464.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:06 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 00:51:57 +0000, Hang Zhengyang wrote:
> With rx_buf_len set, io_area_max_shift() checks that every DMA segment
> of the area is a multiple of the buffer size, but not that it starts
> aligned to it. io_populate_area_dma() cuts niovs from the segment
> start, so they all inherit the misalignment. For example, without an
> IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
> segment. It is accepted with an rx_buf_len of 128K, and its niovs are
> only 64K aligned. A dma-buf can have the same layout.
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: check the DMA address alignment of large rx buffers
      commit: 75f65139881db1995dff3c25c5802b1d9b5e3cd6

Best regards,
-- 
Jens Axboe



