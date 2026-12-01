Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135124;
	b=1W7fN3tbUM3bZ+r2Fu7qpageOZopA9XBojZvvndEpBiC/+UvMnjEbeejh37qTN+iXyNY
	 yxC0rjor1exbtr99Q5m3ATa2qKA+4QSnflimSGk3KmoeKQ6o0JLwhI4fES6UIhD5arIrI
	 TxBchJ4KtewN98v6vDOTKt/1DziI56xoYgIkSNr/rBM7UHrgGlTXAdnoiZ5YXrBevqDs5
	 PPXbDxEgD5EC6Wd4H0nv1tm1d2CFkG4FIwsjZYTVwPQZRSIfMAeT/kKylfLG+HaG6lQTQ
	 DOOK+6BfIkQ78IPZSjrLElJxkY0NIn2hh3Xi8VdLmD6oIV1MQrIzDnuR+lxFPfIjPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135124;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=hpzGZKhDTdWT6MpbWSnXRbeIZeZAT+L9QGLGtKqKip0itKNcQq2Jl02icA5PQjkvBsIv
	 QaDLAPcpXjjIgs4auQ9iGG5BbiAKv5n0f1BFA9346Mzd1PHzoo2Y8A8Zs38ILGUM6S1fF
	 uhqEf/StgHqrIrzXD8M8FxPottqNHRl3Ugow+u2LZAd4glaaTk48FDL4vjwvQp2uIpp+L
	 cLlK1lvQ14WA39+Gvd5rFXA3f96rt/Lgtl+ZbfIYRSiyp/agizrmBBpCH3xiw22SRhNkF
	 Cyt/X23s+pxY2EbjXb3wv0PHxrujrwthVneH/Aztz6k5irChnjHBP6UyGFvvM45YzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D094VbWb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6314606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6314606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D094VbWb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796135122;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=D094VbWb0nB6IVirAX+HC+uLRiq27/ngs8Chr/a5dWsY+HloeUYYdd+TAc0GEIWPU7rg2w
	jmpGzYMIrjY5LT83tiDY0UhMWaVQxBCmR5VD/hCOS5SZjP2+MkZombSuhQ3l1wHe+UYli0
	zsbB+WlHNVY3t4JTb0hEidk7Z3A0aiM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-AeNcaqvyNTGoUz4PzzbUXQ-1; Tue, 1 Dec 2026 14:25:20 +0000
X-MC-Unique: AeNcaqvyNTGoUz4PzzbUXQ-1
X-Mimecast-MFC-AGG-ID: AeNcaqvyNTGoUz4PzzbUXQ_1796135119
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso79075945e9.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 06:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796135119; x=1796739919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=tYpDOROtuMetYovSmPRCSodif92gRuCXa/2mkcVpSYZszxU49rV5Fs+JR6o4GTH46i
         39OVuWGJoZiIKwRQLYnnbiUWH3HYQGijWwS+w3T6j+vRaqDUYnd3ZtG0nk2GrlYuCeh/
         PT0Y9qYsMHpiDG2dssFWPqepNcal2GsDHgEIQa5zbFY1GG8d9tucqEejq1APaKMzKSSD
         j/5MoKulrb33ECZ2elZti1ywA1xVTxXfZsEz3rkYGeYsvT6ppWN7ZgGTGxu/UUyKy32c
         NzWIGM6FwznenSh8LGYunT30cnw5xtRtnp7+OHNNeeuUCC9RxFFRpPwP9mKNSJCIEMiu
         qzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135119; x=1796739919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=ISRa0u3K1Tgz7xRbAQ770RKYAj7DmBhGDSvtW58OXRqP2Ij3XfN2+knwxdODPpW9AF
         kovklbyq2YwYPeOuXZcXtRxycD43C9zbtEso+CA7rDzJ0taiNR2XsWuG+3SZJSLjKXvk
         vmfE/cNaF/OtszFZmJBCHSbgnb9XqIU9Fi4NePi0Bq0ipXpgPqPVqjJ+sXyTf394lRts
         JCBmRmT8c/BPZyI3L84S3p2O/4/9ghDzi+LSn2pBfXM8Inns0cLf19xZY+50dSIZzYzs
         12sYmjmi5uOp1w8NFu41YuRP8qvSsNb+1z0Bc761rZfPiQj4+iUyngK+cD758K0ovOsW
         kyGA==
