Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202945;
	b=wXXqRCHAwfMGdi6H0T+OK44Ooiu212jnycmPgpytEylclzeGPJpxYXj7j0Zezs6Vs1/3
	 Vndit6D+2ZJBU8Kjw5Uk0E9YW59rA7xV3Qu0WVpsEL9maXVbfkiYvZcWuoau+QdcqW4Je
	 NLzYVNbegjF8aQTbI/poCeD11LaGn+wUAQVK9ZkY9d1BvW66N5WfmBN/G92E4ENlvsUNy
	 jSuKrmrzzUmM2WMz7DtMHBhmOdXEVkmKIloWnybNpA6GwAxEyNyNOCnuOwvdJ6qCMWctK
	 QB8n6hFsvyiZzf/1SyHXv1nCk5wqJT3rvKuTFNiua3kBCI9wyYkjhvlNvcDKJ7Toe9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202945;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=ccLz3fyvnjSsGxMn9icBLDXVvasFkZjn02cPCyI2DvbKBSOY2Lla3Fo+nt0oG27ZvMRh
	 u5f9xST2L7C8xW2S+NP0pX3WoEn1ktl4r1DvzGw7PoNXeG2Bx4TxDRKxjvaIU2FuJ6YrH
	 keGXL0JDKp2+Od/Vcx6pVgNgV2Ik0eSyaXNG9OieA53ReSdEgyRKrUWHYzBTCPMCrwXXQ
	 mIkI1L9veygCgekKri37nimbHwKXscQi+mau2pG/3v0HqDmWaw+yTyluJd6/Tf20kPcny
	 xZW2wAjvIcC2FbppTHfUV0gZlVci6pyx89evUaAeRjycGHzxg2f+IubmMOf1PC/TeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q3DAtvMD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cDhl8Lds;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77981606A68A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77981606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q3DAtvMD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cDhl8Lds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=Q3DAtvMDTANVvRtKFqg2cemZjD5qciyNen/WQ3JrKbdRF7OxV5Gw7iMkPI3ubTsNOP78ZJ
	a0XRPJs7JKOs5BhcyeYnvc3pTzf4L5h1IRUJsRK3/CZYQulW5Y9gveID7qn3ftCMeRYjr4
	hnDT82/0MnP5x2wGSBsfV7RN0Pcebeg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-r5lrDDobOYePlELOQt9rPg-1; Wed, 2 Dec 2026 09:15:42 +0000
X-MC-Unique: r5lrDDobOYePlELOQt9rPg-1
X-Mimecast-MFC-AGG-ID: r5lrDDobOYePlELOQt9rPg_1796202941
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso64115165e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796202941; x=1796807741; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
        b=cDhl8Ldsc/RKszAbH8h0lNpGZ2a7Ac1omgINFK5s1KbMWnor5xL7XsnEz7yKldTukX
         byVP8D4QcKs8UC2tt5DlJE7mINR3ffd5xaI0IfAljYKrZZIdjhGaLNFc+TzsgUbZayqI
         vfTScbdmoY6HtTWK4MD2kPj1LbafKpthqqZR58sWB9g0o/3gM4nKfm7lH40RHZVqeVIQ
         XtylINtqCN20HezYXRWbxslGuT9zeHFG8Kl5ezAus73SY+sWnyvSQ2dkfiVnUSYOsMBz
         ynQHyiHzSNlp5W5NY/jlHAs5folnB1sx8wolRIbpqK5dXGIKc6/+kE2aWvL/cGeTrs+q
         KC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202941; x=1796807741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
        b=CfoW2zgKtCRLI3Sl2HKNbnMLuWB/5bPUlFnF3b8ZzlsxF8p0EyfpOGuEm+oQD2VwOO
         0cquKy8AKZkdM0uiS2yAuTO4GBe0h/sv954QJ1pcz8ynhKQWudY+U2xl9C3tyZe3Jb1z
         10zPTUWyDq/KMdnjjof2NCie5JDtr0HzNplyO/sK9gy2H+IEngmVDBqtX3IyK74qzepe
         7HQfdAJwjW/cdW1PMFOeZWWSnK65n62lbKJQLm1JXTHfpmxadWqkSpRAWIbijXGVSRSu
         ABsQs+0xj83abFhndaCy6GVxNQm169Tdm8SgyLmFcJkyL1dOdfNfdp4/Vpsn71DFWYL5
         g52g==
