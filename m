Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325755;
	b=OJi00Nk+MJaThDpUCqdXTv6mkc7Fdr+XLvKhir8cj234xeowbRdEMbOdHsRm2WqX/8r1
	 uHdR59s2bHDf2rgeYvB87R0iSF3voNtBKgewtVr/uengqDpb4MjTKgnxwgEBIViheqVTF
	 s3rwohTqr+T5naOlUO9aSsBFvIPLfML1q8pJgiLQosh6YL9HVGMp5ww8kSvr/9hxKpaj+
	 BUK5Hxy0j2FaL0JKiDXt72Uj8Q7NiqdDDI76nh/4PJexHjInmcfnkkzhINmpBYe2/mx9d
	 GaDMic8p/J5z4FcLBC2ofqSCTSCG9jnvTgTnNfjcjFUVcF+dOoOV7fWrm61ZIhq4/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Aeoiep/l08baRKJuKiIoIHwOr0PUsFlNhM+Xn+CQbG4=;
	b=AYVtKXDtvFkE9DTwo80+lrci5/phufwjZfa6V0JTnvHkOVVlkmtYPOlWPkdEH6MYHl2/
	 AwPcKSlZHzGMegfVLZhRMBo3VrHdQ7ZYzr4MVLGz2+PZdhE0t7oGVeVVKxT/QfzNhNXGH
	 PYUmqEUld1ol4i9zCCVONZlkUmzd374f5K1sslFXFD/3sa3mEl81uisQ1M+Cr0DRWIYO6
	 dwDUkm5mIQpqPbjU4MY82hCwI5dTCDZD7vyrcGEAxvH2YPS9XGSPBxUpAvNBjuY41qGQ4
	 cFeMW083wsju9aLCyZH7MHBK6e7oATPjPbnJDxDZRbpC+7xMZsVK/JZHFD1eB/8zwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cyeSsu9g;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BycjM4Bh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DB2606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cyeSsu9g;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BycjM4Bh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Aeoiep/l08baRKJuKiIoIHwOr0PUsFlNhM+Xn+CQbG4=;
	b=cyeSsu9gJ5e2bM5453Bpf1FesI3AbDxckbpoeZUhj1DuzmrgLigyl5wwER4sqjyggpFo3T
	+gkokJJ5Y+o6DN0OskN2yfb0/9fdahBrLa1TP576/pRImyefS8wGHor4tjHTC8t/2sBQgG
	fBaNe7EHSXQznUNOTjiAW3Qvg87Gf14=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-tFF23SrKOxqu8clr8r4KGA-1; Tue, 15 Dec 2026 09:09:12 +0000
X-MC-Unique: tFF23SrKOxqu8clr8r4KGA-1
X-Mimecast-MFC-AGG-ID: tFF23SrKOxqu8clr8r4KGA_1797325751
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so349177f8f.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797325751; x=1797930551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aeoiep/l08baRKJuKiIoIHwOr0PUsFlNhM+Xn+CQbG4=;
        b=BycjM4Bhxioz/TxjZA+imxnI94T6wdIRtr54h35zMUfGixeTjFm7cvZIW2TEjXq3HD
         wB33EqufiS1sZ68hXMNXuRr60wN94ACWz0/IeZe3aE5UlcR9Exx0gJcQLlsTWyCrCLNp
         uT16+X5Ul3mnAEKUkp87N4u2p2iX5XR6JQcjYMQYG1SF7bUNJ5oFGo/SOAvfusZZ4Kro
         Cxyboo1iVb2NI3GAfVhoNhbCSujEVk0DO3z7kAM1o6o714NoML40iuD1Yap25Pc1MGqL
         w7hwaCvCNGwy4Jqr20TC6+iTwy4cvlQnYJd1QpvmY5JbAKxn1AA7ZNj+MP1va/LP5zS4
         L8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325751; x=1797930551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aeoiep/l08baRKJuKiIoIHwOr0PUsFlNhM+Xn+CQbG4=;
        b=Kp2g6LG35wcyhxqDd4nr5ALvYFperBnFxjsctFLtXokMEnIC3DyAGyqYPFF1M+0Msq
         GdOidI9nLsJLa8GCqi0PruSEVH9p2CZVLNPOWT7Q9TF4SKei6HafpMPF32YkP6v0TmnV
         lj8cFE0mPI8L4rK7GrjNQQfloVKMd4lYqB9zYVBsr8W+rvn00TKOD7n37ZyR5d3HVeOA
         Go6kY+v5GDb8QFWN/ARK8oWNhWGD0gdK0U6Uvq5UdeIEl66vxguQb6p8h5PmtmaMERgu
         Yy4iJfJgQ9nMrYwAu6VRkRoY95k5u2ldiTPbLGiXLNWddsDw7LqE5Sx+R16/uFAZ2xnQ
         oXbg==
