Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093679;
	b=UsP1zMfMNpjFMkWCJ+kJXAghQhx+iHXsKcw6DzrHdFibSP6/Mk6vkIPtEU8sPs1jR4c+
	 20NYksV/SPlOZxTAw1ySwCQVOcjzG24quOInGBQhytym3IylAZLcwlb2NKebB0Lvt7IMl
	 xL5xFZXknhamBJNOt/OcN5ftMOn1Ky7w47AG7UyCvKTxE20hMggIhJdBbRVhdAQWSw6SV
	 blla8jafGGbqd0BxB0WAy4Dm5GVUM0iyN078sIsK5+gk1eI7+T4aRposFL/fIf75UVYsL
	 knEW1awdkhbhZBf2PL/zSR1tDwFXEF7e/ZmKlsSUt852+ufKOUNgigr7349YYYXaC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
	b=F0El39JVvV2GHVfUlBlQ3OTRDbathvyhl2KZfhmMMcc+Eg48r0JSVeTqqxFV7QDdfMRg
	 YnigoQVHCGhrBrTPvAc8oe4pn4zxSf86xfFj3nVIbQEuyLVRScfPkBQzHaRztkYMzYWv7
	 G8c9H7exqSu9i0Wc1ign5EyOs6Or1S/hnyFt/oeT2PfcxWoiq8ZU/yUyWnj9vGUCJFhop
	 bOluOxetDPVTZIj5EQGexersc9cfJP2VLf9MjMald8FdzFzF164bQXwHx7/ZKF/+/l0AD
	 HrgoIdhY6iW2ante4wcJdN3P+R9nrcYZNdlVnlAguFMtyyqRUrjpK7FsNh87YhggnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz8fouwn;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F359606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F359606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz8fouwn
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5ae7750ecso1469466e87.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093676; x=1798698476; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=Nz8fouwnCdTlgfXUH5lUVYnFp3KhA6jHp75XsihwMAq/HZweGkeG4G46+3x3JztcoZ
         WEiCxIkZ/u0VCr/Si+kugkAxPI+WnsVC3COSGvX9EWE/ec5kdyJvqPIBtmMj1djGNxI/
         4jKIFCJ4RW48BzjLfADxn4NjogEL4oIjFrek69YdUa/v9Av8BHre/qRkJe3qWrPV4RTI
         iVG+3LAq07epCeVYsA3tmylGV4KourvHEG5jcxASiLnLD0FOz92+RaQEjbLnvrxH2Bnw
         yjQxYD7XR3PVcDUHQi6FEN8rFE9otJl4C2/azqLn+sFL6dTG6W5Z87L6cWzTMqPy3zPQ
         QEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093676; x=1798698476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=Wls7rSjyj8a9GAg9bjVl8Y5KI2ifO68IfVlKVkUfoJTTqTzUIjS5P2byJvluVsMQjZ
         dWou3qDGKzoF/acaxwQOgVMM788QkONoAf5/5o/x+QSfjL/Xt6Hkajo2de4kw95ghbTm
         lpY5RPRdfDdyAPdfjQV/QCmetHU8TFpxx0trma20nXcibvmDxTsUrNSugeP8sAsaae80
         fqUFZWa5U3CO88bJ5vqemIRnPxXfZU+NzbLvroV9WWS+m9Y2nVWtEHZ6txCGWxsOZMM8
         NcoglNMsd3uphH2WtESILFVhVDASL94wY2zWUvNAQptebgGzVnjkmdMJTAQlscMXIHTE
         /gtw==
X-Gm-Message-State: AB4q+uEum8sXJ5tumN3MrQ/BwFFOnAB4HbyxqrCLPb4ojC4DaswvCxai
	pqfUquVaZnaB/7YGiAG6SDl91MmHJJ8k6ZjZS4P9SXgmxBemc1Iqaffe
