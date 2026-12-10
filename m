Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903536;
	b=VwcnSA2v04DIdylMWS1KgM0rOlE4vb9dVcu/791S5rAPwUh5f1ZKV4/sQFz9xIAWEbkZ
	 a+WniPX+DYpzTVQhHdYBhZ+6PSfkQODDREX/YL1jt8wJyBznICtOckX6LITR9IGQIl0zh
	 aU4CxrQzwxG1giRZZZwuHxfqDyn1bVNdMvG5Iv7TdmU09VTk4CEOQOqH11UsmMG2H/S9u
	 6ZMbCyYt8nV+m+qThzwkieuoWOKUhYCbAZnW7M+X94wYt4cN/WmzTmDVbkBxAkcfgJ2eq
	 IhyxieJvkQdCHdREGHnq1biYZbMK80J6syJFGuNTo++s7R2HsCJM52H14BpBdpsSjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903536;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TxHfxzRWCAWN9Ij8BKKsLSccFaOngGnxDaldQh9MmsM=;
	b=VOM4onaFqPDtYoLqd3bU8xTQdDVwIDyznCzQ+hnZ7HpH3/8EqnSQCsfro19BQzrz3TVF
	 XFMSSkmtlAnSOTxXIi1+i24zz15pW2/EngH+vWvf0uJaYEOGhtljI8FxaBhdaAYGbn7tf
	 oqcwCp2FONhEvbblj8y6A5h7r4wctjD6UfWnnWogrc/6MluvMG1PvWSs6/KDN+0thUvon
	 iCZd2MTsjzpXLoslvQFzyZgqCpwLLINkdCPiawEEY5Og9lFBOE6iCDmwo2PiGp1Qsd034
	 RFVofD496VhVCRQgPyhBhJG6epf8SRME9e1dAVGDFXg5ZnTmuBwHRJortrld+uvYdSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c3Ep+6h5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TihR6ayV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D32606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c3Ep+6h5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TihR6ayV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796903535;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TxHfxzRWCAWN9Ij8BKKsLSccFaOngGnxDaldQh9MmsM=;
	b=c3Ep+6h55sCEddp7/ZljwnXWOXQNiuS7RS2Ax9xXMitJbZdW63Kyvi+D7v55slmfxna9Rj
	IhN9FsLbl0I3BgGKx0lexU6CLWjk/BOd86xXAkmEffoI+X/aRf8xI7vQ4COSg7nKrjDh5Q
	hQ3d8v9ytxF1Vm4PIK8WXdPGPcV4ThU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-442-wVm4MOQqMxinyVY9xpdIBQ-1; Thu, 10 Dec 2026 11:52:12 +0000
X-MC-Unique: wVm4MOQqMxinyVY9xpdIBQ-1
X-Mimecast-MFC-AGG-ID: wVm4MOQqMxinyVY9xpdIBQ_1796903532
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-490c1867460so1281122f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796903531; x=1797508331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxHfxzRWCAWN9Ij8BKKsLSccFaOngGnxDaldQh9MmsM=;
        b=TihR6ayVXeDNAGaQx1mMaSZZtdJ0q/WH/Ri+Dd4md05HHTwrcW7O/AivOtzd+F/itC
         tOX75HZGfJj0hTrQ7VejORS88rJrUQ3SbP2Mr7q1eLImDMRz2V0Sb54UomN4PmOgyyHC
         6PTlcGXYVwp7WEgoepAwJqUqDH8J+F+P1OnfJvb8NAj3uGH7NGEsprpr1I7m2WRfpl0q
         9OenTuY/lucgvXOMUmSqzSelIGDWFxI/0GxZ9zX5xClz5RPBA1/AT9ON6PW5mhV8nmyM
         iW5d6IE0CCF0dc1IIeOz72aKtDJFTpdm0fzJ6J6EKLC9eFiFt5o5bSgwhT7fkBrKV19A
         vykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903531; x=1797508331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TxHfxzRWCAWN9Ij8BKKsLSccFaOngGnxDaldQh9MmsM=;
        b=JzIUQpGagl0gBNUHFrsUnA1XVVjfcV5ff4hPqJCRL6i59r+3cbj/FdIi1lDMfYvFdG
         FGRv+6b70uSUYquRWz7Svx0ro+UQ/ZrL52iUraBoCT7tkMlm7bCBm4q9BaW8r88JFpfK
         /CVYEBYbR1KNm72KEyevoO+w2BYH0Z9iygt8VxfUdS/VaHClCEOjdVw3IQkJHsmUkyyW
         /MIyhzDVvwL/tlF9gETFRPva+lgSNWPpCe19n+Kheed94zfV5P+r3DhVH/C68Ioj75F0
         V1HUbF4VPqv5whRl2d2vev9vRd0pKtKnsRO5WxsYkKSVOxFuNraRdVwmiL252bMT37rs
         070A==
