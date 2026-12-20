Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802353;
	b=rtao2wtO0VUBi7aR7Cix3l/ibWj783Focar2Tcrwqhk1Hn4yDgi5Vyg2gnhp3MHNAwt7
	 nr45lyKIygEGGU4d0XcT6nmAsLeQ8SR67dwKE1flUqX3d2p6gIyfKKTXxJE71Na2fPiQB
	 9Mkgl+P4urDSjKrc8CMH5uLyCoRJzCKfnWyyQqz2CTlUPOQKqGkZpDEKiiBYL3+6glg+M
	 rxG3x02QgEwL/hf1hWHybgpb89jq87qjsQwNWD2CkJelVsii2DdEA6uyf1UgoPe4yqsZD
	 X0rQYTKfgt5qWr3RTteYjPY0GXZ+fEIxpa18XI46KRIoJq9DdV2nrhJIWGKFdyNR4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=6DWv9BMlQynkKDP3RKCHPfzAT9M+BidNk9WcbWHbFbM=;
	b=vTqMuQh7AU0qSNCcp5J1x+DKlse6/I1IOHCHgWvHFR7PfVhgX3Vut9YaEB/lczWZZlNC
	 17KytMa0+YKc5FrZWKafz3xwOPO7ziiddfsVQCOUry0tLuxzB55+Z4e6BkeC9u+JQztHr
	 poiBgWnpSXoXKkAYfOPeUGgkQiO9RyabZC5Q6uboU/XNyVvUU4mhDKgbIOs+blS8ny1Uc
	 AoVjvTQI3O3im4iV8hDD24ODx25Vxrur1hF7iMZzvc73OzFtf/DOA83AcUtzWZvVx2+h4
	 YuF2ChInnVkJruOMYyd5I5cm5Q7do9UGzDmfj9/JRwi5dW/sOKXnJbLigS7DsKsHezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9K1ZKOC;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1356606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1356606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9K1ZKOC
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2528977b3a.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797802352; x=1798407152; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6DWv9BMlQynkKDP3RKCHPfzAT9M+BidNk9WcbWHbFbM=;
        b=L9K1ZKOCf+7Jmu/AXusBoLZOkch60okgKCXp3NFr8p1hfBGKAdchbqLkCzm56Qddu7
         KxiRmWtNYvWCE3nvupXpl3UefjsXiMPgaPVcq31LRBzT0C7neJSGMNLMGdJ14pEocvC6
         HUPaSEdHiA3oAjyAND0hSNhKFxlSfpymTd+9mYdIigX7HKHMZujXL3qTl/GY6pfWpwNw
         I//4QsN4/Inix3Zb6P1P16jPMhoucLIAXmgiQoRfSQU5SdCUPAm7bHNUOib4FzkCqYSh
         SuG2Rt2seJy1uaCixPEcO43ZTwZayoGXP23wkKXWyx76twxHNH9GDIaILz8O8HJItDdJ
         s6Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802352; x=1798407152;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6DWv9BMlQynkKDP3RKCHPfzAT9M+BidNk9WcbWHbFbM=;
        b=migE+vJmQ1goIXUyvw2gSMgeXFhwe4Rov79GvDD1kJgsOm0JATDT4MS2+BY0tyDWMI
         C/T2JP4/tGv6Nxap20IDGa5X6tO3HRFUIDX3NgDAfkcfQ8GuSl1agA+zpe3Jc8GnUQB2
         cOO8818ew5DZuK6y/zViahniDkRzZ0e58eyaGjZwmN9wqXwFXQEp674/ql7fJFWlzj8b
         xLMWY7U8jJD6IDKdqLuTbgp6G5qkX4xJfXTzO1DL+doG25fMXQWcR7WtsONxhAihUSsu
         XYabE7PKYZS3Cd9AAl9nX0MzAYpXJxPSa8Mp/Wg8+VNOPW3oltukI7Wj+VJl+Ayggu5O
         5biA==
X-Forwarded-Encrypted: i=1; AL+hErHw6nrUxFQRCtVQwhFP5WLDdakd5ddLlp8MJYjUvIoBBMsecnZk5kt6fYWNBDhFnOMi0YW+gtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp7rM5r5rkFAuWpTBC0qhQVeWWBpqxBQWqyk+uI5act86jNSmB
	JKNaQX83fOzLy2AZ62UFbpY7qI415sb5CrofB7TDIVNCTIK3oSkV4ZrL