X-Gm-Gg: AZFdTZdxwRLfmDPNgiQmtIu/94iCaJmSKlY7lThbnngSP6QMvsmnAElPFRbj3O2hbFD
	BIyCcOe/qrMaoZ1EweXELVg7ItoH6gdwUqRr6U47d5ABon4d1Ailn6GuTMsNdAYZTDyxjQJUrCs
	vsTQYRl14JogF1Kp0e4amcHTVGeg/5oawTSW1Jkwfx1iql11gJsX2/hbsPUsaKCWr2nxMqE280o
	YFBQP/x1E6lJEIdpgt/XOXLKb84zNWxkxzC4Y/6Zk11CDRsvoVjLVVXtcqqdjQlQzkZ/etvQV2A
	FnRtRoLgTh0ZMpUi2GVdwhPjb5jzgiG6EkWxkv8EZ77AF2E3IjPm21wrnfKHH6v1taVmRjdEkNV
	rFIjuOHz43atTc+0uFTVhTBpCHdg96nZA/l66OzvnAdaiE8YAQjKtWQCXG+TeI6YW6An9rmko6X
	TyroCfJx5Y1BlbVA3eexJSAcHJoEgbvOGv11qfuv9ayJ95vLqbNyOgfyUyDD+VjzJ8tN4wnfvsz
	KeE6//EaBwoWeXOE2opPZvmpDF6iOt+9RCr7F+l4UCDqQZew1XSmifYamiugcl2jxnV92XMql2U
	ngE0C0CiQ2eqKxjYq7ci9UwX4BNH/wml0lL54w8wVTPc8ohvl7bdv23Gsb4sSVZF+Fj91iNvVgP
	Nb4V6ERVajT1EnKlcru3Ke1otXpJu6XnFpQmvn8ufgCamvHwNfU+s0mYP
X-Received: by 2002:a05:6512:b94:b0:5c5:85b8:2df5 with SMTP id 2adb3069b0e04-5c5a3ae5a9bmr2004815e87.1.1798093676089;
        Wed, 23 Dec 2026 22:27:56 -0800 (PST)
Received: from pc ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c583a91aa7sm2762887e87.0.2026.12.23.22.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:27:54 -0800 (PST)
Date: Thu, 24 Dec 2026 08:27:52 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Quynh Anh <quynhanhhh75@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	eperezma@redhat.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
Message-ID: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>

On 24 Dec 08:42, Quynh Anh wrote:
> hdr->vq_index of a device-stats reply record is not checked against the
> vqs the driver asked statistics for. vq_type() maps every even qid to an
> RX queue and every odd qid to a TX queue without any bound by
> curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> queue slot in the output buffer:
> 
> 	offset += num_cq + num_rx * vi->curr_queue_pairs +
> 		  num_tx * (qid / 2);
> 	...
> 	ctx->data[offset + i] = le64_to_cpu(*v);
> 
> The output buffer is sized from the requested statistics
> (get_sset_count()), so a backend returning a record with a large
> vq_index makes the driver write 64-bit values read back from the reply
> far past the end of the ethtool stats buffer. With all device stat
> classes negotiated and curr_queue_pairs = 2, the first write lands up
> to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> to 0xffff) and the value are fully device-controlled. An unprivileged
> guest user triggers it with "ethtool -S".
> 
> Only accept records for vqs the driver actually requested: 0 ..
> 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> when control-queue statistics were requested. Records for anything else
> end the parse, the same way a malformed record is handled by the
> previous patch.
> 
> Cc: stable@vger.kernel.org
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> ---
>  drivers/net/virtio_net.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index b2bf34a..9692950 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
>  			break;
>  
>  		qid = le16_to_cpu(hdr->vq_index);
> +
> +		/* Ignore records for vqs we did not ask statistics for.
> +		 * vq_type() maps every even qid to an RX queue and every odd
> +		 * qid to a TX queue without any bound by curr_queue_pairs,
> +		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
> +		 * an unvalidated vq_index writes device-controlled values past
> +		 * the end of the output buffer, which is sized from the
> +		 * requested statistics.
> +		 */
> +		if (qid >= vi->curr_queue_pairs * 2 &&
> +		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> +		      qid == vi->max_queue_pairs * 2))
> +			break;
> +
>  		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
>  	}
>  
> -- 

This series seems to conflict with 
https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo.ac.jp/,
Could you check whether the issues addressed in your series are 
already covered by that series?

About the patch itself - the comments in both patches could be 
significantly shortened. Much of the explanation is already covered 
by the commit message.

Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
  "Instead, comments should explain the non-obvious details and document
  constraints"

Best regards,
Janis
