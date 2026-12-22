Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949715;
	b=2jdJAi9ZhwBNMpm9er2XYOq0E66NhwiSxxJr1CFrQtOMnbsw/OYcedsdyFZH9MGx+Vfk
	 uRIjsRzQVfQF3Iqph+v8W8gYiknZ6TBntHZsF0wWsj11Rnkbp0m0veNzDKfD0f4FK4LkI
	 K8q7vyAgftftV0RO0Hvwg+PWZs0hIkCRMlfUgbuD9gqDoZvi8Nrgy5No3VZKz3lCjzauu
	 iW4ZlGnuuVJDhSUe6Fzoei6MeNUG3hn1Gu1rIttOH6CuzpEN0I/OM9W65Z1gPR/vYnSJ2
	 ZM4HL7X+lP6nWhVqNRVrMQDIsZFx1VdhrfgFqgYINb5pbr6dGGsraSujWs1GuJMus/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uGm8Sv4K7nuV2hqT+edTfpTDEmlkgoSwM+QyZNbctDQ=;
	b=ksBMC1VLuazy2n0+4r4Ij9G85eBNFTg4tXR5g/Y2xooOLCu7ENQ7LJuWljVw3vnqgCyo
	 HDHOF1Mal3NffaU1KBynZxY6I8nAATmERsJvf3wZ7LR/CW/WqTmjxixoL7gzvNAmY/vp0
	 wMLYIXzTi0jc6ArYwU77WLIiArz0eZiXMz9SWCTjrDyGdZebr8vUEEjB77a8oq4BszXiZ
	 Bvy3uw2awIL+CkcK3KBjzCK66+XetYxBPMC4lP0ysNEgPPnnx7TKKJuL5YIYoO55IGzCJ
	 rcwcgUWtfycm3K99c4vW+Ww2XnGOc10WErFxnGFpQrvQ7kfxN4zdernkGIJ9hkeqbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUWoJK8b;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F05E606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F05E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUWoJK8b
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso103784f8f.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949714; x=1798554514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGm8Sv4K7nuV2hqT+edTfpTDEmlkgoSwM+QyZNbctDQ=;
        b=BUWoJK8br9/fDK+8dm+ph6sqEblra72heVi6zcEpiAJRVm5DbMFzfQZPtYU7m5Ns9N
         wsIuq5t+erh+h1CiFJ36g38qER06n37MdCuHvUkoK0nwa+dtnM/mE2hrTTtkBFqD5FHZ
         J+DPDWerKX1pmWT+chJz+FB0U5fIu0IjJqqxAsAvS26AuLQpZ3bKqDIGy5JZIlIrAK1c
         TZuXCjFhc0vY84DTTBudy1j+c7e+f8C7jtPEplQyyC6/7hjYPj4MnX8QFYRPj/uwd/5T
         zVXbfW2mSPsXK29TI7/Tf24Ao1R5PgkmmVg3kCZ0VYxT7rk+LkndBNEWMPBuUcwfSG1+
         osQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949714; x=1798554514;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGm8Sv4K7nuV2hqT+edTfpTDEmlkgoSwM+QyZNbctDQ=;
        b=zLFU+Acn+b2fTY9I+manMDMRQKnOJQFkSJqnAtszeqU6kkOmNNq2e6e4xgL0C0ARUU
         YkFVaGHvMtfEE7lGj4eCBj0RtLWNIMWLKGFLakbeCbEELE5qyZXesH8yiw54+tLAbTTs
         I+m4I+ouXrTy4NVuFkaxseYKlC5WmWubU3yknEE8lirGJckoNqF95DgMME1vcqDXxSTf
         OajfOzIAuCJW8DJLpxof7072fNNdc+V+hvyXJBRWiyrpR2dHeYfko8KG/6ANsZCmxuj/
         PKjR3lBbWarn0UC+JezMC1ppi2X91nF4XUJJ9v4sLi6+bXP61SiGliRQCx7xSv31McJ6
         TlfA==
