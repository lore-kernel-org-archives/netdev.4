Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756178;
	b=lG2wMWnPPehABCyjU+ZbzBoprTqI5Uvpt5TetVaQMJvH5O5DPaO7Qr9WHwd6g4iq5jBO
	 iVYxzJM1OQ63oAzBqR61g/kGK7mLyH3rFQrczedUh+CSDeisma3P2bglnLi6jF2D5QWsI
	 21Mm3q6K3K4TehFy4ioCY58G3RvZOegqf6S5EQ6gA/S6ppUcoCleYbWzmb/CyZAVvX51w
	 tSt4WbJ5zTVG2NzYAk+RuIla6JNq/v3+6aPBA3WmZxHNRj/LdEx4QrZb/czCJ8VIaT6ss
	 Jp3qYXtLg0S6BHwdbbInB6svFh1W0epPZig3sNU6o+X1KVROcF5tiXMz9bEBSP6M3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
	b=Qtnnc4rSvfa1IYoHac7r+Y/XnnpxL5UDEnddCs2npjWVdAffSYBSQEhH9safZUa2DUL6
	 SHTH+ALD8CTDNrmWJZ+UjP1blKIMQb3iGgTooi4pFNKDB4Ym3oiq+L+HfZpBg6pA0Jn5F
	 iC6eYREU3HLoqRkBonne2G3SYw3ppGqroJ799J5GiIAkO5SSZjvWcwjrJtfafBsPjW6bF
	 OSmgfesB0YTflp9S9e5vpnyAn03Ipip2zIXY6f0Y2YuXCs4hcAli2MVrpXxnE8HsfM1uJ
	 8lNfYsOg8AHgphy7BGDn+arzHCHWp8wC3V36Fjj+JIt6T8zNbPUloETOAaKsHEC+rAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEBD606A33C
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEBD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91c1f548f87so1498516d6.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756177; x=1797360977; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=tu3pqibwGXgBJTfPx9RnsRyBxzWTF5LTgzeHXusxzX/6KqpGjHpqI2OG+1RwbQa0cB
         wBKXyP87jD9fbxTkJV1D1MHEPK4mz6GbTHchmZwbyDzDQx2oZAd8M26yAwWRd/JQ3imj
         K5wZna+6nT7PKm/SvcUAogFAdevbOv0h+72JXjKBhNd5AbRpK/TnIkHgrzwXxGXTwQsg
         3neGdXeI+ibn1T3HBG38Raub5DMfMSVbJddYWWyadmITo4MpgMCIcAbTDIruE/ZILS++
         /N2kBENGXSpe4gQCOfktRVXOVjVHk27Kp+vn5l/UOlymMsGsE98E06Gd+LjLZiOXjSzu
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756177; x=1797360977;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=RxFgTH2BG8+wV5wlantigymfuuYITZu31Rea+MwVmiRKvv0C5eUmzmsyrkGfw5uTGt
         T+hBrpKteUhWyhWjDDfmRYRCxl0adp1FdtFXZ2wqJvqAGjYVjzOeJyDH62uDAw0OLlp+
         zaF4Jd0JxKPkUvsKdUImvTerPCYeg1cZNqTRW03/1nUhWOuKtrcOYoqWeVzoBmx0aoOg
         SmaY5Ah9TRCGLngbrNUwneo/hpZqd4uVZk2LyO0fPZCJey/e7YE364CGLTCA0j5AgxdG
         jX9/lSMOAqxkI0OWVmBSpmxIA4z9ipdnw+lzR18i8WjsSfrDh9L1sDnauVtHfnXESNqA
         Pxzg==
X-Forwarded-Encrypted: i=1; AL+hErH5RxDeBBihe3smHgXIKcx7QvTCAjqjBqVqL3/IT+Tqht+RLKrYaWJHCNG2HiWJNbdWpWYc9qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb/q+lz2GlKrzAVKjjbDxFyQAGj7t37BXPaFk3tjy5Q3QgUkJ+
	n2RGechMzNeUmBaLMVuN8kt3QixOq30v6jkvltwH/+gmz1vGKY0UbZMT
X-Gm-Gg: AZFdTZfVS3scsazXpyIyVp0cw6U5cxhraB4UFbjNgPrHuiw/D6vlRinTA8xH4unbaH8
	tOYzoCKVUnC0P2xIwgJ7WMlL/2gDfdWc6GaOI+Z0bsOLkuZrtBjs+V+eQMCwEmOVoA0+DxT1GbW
	B9SH8CbqF0x+BAvnjTYFDIBUiV3UH0HXXKlbu42Z/xY0cJw3uSx2LUhSLZH842N3W+oFwVFktoq
	YeyGG6BsCp2tBL1CdZJbMw6hy7MIiyKXGRQ27ilWVpp3VPnifdvG6bkWh3uvZXTm03+pbGLAGmy
	Y7SQCU6kvaXDvAzK763qJejtPZZtFJdjpOysnVBNYz5yKGHbV+5G40LuBzre+0upyNjCkFE4HY7
	bDxGiVzDnJAZqTW4JROB5F+zNLi9cGyt971fhJKORVX88R7NVGvcPnmWbDG+JKYEdhcEY0Q6mO8
	YVkLvXAEbgcAVTiDWrRdTlBl8+H8wM/BDWdbNZSY6c5vJfZs3wJ0Yat+4HsstLXJCkOxlhfElz4
	gMvCFW79C79fQh+YGj4fp9jXd6wlz7ghx30RNiP2B4yhw3ZhtBLCZ4rkD0MKpATQ2Pu5O+n72co
	NwHMX8E+zKYU8fpzpA==
X-Received: by 2002:a05:6214:3102:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-923c3710a57mr143256d6.46.1796756176681;
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:a36a])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm1451936d6.40.2026.12.08.10.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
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
Date: Tue, 08 Dec 2026 13:56:15 -0500
Message-Id: <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
Cc: <patchwork-bot+netdevbpf@kernel.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <andrew+netdev@lunn.ch>, <bjorn@kernel.org>,
 <borisp@nvidia.com>, <cratiu@nvidia.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Bert Freed" <toddfreed@meta.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
 <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
In-Reply-To: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>

On Tue Dec 8, 2026 at 12:32 PM EST, Todd Bert Freed wrote:
>> I fell behind on keeping up with later revisions of this series. How did
>> we end up with ip6 extension headers should be dropped at the sender for
>> all transport mode traffic?
>>
>> The commit message says that psp_dev_encapsulate() doesn't correctly
>> walk the header chain, but says nothing about whether or not these
>> headers would make sense on the wire or with the rest of the protocol
>> implementation.
>
> ip6 packets with extension headers don't work with transport mode psp
> sockets was already the behavior. In other words, nothing that was
> working before stops working. It's just that such packets are dropped at
> the sender instead of being transmitted malformed / unencrypted.
>
> Initially, I thought to fix the cleartext leak by making extension header=
s
> actually work. v2 and v3 went that route. But it quickly became clear tha=
t
> this would require a bunch more work, probably not suited for a net Fix.
>
> We had some discussion about it on v3,
> https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdY=
CMfjFnv1Q@mail.gmail.com
>
> The drop isn't intended as uAPI. ip6 extension headers support can

My interpretation of the selftest patch is that it is asserting this as
part of the uapi now.

> still be added in net-next. The selftest(s) would be changed to check
> sent-encrypted instead of not-sent.
>
> -Todd