X-Forwarded-Encrypted: i=1; AL+hErHCOYB63CZBQl5u1R2Db74hVg42gO+mgJiUG/nbp1FQYGeHGufTJ/7J1yR8zUNm5AdrLn49T50=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9TZGYkHI2ucKiyjW4a8VsrxbonqVhHi/4JwqLUpfN3UsVMoIg
	z5TUjdGtugtv2MwYmglR9N1if5z6U0RQOI+33bMhuXM5ZhoDvbUeJg6/xrNrWYfqVxEt2H/pvuv
	ubWWEkZDlsxyur2IoSw5VEj6CToGsMb6tdAPFCOGJ+vnRWG1VWGHw/waxhA==
X-Gm-Gg: AZFdTZe9UYQkIPdm/E8wdDR+otgD14yxQAFIU2HH3XDh0Y5O8qew1A9/XBqph/OWIlp
	OmE+P5WvGbsJ93xaCxueVeEWQbop6dqzoIE04gySdnnUDpRPdcDIqoiH/o48wPRR2fpVYN8Xs51
	0eK+E2lDZjM4ieJNbofpAPrfvFF+6X+wCyWruONmjOyVZuQnsJ54RAM4ZwitRfIfSQeM0cLkVcD
	s1DmaJqKIXQmjAP2ap1qgD5dzw5jBn+EWpHjDPozCFb3GU++A7uLPDSEjJRjOUbw5WeSkLmCq7I
	nQbdm0UB+gaMBBPxkz4TuveHrceLV8nI1wkS/v6crd/LnmQDMpOA/r+z6wHN/ix8h8AGfMgywdv
	iOvufyaqx5nM/Ln1ZEFKBzCZzTya/VO5mpRMbi0Ajhk3O8zPfCz0b34C5ElLTIzGFge07VRgjEh
	RoMgFFDrNWM1j3jw==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750116085e9.20.1796202940696;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750115355e9.20.1796202940105;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1072833965e9.10.2026.12.02.01.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:15:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:15:32 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: jrmmhm.kernel@eldare.de
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Luczaj <mhal@rbox.co>, linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data
 to read
Message-ID: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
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
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>

On Tue, Dec 01, 2026 at 09:32:33AM +0100, Jerome Mohm via B4 Relay wrote:
>From: Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>A blocking recv() on a vsock socket in a sockmap can keep sleeping
>after its data has become readable, until its timeout or a signal.
>
>vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
>cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
>__vsock_recvmsg(), which waits for transport data and never looks at
>ingress_msg, where a verdict program puts the data. This happens when
>the socket is the target of an egress redirect and its peer does not
>read: the socket's own data queues behind the redirected skbs.
>
>Do not count ingress_skb (tcp_bpf does not either), so the reader
>stays in vsock_msg_wait_data() until the backlog has moved the data to
>ingress_msg. Before the prerequisite named in the stable tag that wait
>held the socket lock, so this must not be backported without it.
>
>One behaviour change, read in the code and not run: a stream read of
>at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
>high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
>waits for data, as it already does when ingress_skb is empty.
>
>Found by the netdev Sashiko review of an earlier patch to this file.
>A way to trigger it, an egress redirect to a socket whose peer does

IMO this can go after ---

Anyway, if you are happy with that and net maintainers like it, I'm fine.

The patch LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

>not read, was found with the help of Anthropic's Claude. Reproduced on
>an unmodified kernel in a VM over vsock loopback, with stream and
>seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
>with its data queued. With the fix it gets the data. The vsock
>vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
>and sockmap_redir tests pass but do not reach this case. I did not run
>this case over the virtio transport and did not test a tree without
>that prerequisite.
>
>Fixes: 634f1a7110b4 ("vsock: support sockmap")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
>Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
>Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
>---
>The review named an ingress redirect as the way into ingress_skb. For
>vsock that returns SK_DROP since commit 9c5bd93edf7b ("bpf, sockmap:
>SK_DROP on attempted redirects of unsupported af_vsock"); hence the
>egress redirect above.
>
>Also run: with skbs in ingress_skb the read still ends on timeout,
>signal, shutdown and socket error. The test programs are available
>on request.
>---
> net/vmw_vsock/vsock_bpf.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/net/vmw_vsock/vsock_bpf.c b/net/vmw_vsock/vsock_bpf.c
>index 41307759da99..c1bc4ed04680 100644
>--- a/net/vmw_vsock/vsock_bpf.c
>+++ b/net/vmw_vsock/vsock_bpf.c
>@@ -14,7 +14,6 @@
>
> #define vsock_sk_has_data(__sk, __psock)				\
> 		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
>-			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
> 			!list_empty(&(__psock)->ingress_msg);		\
> 		})
>
>
>---
>base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
>change-id: 20261201-kup7-ingress-skb-send-2a76d115d76b
>
>Best regards,
>--
>Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>
