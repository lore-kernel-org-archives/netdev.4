Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812971;
	b=v8/NUI8/3wbDfIVe1MRGipk6IjlL4TMqwK+CXi1gFDe3EFjZ9OwAIyPCC3WPD4GyD9bQ
	 ebkRypOCjUiqD56oWukz6Zvn9m5FzHFQfJ7XYd8kT0ORkO4r1T3/hnCxLtjWilzYHq5Bg
	 yT5sKeBwuZ7MjDoqRxR9SHJ6XXw98sstGv2vuaKLDW3HwqqYh8MQyjtRAHGsGUIvS0du9
	 aYmKarMwot9mauQw05XcECu5HdMIVZ/MBAcpD86GzaQgbcUac0y6oni+fF8btrAHMY3Yd
	 HDrherCSAGn3PSkT0TMmUUGCvm6VdXHKuMI8ukiHF7y8yOs375SJTE0Z5ZgFZn8ig1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
	b=X9o5ZqMEyn+TevLwUTagZLVGGYyxxsE1NWF2tnuh0YtJ/cIk9HajCowCDw88PMk8sjev
	 eJb6z9KES3IPPiV/TKOSikoM0eAC4H57zt1pbGG3MBncaMYM+pBuelHJ2N/UCJ1HGY9VC
	 JCKRFl7nQY9SVE/kdEzk+E/t6mHDIvlvqNNOxvAgIW+40e/G/eo34ZOVsNXc3lL0hzrv4
	 yYsOVWWdLx9S+qWhXvsgHRkxm9GB/gyaZXnlER+1j2HQ18cPzot9D/Ty86lVWaQxHpuo6
	 qKyH9tm5viui8d/GGK89qpkpCJXdiW8MwJ1GBG1pbxXh64MHB5MdylOdeDjvTwGcBdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjmy1epC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6045606A689
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6045606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjmy1epC
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9525216ba0bso1065091185a.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798812969; cv=none;
        d=google.com; s=arc-20260327;
        b=k8fpFCl4PXHuh+g5fqFYLJsqRTZPi1kM1UX5at2obtdPNVeKssckRouT8Nec1/EvUK
         Bo1fRGn8R3AoyEoUvTp3v1T4uxHmUM79y8hIlVdoOytUAW42U5WszKAEwpttEKhua0iw
         v+gLiVXjcOwYBFXroE+qwjmr8mZlfIDB3G1nwTPxk+eADG55mIcdbpGKMb0CvIhKb3pb
         VupekZ/zmwF0VheM7TbiaPdBhmhd6mnlPAiIWEvtmuUW02HpPulWx90cwL8H21BnbHn1
         uKf71QQxYaJPUd5IHMonmfpzWtmNrIHrpbo8n5KbICpHNc+hfGWdqXmnNNsJrngyJuJH
         Zw2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        fh=9U+Bkg8Wlah+hBOZENsq9cwCwlCygnAhA297qZ9ybQQ=;
        b=AlIWF+QjDEK4njBu4uEVYOS8Bgq2ZEiwk8oDsY6YeU6/6f62mZZWR6RGTgkry9ZObF
         SChoffzka2qeEMbxG5V5g/SGlo5cQLSGRjw/2vFeRV5SnO6RqmR41oDmg2bCu1HGGztu
         Ot3bA1tQ+ZL8XoZ6euaGHR+enMHuXRED19wVNEYvWKnHJbzhR7HkzDIfl15V+mMzw8Ek
         dlmbYWprIOPkd9J9Hl3pj6ttw5T1kjHMv/o2bzUXUBe1GDCvJvrQbFV4x0XPwaHZXBoW
         G4w5lFnsvajg87tgUut97Cz98AvMq2gIwq5dyTvTq3sc0Pxjh9Pw00xeroAUUdZChP5y
         OaQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812969; x=1799417769; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=Zjmy1epCR4PjO16S/HKobV7UDOq3429jDtGdUPqWCbazeGaGTr9xussRVadz2hqvpN
         P5NFh2kjWarhIF3+zd1nk6plUVaybpBktC1Mt1rE3jn7NmegnwAKAv0OUxkEDVzHzFw0
         wNlqom0trOQxG6QSjQ/s9/kKJvz1J9kQyI5OLspTomVnMXS2ElUNIgdkWPnUiHMIuCsI
         RQIwbppKfWjH+eY5SYHThhJq9gKfouZeaFm4BzgzUAu1Kj3eNPtUjNWKeNokVeg8I4jb
         ll0+UsFS+i9MbHQ1nbQLMshTV3/MDrcYwPowucsoUH44M+lF2NzeRNgvgOMxe0+rv1yS
         UBdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812969; x=1799417769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=Lr2oqVpZdJzYamfcN+VG4WVJuTe1J1K/p0+GRkItZeIqGd9rekrhtO+Pho/vwU9+Lc
         MKlAZ64jq7db4UkxGNlcVbnZi/S5h3sNcrEjaRFxlyu04iswcKJGh5k5UAIppOGOYL0U
         qIVx6RPN6AcyMSAN88sG/o6BYrH2I93IgUdTPhL3xVT7ovP+1yPNY2NyfW8EjbK0gQqj
         /69xAuzI2x5R2v8oR8ICf1/DS6Z09L/pF8WKlYb/L9DRObCwgXBqJIKyH73bHNCPd+Lk
         lsGGHS0GtXN94RCU9RC5LC1DuzFTsDJ4jkDhi8cxgwpGkK4tXPuZ4+OnoyGwOPRyGWvV
         65Fw==
