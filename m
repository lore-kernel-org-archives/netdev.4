Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651952;
	b=y5DatFcX/uNqOzr5iW5/LFNc2VXxGMTD0Y90osU+aa7weQiH9cmvPDeXEfLxzEd04AzQ
	 p3GWmMu/Ga2WWU0zvR0/W9QxB+mi7Wb4YAUS+Yk4Zt+EAIKIldXiXmk9TSz5OaJUJDtOA
	 der2ONf/MY+jwsjzqvYD+gy1RSZ2XMpjh8ttDGrYeF5l/L0hQxdrWp54wS4N/sBPExAFe
	 RsLIYFP9eVL/M81iuSeRO8TY4ea9+jU0nBsyz0DsFFqupSZQhglhi9liBtGeNsO3ADmJF
	 QGS68QkNGOjbMbrMavgryWI6GTPHbj5aeeZyiyRNb48SPfJdIwC0twYQmxLCli1oZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651952;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=JP2iZHEUxIywjr6wQUAyDgGy4UukSmB3z2BJIxzsqkpNEL4t69tUv5tNsWIlqBL9j7lP
	 GwpzOfDBRh/v7ggcXK4AOGv9xXu2NMTlfDDyHc0NRG0oPskcjv5f2gNFTz1+ttJD0TP+I
	 owH+2ExNlGYFrXPt6kRGjDbEp36h3t8BoMz9jeP3KuiS/ScXBmpKPtjhzl02mZSkLtd4H
	 PsdtXZw39O4Q2irYCQk0MIZP7rx2JyLVQJtm/4CskqGvmRlqnY0PLRx0aD7Tssbdo5x/8
	 aLdwaJ8yViL9yLvaWZJrtCO7saWIIsPaV3SVVKQXUaHqMyRdGqsfGFdslH/ZS3jDcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FBD606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=QGT9Uxfn61bA8tZLLgHQbO/lUmff5w8VPPkYXIcACWbAVIWoEf03ojV0e9N72N0LiCL/Pm
	y0+tOuGuSYXQIT5OcomFAWZh3lHLtMKxYTdNzMu+d9gCD+550Lr4GcoVCquRd1Z/UxipMk
	5v7P19ylwbuq+f6OLst5ShK5sGJPYVg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-dWUdrWcYM7aTEYnbJIYqSA-1; Mon, 7 Dec 2026 13:59:09 +0000
X-MC-Unique: dWUdrWcYM7aTEYnbJIYqSA-1
X-Mimecast-MFC-AGG-ID: dWUdrWcYM7aTEYnbJIYqSA_1796651948
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4beee84c431so3013055f8f.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651948; x=1797256748; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=Gvy6SR+B2YDd1fHfCB6OJl/D4zKMIq8hERoHldw9wWdUw4nLM1jOi1V+WvSQN4aOe9
         hRma1iYlLGasdA16rsnv/Upx+vFZA7vkaDBCWec7v0+t3FMNwl8tnvkPh2cgyNmZiMnU
         GPUlANIr8LWXyjG9un9Vn2MRlemIpEVfE1aBBsjMImpyZA3pA+N4bP1d/AENec3bRhCg
         5aeQkfDbf0mGK7KElpqt6LQhnDrsljVRem8ciC2cKDEKdW2LgImSbxdyqW6zFHblSH/N
         2oI8q7qQAiuNTw/qwBKyDCQF85mqyPX4KUN1WFDjroB/byjlHXSgu5qwAqw6ZPc/G4we
         ZedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651948; x=1797256748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=2zMAbyoPf3DAlnwEGXJqYyos/Q+10AuTFAu06yB9agbAL8ReNHVbiR0Ru2QE09sMYM
         Ri2FU4QZwnUhpNUJO1T2jzuJf87xMIGDS4c87SxK+gzil4SGeSqpPqgTYrwT4P/jRy27
         oc78o7rGls2J+4QOM9sDGstt6WBZN/buii+h/WS0turB7eEwcqess8uBFCsSJBa5ylqU
         9vJCuohLcpLX71nvsgzPP+z02ZaV3gQOzZWGjOrrOXLUYwwojtwG3kzT+qY0u+pSOImE
         m3GKlFmR348MKiLF8ihYLu/ZSe8qZai1SsUTSLrQAikAHyoXw18kvjcXMXtpu5Layb6f
         6mtQ==
