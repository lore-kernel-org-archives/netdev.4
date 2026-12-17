Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501039;
	b=vLlFQhlgTJVp+/gpeeq3G1DYm2VswMwkmQnO45HzV1bJ+K6/f0J27b0jvWs/t7+KACTf
	 rNmFGYGSKkhQNx5OEk8hkwVZWrfLejvC6qgvv9dnPMuI3KPXgni3Cz6g3SkOtffBmBS1A
	 AK9sUCHDx0VystVkmwF5jsSJ/TLZ/f7WQaF7N5k8QXOpPe4LTuLq04qG3zll6Xkv7TEYx
	 M6SRkgX9W1E3r4UNlqb4i3CpFGGAyn6diDzYh6/KOTLcvo2uUxbsDHCSlryFCV72nUYR7
	 x8xu7zBk02619b8oCwa5TpOqGgmepY5Kr4qrEjs0CQwcIzMgScdm7YwtPHqndPynObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501039;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
	b=3nLnwhGLcdICrfQpwXQA6PmSn5UPY35M++MzVyvMqh/+5wKxQ3gH1huLMQkDI5xIl0jd
	 gLOG9yInTSguQurZg7B6aBMio+kJK75Hd/lYv6qDyx8jNXcl8JxzDsm/3cqEw/yIK8PMy
	 7iJaM9xHX6hYptKcNUpI32e8/CgV2TUlcf1Zgkt3CrFJaKRUJjwH/r+IXhaf/lsjK4Dee
	 zWynQfb5IGtxI6rAHXCX9HbN1J3i7ghk7pEmMe8TJ4hB98fsOV87OC9eFvl8/H75WvvW7
	 kuA8znrGc8+CpYSjlnHRuXlD0+X45GYcgedNmFkCUC378e0d/hkI8uUjH8KrlngIh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNaAfhpk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYh8jroF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77A8606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNaAfhpk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYh8jroF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797501037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
	b=WNaAfhpk8Jp6XMOq2Ty5EEoWmGgC2MKQp+QhLHbEHeBhvTJcQQ7ZkWlKC/B9U5eszgEoNl
	mj/t0C7KA2+BmjSPewFd4FLcUmvcR/eLyvAHmVi3xwSrixJONRADUV1kZ8cLmWalXRIn4M
	V/AtdrZ5lp6OdN3iWPqZPIYJTnJO2H0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-522-Ft-qLdkRMVKnm5etASfDdA-1; Thu, 17 Dec 2026 09:50:35 +0000
X-MC-Unique: Ft-qLdkRMVKnm5etASfDdA-1
X-Mimecast-MFC-AGG-ID: Ft-qLdkRMVKnm5etASfDdA_1797501035
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso3860815e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797501034; x=1798105834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
        b=LYh8jroFnYbT3YnXd5uocb5KcbQtwSQ7D6Ubl4HYq6C24z2OK//7LNg8VEFq+qFiOi
         a6vvZKf1LLZXWlbtMcV2aPL5s6VgwY5f2JCImiF9aMLlE0gqR9HJ2WtAlw4ieEG12Rq7
         gh2M3rxT6Dhuq9c/GXO+QKnxBnmz4Bxw+6i3lKIuYGJPbYMAha822JfpV2FTc6iIyi3j
         nLUJKEsmlgohxUyOTa0P9T8+bmxPChkfXlhs0v8kQ8720k6m9Z85ebkWjWEKrkinR2Wm
         YOdmhwQyTeDm62Fm0fVyXYitYizQO296lOt+oreZ0U/BhDsObirbnCzj873bO0tWj+HW
         NIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501034; x=1798105834;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1eIX0PMFXP/CfXz/A7SDRFhb8GZprLBzH/2gWuJF+/c=;
        b=qsybBg2rZSKdpwSc80SRmDwCGoRD8PNEE2AbcqxW4dqePLhj6/fa3iETvlPYqUnUge
         lTdqiS9ncdFhXH7xdSy8JQZtHyPfKqpVClIEPJ6xGEtGMRCq/YasaaUixnIJwNhx1rpY
         Som7u0QyElRvcWz8DLgHYRfcXEOWiLeTXMrJXDl1u1Z4T8cHBdnqb9Pr/o76/o7AUP4z
         qnRco8N4646dIZvY/KUPam17HPL21+/TdcaB8lQimBDIohPHxTLyhxAriFAzQjrULl4n
         nrosTvMdC43N0/L3UQLy0mAqVNiJMFtUE8im7mK9sBreBNEFtvy3krqCpVHB8Uxs4Cwa
         Fm8A==
