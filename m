Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293337;
	b=5Yif/p/+Wn7BJJBy6RrE8Un9lheO2Fs/jn9UUdysk7FkZmapsu7d+M68H1/7YIhewCts
	 0ynTphYBltQZQ9UL1ZaVBqmW1fYMPAQd4QIP0UUNl0CpnjPfMt+9mCyYLvL+x3amgIgd3
	 2zaF6gxBxnrSoLg3fMpRrWbhCHr/+LaHU5hyD59uLohV1Ig28EfWFpD/WMlmquiogckv/
	 DZyhQOwiwkKq0I5Z09xspRs7rwl/Nlth4gShCSVmLeXPIyBkA3r+vUi7KA9DJM2MpLdV0
	 7Z2Wq8CBkLR9Yc4RkKTV87AI6rZo5fFoJJOfkR+Fg1Vrn5uon3q08U4NDQqs7+GVXgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293337;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=iPhEDm87cB5FRwFONpVvkZTqTVHhAlQFRcBSNWIQ9nxGdJ7ujvBk7uPT9/q+srop/D1w
	 6nOd4TEx1/bo6X5wvRhyq1d84afBGa+/jjSfdR8k/XjMsQmq6hhq+2a6TZ+7SXVz1cbu5
	 rPIizwl6lhArqjBrwChqHNqa3EDORpayrthySh5yfdfilhsBIJiz5qbfp8MQQkuaVZL4m
	 gAdn0QFKnlX0HVfHM2ZG5PbtaYleAJ6GkVJPGVp9BM28GRTljWqm/axplhjCvDF9RU4PD
	 AtNoTtnGguDmcu5aSwSnQKI2T1fHOLgRFtVzJTIhFROs9YVGukm15CxPCxmGZ4b5Prg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I0xChlI3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95346606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95346606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I0xChlI3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=efCfIwSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
	b=I0xChlI3E4pPx+lGl8zws1R7J3Qqxf5CuqlzJEaTeKwep/McZI/y5IAtcGHi0Z2Aft3ZjM
	t8Gr++Y9HAC65snGzgcUTlqEm2bu91SojoGZS/hDVQX72mCAwKa6nJuPu1H00Dh7jgv+kY
	e6g+CyP8Bc3xQAxikQkTIeT4YhNpPf0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-lovAXrabOr2UtCoRz6ShjQ-1; Thu, 3 Dec 2026 10:22:08 +0000
X-MC-Unique: lovAXrabOr2UtCoRz6ShjQ-1
X-Mimecast-MFC-AGG-ID: lovAXrabOr2UtCoRz6ShjQ_1796293327
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so50299195e9.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 02:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796293327; x=1796898127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=efCfIwSR9FKb3PLk1sdVsfSOi2fuGJw2uq4jpbdsn8g2MBjFdXyUDmxpQ9FgEOFp3p
         BrAxTFJ7QffDo1TiM6C4edvRCe4HAYTw9jXa6bHxaGym4sFTCxgprxXvNMN3ah6EIAsE
         Oe2pXTOEP9gi21fl+TGvwIpPNPcA50CpW5gOpUO74LdygbEq2n2CfkC3eKIGfMW+zLFS
         SKY5KyQUy5V85Ax5qWsnMI2ln9oPW0mKB1baG7VFv7HUjDb/D2vh8xKuyTR2aVwQaB87
         mI2/1QuAxt2d1jo3fPe8Q6Bu7r0FRgk/dUjkkml5vGGLjmnoy0fHkerhxNHgee136oWx
         0Msg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293327; x=1796898127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AbGyKwkqqvuOJ6scYvPWH1sGZEt/4yuYadWzeUaJ/U=;
        b=giNMQzYN1hyd7+HpydLHdwHatTTuCiEZOSY5U70ON+vcRZo0NcDD8cZ/qRtwxydNko
         /oRa4CX5XV2r+lUdtfBYJRKxZQe3kOI7andM+szt+X8+tFO9kEKlk94T2DcmWoxUmGwa
         GlHLGT85b60dsBaNw4eiN/enJ1YWD2CNd4//qZBN5Co2gB/5N0nZvKj9l7AmDpMW9XVZ
         sRqnI/yicwlNGrQ8BRPlcPCDOhETVUlkYtlxtm9XgyP3JEW5FKo3a2QlKQE3/Ow9eUhe
         MSWrgKXb2J9Y4FFAYshckeKpd+Wf3K/53mDxEJmnsjLUIugv/cVt0TmXAxlVhztzACLt
         tDZg==
