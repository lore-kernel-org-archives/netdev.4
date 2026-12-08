Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721602;
	b=Gcrpdunox3tA4dQLvbgK4fLWodr6ACXjRBXlTQLy4yAvA028DtoiiPvadPkq6lEHY+qn
	 bO4yKRXAl/eJDrJaOcXSDRuQgA5K0TulnMUDLv4721pmmTXrbRT6xi0DriRPpLv2ZZ1eP
	 sXQrYgvgrTBo8QVe+QxmT5mhXfW4+kFB5zoVblshK1GmyvqsMC4OcARESe29mxcbdaVSA
	 mdfb7542wWnR3AB9wSPf57Mkz15yUer49r/SPNkjzob2x1ia3PQZg4TqzhXBj1hcvvJbI
	 DItZO80pQsN7fBmyGneFVmXnyp9ir3Ig9GvUMToBykt9S+kwBMA3hZ0hnFM1kazc9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721602;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
	b=I104f7BDdQsyalajundI8azvj8XeRqwbvT/qqjtAbhLyBlp4TgLUtxh8Vau8y6HgumSP
	 5ViVdjN/Iq3XyuhYFGHh8G6XPtP78NNFgvpc7viAX9egyAJ36JXz7dRMBEyPIAYfVR5WA
	 iOxXK9EYvdkpqUPxrrSCLtQ+Lz2OWQLB6XhX5LESZOIs7/9RB7csTPOiojMmTch2N4SaS
	 GMW2xfOCSPQmsSnle8s0tvYrkkLTjsfOJTRX9HwMxnYfeBgGFCtM1BNIouWzagcsV/Tms
	 1+pmx8Rx10OGXGV5K5STeWYvuHfWG1NTrUucCwfcWP4bCqnhOrsU780whzIT43ZH/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NRej0XjZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nkMRrz9D;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE4606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DE4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NRej0XjZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nkMRrz9D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796721601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
	b=NRej0XjZ86GDlOF4noTHrKEGnt8ZzpDWLJ2Vn0Xo2w21niEgppJpp1AHdiQvcWIcVLDb59
	hsX81GYDDHaOVJeEJgGSOzdr1/zaRW8dqpPL2rZaTz9epgtHciwACfVSIWqA+7QMt41TC+
	fQTlwMPf01geJ7taa6xDbi/SsujfYOU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-153-C3bt5ikJOCqG2s2_V-J4dw-1; Tue, 8 Dec 2026 09:19:57 +0000
X-MC-Unique: C3bt5ikJOCqG2s2_V-J4dw-1
X-Mimecast-MFC-AGG-ID: C3bt5ikJOCqG2s2_V-J4dw_1796721596
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so38449735e9.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 01:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796721596; x=1797326396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
        b=nkMRrz9D+gizRjZ6Q906gTBvNk8Kyl3AQjLemaJJqmIjKISw5h/z1FrGq3mt6jFG1m
         gbKjiTt8LjxasoBFOqAV5eVQOSNwteg0OwygnDGJGuALW6fQZ6MrruF+PaqPI/bBZf1v
         CvezPs6uvESih/kDBKDYDev6iLSrePy2LuviUXt2Eu0BnJb7w0ai5cJy09MLeOM6FYnH
         E3DFAdQ2cm8dzw3ythGMzCQXoFEzupuENTAipzwaMayfnEZajGuEvyoAT4gXXOSlKPjl
         jJJ6P2SimLx+NyL6wgHBlQxcV1KGcm4eaAEZYoSX3b819soRzi28ztvzmiHM4+/Qx4Ep
         5kBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721596; x=1797326396;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
        b=1J7TG+8YRdx7xQN2Ma+Cld7rZePYKc8qdeicvjZJhbguuxgnLzTNccjA9ufBDhjZ2V
         h1k1gAiHYbm4Li7krx4Wf8nWDRzG5nCKAEpOR4PIyhvAei/eiBOQN2+aUIQnYelafhI2
         YKijOixKaGIRkqfZF+JA4v3Gnxrji74VrsBeK9/iatr7S81No0sqrEiLjgxmJxX8YF2h
         nO800Gfql/DFsWZgOJPpMgr0jbPwMWNU11454z/wTEeQzuraRAWO1J1TpnVXFQqCxYim
         T6/oT9TyIRQiZ2rIsA+vikRdO5swJqEdF7tav7wgjnZgcSFtJvsBh8r29+3oTnEUScLi
         RxNQ==
