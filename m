Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210823;
	b=Bsyofbw+sKu3XY7E7XCcPm7iTYMc4eIhsQsK5nS9Nugo8XS9dgCIBlCvZDJvG6osqaP0
	 QprTIps7K+H64dT9uN9TjxoxXdh2El7VR9C/PvsDq51Hjt+LKoyVxFe0bh8w0dJ3J8IqJ
	 LY4Dz/UCfBKLNSII2y6u8VdU58Jj5UMw0a79Tvj0UkBPAMV8AHBbYEut7LiwSf99zqE9V
	 FoNBEUJVODmxkdH0obNHZw/a11liey0ZWFbwxwySz05o1z0VZ/tQO9n2XIwbKgp+VfeGC
	 TJPP+flgXhQFQP5u6NWYWVm/5UfB6hXxOyrN1ZwyPCXhc7L/5Qh1SQAr04seo9gPLsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
	b=xu4L8LsYELnsovm1HvW2A+5addJFWrmPi41Fp7/DSR4wJXqcMAAQ2ieHsclbdaso+8f9
	 0yQiSM8foPy1rUWmpkK+L6KGoYcV8jCid9xv2VBPi7d56dncXl3VpuYX2mYIEra6hVmGd
	 quRW3tgGIO6qmfX3AUYjPHRfnKbOYjV2u6R/sIT9t6WeM8+HliaTM2hUmOx+7d6kGDouI
	 0kXshfN67J7gMDG8JLxWelxdts/2xtEYz1hWVojaANYX0FsJi7EsYG/m7RaGuLjeNFsK8
	 sfP57ZIw1bhNW5FCj7ZB45psl6wlbMg4yNpvOnFAXs3CD57ISEPhcqeB5ZUPd2xzl1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGnlGfNe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5461606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 11:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5461606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGnlGfNe
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so103489731fa.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 03:27:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210821; cv=none;
        d=google.com; s=arc-20260327;
        b=HLgub3YcXivcOEPT/AVQE19OZPSCjopidS9dgf9G+XAwTrjiDvR7OnRh5Ndth7Fi9P
         tVS85BLCWhB052SYaasK6HmvINE9AJfKXofGsca3MbVwrdgI4YloMAICo0fYwwN/icIe
         FUk2v2UBt012c4JH2y5dZeP+AE6EZIIYNhdltiRoE4M5aXbI9NZckF4I+ok+nN6GKQTf
         5MT7rwIJJDOij32J1oo48f29b/tkm+Q45cQsILBD4GdoU3sfw1cfCgbq48dbDiKfy9Gu
         7YMfZmqkmv2TpAshh3QwzHnNmeXP/fhRmhF+z+3UYB/bmf+qKH3oDns/Oio4Z14F4cQh
         E3WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        fh=TuPf/FSpsol1o94cDduOPBggaXCfZLIzfP1vhuuvl/Q=;
        b=mxs7Zg3Q5w1FfwgHkHqFG341aq54DpqLZQ+a6Fh+ZKtG6mHSkeSHXTYPAiFwnIFBqH
         N9O2Z2lalRdXMAZvbOGCVx5ybXnFU85EUtJ8vG3z2jqPr80DjeUQtqWsSy0O1FpI+LdU
         FZGZAtFe03R1KmzrLGl0RJya5WNeQZNtZo/362ORBBLy6ida2dSsYrWMIta3Si8Pg5po
         OTK8/yTV2QNhtFwzFtlgmuVVEW2Zfi5G8nE+YjG/KxyiJck0lUTOPS0soSUyDheOmgLs
         b1EjBIyAFknyWu2DXuxVV4HiVmG+VYQjegsVfXTu+WdRU4Rad6aBrZCfiftu7U4dOaxA
         mV9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210821; x=1796815621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        b=wGnlGfNeE8lxNz6SuraTqj4g1y9KXk/ZPATpGTCkKo5d5t+dKoXPXZB/OOZh1p7j8m
         YDu1bf9b2MJlQjK9AdUgeF5jaIuaA/s3ahd8qBXZGykHQ28ApsqPYIpP7KfKtKhMaqtQ
         GSffWvbZDyeEWP6K7vSgpiu/88wDtl0ROMRJ10yxJYcjDB10ZhQK8hys7x5/9ZU97rUY
         UopIoF3eMxkv8rs7C2vnoOtBhibdloW5CbZL66GRoKhurhgwFu0Cf8Me1WSDT76Wz13D
         +gwHl6l8ShxGHwsGCOJEVCq0WsoEgqiw3ptJn/GovmLfBfID4ftqptkuju0sjPV69MwG
         EZwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210821; x=1796815621;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2H8vUpaWEhmEeYDg5JIhQeZrMGOerHVf1yF4VLGOpg=;
        b=L9a4HaizmtU01v9zthS0kpIrvzqt/80tWZ3WwrRPONWLhMvK6gbLgOjm6lLL9CAmos
         1E824MWloAZ2ZMWz2R3SJRAFM2n4w+avn2ZtyOBLs7+9bqvIL1DTe5gmmyt5UHZQ21zS
         Drw/a4evjYoiPzj1UZpXxMfTzdR8VwGdeNpyXCEm/kqc8+cnd3XzBz6C/iKMTBQrEKU1
         LfAKGFkvs7AdbgDugtw/tIGn8EfnDqTcoGIJ72yopg9to+YenHf0/S11KH9B7ASoe2N6
         RPp64VwR0FMO/veGYts0+o3z5+HW4TbMEinDluFcInSNGMFcT5HDeIxqRJcctdMq6D64
         n9TA==