X-Forwarded-Encrypted: i=1; AL+hErEGfKLlmzo7e9hP/Ry5szUQ2feQh7tzVcChu+29FJeBgnq7WSg3pJNdr4oXtl+dMRzSyjZMtb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qv1NqsTCHyPz6JraKv2x4FueNFJllm7ImIZF+rSK5o5eUsO8J
	j2JprK4FbBv2iThtWo1sJD/PEI/zQXh/JCB3KeTcLsTO8cKuTvBKtfDSxMnvJDSfMTt5K4pqeb7
	Al2SpSKXodHXpb6oMAYUzQIGwTXyuoNbTiIViKCOms43XEYzbomQAo2r9TQ==
X-Gm-Gg: AZFdTZfQojzE6ycOpwaGGAfV0WKv5/l4ykzsAKbDyAcPn3ztiFXMJF3hhiWYZI5cFO2
	xwSTboDh0Vd5Hm+uvxwNhQ1u1XHVMbiRwGWP27fIf9HfVwYRcCleO+8O0B5lLVjKnxU6rJ5/gx/
	ZNt8mB4iRqLh9xmhPEHsHJ9H89XefJLkpBb01ypI0Q93WOakJkrqMbSw/GXUcTb0/h4BCOCKYmH
	cw1EZUuzH/pei7aoM8AlR/5+1dGiSu9Oyq/m03qt1FTbLwxtsM0mjML/+r1W+zR7IrTj1bgR3fp
	SPEp48NYggl/l4loodndPC/eDGcRm0MNvO/uH4YFMll33dsQYrAHNjKPq1iw+nxzT6cKUC0OJJg
	cnYyBIKeNM8leP0xijW/l0fQTygcTHKUguG4XTOCny1GQUTe+03FglD7Mvt/Gl8C8nIwvJ4fmmw
	sewinHabht1u+860MDPc1WnLfYc1eNZSOqXTuVUkilhDU=
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36185035e9.15.1796293326774;
        Thu, 03 Dec 2026 02:22:06 -0800 (PST)
X-Received: by 2002:a05:600c:8b18:b0:4bb:e109:b0ff with SMTP id 5b1f17b1804b1-4bbe109b1eamr36183945e9.15.1796293325612;
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm66302855e9.6.2026.12.03.02.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:22:05 -0800 (PST)
Message-ID: <1e1e6dd1-99d7-4d97-8858-977d73adeadd@redhat.com>
Date: Thu, 3 Dec 2026 11:22:04 +0100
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
Subject: Re: [PATCH net v5] mctp i2c: fix double free of midev on netdev
 register failure
To: Kenny Hsieh <kenny_hsieh@jabil.com>, netdev@vger.kernel.org,
 Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124101237.3884438-1-kenny_hsieh@jabil.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 11:12, Kenny Hsieh wrote:
> mctp_i2c_add_netdev() frees midev if mctp_register_netdev() fails, but
> register_netdevice() may already have freed it through ndo_uninit,
> mctp_i2c_ndo_uninit(). midev is then freed twice: list_del() runs on a
> poisoned entry, and the adapter and client lose a second reference.
> 
> Free midev only where it was set up: in the add_netdev() error path,
> and in mctp_i2c_unregister() before free_netdev().
> 
> ndo_uninit no longer frees midev. It still stops the tx thread, drops
> mcli->sel's reference and purges tx_queue before the core waits for
> the last netdev reference, also when a NETDEV_REGISTER notifier
> fails, and each step is safe to repeat.
> 
> Freeing after unregister exposes two more things the old order hid.
> Flows released while the netdev unregisters queue the unlock marker,
> which is embedded in midev and must not reach kfree_skb() through the
> purge, so the purge takes the marker off and splices the queue out
> under one hold of the queue lock. And the bus lock, an rt_mutex taken
> by the tx thread, was released by whoever called kthread_stop(); the
> tx thread now drops it itself before exiting.
> 
> The double free was pointed out by the Sashiko AI review of a pending
> mctp-i2c change, as a problem that predates it. None of this was hit
> on hardware: it takes a late register_netdevice() failure, or a flow
> key race during unregister.
> 
> Suggested-by: Matt Johnston <matt@codeconstruct.com.au>
> Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
> Closes: https://lore.kernel.org/netdev/179239912623.3135.11352652156626817288@kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
FYI, day-1, sashiko driven issues, at device reg/unreg time are not
net material.

/P