X-Forwarded-Encrypted: i=1; AL+hErGCnHiHhXUdpOEPXk3EAyQNpbJcGTWPVpnRI9QEUZI+Oc8hVXevjx8NA+nhx66dMDoJhfA0Jvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuf4d4sH08YAzv5ENwq1CtPVmxTT33UGJ4iOqIazJG2udDq5vc
	as41Iq/g/I+Qm92Bbzpn6jGL0/j/qkUInpY39Nbba+SrCDmMRaCFGdi6BiJXFvMq
X-Gm-Gg: AZFdTZcMLkHcBwWHBHtJtWiQ/xrCPICTX4D7qBRUkzfKgDj7zB2eOjYEHvq0Fzbxv5m
	VrSUH2RJUHYp1y5wkIpl5tz8JUl084h7UAYJ3esk2V/oeReu53+ZcQRm53XDXK0BjXaVw+ihtEg
	WYpDQXcHVIyXabNttprtzZ9CVL9gDMfojoY6OfbzumFr8qB8AFXIDQT2jsyGSsM6lfCDqEr0oAt
	uJT3gDuaB9/RN9LlgIjhn12h0cFS2wM+oIBHIFvXT2tnJM82+mXu6hu0300KuJqcjwfgoehAd6i
	BBQWWG3nRiBJMRNWZd1+CzbS9amjBjd7/joilh8PcoSTG26vysxyK7j/mgj04q+dVO/q0HvTKjV
	KqoJgFjhtkV/OUZK5nrir0tfcMOAKbDRswpsuCRhBHXocPtziOqea0o/H/+Iw87rMihC0ZofSox
	RIF0zGjiDqZvMIc8+cMbY8j3z3NCmDtJbYZO7/rQGxPNlSA2UI1MDn+ABu1UqtZ1W/r67M01X5g
	P9fL+jyVXCNONsKsa2H70R/g0p925aQExMdtPu6YjmjOOal8BG8JXWJqy6Dq6O+4BKwLKunWqnw
	WTNcd4YJtIjf+1KgHXI56Z5IC6xnTYyhrkh/v8qle5ajvDGBZcaHRxf3T7aFabcINKqMudfkQB6
	4+3IdaKzA9eE=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr37810385e9.1.1797949713501;
        Tue, 22 Dec 2026 06:28:33 -0800 (PST)
Received: from [128.93.83.6] (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm306773065e9.13.2026.12.22.06.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:28:33 -0800 (PST)
Message-ID: <e453ece6-5640-4773-8924-57150837b517@gmail.com>
Date: Tue, 22 Dec 2026 15:28:32 +0100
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
Subject: Re: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd() error
To: Paolo Abeni <pabeni@redhat.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, netdev-bot+sinfo@kernel.org
References: <20261218100524.67822-1-fourier.thomas@gmail.com>
 <179761091358.382735.3629581070616433898@kernel.org>
 <6a51fe30-461a-43b1-a98b-62f6850c657c@redhat.com>
Content-Language: en-US
From: Thomas Fourier <fourier.thomas@gmail.com>
In-Reply-To: <6a51fe30-461a-43b1-a98b-62f6850c657c@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 22/12/2026 15:20, Paolo Abeni wrote:
> On 12/18/26 17:21, netdev-bot+sinfo@kernel.org wrote:
>> Hi!
>>
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>   - How the issue was discovered, e.g. hit in production, hit during
>>     development, syzbot report, manual code inspection, LLM or static
>>     analysis tool scan.
This was found with static analysis. I work on DMA-related bugs.

>>
>>   - Whether the issue was actually triggered, or is only theoretical
>>     (e.g. found by LLM and not proven at runtime). If it was triggered
>>     please include the symptoms, like the stack trace or kernel messages.
I did not try to trigger it. It is a resource leakage so it would not 
have immediate consequence.

>>
>>   - What hardware the change was tested on. For driver fixes please
>>     mention the device (and if relevant firmware version) used for
>>     testing, or say that the change was not tested on real hardware.
This was compile tested only.

>>
>> Please do not repost the series just to address the above. Instead,
>> reply to this email with the missing information, so that reviewers
>> can take it into account.
>>
>> *IMPORTANT*: If you do repost (for other reasons) - please include
>> the relevant info in the cover letter or commit messages.
> 
> Please provide the information requested above.
> 
> /P