X-Gm-Message-State: APuU4Z/OrmD7JbI386QlCRSrEcqNpXYbEawdT7PLNDKIndSJcM6XX6u5
	hyn5H0KG8Xxc1f7/QvhT9kRJg9emNRWnuhnE18UTqbCmpMP7ObpxlCHKbhQeoTjIcYy4nSWByQR
	o9JwW13mNk1kPHWrLNc6WQr0WS1sVQNjA6X87gChaLXiBgK/rf0yaXVX7qw==
X-Gm-Gg: AZFdTZfVYj/QP6BVKAOeic1Kw0ltY9rLv43zBcXQU3QrP8EPkieRGytAHWjwVM3m4tq
	FsUkXaWA5X8ePhoczOfio+GhGZrS6BeOv5j2L12wn/8gpm/jZAxbrXKE8eG44Hgre2TqebOEw+L
	b5vYGh4/WrQm2UqkC1b/We1b97+W2jSfqQE7gjjj7Fe5qsQHyS39AEE7xPYgZHDz4Wzy0SxaYJv
	oND7By+xKmcRr7QE+2L5/vdx+3CSMsxo62LQy8r8+2xoV3q+cpE/SSv8otKM4hE3B0Xbl0DUa+V
	4pFisQaN+3WBPBfjcwp9Ul0VYzgFXyKKUr1cq/bwZ6tvgkKiIBjkGQnKU/zLrY3qRWDKiYQVwmV
	QpgJkltPUt+ip1omqxVsom5BQ4wxYGqyg3dIbppyNCt0CD5SIOFUsCycbAHftRxsSKZbKU/4A48
	ig3lzG/SSdM/sOyUPZpV5j0HlM0EN7Ftg2/M+f1PmSVi8=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751180145e9.3.1796135118672;
        Tue, 01 Dec 2026 06:25:18 -0800 (PST)
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751179475e9.3.1796135117995;
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm546775405e9.4.2026.12.01.06.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Message-ID: <3995193b-ad07-43ec-a760-4916856ec7fa@redhat.com>
Date: Tue, 1 Dec 2026 15:25:16 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] qede: Don't advertise XDP features on VFs without XDP
 support
To: Suyuan Wang <shyckless@gmail.com>, john.fastabend@gmail.com,
 davem@davemloft.net, daniel@iogearbox.net, andrew+netdev@lunn.ch,
 edumazet@kernel.org, hawk@kernel.org, ast@kernel.org, kuba@kernel.org
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, sdf@fomichev.me
References: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 05:28, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> A VF without XDP support gets qede_netdev_vf_ops, which has neither
> .ndo_bpf nor .ndo_xdp_xmit, but qede_init_ndev() still sets
> 
> 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
> 			     NETDEV_XDP_ACT_NDO_XMIT;
> 
> for every device. The devmap code only allocates dev->xdp_bulkq when
> the device has .ndo_xdp_xmit, but the XDP redirect paths use
> NETDEV_XDP_ACT_NDO_XMIT to decide whether they can call bq_enqueue(),
> which dereferences dev->xdp_bulkq. So an XDP program running on another
> device can redirect a frame to such a VF, through a devmap or
> bpf_redirect(), and bq_enqueue() then dereferences a NULL xdp_bulkq.
> 
> Only set the XDP features when the device uses ops with XDP support,
> that is on a PF or on a VF with xdp_supported.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 66c0e13ad236 ("drivers: net: turn on XDP features")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
We can't push to net, even less to stable driver code with no H/W testing,
even if reasonable. I'll apply this one to net.

/P
