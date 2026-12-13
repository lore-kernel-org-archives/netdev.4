Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129714;
	b=KlbYVJxxkDCcuxoGzNre35Indc8qn1+NWWN03X9ZzxRtAEGgKCE3YOgy5pqP4L6qg/9J
	 /6kDQzMxGWZ6YrASiSSYXDgSJEN/5cffRyeP41J2MY3Oq4xwlthsvr2SHYjFsSkfgRVJT
	 vfFDCegRGROP4v+69FeMlmq2A751EcHSiFNQWwGlfkw1N9izOEEupvPxXeLIsLYUuzC9j
	 BtmPmNjjJ649W3mG2MEY0a/wZ2NhsT4u93EkG+PO7XWi+MoqwUVr3my82WBUpydQXUlUU
	 yi1qcds01gYMDjKoogmkAEFq5OtoAYy7MxSeWDQpTuuLcT1vS4VU1W0ymw3XzKHow2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
	b=2yNwEa4tSjk/PdNU9YwoGwKO+Uf8f2CbQ5ecI5y63UGLFRPhCcxrRmodQVeRErHuIY//
	 Vv+2WlJ7IRqT9UoapxcSWrleR491KJn6bktMrqDQbjm+rM2VIaA5a9ng8ytEjr6DsdVrj
	 FjZXuc+536IxPYb+QyhXUAWeQ33GuP8neZGkqX6eyGM9ww1ck0lKW6sYZn47kQsOu9Keo
	 qkzg7IBDM4F3V7unXZqgouoEIo6I/8uk2TtFOKbXIh35/A4p/5D42+Nr4lqFBTtdT/GVb
	 kDGeVB+ha9fbtAejlb3ZJegKTDm+83ZjwngngkjA27xxb74VPYoQrOxhkPGZJja1pZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kH04sY/6";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF1A606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kH04sY/6
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so365369785a.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797129713; x=1797734513; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
        b=kH04sY/6alX35nqyxBXDPsZsdpjybDNyoe9zDunGoLtO6zDnMytasL07XiFDumGGj/
         hwQXSJkjAh1DgB8HrzY0it1aMbskDoOjiU9YiwMcKlgbtaFw427wyvLzlNpAlglD8Jul
         4NBpA/b8GEfuDSRX5kG0C2CE3s5o7vo7JU52CKOJi5D6aPPnylYhuF1RQ7UiI3OO7+XX
         7R8ysCk5JPskI4tlDRj4Fhuib6+hIdbW2id82K4Z9SkJh/mUxiacg9bKOtTkjiHcxrGn
         OFNdTeJHgF8AKaqzvHu9jXo5sn4Rx1ih4zUS21Zi5dMQMEm8e2Uhx2DmXPV9gh4Jjx/L
         hY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129713; x=1797734513;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vA3rKJ/XZY3zpUAYLArn5Wzk1EeEfQID7PtvZaSZ2H0=;
        b=QMrIc0W2I4qked/6YFLwyWaCUzjy6bSMOtcMMeXQJL7xm8iCKENN9vwfLIp0nGBKI0
         KNcmSCI9Cl9RagzNZJXBKeEDqtdXfBjXbRuubneXwtR2YgoJd/0THdLHIdjbnPpEFBus
         9Dq08xs9uNXMOsXbJUR1Djbxw6wEuCT0GfVgglvX/pLO9SxZvzwGB4V6QZvx87gESjtT
         G1kDqSz63IItWHngDeOZu0MhpPiNlLag1v+GRiP/MPGrjfosIZLLq5N6v7w5puBOJ5wZ
         gGuDiqB9iw5XpnkKHcmbwZifdPVQ07vGwSeg4d/M/xW6SLPkL+FS7kUvK7h+9Utt3zo6
         C9TQ==
X-Forwarded-Encrypted: i=1; AL+hErHgUlF45xDX666qoQeamsuLnwEkgqrPNTTquToI+BA9JpwYLDoLri1h9q8Q09ex1NrWPsNirfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pBHuJqpV8bX2/bNcVECPY5M7zyE5U9YPFTS7tRO5NS5PDBGYr
	NFhLLIUXTr71lqQM+g5Lt4vsJZdfCur4cTyQxdkD+cu+FjiPV04mF/VvU27P6Qw3YdhiU1574Ab
	P4PdEd1IMYQ==
X-Received: from qknxy18.prod.google.com ([2002:a05:620a:5dd2:b0:94c:2e51:24cc])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1724:b0:93e:942f:b8b1
 with SMTP id af79cd13be357-94afdf0765cmr587971785a.64.1797129713392; Sat, 12
 Dec 2026 18:41:53 -0800 (PST)
Date: Sat, 12 Dec 2026 21:41:52 -0500
In-Reply-To: <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
 <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de> <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
Message-ID: <willemb.2b8c28cc3154e@google.com>
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
From: Willem de Bruijn <willemb@google.com>
To: Zijie Zhao <zzjas98@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
Cc: Steve Glendinning <steve.glendinning@shawell.net>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zijie Zhao wrote:
> On 12/8/26 5:22 PM, Nicolai Buchwitz wrote:
> 
> > On 7.12.2026 23:12, Zijie Zhao via B4 Relay wrote:
> >> From: Zijie Zhao <zzjas98@gmail.com>
> >>
> >> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
> >> read the next status word past the received data. If the length
> >> decoded from it is zero, no bytes are consumed and the loop spins
> >> forever in usbnet's softirq receive path.
> >>
> >> Check the remaining length before each header read.
> >>
> >> Found by a static analysis tool.
> >>
> >> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet 
> >> adapter driver")
> >> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> >> ---
> >
> >> [...]
> >
> > Fix looks right. But IMHO real hardware can't produce such a short tail,
> > so this would need a malicious or emulated device?
> 
> Yes. Each frame comes with a 4-byte status header and is padded to a
> 4-byte boundary, so a working LAN95xx should not leave 1-3 bytes after
> the last frame. Hitting this needs a malicious or emulated USB device
> (e.g. raw-gadget). If such a device does it, rx_fixup() can loop forever
> 
> in the usbnet softirq receive path and hang that CPU.

Is this the only way that a malicious or emulated device can trigger
unexpected paths in this driver?

In general, the answer is no: drivers are not coded to be resistent to
misbehaving devices. That is infeasible and adds tons of defensive code.

See also the kernel threat model on this point:
https://docs.kernel.org/process/threat-model.html

> 
> >
> > Makes it probably material for net-next - but that's for the netdev 
> > maintainers to decide.
> 
> Fine with me either way. If the maintainers prefer net-next, I can
> resend it there.
> 
> Thanks for the review!
> 
> >
> > Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> >
> > Thanks,
> > Nicolai