X-Forwarded-Encrypted: i=1; AL+hErE+NfFT662S+kbKq3aWdFZ3T0ds3ZKpKY77E83WjlUxOvfYH/CT7NdEdzO/auNBh6FpljyWdMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl1V7yd168g5Cozagz86dGRWVEgmTfe0NEpty4UN4hUiHWNH8Y
	+jttSHqM7Lk1ES/Jbi1jA5BYvSwDOTD+l7CuYL1lsulClTKB+/TMOZFio9KbLS144qvLuw0UfUN
	bgF3SXF4YPG8RpeJrV54dfH+1vYQKSUY929Nwym1lRsdTnTLK2/dqW5x3yA==
X-Gm-Gg: AZFdTZfNMwcrYDKoEz2gfU0RviXfbyhjtsOKevwjM6NogrilgqycwQnLrREARctWc2H
	+YnqsOlPBXuu9GE7VZYyw5bZuR8qV3jU9xfLhEyu9x23EXupVvQWheeGrLfm57oOCKN+RDgVQZE
	By0ltwqI8iU4VCW/lrr5qY6lqw2mp7BJbz+bwy/9lGGkSILtKg8EqZP4pzIEf54GQ3A9ChwXoi8
	eoQM4woEyGqgShUugmBDHZZAmCzeVUHCu9bMaSoeGdSCcy1vMvAI0zcDZpimyArsKx8FiccIX2o
	SvbA0gHSNn7ccdOZREY0M1ARgUjsd8kjmwRbKVLvww9X8Qx0YXu+b4gANZ99fb9KRoHPHPfijxN
	TXaO0yiZk2Jj/D6LRMctXZFFmewIBffmDCqOE4bbr
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783492f8f.6.1796651947635;
        Mon, 07 Dec 2026 05:59:07 -0800 (PST)
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783410f8f.6.1796651946993;
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17025430f8f.6.2026.12.07.05.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:02 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>

On Sun, Dec 06, 2026 at 05:26:34AM -0800, Haishuang Yan wrote:
> When sendmsg() or vhost_net_build_xdp() fails with an error that a retry
> cannot fix, vhost_net puts the descriptor back and the worker retries the
> same packet at once. The TX queue stops and the worker uses a full CPU.
> 
> Patch 1 drops the packet on -ENOMEM/-ENOBUFS from sendmsg() (e.g. an 8MB
> frame on tun). Patch 2 drops packets with a bad virtio-net header in the
> XDP batch path.
> 
> Trade-off of patch 1: a transient allocation failure now drops the packet
> instead of retrying. With 10% of order >= 3 allocations failing in the
> vhost worker, a guest TCP stream went from 104 to 42 Gbit/s; at 1% there
> was no throughput loss, only some retransmits. I can add a bounded retry
> instead if preferred.

So we are trading a ton of performance for ... what exactly?

You send a ton of bad packets, break your networking. Why is this an issue?


> Tested on x86_64 with a program that drives /dev/vhost-net and queues a
> bad packet followed by a good one: before, the queue is stuck; after,
> both packets complete.
> 
> The issues were found with the help of an AI coding assistant.
> 
> Haishuang Yan (2):
>   vhost_net: drop TX packets that tun cannot allocate
>   vhost_net: drop TX packets with a bad header in the XDP batch path
> 
>  drivers/vhost/net.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> 
> base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> -- 
> 2.43.0
> 
> 