X-Forwarded-Encrypted: i=1; AL+hErG+4S2RytJKTtqOT7On+MGjPYy2tlpripvQdYJNqbu4KfEvtZnUo44PolPEVMXLXX2vpihcqKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z91l08X0RGb/eKS6upPrLo6z3t/BkWpl/EROur+PnofWhS4jgUE
	eYSxqqCaMZForMdgypAdW7Mbw6+7V4mHMzKYf1gZDfpc477XUNEMFDNVvq7gYNFfeqUcwDYhr/H
	KeBnOYYkJWknw2cs+k9rib7RYEzCekGF6TUnkeNlkFOac3+lV9ud1fY76gfYrn70FIA==
X-Gm-Gg: AZFdTZdB5AXS7SWsUMcPAJb7ytUMyaOz8iAkuMv8Va8t70mBn2L/lDb8TqnncGWRaSa
	YfPEHjF45w1FUyKU2Q+lCWCRNhmcEL4FlOtFJzOW2LfqmQsCsGO1/uz2GskAnNiY5uGretc5zIu
	1npIGBmMjjVP0RTf9bQGM6mb3UHD5IhOU13ZwaSji1TDS2g49L8P9j/Ur0cE9eLB2Qnsv8SIiNQ
	d3yDKiQppeX3gw2NOAabdKPqdkO8IZP0I6+sqHJdTIFJsICO4ApO1UgmnhsXMuq68sFUThccDJZ
	QffcaBz6fBisVYRkhva8TsFRmLr4/xvIJHwhWsBxAJ/U7Vingc1S7jdV8J33/t6denbMBkyAa9U
	Z5PJkI+W3aJZxRGmW1lVTxS8Za19mTDbiZLexwwN0LnUXPtwlcEafXY3c57cLzKDSDXJaLJVQ36
	yubIxDn80Fi9AX1cZJESIWuYthyDOJkpd5qNYLC0NVi2Yl
X-Received: by 2002:a05:600c:3e83:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bc0ed5a9d0mr110752635e9.27.1796903531562;
        Thu, 10 Dec 2026 03:52:11 -0800 (PST)
X-Received: by 2002:a05:600c:3e83:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bc0ed5a9d0mr110752175e9.27.1796903531221;
        Thu, 10 Dec 2026 03:52:11 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm55248655e9.9.2026.12.10.03.52.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:52:10 -0800 (PST)
Message-ID: <56d32b48-413f-4362-b5cd-02c9fc2388fa@redhat.com>
Date: Thu, 10 Dec 2026 12:52:09 +0100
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
Subject: Re: [BUG] net/ncsi: protect RCU-visible object lifetimes
To: =?UTF-8?B?6ZKx5LiA6ZOt?= <yimingqian591@gmail.com>,
 Samuel Mendoza-Jonas <sam@mendozajonas.com>
Cc: Paul Fertser <fercerpav@gmail.com>, netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
References: <CAL_bE8LtC4xgb4Z9M2ZGVxXQPtDaQz0EsozJ8oWAEaLrVDRs_g@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAL_bE8LtC4xgb4Z9M2ZGVxXQPtDaQz0EsozJ8oWAEaLrVDRs_g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 07:33, 钱一铭 wrote:
> Hello maintainers,
> 
> I found an RCU lifetime race in NCSI teardown. On upstream master
> 07aa4b02beee4a457f4d96b3a26d1a51faa2538f, ncsi_remove_package() unlinks its
> package with list_del_rcu() and then immediately frees it. Concurrent
> ncsi_set_interface_nl() can find that package through ndp->packages and write
> to package->lock after the object has been freed.
Same reply here, please read carefully the process documentation and
share a formal patch.

Do not send reproducers to the public ML.

Thanks,

Paolo