X-Forwarded-Encrypted: i=1; AL+hErGqOB0reMvg4fHm/RJp+7cLghfuIF/9TbfUZf9S4nKkIO2Qh3fboGl/ukIupD5eeidZaYfFrOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlkxzF/a62vlsUB5COkODC1hA1ckyhVS5YuzaNgVfu5Fv4iwz4
	de7ZK+/09v/zrvuk3JrJB4646Djt6S0mWgfb9XREee6dDH9vevXc0i1C/p5plilRV1y+vtV1Rj/
	dnHDMjZ6cj6cJCK7n9lLLTuBzNFQaVXy9bVhsoCiwZXkBBAVduEQPz87I7Q==
X-Gm-Gg: AZFdTZeckoeRbwpf1HR9+bQl0cnazdUxqU0zS0F0JXY1CmpnU0mSielRpnqLsx4cfHZ
	ljM8/mA/GkcT4IOkIvk/IOI3rbYXypqLgRJNtdypMyphCi9vAiFjyZun8eDsOSGzLh9UAJrwqgN
	Kkn5jlH4DhkuqK/0jMWtlwxy8FqD0A4N9spIeQ4jxJIIxVnzDC9eLXKeIgujzZ5hEO9JBmpwdFk
	7CUfCTYBdcvWqAZdhtEP8WkMsNLnOQ+aaJ3ML2i+np6Fea5y8RoU7WzyrZg6bGNEnoXt7j051E/
	bM7Ud1icDxZJJrGFKysaQ9Wn9gKAqxm4Wes7so386INpeJFgJsDt1fiyow6ZezxS6gBSdh+n3fr
	yLGDQraGI86Vx/zpkGEfHlqEW4uriZJXWo32WWLC5KmjlyS8Gv8zR8K7AFUSYwSh3RpAfqDg98Z
	rCa0u02Yw5kFig96apEr+XA0yAVcIJcwdH7MrUldtmAvb3blpg9/q4gfM=
X-Received: by 2002:a05:6000:acf:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e923ed96admr1951647f8f.11.1797325751317;
        Tue, 15 Dec 2026 01:09:11 -0800 (PST)
X-Received: by 2002:a05:6000:acf:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e923ed96admr1951620f8f.11.1797325750882;
        Tue, 15 Dec 2026 01:09:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm2248746f8f.30.2026.12.15.01.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:09:10 -0800 (PST)
Message-ID: <e5c90f40-861a-4fbe-ab14-2b5bb3071909@redhat.com>
Date: Tue, 15 Dec 2026 10:09:08 +0100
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
Subject: Re: [PATCH net v2] net: phylink: prevent PCS polling from restarting
 during stop
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org,
 netdev-bot+sinfo@kernel.org
References: <20261210125113.1109878-1-ansuelsmth@gmail.com>
 <179690743519.3307.16503797873163065197@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179690743519.3307.16503797873163065197@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 13:57, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Please reply here. We need the above info to properly steer the patch
towards net or net-next.

/P