X-Gm-Gg: AZFdTZdtUFtrhRAdBwwNAgnlg6luKlCIdHeSw3dNYBEnyxzVyl4HfXVo/rRxEP3p4yp
	9VF35tRQo7yRM1pSFx+QVzxYqSgkm70NZkFr15lbtbtocqRrQ4daVFk9BTbioVpQaRMT4OaKcqW
	hu9ecavBkhyyXgXIfeYL92FowqW+dZQXD0F2sPp0nv3AxznfHfhdUDHaw8cVFAS+QDpsBCvc5+W
	koln2S9t7LSKw5lAwvNcT8Pi5VVcdJ0EAICNmsM5lWyy+x6GjJEZaElvQvAopSACT52eEYyNzd7
	d3Pp+MsghEscqaTkgcYKRhfypuMin3qA33/oiS8KdPZs4jlQ2/+WecoXHWciKJX0juWtZlUv0Rt
	TqK9kHx23PzM+jYJor5TsHtfMa4WrO6Od82Rz0Y4WAFlJp/ixjylJtrMvY9fHcMDVayxK8Fg3A6
	W4ZN+inmjbKS+43vJ7OogMA7nBUuvnV8JiSLjsmKEA3CThSBA2OOdpbSMNF6BjC+qaHNjVn5Rmx
	YVz2UbTW8UTSEzIiBwNddQHd0j7UdWvPq/EQT648OseE7f1Yv7tcsE6eJQ6bPeVu/A71asaHgA5
	kkXr/fnUcZ6dqsmySxTC74ZvjeAvRTMrceXKGEpnoFfsCB8Pj40=
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr3741945a91.34.1797802352158;
        Sun, 20 Dec 2026 13:32:32 -0800 (PST)
Received: from localhost ([131.107.8.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939a3casm6749230a91.0.2026.12.20.13.32.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 13:32:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 13:32:31 -0800
Message-Id: <DNPVQUH5HWDF.33RU3WL4Z5XR3@gmail.com>
Cc: "Sergey Ryazanov" <ryazanov.s.a@gmail.com>, "Johannes Berg"
 <johannes@sipsolutions.net>, "Andrew Lunn" <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>,
 "Jakub Kicinski" <kuba@kernel.org>, "Abdun Nihaal" <nihaal@cse.iitm.ac.in>,
 "M Chetan Kumar" <m.chetan.kumar@intel.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
From: "David Westen" <davidlwesten@gmail.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>, "David Westen"
 <davidlwesten@gmail.com>, "Loic Poulain" <loic.poulain@oss.qualcomm.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124172627.41847-1-davidlwesten@gmail.com>
 <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>
 <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
 <CAFEp6-3bFjv4C99pfFtrND-WUdt+2ujTicf9YVyiZr4t=P97Bg@mail.gmail.com>
 <DNO05NNZX7D3.B77UG59WC6MN@gmail.com>
 <d81de7b3-249b-4baa-9908-00906b0012e7@maciej.szmigiero.name>
In-Reply-To: <d81de7b3-249b-4baa-9908-00906b0012e7@maciej.szmigiero.name>

Hi Maciej,

Thanks for the feedback!

On Sun Dec 20, 2026 at 5:12 AM PST, Maciej S. Szmigiero wrote:
> On 18.12.2026 17:34, David Westen wrote:
>> 1. Explain in the commit message that this BIOS has no WWAN _DSM, and
>>     that the modem crashes on the doorbell path even when it is kept in
>>     D0.
>
> That's for sure a good idea - people otherwise will wonder if the issue
> isn't just modem being put into D3* instead of D0.

Will do.

>> 2. Add a DMI quirk list for the doorbell path.
>
> We don't have examples yet of systems that need D0, nor certainty that
> they indeed exist so adding an empty list AFAIK makes no sense.
>
> Instead, let's maybe add a module parameter to let people override the
> automatic D0 vs D3* selection without having to patch the iosm module
> and re-build it, that many users could find difficult?
>
>> 3. Keep reading the _DSM and use the doorbells only when it explicitly
>>     asks for D0L1.2
>
> That's also a good idea - if a system explicitly requests D0 I think we
> should default to D0 path unless we're certain that the data in modem
> ACPI object is wrong.

I'll do 3 in v3: any _DSM result other than D3L2 keeps the doorbell
path, and only a missing _DSM result switches to the host sleep
messages. Systems whose firmware asks for D0 keep today's behavior, so I
think 1 and 3 together cover the concern, and the module parameter would
be redundant. If a system without the _DSM turns out to need the
doorbells, a quirk for it can be added then.

Thanks,
David