X-Forwarded-Encrypted: i=1; AL+hErH1LxhjwT6NCz+1ayryNpbvO5R0YEuEUWOzzp6K7/Qd9rTSZ1nSOTYKx9KB1VCLS2ZO2nQw7zI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XguC5q7rQqB/inETev2LZ5Xxhf4rBhNipAd6co/oiy2uS7680
	LXdVdMC+ZPA/RNFUQWVGpknH0qiKVP8leiq1dBgxmVc8EX+CT75vEM34cYpCHgVAUjaWOX/zxDY
	/g9xURYoGYI4P9QW4vYcLwUPZ2WbfnAq2ZiA80d4TXnV7Keo16ePuah8ffA==
X-Gm-Gg: AZFdTZeVkrznib+DLDWvtCLPQsMOMbPUQ6tGAnuZEnUwZFtz7os8SFZ3EPkeN3Arbdt
	RmMxP4G+RUlh5J0fLxfWIOHbYzXhGCc3U2uGmrkziXCMVcpLgwAMSBINP6O6F/nnJiw5xv1WBFS
	oK3h7g7SKe0K21IcPofJo7DhV95lXuprxBxDMVfEvqsHPz7xgzM7yf446xiJw435YWI4CN+uVXr
	vyezlZd/MZYlJW8tb7Q6pZMdgFZl8clQbv3YV/VnRc5ahkoxhTPuwmMmQ/QzYX8drRDvEx+zS35
	jGzXttZwK+JmyuPmTy4t2CqytuKhccQUATxSi+W7McKXMi3LBNafGPYNUymTGWierOmauMX8SGw
	0sE673VKrEkTvmzvlUBefVqX0HQTTvUmqEkfq/kL+QL9RTE8ih9dUTktzrGljPhbQzMGYypNhwT
	gR+lEKiMJiS2qb6qalqSNzaL7yWxYi8ge5Yr4GP3D91SI=
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id 5b1f17b1804b1-4bbeb879cbemr257922115e9.12.1796721596255;
        Tue, 08 Dec 2026 01:19:56 -0800 (PST)
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id 5b1f17b1804b1-4bbeb879cbemr257921595e9.12.1796721595809;
        Tue, 08 Dec 2026 01:19:55 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm62726705e9.6.2026.12.08.01.19.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:19:55 -0800 (PST)
Message-ID: <cf7063c1-2073-4768-bf4b-d169a406b7d5@redhat.com>
Date: Tue, 8 Dec 2026 10:19:54 +0100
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
Subject: Re: [PATCH net] r8152: do not (un)register the PM notifier under RTNL
To: Hsin-Te Yuan <yuanhsinte@chromium.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, hayeswang <hayeswang@realtek.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org,
 Hsin-Te Yuan <yuanhsinte@google.com>
References: <20261123-r8152-pm-notifier-rtnl-v1-1-31e011a2ee51@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123-r8152-pm-notifier-rtnl-v1-1-31e011a2ee51@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 13:29, Hsin-Te Yuan wrote:
> If an r8152 Ethernet adapter is plugged or unplugged as a device goes to
> sleep, the suspend attempt and every task waiting on RTNL can deadlock,
> leaving the device unable to wake up.
> 
> In commit 5ee3c60c8d3b ("r8152: fix the wake event"),
> register_pm_notifier() and unregister_pm_notifier() were added to
> rtl8152_open() and rtl8152_close(), the .ndo_open and .ndo_stop handlers,
> which run under RTNL and take the PM notifier chain rwsem
> (pm_chain_head.rwsem) for writing. During suspend or hibernation, the PM
> core holds that rwsem for reading while calling wg_pm_notification()
> (registered in wg_device_init()), which takes rtnl_lock() unless
> CONFIG_PM_AUTOSLEEP or CONFIG_PM_USERSPACE_AUTOSLEEP is enabled:
> 
>    Task A (open or close)            Task B (suspend or hibernate)
>    rtnl_lock()                       down_read(&pm_chain_head.rwsem)
>    rtl8152_open() / rtl8152_close()  wg_pm_notification()
>      (un)register_pm_notifier()        rtnl_lock()
>        down_write(&pm_chain_head.rwsem)
> 
> Register the notifier in rtl8152_probe_once(), and unregister it in
> rtl8152_disconnect() and in the probe error path, outside RTNL.
> 
> Set PM_NOTIFIER_AUTOPM_HELD when rtl_notifier() acquires a runtime PM
> reference, and drop the reference at the post event or right after
> unregister_pm_notifier() only if that flag was set. Otherwise an adapter
> probed or removed between the prepare and post events would drop a
> reference it never took or never drop one it took. System suspend now
> also resumes an autosuspended adapter whose interface is down, which
> rtl8152_runtime_resume() handles.
> 
> Fixes: 5ee3c60c8d3b ("r8152: fix the wake event")
> Signed-off-by: Hsin-Te Yuan <yuanhsinte@google.com>
This late into the release cycle this kind of issues are IMHO net-next
material. No need to repost, I'll apply the patch there.

/P
