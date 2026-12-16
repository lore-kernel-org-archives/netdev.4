Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409328;
	b=phpaSNG3EwapCFi+zDzvzTTLs8+Btyj48hGoutv8mncvnYFCLODiQWEbZ5XsBWuz0eMZ
	 VhwqSsG60nc741ZkvYqC1xpsXwAPd0YYZxtE3izHSWQ5bkxq5e0Ws6jGNk43qTYNEFC10
	 oN6gUlq54TONmJIK1Oz1BNZEe+LooIvMFmmFrL08l4hJ0GmTth6EGiGhyZqi0f4m2I1Gc
	 79VsAHSR6+5LEGxGRUY00OgkcSgD33ru6FfENhXUu6mwS2LCk66vbR/nWvQi7nA/7ygka
	 RV8TdjAToLWCYm0jWFlEhkG3Pa9WTRLXoavExgeTaWa8VTGjQJlGnvkVPe3j+NzoKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409328;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=3zRxnyYv3VVe8aq4wWnMvZQzOFuHkEu4H8BaARBXnZmzDB29pG8WVr9MzNtTdDPt3+9e
	 MC+iEPn09mbGYz/Kb9BTWfO21WL/iLGNBz4Csfp8nDrvfGE0/a7k9wtSyOUFrolFfj5/h
	 y1uJhYjBcQdhNYja5LPWdhg+zxHVnPMf8F71AiI3zcWDRnVdTBR0uxl84n3Jf4Mw+Xw+z
	 iHAq3tRdR6UZSNbahv9Q/16Bn+YQ0/tKGqhz/h4gpLSVB9+0guWY2zIpEsY3WiwkOaew2
	 DXUVtxILC9uKN2njEz9itztvw+TXXetODN7eL0F4ZziA9yj42HNmy/k/xF4Ijuzhwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CWldui;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F995OcQw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D29A606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D29A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CWldui;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F995OcQw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=F6CWlduiMOdO20urm9rp5GFIM/l3EpzSIyOlg6ybiYBDb+LIVv9+NVgY5sBKemVkhhPdxS
	f1jFq7C2V2/jI6a46FQGGE5vjZRQA9TSmahZExjUraeA/AJifDQQ/tszKQOZ7PsAFSOK1t
	qyhfsrY2okKk997GhjLHbvtwRB0hjZk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-646-MOMs2dfcP9CwlOVtmq2feQ-1; Wed, 16 Dec 2026 08:22:05 +0000
X-MC-Unique: MOMs2dfcP9CwlOVtmq2feQ-1
X-Mimecast-MFC-AGG-ID: MOMs2dfcP9CwlOVtmq2feQ_1797409325
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso10051655e9.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409324; x=1798014124; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
        b=F995OcQwjkOoTU2uDrJVXi8MUU4xWU6vxYxSD+futsR8VNgDJX7GDtrKh0PuRGquED
         W+9LdrOj3NJRYxg1OcuBBhu45WxAlhXwpVd5JBJK4nj+Y9y7ncUKvXXpY6h2dY90nNso
         Na5Rziaf1HtkUaabBQQihFgvDu9wCg7afq0FBGZwIooLTOFrmJCPIQ2T/EKQO6Ym7xiH
         RjWzWjL+/VR+wNYs8lOY+9OsQ3YtJr9TZouBl6eS3PSJ1IWRAVjt4VXzqiF/t65wGIfs
         +4znElJHlS8sgOXT5vVis0gGConOx+gL1s10pf4qRQ3ANKpjhYoHur7MtYJJP6puNfuK
         Eskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409324; x=1798014124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
        b=oQ8HqEZo72XOj6R69qc72ihs5woIEivYKdGOe0GFkqDXJUYywhS+LUmB5MGw1jPKLl
         16rE9POwGeD1QFgXziIK20/eSLmf8YKyFebMW5Aqks+M40C4vO7eeP40a1YQxYu8+uQm
         cW1wdABTsPU1/SfKCw4wjlDW268VN2Xap7Gn8dPCmNabWynHd8FL177wvoGOATWLoPqY
         V0s4uZqAiDbfddi6iwrowX6gphiVR4CFzHdqt7fFl+QPbtZZW/oafR5owtt/fyZdn6hZ
         RhQGCF/yhuMuALmvoZi/OR5H0JFXOWVvkeZ/uiRxYgxHP+PAUl/bM9Fk0GAQUlJBXLBx
         vVVg==
X-Forwarded-Encrypted: i=1; AL+hErFiHeu7J0EsphXqHsptgl5JLt44WddwVPEtKsIE+00kue0Ck2Dnq1SoiFxrACcFGPTzZiHtqhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVOWNWcIXPDtV9wd3X2G4wmphMLWxpMvbXf1FJ3kMoZsXTWpAj
	kOLWTpPLcz3yS/NpiccmeZ8zT4lVi8t3rHuy9ZxR4MHR1AaXljrlwGjuaNubveIL9WmnXLi6y7C
	D2xVSFvtQtO4X92e2dqf4Ps5z55ZrQaHdCI2mN+crZsDWWgkwOaAL8Da4/w==
X-Gm-Gg: AZFdTZex9d3o9ADu34YW7di9yd3NCrwO7Q6Aa4SeEzfs8rdnMblDgu4U2GFl4VOIz1Q
	OyhbRMRDVBdCX1JIzU51q7IeStimkMvEy03jISMD0fjA50J1TnE2e5/kYFAxwgPNijxR53AgIJr
	E4ZHVG8juMhqDq7+biXG0xBKgxGSoR12K1jc3ud2zOtBw+YKpq4rS/Hq8p0JthrrG8RBb+3upUD
	Evx3FKNcu/ZPemS+wTUo5G3NGNGJzqBO1cTtZr7ZRnnQcUySx2EOiJJILWae+Mc9Pwb/yWZIm/g
	3EAlr0++0mfu5zi/Xs7JKW2dNQY8p+ldS6JnBsDI2vMoWvjoEWkcO67boQ16vYp8wuAlcj3tirv
	t8qofcHv2HMXDOKoK3SnDEi20JGmbmeQ63OdhGwg6XtETBJ7IgWWTI2V7Lkms
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149845e9.27.1797409324577;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149315e9.27.1797409324084;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm20312375e9.1.2026.12.16.00.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:02 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
Message-ID: <ayJKHp77tMfTiF3q@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:49PM +0100, Michal Luczaj wrote:
>Run socat with a caller-supplied socket type rather than the default
>SOCK_STREAM.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
> 1 file changed, 18 insertions(+), 3 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