X-Forwarded-Encrypted: i=1; AL+hErG4bFe3zprF+SJE2x2VghLmXO4luL8I61eMh5UZstgGsBHPy4aNvGxlWvzM0Tu1yvk6CW82JTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1geytWvLFeZX/RYaNsq5tg+MGr0esBgAjh8kRq4o/cJk/q7c5
	/9CX+IyLtjdyrAQEXqgb/Zp43TW+VLHs3K0GDdwQ+8dPGjs7/OO6gbQf04LQDbSZKZBVA6CVOFJ
	bAu8XOls8oLR8WWw0Eqo/ujtH6i3XPz0=
X-Gm-Gg: AZFdTZfW5FL8uViES4FCWt95yBwqTd2Z0XRFyaZzYcQnouPOgNrWjF23tjIzifQSen5
	yGUPJeev3JkIIWiwmYaBAMSqopMoVE+Lm/QZK/Rsw6zd7IhRoK63SuCKK78k02Xc+QmDg5eJNbV
	6uv/VM4bYN6Ekig42R1Yh26OFvnqbyHs6YpCy1s68cPeQJsTzHgcBDSUQMqOruRd/MfjuoBZ9PT
	I25PjJ7Uwkkh0hyQI1ryU3XPs3IpMb+/TKxGDW5xywHRbvPKYG8FD9V4Q4Q1TXmn6QQPP5W58rn
	Nyqy/KxhGX13AFVqT+d2DfQQCHmmV7JbfDLLNJz3hWkzLo5tFLPESXDdAX2jE+hEi2HMC1oxsLB
	Yotx6EUOrxvI2S5sdT9JXob0l8P1qZsu/yyCcH6N8G5WA5l4WLvolKZdSVw==
X-Received: by 2002:a05:620a:458a:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-9562bf080bemr5972194285a.26.1798812969296; Fri, 01 Jan 2027
 06:16:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <179881116186.3287.4729949477106795643@kernel.org>
In-Reply-To: <179881116186.3287.4729949477106795643@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Fri, 1 Jan 2027 22:15:33 +0800
X-Gm-Features: Aa3M54qVqlpUgPdqbYR9Rgb5H8J-hK5FVOOxspiqrjxeWyAUtAOPUng2IXtADDc
Message-ID: <CAJwVaMJDQ-UkRCi1nbviJS8H8JTO-+3rQxzh9DQoAcpAY1m97A@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: netdev-bot+sinfo@kernel.org
Cc: Stefano Garzarella <sgarzare@osdev.it>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Yes, I reproduced this via /dev/vhost-vsock on next-20260925.
 (KASAN doesn't detect this kind of data duplication)

As described in the commit message, I sent 100 bytes, read 40, then
added the receiving socket to a sockmap with an SK_PASS verdict
program. After sending one more byte to trigger the callback, I
received 101 bytes instead of 61. The 40 bytes already read were
delivered again.

Thanks
