Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392779;
	b=OW6ACAn2fexHF3nXD7bJ7D4OYHRzZ9cRh8kxRGxYa+AFvyNo1/tsrmaE9BrsN1ea39wS
	 UJAkh+oiaa2UYXFyWjSdRgPlVKylLqLM1xg4g2rvzH/iR5WnMLRc14MP6Vn3WyjwtITuk
	 EjS/sopAVL7+FBViKBplEg7r9fE0cNCxI8euWlJQH9ZiqXYRaDGEbHcmpGSnXGYgsMg+9
	 eKYmrJ+cq3NDgv5Kfx41m5eDQD4h35Xpmy7zU2reUUAN3bIzSRUXB9se6X4hxtd51tMHH
	 BW45y+BRTdd8T879lO3P30AcYX1Ov9qihq4H3AcdMeXhAQxC+Vq5VtxFl9Igcp0uYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392779;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
	b=XPDLFWBTSrXXrS2vmj9hwd+8ZBo23AluRPta9QW1VoovmSRF0SCBdZBAvYaKKS5GW/3U
	 ghTnSmXzhHmAji3Zb8d1wdARq0nd+PjAOc86Ek+zg7UybEhn3rxUCFpoTkQRGVl+PehuB
	 049LSbSQMsbR/7HfDQXPuYesrLqZtFfu09z3vcN3gMRvsnLdc51HPumhvIAGsxEoKvBzx
	 /rpKpXB2FxGaT/pl/3g3rAi59Vf10Yt6PecoBAugec6Mx3AwhijjX3JuAF0wBLoGfcRR7
	 kFLZyw64e5MOB9YFxOm0rrRGXO/gCexPmKBbJsuZJUBnZI63bs0SCEWE5R6R/gKFzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X8GpbPQU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RkBR6wg3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9D2606A698
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9D2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X8GpbPQU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RkBR6wg3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796392778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
	b=X8GpbPQUxHgRrUcueWAj9z2l1A01sgdtOHU0bXutiLl35T0N8Lf8xLqekOXSfFRyggIVRi
	e4RriqyTl5v06V7cf1cQ1Xakzx5FgwHqqDgSluALV+VbDHqWAfpBT9zV7l1SH8oLzVWnqg
	G8ipszs2OhJSL5wpTbc5CHWd86gfAlw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-BA4bMMb6OnKguNbToGvNkw-1; Fri, 4 Dec 2026 13:59:36 +0000
X-MC-Unique: BA4bMMb6OnKguNbToGvNkw-1
X-Mimecast-MFC-AGG-ID: BA4bMMb6OnKguNbToGvNkw_1796392775
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso586307f8f.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 05:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796392775; x=1796997575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
        b=RkBR6wg3EOJXRiWs+q72lz4zuLf/2wDJXNrs1fWfoPTM/Y+JcDlWlKzuO3GqONhEto
         3bnQbw9mqAXzAtXzfH5amnwfuwrDLjM5eIzCUg6HuSMROXVjsWzZy5PjvOjsAw6d2mTP
         9Fq4SK3nvV9+GMK0BK7Qa4C41dfPic2qXvS2FaqVCtDTWszZjQ42EP58RI5iOfSvb3p/
         /ttW4UmonVP8g1bfS3iS01cmeTOmM+juCsdZm4FXfQ22EMtQmM1iFmAyra+fVfQTrqqm
         Pn03wXbVLIgVsUone/AII0aZUyohom9x30P2MDZ6XJkxyCLkmEw0O7ZTBrxP2rCbs4gM
         zosw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392775; x=1796997575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
        b=lLGJNWWxTyFJejDaKi1NY/jGhdrRoh14a5aaFYzbbX6+HTyQg0xdxaJcs8KYcT4FZX
         0IH+INX+BTusSpHPFkGOftxt+vka4HarNEGw04JzeIh3+8m20I0dHaBlN9Gh5ChzTuxe
         vQ+hpq+6H94qphblGxTElR6GzJjvfSC+gzmeOKaBKgVsCkf/N2p3f66QJqhtqfpDOrN5
         EY8zDPs+eAm6LhX8wXsq/WyEkZILX+o6N7HivA31N/wO8qM2lLSOYDCbiZIUnY/tzAm9
         vz9I5SZOnk3Ld09aTEkS74qmrce5y8gM1eLquzd7vS86H3AT0C/shfu/kXAdJSKkEQ8O
         I4pw==
X-Forwarded-Encrypted: i=1; AL+hErHLoUJRdTB3N6KU4LW1b0jBM/0xcBptyHKG+S+wrFdO8AFexa5j8b+TTDBW8MCyzXTUP1EICMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIf/zSpiWofDyHYlVsuGKOjO7njvNMhzXYDL6LOvYNwmNa3SYV
	YJkXZB3a2PvBGogNGtMSmsxqqBGjnxXDECehnGdr+gCD8VXsviziX+0/VLmfqntNLLqO2fB0tv4
	ZyOdUzXuO6IjQX6GDJQFc5ESFVfJ5nlRfgCaJ3zlhDX5Ik3DRRH27Rl/+8w==
X-Gm-Gg: AZFdTZfeFYhZKD/OA6BFgXM/D7Rh/hgck94pfYnJl1mV1eoVbd9DRS2tyHNdKPAmMFI
	/vovRE/8lMLCOK3i+NOfxIIPF5rZDzKNxnqd+ixmAiOjDSY5BUsT/mMnvQ8bVa4wJ1xdQskoIy0
	U4K5vujCxrcy3aqc2fxRBwamwwAbtZt4d9QK7AhMKC7YL4ECHBGM81gi9CVSX5PMInXYjOBhwJ7
	QVG/HWukRYs0hnhoU2PDEJUBDY93zIDwgkTFsY+hN+u99STNxU9B47f2cij0g3ejz4XIkblDTwC
	UwULKaE0zQVuAn99N/LfD2/j4LhRynUqqHax7MIS2hvNiq55lNy/ddDSTEUAVeovFSxQdP7EV3n
	9h9ziLkW5Xq5bHXjpqA7yIcaDGnKjQttZNAWAtNm7bFRQLR10AtXblxAQqZPsGfjKlhfvi+7AAs
	VtixC3CpaSS3jQr8j2LLY6JaS2sgHEb835xh+uuNtOU54=
X-Received: by 2002:a05:6000:29d4:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4d1e2a1348amr3149218f8f.3.1796392774798;
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
X-Received: by 2002:a05:6000:29d4:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4d1e2a1348amr3149186f8f.3.1796392774428;
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5763841f8f.29.2026.12.04.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
Message-ID: <b3425eb8-c4a7-4dda-8e9b-38aa9c978477@redhat.com>
Date: Fri, 4 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH net] net: pse-pd: tps23881: fix the disconnect event
 decode
To: Carlo Szelinsky <github@szelinsky.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128100648.3237097-1-github@szelinsky.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261128100648.3237097-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 11:06, Carlo Szelinsky wrote:
> tps23881_irq_event_handler() reads the fault register into ret, and
> then overwrites ret with the return value of
> tps23881_irq_event_over_current(). That value is 0 when
> tps23881_irq_event_disconnection() runs, so the disconnect bits of the
> fault register are never decoded, and no disconnect event is reported
> from them. The read clears the register, so these bits are lost.
> 
> Keep the register value in val, as the detection block below already
> does.
> 
> Fixes: 56cfc97635e9 ("net: pse-pd: tps23881: Add support for static port priority feature")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Broken from day 1, low impact: this is net-next material at this point
of the cycle.

/P
