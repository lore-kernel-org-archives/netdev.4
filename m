Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724477;
	b=XmwDaUKX9ult8ebtXYdarXTC6hisQwP7Dkhz60IItK2RMoPDf67FuXKKEbmesx9RV2rw
	 fiEBUkLlNNTlWMwv+76fnIKj8uZ/u5iep4tCnYnKoITs7qSOMSgKL7W1NdL8qo4CxmTqH
	 DsTp7trFnT3pSGLBQSnaal/RnpJcpRuocNfpb7fh3XOtx0+j5qwm7NfFRMw67gWsIdMkQ
	 dYaRPoLUUEwmtBQF2v+cHKvZaqhrSAA5Op1/7OhrGhTPd6UhfrMm/LpPnU9DMLEJRaTYt
	 2Ftih0elcUH1EZdTcFCENKFMe1HCf3Z2zURCyeSfJSatSZIXppPI1wTU14+Ju3hXTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
	b=DXI/Lsr07h5zAqVKjHCreae5dWW2kpMHjRWbyzYC2+z+hKV9C2BBQqczdWqE+Qw/nPBg
	 lF6EOnwwWT14oYmWAkpGMLyA4GRmdcccWDRcLYG318ELZ1WPTC1tX94L31xJ8TvzNrI5K
	 Oq37AgM2Jlkhc4oAFZ4IssJOgPPHO/YZsp+hJFdFONXpb/wMC/jLJgjQEI/fPCYaTZYM5
	 ge0AabUYj9R3LvtcnAPpnRRHwRqqtXYZ9xbdO6/Bzh8vEKSE7v2eQC/RFoU3ZdQYdDsXi
	 O6NkU043rw49e2dMKlh2/OZ1+mXAzHgbtVQK3FVXDCCqYqgq1wvwqjCIHkAnw5WlpjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxoCOy3s;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F93B606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 10:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F93B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxoCOy3s
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1325088a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724475; x=1797329275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=TxoCOy3sgimw2ymg4IURPP3gZ4Avuj/1Yzo7IWutpGY5fIFTUkczj38A1CPeioyRwn
         Nj5C1S6ctd9B1x9fESw6/Vfj1oGKon8MhhzDK09yOObjbnIHzyPucT1YCmqhgUlPbjCA
         ReNC66TQg5a7yjn2KgVcvf8zzv92qlI7yBPMfhx/v6VQ3Y8VQNw4A/F00EWKPtQcJyRl
         JiuuHNxQzhLI6IlaHLcaJseRLYX40CDSIdJewvVZMEStvLxXQEdkrJCzVbBVgj6MxEWU
         6TapRl5qZzCpiA9WYFhz4XYM2KqKR2JbxEbp9serL/Kl+/HDo0QNdofP0OuJwvRYZnEA
         OELA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724475; x=1797329275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=RElqGRGap3vAtfqvXaBO58P+Vg+ggsGQETpWw9czWqbwoxGVKz25rNyI58PXSgW9Xo
         yCNwVUUpG9DIIVoPsrsvig3J2Zi6Gq3FVoWMLQTA79C3bzMAtuUYlUbmdQMUomqou+/u
         PpYWqNafo9UR6iPK9zojt9HafnZzSqAWmjdyuD+6rpyjQwgwYZPAiaXnvcSY38ym7cmM
         NtuivNWn67J5SezdA5vlmhys8hmUwc+B6bmU+LkAcOL6xbZh63Upcv12zjNRpWMYMXx9
         wGyXeCU1EPzIvV8m2q+zllD3PZO97YACbmv5Lscy1afRrUyHjVDhaeXaVy79MZ+1GnKN
         xB/Q==
X-Forwarded-Encrypted: i=1; AL+hErGlikXjBjU08bIXbq/HPe5aW77cYXLjjsSJS3qqWD02uhq4AmMjv+QIsQgQx3LhqLOeEYnvtC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z945dWFJpifCVWoawIU8ja/GTh/d8DMsUAY/j/3qpueeaAhZM3c
	LAMmUXcZKhPGKDIQKwBLYqKxCcEy7l+nkzLUjvs/cYt11CfmBoYcF09qoTHMUonWUJgWvw==
X-Gm-Gg: AZFdTZf+yhWXWRAcFCm1hjYoFLjPyCTpjSmQNs/XwkRvftMPSbKzaPSNWqCU4MBGE7t
	7IcLL/SKHw3U1t/o0yICL/O8IprMuV8ItBG7AirOQYJmTqDnU+jhvauAk9+4kbi9R3uJo2crtLu
	wCclikhSbA+ey30WIhcsV/nvgaDKmieMH+Yu8yQN2x/QPjmHEs17Hj9/U3eEa2+aLLT6vym+LgA
	g1iBDg9mWnaZxJ56Ut4UIIoNgAP616pVJo49BECJjXH1fGL5mOuf6Sxi0wghmUTf9+1FnqKxi5h
	ON/IjCOu2+g8+l45RgFMAJLGQIKuMA/cbBty8WVNH7dxhFCeIe3qHck8Kao7N5npyMDkRecNMrT
	IiSbQfLjPMz5c6N140t48elG0wSOxmIW7NGfOKWkStAQJEMA4YoHx8+Ddqban3u8dbA7U5ZJhyO
	PcRfKuKohyQLjnnFmSbWryx2PjwnDgxkw/tuoyOJ0ZCdiEwtzt4dCozzLX5oNvk48Th372KTmMP
	048vyDGksxDAr0lOfhw9RK0oooW9ayfgXAt3eJMXo8A7aFACOw7pf9EuIRvYFLA2jCeZ3JfjWYO
	IkQjl/RGVmBFQSwD9zCjtpkau/UhwL+vLQnbrhR1Cwc8Mpbjeo7KQyxuOT6BrKMQenXyT9MNNiD
	ayk0bK4L1q36jJ4Q6bXhRnn/TtvS4WoyBMMA1ZmlAa3V9v/yiuLeWObnuaoTp80qipdNaYycNfw
	BWPoJ824tCsAVqsvpTWl79rqxrEssKm5bVSitOPKAEN53oBm6mFK/NoxHhA3zH5A==
X-Received: by 2002:a17:907:96a4:b0:c2e:4397:7c82 with SMTP id a640c23a62f3a-c5576788aebmr166880366b.6.1796724475101;
        Tue, 08 Dec 2026 02:07:55 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm506420666b.56.2026.12.08.02.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:07:54 -0800 (PST)
Message-ID: <e90212c3-4c52-4c78-a91f-d9c2bc4db0aa@gmail.com>
Date: Tue, 8 Dec 2026 11:07:53 +0100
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
Subject: Re: [syzbot] [batman?] INFO: rcu detected stall in rtnl_newlink (5)
To: syzbot <syzbot+2e90866706ad999df132@syzkaller.appspotmail.com>,
 a@unstable.cc, antonio@mandelbit.com, b.a.t.m.a.n@lists.open-mesh.org,
 davem@davemloft.net, edumazet@google.com, horms@kernel.org, kuba@kernel.org,
 linux-kernel@vger.kernel.org, marek.lindner@mailbox.org,
 mareklindner@neomailbox.ch, netdev@vger.kernel.org, pabeni@redhat.com,
 sven@narfation.org, sw@simonwunderlich.de, syzkaller-bugs@googlegroups.com
References: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

#syz fix: net/sched: taprio: do not replay missed entries in advance_sched()

It is a duplicate of already fixed issue.
-- 
Krystian Kaniewski
