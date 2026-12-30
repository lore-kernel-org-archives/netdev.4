Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798593625;
	b=THyx/rGcaa6YXAuL5G2pZ3HBWw/1ReCg7ObpMmP1tBGGBZ7NPt0NIzPm2xb3/m3esZ6C
	 bOIZf5cwGdGVaAIHctmrJKd1tqqw2q4VTwCMXYTDoXKavFFTmMBmfSW4S7hNuDSm43XnM
	 CrRsGDUSS7oxwG5rPTg43TumyUQWt/NqVQM9ejnXYs1CpV1pncajd7c2ZEFYqES0h8Ogj
	 rHFOPafQOcyV3Yszhu4HTpmRs09rQ3txY7BJ8hU4IDTNxE+8CySzRoMnWrtO6ZyDg7zHy
	 9sbLoFRed0mAH+ZbeFxvX7TdAIAo3qo0Fq8Et3cdzrjpQUCq+/KcvnRKDmT0Pkcw78w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
	b=gmykPMU22IJewwkpQo2tzzua/zhyM9NCv4zSsa68J32NJwyzNphaXiq1mW5Puxg8MiUk
	 8k6mLnJkTzOE3sNocxfPRu+wI4Fa6FSL9P41T0jfAknTdDJW160zjxNNWLl5relfwj6S+
	 ARzgWvzUQh7rQlnOH409cACDm33dgKMsE2d/ah5b5a2P0THv+5LqaItVNGdcVzpYs6P+N
	 duQ5EOP/O+aJwMp7QmsDxuj4Ip7gVcEzDTCLRbon95wDg23EkIGIEoYlcWjn9zdZLzXPB
	 RZRxRPzXxDERXZwtvn6Mg4AG0k3mRydeNoCy6cBYSBRbbzKScTexN9AaB1kjRQnb4EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTz98Spd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A663C606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A663C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTz98Spd
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8f515db4bso58248407b3.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798593623; cv=none;
        d=google.com; s=arc-20260327;
        b=bmbxe5CParn/qZk9lQcfa/kkL4C+Mk1FAfnjNCvRIIdZsb++9Qgm1SoxY47mQEqrf8
         DFR3rCLWDkrm9N50WtoXutgEz99dWmAQT5WbjpY3JGe/xROZcAX63dfemLtryI8FbHIh
         k2INGQFDkJ8EsEVncmpsobZYKwfOXpNOL4I8z3HmRN8HqD95yHk50kdwVIp6gMPCqQ1i
         KX7a2HoJWv/AWzp0leWYZ7ZbIBa+9mls1yFPW5jXL71fgwPikkmYqgzdSLIbsTo/H9Cs
         +v2WLyPn894UrY7KJ3EYWQabAA2DtYCDeFkv8315pbTqbdt1uEIgw8LIMP7oSuzY0BgL
         KKtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        fh=jVCRIdyOd3liKaZ8qVl7IaLlQ2LW6IyzVzFOQEgD5os=;
        b=eoo3KmN30etDguIFH6ppX64xwfRiFEQZRxgOGKnAiW6o6r0MN+As3vxcz0SobF+xsM
         GkYfqbRdykb3fP0XaK1lfyVjpxtpczy4sjrNcmVnph46gmNCCDJkzyXWPedGgaKybsiG
         zRNbvchJYOuEdvwbrVhFughEACtql8z7LYfdNtG5PS0c7d7INMUTwYzOjqN1OI/eR7wJ
         jYx50LheVZvHfJSZ+zrErnG6Jda06IHSi3twThVgWhX3jheDsEdAT5FB5yovqVZEmlJj
         kv+aE21nZeMx6CIvgUCEWhJdjGNs/Qx3Wu7JRfTgb3hWf/d4c1PeTEWgbWB4XvN8Xuw6
         fLfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593623; x=1799198423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        b=OTz98SpdePmrpEhps3PfufSJqUALNJhkDQVCgBZQ9rDSv++2v7t1F5B1gx5RdS+1QF
         4DtdeytzsKsRuqPegeOUPu7tKvEm2nkAcnTINmAE8VSKUF9EY+X3zd67sr3TJopIZSyV
         q5TF/dZKVW8OjuZE+0etOgDKVN+Q6bg6x9OJ/lil7J8hu+ZGe4EvuKSP58M/kL8YMU0O
         iqSV7leTxyD2OxbewI4mbdG7gH+vi+rjHAVGum2nOkGAEp9yrGYBi0F4Qp/TSVJzUYSt
         qb1RcMQ1r747/QQLeF8ZU4rpUcb0oeMslVYAUCp/29VlLvmH93hxQgsm0p7bY9sY2cgr
         rt8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593623; x=1799198423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Gd3+lSkMO2um4Fpau8dbx6Zld4zTxa0amlaINa66Ps=;
        b=JZ5Rz8TqAUQvOHB+dwOas0wJd3ivavMXXr2Cpheu1Vo5UjWZ6cnxL8cD6i0pDB8rZk
         nNLE7SfGlbF8lhdaKxdIfeiodskULlPGZbBhG4aIIaPaEOAk9pPIplFBRFh17/wR4x4K
         7ZNPWYdnbSSdnbvx8tnByZscWJGzSBN+FC6dDG6BDck5Fv9pvyNCdi3ravvoqbk8QOyw
         Td5dr1DH9VOFko4lmlpAAkD/i4NyXWAkPbxTIlJO+90pYe8B5dKo3mhsQJ15db3orrsX
         Y8+dmpa16r341XsoutQ2rZT24Z/e/z99y9XvZj9iJCXO+XUAzwMISVc8HklaJNy++ZpO
         HohA==
