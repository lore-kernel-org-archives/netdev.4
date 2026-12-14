Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232295;
	b=HxE2/f6YuciX0xrPhc7KfUy2bM0JKx1Owwb3O0ZWSc/YIc8JSFXCKNluZJJeiybIojG4
	 d0efYltEgNt3jzm6P6Pi1TyJI7dYQFjdmZOMNFo7rSWsKPPS4503e0/A2yFZ6ajh354d1
	 qxU78XokZeWClhxdmjFfvzJ4A5F1PjSvlNu5nI1FpXJi8q2naGCix/IwJtTuOfSzrDpcF
	 kfByWzKtMG6EYj7Mx4s2rGSF+EHXBfmhs6QIbUONTt4HUeh1kyPRTOAOSgNdwqyc9vsQt
	 wQa21SbVb7tDYHip8tgwyS4rE/rf0eTui3Bs8PZo4B4QEW82R2OX6v0pyHo0ECxTWAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232295;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=HydsrPn3cdPROsUTEF4JqrabYtAUX6vWxNPzuVY4WhOKm+7pS9ZbnsaR+Dr0vBzAHv6G
	 fd50ikkx3QmKlWHXw2cJDSRfj06l1MegyBSaSGbyfjDXZ4ctBi0kTbf1Q434lc6Z0lIhy
	 1tn404J07RDJOQlg4f504p3YJ46XLBFAiwU7iPNri7s2KeWiKndmMILfNCCo6Y/Hms0Fi
	 dw71mz9lHuRfNWAAHsR6IZYh11VztTZ+BBScpAoPyO1pFiR3vxUxKOZzgjSDYlbcq07KJ
	 OzosRiS3RLDVNs8kKSDpwYMOn5CDuaN/aZkPWPiukjMc/n+XDZajbYOJSC2gAoMl2Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JdSh9PQ/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MSx5ja77;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005AC606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JdSh9PQ/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MSx5ja77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797232292;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=JdSh9PQ/NFUoW2TtsaHRyR0XoenP0IvzKV5HS8+QnwzkFA20NwojMMCaGaDY5XGJ2R7Loc
	3qN/PveJPLY/dvqZNLgXcIyaZ9GmnrmMjUJfmIXilPte4nXM+4sCxuXKGBHZMz63dCn9G0
	pypnD+m8Iw2YxIKyRpCZcjWOLQWKV+w=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-543-wdfJGmDLNwiSfbojK1klGg-1; Mon, 14 Dec 2026 07:11:31 +0000
X-MC-Unique: wdfJGmDLNwiSfbojK1klGg-1
X-Mimecast-MFC-AGG-ID: wdfJGmDLNwiSfbojK1klGg_1797232291
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b30ffeb2f5so48841477b3.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232291; cv=none;
        d=google.com; s=arc-20260327;
        b=ArJcJrX4smha0OBtlz7mRH+MN49HB373Uvbc94KLhTT69J5+iNKCBbgEriYVvgJzd3
         On3f3aGmXWSKW5Gi8INsDNC3mu1hBbVJf1g+k/bSZctEO9MWHeLugT1Nnix1XBUWyINS
         iu3mx0qXWOfaX3tUI3T1Y1pGkltcYcjMXEWLz9+MGZAPxKs3OHFV/FxeeZrzzqtwE0d3
         L0ravxD5HlKhdSyWaPKNkKp6DctzOsTAkZ6QkTD1kFTmmw74h5RritQLBVY5sPzocr6A
         9j55OQz/LAzCp6yft3zEkwSJjge+KqthfilSCK/x+4CM/9Z77eGacSmD7Vph/NuZMbqq
         8Ipg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        fh=X8Ryr1+8oAi3FNWRjvWm2+jcqkFvYqWjsodhgM5M9jE=;
        b=XDP3E6kG7rzhqCT6qkf0X1a9dkay38ccuXs2WUSBw7Tn7yO+I35yuaUlM4v/IncfFN
         /uffmUN/J83xe+LsrhJgX/kQrqqN3bOpP1NFl1NJV07TdqiCiVocSCtv+E4tXGZDrxvR
         SU0K3z6J3ELBSpvT9rw5Ga8qIbgQbxQZnN2KaL5C+hGjhGzIF9j+16uy8VGfxvWTYqLX
         d0wxfL0dDVUa3gRLSU7buS+s7fPDIM9v0NeDh3pIKPx51iDjCc5/r7CiiDsYnIgYcNda
         rg8GEeZprUg8o01PjOaXc7tQJmsZx7Ef9KWmYcOrx7t4YesnYQ/p7YRxBaiiVCGnCTga
         YTHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797232291; x=1797837091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        b=MSx5ja77NhMfPWZ8KEvpV3JUS0vBGTJCz3g5YK7DyhmLHjuR67FBwMml0XTx3ihGco
         0zPzuweupJyRXHrYtx753Des9ZzbCLAvAFqK6IwHml8GvBjtDM/ZVTirTq2S3dU3+mZ1
         7uOcccr1S9OMdmHT22YxD2eFAPKyOlibF6Nmh/0ZADtIpEKxyPLKtmJlERZ1MQeOhOEs
         p5SSOhnuZAJVvQkTR7vzmaQNPuxIjaJofWH9zhmsty+9d60zVDfbt6MjZLHPfAjvNrGy
         Hsf+RfDYilvhFudIgO99Mt9i5Zc8R4yqLCBvDauzupaOoC3w1BpIgp43WsGbwWkB7BoE
         oQCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232291; x=1797837091;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        b=OiXUFdTVyszH6KrFiUwPX8PaHxejRlL4HEK2Wy+8Cp3Jwy12r0rRgqySo4aea576rv
         VE4pCIYva0qK+nON+yuvKIl5d2on6/GjMZGAXl49bTB1mVW8fR71Xy03vcaOTMgdhhAO
         /HIPiWlJEpgTu3VtzTny4L7QrVBNRUcRzAxNHcIOrrH99wiFRadr4vH+pmdcS0gTHZ1A
         dl3wRV+XcprrUuLStn1dGIi+/eFJTdiBVDw4NkHWgSSkwcbtB+SsngYmf6iwwV0UGbNs
         vzgFnoET9r+Fn/7CBwug5toVah5oqhC+iinLkP33p0RgH4s3984xYNPR/26XlHD+ddz/
         dzgQ==
