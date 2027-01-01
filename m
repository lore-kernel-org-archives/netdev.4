Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763319;
	b=HvZ/YxrWaoHWdBWtezqp4owNw2JF6trsUYU4pcd+JuOmoLlRFbfmsqEQ05X6thMs3/QG
	 9kh+RPvyT3a/TJzNNBAs9vUGnZoq96LqvJQnAzVyMYvgSXEznzPsYzHyzOUu17O6JG0MP
	 y8hROpqfExbXzlwp8FhdCkT4hdg/qAj1YojykcLPDOXQ8kVymUTPhXE7PklkJQi5mgH5U
	 9PQWDHyj2cuGF5jfhsjZN4ckYRoaAq3YIt58xqJPhlzuXqabySVEV+JsZHZZiEn85wHAU
	 hHpPoOGpwByH5K3IdXdC/GGgCrAO1UvD1WKCvpoieoE+oTLjPjMkixZacJPYcVGsJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rLVT5GtaBDKeE9sawlCXDa+zC0/lLaJdfUO2k5oJA/I=;
	b=ZGe7LvUFKw8WjxGXuvBMu5/VX/VoGI8wk2aITIZ0L7mrqoZdnHtd8sSqpUd4TkiSK3bM
	 GOZ7GjeU+VnHe3PODyKnqdqhRHjVK/qOUnyBXjSNBTE6E9N6O7QzUUgxUPDEy58YfJbwY
	 QJayn0cb6A3vg3GnKiSrM3aC3VHutLWZb/dI9TlYntolZjKGO9XS2M7mUdGpnO3uN8gdI
	 5ukW16BP9zUopfMQKyWQE16BNT+Qsqb/oCFhFFn3xTw8mVLCqnOuw3xfxjnQXfaZ+CFS6
	 wQex4WpbdvxvNruQwuDhW4/4y0s7lnFDhuzPItGeCEiMTGJEQAWe9Xciws72vQTwwdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IJUv9snp;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20755606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20755606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IJUv9snp
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9264e56e7ecso125412176d6.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798763318; x=1799368118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rLVT5GtaBDKeE9sawlCXDa+zC0/lLaJdfUO2k5oJA/I=;
        b=IJUv9snpvgwzz0B8ooiXzEo0+FHUJ+20gE8X6eOe+GvSweiULacagK9peobUeMQUzU
         lwn0SkA6HvnMz5EPJCh8JcC+jUPGzKEwAZUVznBfrJdqbuw7ebLuCbEpBzezh3pvUThN
         JVx12p9af6syMh2jPmP1OG2UJldEyGs0lMbSaclZ1OElz3eyMIko1OqcFQPDmmP3t0Tb
         avZtKOQWpU/JnC4SfoHD6toIBMh/S6wcIBR9Vh8NpFWckxXum2ZIisb5sSVqM24CbjUB
         MjWgVfhaObwGlkERR4t3aYkUP5/uYWplH2K/wRwYniKQpNv9VXJpoeVoRo/GdM+8G+nD
         gYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763318; x=1799368118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLVT5GtaBDKeE9sawlCXDa+zC0/lLaJdfUO2k5oJA/I=;
        b=BZ1KUf/fCzKG1uVUxcPKSwT5C7FOQvnozjziJPNk40eV4+vw4WE3dYHZZMg4AslwOt
         ZNqepu5emn/X/uadUJBmqoaWwN1b4PPBkV/X+f4PN7sV3oxZGk3E1OZIEmWuNYkyaUFb
         FJdm6tmZfVKGOajNSoORnIb6PJgLJLeAlRywB5i+TNR4hXBj5zq/1auEKvG3bNUD0WXq
         yuC8pEURACtXhELegbEqhp04+M9czuyi+wPudLERiPMdqnBbpSPdnkykE/J1EbDByFVZ
         WOi96znNuIdJrxEEzhbRGq9HdclJ0WLZuC0F+O5ZYJ+vJdMkMRqwTpIAHhhOE+uo563E
         6uJQ==
X-Gm-Message-State: AB4q+uFkxvMhyVnZAIBkWJqkhRXlRF6B1xmn2ahGL25FSlNjdxzDZJA4
	C1wIOFkbHhxa1+matFva74dICseEN19RtFOQvDmFZB2VaxX/XNCw1ZkJ7mODyt27ld4f2bzI5hp
	6Gi4D72SlWA==
X-Received: from qtuu19-n2.prod.google.com ([2002:a05:622a:aa53:20b0:55a:2bce:723])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f49:0:b0:560:8168:1d1b
 with SMTP id d75a77b69052e-5608f4980d1mr555830341cf.62.1798763317839; Thu, 31
 Dec 2026 16:28:37 -0800 (PST)
Date: Thu, 31 Dec 2026 19:28:37 -0500
In-Reply-To: <20261226191008.298169-1-albu.victor.m@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261226191008.298169-1-albu.victor.m@gmail.com>
Message-ID: <willemb.cd96f8f4cc9b@google.com>
Subject: Re: [PATCH net-next] net: natsemi: handle closing a suspended device
 in netdev_close()
From: Willem de Bruijn <willemb@google.com>
To: Albu Victor-Marian <albu.victor.m@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, "Martin K . Petersen" <mkp@kernel.org>, 
	Albu Victor-Marian <albu.victor.m@gmail.com>
Content-Type: text/plain; charset="utf-8"

Albu Victor-Marian wrote:
> Closing a suspended/detached device (!netif_device_present(dev)) in
> netdev_close() calls napi_disable() a second time (deadlock) and
> touches MMIO registers after natsemi_suspend() already stopped the
> device.
> 
> Return early after freeing the IRQ/ring and stopping the carrier and
> queue. Keep np->hands_off set until natsemi_resume() clears it when
> !netif_running(dev), so callbacks like set_rx_mode() stay off the
> suspended hardware.
> 
> Drop the FIXME: natsemi_suspend() already applies the same WOLCmd and
> ClkRun settings, so there is no need to wake the NIC on close.
> 
> Signed-off-by: Albu Victor-Marian <albu.victor.m@gmail.com>

Looks plausible, but net-next is still closed, and Sashiko did not
review the patch.

Please resubmit when net-next reopens.

pw-bot: cr
