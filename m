Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409357;
	b=ky0zRYgNt/2DRUc7EQo/frwquVpgCa6a4JQoWXOBrMGyoZiYBixp550ITLtHqgZWTL5W
	 cNZAXRiXc4GxJhn/VvA0TK6iVX0QuMbDPEKGoZQXG6hC9eejqNsXzh8TAnAGVj5BGNlKu
	 YhcVoTLX1VabNRbXOOQ+Y7GunvL4VSqz+kod6xgCTDxCPp8ZhiUdgjEC1ZQbXVwVI40bj
	 tWeXi5Zt6l6qFB6q/7tZ60JI3T8G65YjnRGjWP3rfpRDYYQ9a5mpIHdgbHSBnZ8Zsz8Cb
	 W5oiojxmSSQEDYKNmmRKq1Oxqb0fxoiY8jtmBU/5CfNNqISPh/rh4tkIkUIkKaJc9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409357;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=2vN3skrykTc4ofLBuDvrTgw2T73i/suRvkaP72+mmcyjQBwjiXkh++8CKT/zExQacdws
	 8yAztO/iz3fIG0pMEhUjmu3CCe4uEgagRQsp2xUmWaQJmuPC1Zys/I/1MBmjW3/zEOHC0
	 /1k4bW2Hdrzyp7h96VSI6GYuXxfNARg/wQAlwckvWgnlfQNbDAhKmL0Y1K3J//L+nz95I
	 nYqJgTwpPbuBQXsxbTCDA6MSWBJMrB5NXu1z8F2BelFoTcQaX3qyKG5a9fHuWsD198aX8
	 bzI+XW0VRqVSdC6iU0vHwiokzc5Syhnev/sy+vkLdWrTzzT3vHJIZ9sYV8C762QkNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sPZvIc++;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923BF606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sPZvIc++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=LWao3i8i0bQmkmIS58GinpToEKKqZKtrdhRvLA2yZvb32Pk0AvTnNhKOmqNQXDe/ggyOGX
	vf4HPNDdroiQy6VHvGijTRiVeCFSefNuWnsb72Bn1zMNMnDj9L9sp6J3nq9RBaa7ztDZmZ
	Vm2SM9stmslQTPXakN3ahzbvjCs85YI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-31-V0CsM3lfP1SvQoOWQdbNFQ-1; Wed, 16 Dec 2026 08:22:34 +0000
X-MC-Unique: V0CsM3lfP1SvQoOWQdbNFQ-1
X-Mimecast-MFC-AGG-ID: V0CsM3lfP1SvQoOWQdbNFQ_1797409353
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4aae099f5baso984940f8f.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409353; x=1798014153; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
        b=sPZvIc++Q3jrszDL3s4N+FaMFNpEC/Rt2deUBvsRkyryO6rR6ilWm5ajZNNZLsheXT
         6qUCrEM1a+K2Vg23pPrGiS8NuK5RpCqWkDWDwxpnAzgoczEGR2IVUInUrDadUl1yzHff
         8I2+xbqboLHZErdo6YVcQ0Yuc2ExmjNTLnL9WNnJHmJgf1Fv66yKOlI5NHIV2aPfSnG+
         ZizxBnV+sgNJ3EPCNSNzLj+1sxcj5eOOiuXeV4eA5o54vnc2kG1jduF+fGsCEcVoxJLa
         TrKIgeP24jQVgxlJoFwtiWAigu7rECI6E7eKCLb2ccgMkjLJ0MTRRqEVgF55Ut6vYGK9
         PJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409353; x=1798014153;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
        b=HEgHQLgh+AviatAd9qACxmrFn8y5aOCuagYYSxPeEk5KC8wqp3AT1o1ZZseDDdjyV7
         HzQvPUTXq82PraJXLNJhmSXwlxsreILgDJiSBpPh0/Mn9zZlDcJ5nlBV7KTovmiT89nz
         gTiUX1INs/rgrqnvIUM7B32CVK66KzRzNFRhf1JFWy1ltgd2ZiLgu3uZ3HD/pRp1q36D
         3HDZ4rklqb5koIX6P2CPMeOSVMUk13wp+7hQODGgBPNQQ240Ls5shSryygqKR5jzaLHT
         f0IrYj4cYEKWa1puv0jRDtwB9v3EhcmhAaJCKTzV5CeIAF9o5AjjaGl6uz3bS4weH9X2
         Izfg==
X-Forwarded-Encrypted: i=1; AL+hErFsOc+EpbcZ/7HfTP0BiPC0SfvSMbpCxvGoEmPkf7BDfqChjrXL8gIrpe0TwUidYm4pGKR3/xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx+JtkbZ2i80R6vAed41ob5AdDwkApDgrArjR3jUNVX3issS+W
	x0LIIy+3oohgLYoHv74EgoucqcI7uhJ8yXKeZ4sO7LJivu+KOnuc2L+EnRm8j++SVmVBUXrMz+w
	tcuF/aO/DWeOFg/K53+oxTi+25RlqIgXSMt9IGSyQBTVe/wzzCjdZeUCkOw==
X-Gm-Gg: AZFdTZd9WEfcL2PW3Q8RU3nfUX3BZ37CnQBGafkT4ieY4/4bPcSBft84JQvUA8DcIyM
	zNYs7kGudQG1Cdz0GxQwvaJ+6KduyB7KszEUFZ+GZodErWRHhS6WWuEYAyf7MmPPs0+Exu1WIdl
	OQyrCo18OjmKgX1syDB9QfRqa58FTol6MNWX4Xnf6StWdcWTE3qrxY82bp6u86O7kddnS9jvJkd
	FYnDVnTAnjiuBPWsTP08dwTOHwR+DjtRdY13V7f5LM5sFBSKelWGXPN7AV1Z44VAQk5v77hgI1N
	ZyXcG2dIurOmYZIrA0LLIpSWhUw+/zz/+pK4Q4DG0Bzo3mYLF993GjsKNgCxSl9073dHVKwA+G9
	dSdmeKAskhoE7PL4MwSU+iz3OT7quRy4wgvAOCwy8wUqjNpS4b5U65Oec5DeV
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197358f8f.13.1797409352925;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197321f8f.13.1797409352455;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm3766434f8f.48.2026.12.16.00.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:22:28 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 3/4] selftests/vsock: simplify loopback tests
Message-ID: <ayJKO-AKoXdWlqgl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:50PM +0100, Michal Luczaj wrote:
>Let __test_loopback_two_netns() take the expected test result so the
>passing and failing cases can share the logic. Fold in init_namespaces().
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
> 1 file changed, 13 insertions(+), 35 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

