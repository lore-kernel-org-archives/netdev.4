Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409084;
	b=QF/oG5F+mFozC4huFdeRPpO19ENl70yLcdsHCmXg8v0UJQf8B84nbWmz4AkRjlhv3fkA
	 QavN7pRQ0tUQ9pGK8NW03jmAfzz7zfRAL07dtgwLPlsilXqKQDJC06uDS9AVnfztyfyCz
	 rh2o6nSQAx8hY30FNGWvxGfIb3YmLdZb4J+LqJPWUju/itTgS/f+OKHlBxbIx1p3JBa7b
	 FeXMGiEpmpkstwzs+qymwFNEKgQDkuR5WSBfXNTCGmTuPL8ZcBrWvGlJiet+6hLs/xIUD
	 T5akJh0vSgjPT1vfAS2ltyzt2FeUT6PgKDLbmKloLK5na6ahKwMabiXAVsPvnLdxeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=1E40xhpBHoKje4/Lzp279UVwR5KdVT0dzWP4RVfV+byVfGxovFI3u2zIDWONYT4nU+IZ
	 70DEQakE//ZhpWtuFPsdToCje/JkoT/HwmyYh9vulIKU2DsKuB6Ziadbj7HkF3DxM7lcK
	 Ry8twUnonjMWDzQWfz9YxnPkVWZfjIpEylBB6siGS0XhZmnjR9+s3DaTDdO3tCCpm9kO1
	 E+YLOFGVbzNFxwh4Y177D4+vOQbriP/jgDZhGjCEkZ9Kr34w703wBXsvkJOz/wFZe74f0
	 MfB4r0OV2s5KFjfrVMMGCYmjP+xpG86s/Vo4PWR8ujL6aCFXwtNGJyBPncat/vgZ/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="b+/omGtw";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A6B606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b+/omGtw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=V3vPVRwu0sOI+mWIG/kpLLr/3BQJsjFL6cQchAr6vtbAm9mt1LC/Uh3bWsUocoCKqDQ1TI
	6DWNrvdjWO5m52qpmZzw3UMAM3ukOM8h/E0oiLyjNFxvu09yU2PXw6x/5xR4QD1TdwDBQK
	2g20HBmtlrw+aOWysPR9umj9bHj3cXM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-ZQOmbUkjPTmlif5ykTn3mg-1; Wed, 16 Dec 2026 08:18:00 +0000
X-MC-Unique: ZQOmbUkjPTmlif5ykTn3mg-1
X-Mimecast-MFC-AGG-ID: ZQOmbUkjPTmlif5ykTn3mg_1797409080
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso9449085e9.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409079; x=1798013879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
        b=b+/omGtw477Xxn2ELM/Gm8sCJx8cp2XPEA1o/70YEtSVsquX8cVr/Na3yJw8T592EN
         1YDjP5kKt6HzYzZFJNNrQsFT8YBBSiInrrtIlDqO+9Kmb+wejbA2oPqwvJp+kuzhHvQs
         WJuLvW64y68pFNPbU201Q2zKDdhGLYiGwUq4LpiwOHRJMChj/wMoS/EGuNLoyIipsrB8
         5CHd5S1qvWFIKs9KRR6hxRPxRtzdNOZSILnp4gkjK+Yxa2IdS99iXSGBaJ4BNHpavtSY
         Vpn9A/YwXBsP0wH6s0n8zCAwQyDJSsZNtwYUv9yF0cZj/iBj+XNUD5md+wzrExSOhVIx
         uUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409079; x=1798013879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
        b=T/Bmopf0Kk2bU9o6niP2U5BW+gLeFi+q90wbn8pc/iKBn16SJ4GIsihi/uKvgUEEZ9
         ynSj5LQIYf/fmEC5J4XpBiLUrrXBaq8XA3tGRM5T8Omieo+e9phPJOE9rDL8k5Hy/43U
         KetBOsOKTNzr8X+eNuqHTbgAtWPsqVf/XpYNMJrhrHnxqdSTKMwMRXuYxbeE4UOkFdiS
         KC3g0xU0uwe0fCLfvTxgY4M9/aoRGPxPo/5rVu8nK0s5m2V+lnzkfZHGe8Akiq8PUpGr
         9GdD6SdfAWis0oyh/ajTJikmqOSCZaBusg15q5lB9Hir7tzv1W8HcMdZ0rT+kC+Ltp0Y
         Yqlg==
X-Forwarded-Encrypted: i=1; AL+hErEDoTx1ef1zbFWXGqnOFEpGQ3nZbm4TQc8PrT+zwEnFnJ9KU1qHN+sRxq0OXS3sh5Sg2UZQoH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIPPb50AShYgerEa8Tqp73679jUifl9F4kxJPIWMmLSZmh5HgD
	v0CuqUXaODkOGEUNJ8DFsaTDNxIFbuBinf2IlAH+gokSm/2bL1J6G1mgWlf0ttXjqIul5/LySQ8
	FVfjdCRXxQsnlviywg6Vh9vbW1oIhTylfhd5oTmNid7LRj91ruz6yI0BjsA==
X-Gm-Gg: AZFdTZcQT3BxainBkZ0JXLH+o+K/YSlFmed0Kp3qR4jiFRJPS3tTDK3Nexjv2HXvndY
	AaHGabmXxLza/r5CRBYEjz0yZKnaxjAKUBd0DpR7LsnrONR4RmjAT66LiZF8/frxpgEUTV7PVsQ
	Yq+nGlfMBWtsayHnGA3SdL8uL3pbm8Tja5fzjIp+P0xTX/y0U3+8tXRaI0IVTVDtUnlIZfXLFrD
	MTqtFeSmQCaBKNSeY4Q6b2W1T6ejQ+VoD/MXMTLcuwLGW/RW9u5TYPQd+uxzgnpV7EnhlK6rrI1
	VPnnRFFaBmqg5wzNQj9HH1Dj/mrKYani1HNJvXseTwiYFEnxstMUujNCNS1Nw9HYFqhZOPRfoyW
	qUAIu7vSiXRUd+YXH8VcrVs38Ohkgtq/LnA31SvFwClzygOWbARkltgj1HTuVqg==
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33467455e9.0.1797409079420;
        Wed, 16 Dec 2026 00:17:59 -0800 (PST)
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33466905e9.0.1797409078956;
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm118813935e9.14.2026.12.16.00.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Date: Wed, 16 Dec 2026 09:17:52 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/4] vsock: allow SEQPACKET for local-mode same-ns
 loopback
Message-ID: <ayJJIhfmyZRtZVfc@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:48PM +0100, Michal Luczaj wrote:
>Since virtio transports ns support was added, SEQPACKET socks (unlike
>STREAM ones) have only been allowed in global mode; local-mode same-ns case
>was broken. Flip the enable switch for SEQPACKET. The actual ns-to-ns
>validity is checked in vsock_net_check_mode().
>
>Fixes: a69686327e42 ("vsock: add netns support to virtio transports")
>Suggested-by: Bobby Eshleman <bobbyeshleman@meta.com>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> net/vmw_vsock/vsock_loopback.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