X-Forwarded-Encrypted: i=1; AL+hErGesgqPeMsTlccPUEAaZENXuZTXRMJxkNiGCt+KfuVEFANa7vqoigjKYtv7exOEBflr5bFgwfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLsxFik/ofpSXiQz2QKOomIDWbrRWZ8yfVW+RoBuAOhdflwGQI
	INJ+0oMxo2pM0igXwxwBBIZVEvVSWxMiLZG3uKj6bJVZhzEeauxN04qlntZ8tCnw75pW0mTA2sL
	GvYTP4X+kdxWNwajraTt31LXfEYq8pC5uxInqej5O+IjHrpPcU/Vv6x68kw==
X-Gm-Gg: AZFdTZdDfvOMOXcF2dt1Pf4YJa6Z4TJoCUla7/2sCK3Fe6aV1qqywF1eRu8Ddu1/Ae7
	KLBT+lhf7P61sIcoB07TBzldTAz6xrAXLJBcA+VP31TTQ/HNWjMqrWXNJGg6Vqh/D7b9ugob+dN
	tje4Vml6pll9eyv7lLvSRJte0EErjQJjojtfeIg3y1oR3L0Jhmi8+Yeu5jGbiY3jzJEkokMwdD2
	F/My1VakpwPYTfK3S/HEX2RB1f8z3tbncNMrcWkcf7t3F5jpIvpShNX7jBJgm5Zx3Ck4g83MbUw
	XmHxwtio3vo5aqPscwoVTPmyHh60xaaj0ebsPb7vPNLKIsfOwhk2ovjp3FGlUf+92Ynq5zFxEEn
	tkA9s+0UnNrKwnmzzQ2Nh+uwR7ktvB3ReDDt215F9+IBCYvQLT7cRyJdqAJALmOZpY6fjuTfT5w
	K8n0C5zzjpQMl2HZb369fKOt71fDX8jK+fsknereI2YLgh0a9e9xzDfX0=
X-Received: by 2002:a05:600c:46d0:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bda1a5ec8fmr5123025e9.29.1797501034620;
        Thu, 17 Dec 2026 01:50:34 -0800 (PST)
X-Received: by 2002:a05:600c:46d0:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bda1a5ec8fmr5122485e9.29.1797501034130;
        Thu, 17 Dec 2026 01:50:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm236876675e9.15.2026.12.17.01.50.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:33 -0800 (PST)
Message-ID: <d3c4d1ef-e142-4e49-94c4-58f9faf7f63e@redhat.com>
Date: Thu, 17 Dec 2026 10:50:31 +0100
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
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
To: Andrey Derkach <gabin278@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Kalle Valo <kvalo@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
 Murali Krishna <muralikrishna2444b@gmail.com>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261210112606.345505-1-gabin278@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210112606.345505-1-gabin278@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 12:26, Andrey Derkach wrote:
> The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
> and probe sets the driver data only after qrtr_endpoint_register(). A
> packet that arrives in between finds no driver data, and the callback
> returns -EAGAIN. SMD delivers such a packet again later, but GLINK
> ignores the return value, so the packet is lost. GLINK can also drop
> such a packet even earlier; that is fixed in a separate GLINK patch.
> 
> The first packet the modem sends is its QRTR HELLO. If it is lost, our
> name service never tells the modem about TFTP or the service locator.
> The modem then never loads its WLAN firmware and crashes 40 seconds
> later ("fatal error without message"). On two sdm636 phones (Lenovo S5
> Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
> opens the channel, the HELLO is lost on some boots, here or in GLINK.
> With a 50 ms delay added to probe it is lost here on every boot. When
> qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
> which answers the modem's request for a receive buffer only after probe,
> so nothing can arrive early.
> 
> Keep the packets that arrive during probe in a device resource and pass
> them on once the endpoint is registered. The driver data is set only
> when no held packet is left, so a packet that arrives in the meantime
> is held behind the others, and all of them go out before any packet
> that arrives later. If probe fails or the driver is unbound, the driver
> core frees whatever is still held.
> 
> On SMD such a packet is now held too, instead of being left in the FIFO
> for SMD to deliver again. At most 32 packets are held: usually only the
> remote's HELLO and a few NEW_SERVER messages arrive during probe, and
> with the 50 ms delay no more than 3 were held. Once 32 are held, the
> callback returns -EAGAIN as before, so SMD leaves the packet in its FIFO
> and reads it again after probe, and GLINK drops it. A packet with a
> length of zero or less is not held; it is dropped as an invalid packet.
> 
> Probe passes the held packets on under the lock, with interrupts
> disabled, as the SMD and GLINK interrupt handlers do, and sets the
> driver data in the same section once none is left. If a packet can't be
> passed on for lack of memory, probe drops the lock, sleeps for a moment
> and tries again, as SMD would have done. It sleeps at most 9 times in
> all; after that, a packet that still fails is dropped with a warning.
> While the lock is held nothing new can be held, so probe is done after
> at most 10 rounds of at most 32 packets. A packet that qrtr refuses is
> not tried again, but it is counted as dropped too.
> 
> Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

FYI, it looks like that the issue addressed here is present since day-1 and this
patch is way too invasive for 'net' this late in the cycle, applying to net-next.

/P