X-Forwarded-Encrypted: i=1; AL+hErH6vTjFEJuMWyRveCQ6VhDH1hkVndVEujsj6upTR3tS0NMRNtSCRZPYsg6ESCTDVVqFJHb534k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVHRB7XKuy5k2VOoVBtZb8ow0Q5/Epo/2bMI6pKrRYJ4NLFQNV
	RvhvHr0xHvMyT6ryEGujHvaKe+XFBWeLaK8DsYWC877J5GxE1AZ7UWs4LKeICHNneSU8+OXfWri
	zgANhOLo2rN2Kz2X9E5AoXgfAUTwI0d4=
X-Gm-Gg: AZFdTZeu0NTcAMuL5JatW7w4wn5hTYgipHBpV0BxYYJgELqFQmPZeB6AyH6lAYe/OT5
	cRdpOiu6nvU/a7HH9PC0A87Vp1vGSRvwXIwnO/8Z3gxGBmdF5I7Yx6/VN+KasOGTMiiRz35iXw7
	Ic0F1udZq81CgKddQFX83JWVU0lAjsGHpnlxgB5fCMI0c6ToE/t9H1DAq0JnMgR39Xd8YasOyRF
	rdAkS7yO9bybJKtoMsjIJmH9DwintZCBUvHo4JI1IIhSDSQZqIBWznAQsekdkZq3nDbFEAoT180
	f6YsZg1B3oLlzGE8YE3ADn8eKqWDN3HMtB0mdS46m+919haVesExIrA+atJPgOhIu5Nv0JTVA+y
	HzF6I/NG+xk2/9RfxsUHYXvcQ5dB0b2GWFGCqZnaZclm+RYYdptetcHcRRm9O5pWT70RMUa1sXN
	iDooSV
X-Received: by 2002:a05:690c:6e83:b0:8b9:4914:1bf0 with SMTP id
 00721157ae682-8b94914217fmr37913547b3.27.1798593623656; Tue, 29 Dec 2026
 17:20:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179836415049.27068.6011191152364476713@gmail.com> <79124a08-a94e-4c23-9b0d-ee88b9b867c3@lunn.ch>
In-Reply-To: <79124a08-a94e-4c23-9b0d-ee88b9b867c3@lunn.ch>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Wed, 30 Dec 2026 09:20:09 +0800
X-Gm-Features: Aa3M54pVqLLQ_tuQ4oO-FMxgvPF2uYoHZg_nDcvT03L7Z3QDkPBwprcrh3W63NI
Message-ID: <CAOhL8pafcQtd1xEOyW_23v7aVP2PyrFWv100q0qGR7sEC=bg8Q@mail.gmail.com>
Subject: Re: [PATCH net] atm: copy device type name in __alloc_atm_dev()
To: Andrew Lunn <andrew@lunn.ch>
Cc: Chas Williams <3chas3@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 06:52:00PM +0100, Andrew Lunn wrote:
> On Sun, Dec 27, 2026 at 05:35:50PM +0800, Taiqi Ding wrote:
> > __alloc_atm_dev() stores the caller-provided type pointer directly into
> > dev->type without copying it. However, usbatm_atm_init() passes
> > instance->driver_name, which is embedded inside the heap-allocated
> > struct usbatm_data.
>
> What is the life time of driver->driver_name?

In the four usbatm mini-drivers (cxacru, speedtch, ueagle-atm, xusbatm),
driver->driver_name points to a static string in the mini-driver module,
so its lifetime is tied to that mini-driver module.

However, nothing in net/atm or usbatm holds a module reference on the
mini-driver while struct atm_dev is alive: usbatm_atm_devops.owner is
THIS_MODULE (usbatm, not the mini-driver), and neither atm_dev_ioctl()
nor sysfs (type_show() / atm_uevent()) takes a module reference when
accessing dev->type.

Once usbatm_usb_probe() fails or usbatm_usb_disconnect() returns, the
USB interface is unbound and the mini-driver module can be unloaded
immediately while a concurrent atm_dev_ioctl() or sysfs reader still
holds a reference on struct atm_dev / dev->class_dev. Passing
driver->driver_name directly would then leave dev->type pointing into
an unloaded module.

That is also why usbatm_usb_probe() copies driver->driver_name into
instance->driver_name, though instance itself can still be freed before
atm_release() runs (both on the atm_start() failure path and even on
normal teardown, where atm_dev_put() calls dev_close() before
put_device(&dev->class_dev)). Copying type in __alloc_atm_dev() ties
dev->type cleanly to the lifetime of struct atm_dev itself (and avoids
the same module-unload issue for other callers like solos-pci as well).

Thanks,
Taiqi

On Wed, Dec 30, 2026 at 1:52=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Sun, Dec 27, 2026 at 05:35:50PM +0800, Taiqi Ding wrote:
> > __alloc_atm_dev() stores the caller-provided type pointer directly into
> > dev->type without copying it. However, usbatm_atm_init() passes
> > instance->driver_name, which is embedded inside the heap-allocated
> > struct usbatm_data.
>
> What is the life time of driver->driver_name?
>
>      Andrew