X-Forwarded-Encrypted: i=1; AL+hErHckPYafLYDR8YSq1+U0lpjYDVCa9SkyQFGdpQAxPokFA/UhK4doLKiVtx8M75jeil68/4M2LE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+rPADLg+iXMCpOkWFVwHEaGjanzCYU9gH7NTSgkW+MFYw9K0Y
	1ap3ackybY1UMQVUFFqo0rMCkePLNtWwM6+25xh0FzBFf8E5sWT9tgEtHCiehuA795mFLIkFC2D
	fa9f5hnfrMSXyqLBKiraLPFHJHfknY20=
X-Gm-Gg: AZFdTZc7zpbvMSKjsNdIgIyAazAz33Zc88I8c7YHQ9tjJsI35eKKBIeQhZwGwiNHPEm
	32Zp9HrAeHuDvdgmdcpHYRJc9yLx5ooycY3k4w47W/ez9BZ/5dD9DfEgGydVPBqun5FI+3xjzQr
	fGPnHb/bZCxFQWL4cSUJfg41VS/YgYcYc5eDohQnizsDtTb42NPUOn5fOu7kOsQTB6Q1zoAeVwW
	Qss2mR3wOZFrgiknoMUQEJPPRphR/E/g2YeMR+LZwjuvAcbg8vj88rwjWG/RU1ZtN2B4Zo4KMB5
	Cv/fYQqBB6p4XTBi+JrJsoaALb4fCDq2OmY/Aol7V3w8M20qanOT4BxvHxI3usMt7erk52otD3x
	G3KKcd/yIJIDyajux8yHnhV0tLsbsRxRQTlXOJUaGo9Dj211nGxFVDMwyuZBgdnKcgqQ68MpK+C
	fZsKaOOS7xVCP8ZxLe56z9I63WaYQhzlJVrL65csaWEZR1oL4wg5DO1NG0BoH2Xixb7tKzCUDK7
	HlY+2/N9zsmtPcCxtLuF3U=
X-Received: by 2002:a05:651c:a0ca:20b0:3ac:dda0:efdc with SMTP id
 38308e7fff4ca-3af935b15edmr59186561fa.16.1796210820882; Wed, 02 Dec 2026
 03:27:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 05:27:00 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 03:26:21 -0800
In-Reply-To: <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
References: <20261202073822.702-1-luob87709@gmail.com> <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 05:27:00 -0600
X-Gm-Features: Aa3M54oChleselL9eHO2X9YPUbwSx6BMgRZbmDyNWX8ldltOT1q7hQYd3W6Agts
Message-ID: <CALa7h7HD8zgemqDqAFvyNbupSaB384LV5tPJqezvGmKoWXGr7Q@mail.gmail.com>
Subject: Re: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
To: Antonio Quartulli <antonio@openvpn.net>, 
	"Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>, ralf@mandelbit.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 09:03:49AM +0100, Antonio Quartulli wrote:
> Thanks a lot for your contribution!
> However, we already have the following in our queue fixing exactly the
> same issue (+ some extra comment):
>
> https://patchwork.openvpn.net/project/ovpn/patch/79158eb33d6442ca84b03593596407cee8aaec0c.1795703343.git.ralf@mandelbit.com/

Hi Antonio,

Thanks for letting me know and for the pointer! Glad to see the fix is
already queued.

Best regards,
Bin Luo