X-Gm-Message-State: AB4q+uEUN3hO3YWDOJuznyAogwZV/ItHDKWXh9DyQF0eDAyb7ZTWJI8s
	VsfEkwj5rs87PoTcxs+zlLGYKEQpfgtKldwVcBp6+NYjGni1BzNQzcZPm8WmGAT5tER6UJN9yd0
	6y/JuUNsynbxBDnVTzjE2B96fX7v80YTZRbcs9xaeZLBc7CtoyjtQXbsh0BY82PMfhuD8bkrS6x
	czxGQkBuGzk4KUtlZskchgZramzyRw51uL
X-Gm-Gg: AZFdTZfk4BvqXlek4zk0ZU8H7d+nQqvyl7Xo5RVhmWgygYD5Oxjr3XP5vAQO5ZZXx4i
	snBjV4eL1rjs3BYoXPyDPC5eMlJc58z+TjZb0HLZVPVtwAvxZKqQ5aUw7U/jR4CaVNkkDRVJMpH
	6JMLOQKcFGAFr4xQiohlTdGXiybAhXkqzHuTDXg39apW4Mfj9vx9D+75sm4YzEN0GPx1fQIwPSl
	fHD+GWxWs6dHDVGfLuTwnAiqqdEtArIdLxFVMtM60kqScq/j4gYn+Of7hY=
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id 00721157ae682-8b77797c566mr26740417b3.67.1797232290211;
        Sun, 13 Dec 2026 23:11:30 -0800 (PST)
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id
 00721157ae682-8b77797c566mr26740187b3.67.1797232289734; Sun, 13 Dec 2026
 23:11:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
 <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com> <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
 <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:10:52 +0100
X-Gm-Features: Aa3M54rjqAPdRA5WyAOHbDW89AsCBwt81TMaQkZ_PLTn1zbd19P-oGfVzw7Y1d8
Message-ID: <CAJaqyWdOBtT8_u9-xbYTbXNgh1bRnL_wBrR=EZhx_qcSJmjL+Q@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:04=E2=80=AFPM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> On Fri, Dec 11, 2026 at 08:57:19AM +0100, Eugenio Perez Martin wrote:
> > > +static int virtnet_restore_vid(struct net_device *vdev, int vid, voi=
d *arg)
> > > +{
> > > +       struct virtnet_info *vi =3D arg;
> > > +
> > > +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), v=
id);
> > > +}
> > > +
> >
> > Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?
>
> The driver doesn't keep the VLAN IDs itself, so it has to walk the list
> in the 8021q core with vlan_for_each(). The callback has a different
> prototype, (dev, vid, arg) instead of (dev, proto, vid), and its dev is
> the VLAN device, not the virtio_net one, so it needs the small wrapper.
>

Oh I totally misread the code, now I see why the function is needed.
Thanks for explaining!

> > The code explains itself, I'd remove this comment.
>
> Will remove the comments in both patches in v2.
>
> > With that,
> >
> > Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>
>
> Thanks for the review!
>
>
>
