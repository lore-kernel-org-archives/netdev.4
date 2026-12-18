Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590932;
	b=o2jYgbM/E5XN7RP9xAQSd9CDTW3iM7P87Ey1lteGnh0cHr8z+KgzzLtvLqypFt6onHcd
	 sOElXKFhIveibxCEp6gGW3oJ2mxmcSGvMeVMlrd35sCc74ETFD9B9twnYk2a3CRct407w
	 I1BwnB0pPaqUA7mo/fEtEQ8ghOsOT96p0kSKbpDw1B3w/cpOLkj4avWw4Q8QkWmFt77ZS
	 XO9mmzsmjopIfWFP33a0AA2j75Ew4ahple7zQu3qV0uCDxFVL/W0L2f4rPIwgZU2nOoxm
	 H9CzmMDW43A9AmwpU3pQePM2LrYfzQcE/Sw/E5OTM8xqtagLkNsUv+ylT7Dpn3nqNuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590932;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=BY8WjUGV+jItW5t1TY+LPJdEUgJ2njSZwOHOeP/iPkuEgk2GZSxX3eI6wMCB77oFlr1n
	 lArLW3rELZygLLQGUlOJvesPlFJPuLMWTQ3jW0oc8bunMYHGL7YgLYWGqxGpVsgPCAwHH
	 KwueOo3ItVd80TWtQ8RI9OnvPenDbiSwLvn0aKMclDoDhF0WlctgPytan5y4f4WZl6HKa
	 kfVmDywdTq33lKDTW2X4mMoh0c//Vn9RJVHGlETU0KXHdsyezznBHaUwOdSBOpYfAWgB/
	 NvaSGCUEScUGXoXJcFxj9EOknui0iGV9dMeZCIpx5OjARSKhr8h9G4WWbpHBeYOYQLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzCM9yRK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QQVYLJop;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F733606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F733606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EzCM9yRK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QQVYLJop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797590930;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=EzCM9yRKQaoXqUgRP0FvRRuXrbdVs2XbVUo7DKvW8kT8qCy7CrCEhRryh3LjE62ZRm85uW
	QYfHTB5UOIAedBJsIrh1sBWY6MGPpQyiHGBiqP+zUjcsmnfwr6QJGbEPT06irZia0lJM8A
	bC31DTmjtCH4Bua4TXcIpSHHXmKxCAg=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-l4lCVxgMMeSU0WuBqZ-q4g-1; Fri, 18 Dec 2026 10:48:49 +0000
X-MC-Unique: l4lCVxgMMeSU0WuBqZ-q4g-1
X-Mimecast-MFC-AGG-ID: l4lCVxgMMeSU0WuBqZ-q4g_1797590928
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0d978e4faso31495927b3.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:48:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797590928; cv=none;
        d=google.com; s=arc-20260327;
        b=LK2QEWobCnaZcwCkQx6pBpyQYnObAnIV8xXrAoPDrR6jeOXi9BCEmeqzqtKAVuyBbM
         k6uucxJAGKgtVDNGcpPtVAV6IgWWL8TZtSgz7iQYHy2MrEzL5vyC/j87O996QXaTS3vT
         s/voCE1reDGvj8q2px0Vhk87WMUTInvZMc2TwKcu2hAfiVmSDJnUlvYw//Wis8iSfVSr
         N826pgyiWLHL+q7+FpL5plkqBtfL9wttzUs0iMgMzx4xkwfFWFgqqrba6Xz9kezPS2vf
         7lliFh3s57iOJiOBfVQhdIsJRqiyU5bBCrA4+OPBKZFXY84kgmRKw5BNo1IryXIZ/jWz
         NHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        fh=PXzeMpgBBBzUE1IQuh/fGBi8qVJFRyPKOYkfB1qbjpg=;
        b=GH1eqGn8QPFu1HPlMnijuyVCjx2EdXM6Xt2FA/WCdihRO40UbC67YeewMt0wj/JJhc
         +ZxRsVM/+4F0/ak5nPEfeuWHfPEGrZ5tQ76viR9Y+BsOr3JWx5JrMl/iUD0N0vdqy97K
         4+VOl6sBBiInrKMCpwp/ipCUAH0wzLOPcye+k+4cpCekzDG+VCZuZLfsZ/XOc/dDuAeE
         bVpE86YQAahPR7GHLW1RVC1YFpk6Ql6f/gt8EUpeomzP5a1489dIsgw/KAgYHM4OOS6N
         xjpE1msjkt4Dmtbr+w8gd11/uSbJA/kC9+4yjqNAIM91FCpExrZszDm7x8Wjw53AQpM4
         Nh7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797590928; x=1798195728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        b=QQVYLJopVYX224b4JEO3VHFa7w2Oji0TME5npMrc/sYASnI28CWf7mrpJyDvzSMG87
         z8kP188Eqf12u4ji6Nb08xehVAVOIF5VdVEXW3CIfDDsTfZFD7bPIvXv+rtA9S9UI7AD
         ydUrhBazxnIvtRhRgNQwQ5jt8YUVWpCAU44ndi4lKN5EX9cPyZ9s9xZLMNDfSd4Qe0aD
         C/Vshz9jL0iL+k2Kn91OyJIIvBF4mTsoBXqCWQldbPDeAG6usrG5rXUIVWiBHExvoDeo
         50PI5PytA+4k4N4V5z0CpFBv3MPuoozXOoj15pc4WQo4DuEHfPz75B/y1dC5rnjWwvXT
         HKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590928; x=1798195728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        b=hG2RaQOHHBktQvsaXPleWohjnZAYGU+hhlN9FokbXgNzDDZruL5KHUlC9PWgNfwtGo
         Nu/nvReBcK9EpcRjGIum2eIYubdL2aDRrrJWg0VVqFoBjIr+RDnfzKEy7obimuCJcMv1
         D0th92kO+kFtXY+yoya6i/YrTOOGWLubbVS39l6ryTcz/Ts20MJ3g5VxhxvQLAxokL2O
         nsUT7M7ihu/kYaQyOaewQNfg/X9EKS/0gaGII/qce/bF1fsrM6WtfhbYzmk761lbGxpF
         Vx3hMYcGWJzs+6XxZ4DxnJFRdhW0E5CAELkVU4B6BQQAWpZ7K0Q5MVvnO4GSj3v/lubk
         aD2Q==
X-Forwarded-Encrypted: i=1; AL+hErFhs+3nvjkhBHmoVl7zoAi8A7HTFxaiHYgtsDXlmCpRRjM7VyWVI2ajpja+jSmYwiYyRhElygw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhv79SEIF1hOELgflJqepl5b6kqk7zJ8BJYeVKK8QB1xIybB/+
	DsxXFGFFf4uIrKhI279VE0uUESZPEEdV5dq+A60zBvEH26T9NYox3JrqbnTNSYqlK9RZG6Nt+4q
	57DjF77W3M+8JUryVKO3p4rfccE1MwVNWXES7MTij6TCuXbIZa1FhVarmgiOS9fruE3EcDoHaLm
	FNM3PMkwKpTwhign3llyNZmS9ZvFrsv46L
X-Gm-Gg: AZFdTZfVS+NA6Idedr/BBSbwoKjzR6PDvhwtdtlNp4ncbNeIvv1HDGe3is57rnoY3Yy
	QcYbVPRVC5Pwzli2+GCEtSpD7wDrR4+/NCqlAPRGlDf0GReuO+/5TsTaD3snBkou672bjCDLc2v
	/F0a1bdl/XfpQ8PJJi992+BI6UkH4FfaHhTye5bvoizqXjtXDySJTbLlfj88YiSYsR0bZIfK9HA
	HZa2SAOTKLydHSus6YMDIT5PPa5so4puFe2dygM791yStgqrJE8grvraJn0rlmpOYd7iQ==
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id 956f58d0204a3-680bd47bf95mr2360906d50.23.1797590928202;
        Fri, 18 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id
 956f58d0204a3-680bd47bf95mr2360884d50.23.1797590927572; Fri, 18 Dec 2026
 02:48:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com> <179750676688.3147.18135254320365580969@kernel.org>
In-Reply-To: <179750676688.3147.18135254320365580969@kernel.org>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 11:48:11 +0100
X-Gm-Features: Aa3M54pta_176hnVXz5YtAMK4JyJgsQZgdfgz3e2hVZsT743AKhW_bCDQkCvc6A
Message-ID: <CAJaqyWdHE_eeu997Xz-t0mV9tj2Lwo-MkrDW7RJCdRiLtjBkLg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
To: netdev-bot+sashiko@kernel.org
Cc: yanhaishuang@cmss.chinamobile.com, netdev@vger.kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:26=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The restore loop's error handling does not match what
>   virtnet_vlan_rx_add_vid() returns, and the new field comment says=E2=80=
=A6
> - [Low] A VLAN ID removed while the virtio-net device is detached for
>   suspend stays set in vi->active_vlans and is written back into the=E2=
=80=A6
>
> --
>
> virtio_net: restore the VLAN filter table on resume
>
> This adds an active_vlans bitmap to struct virtnet_info. The bitmap is
> updated from virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid().
> The reset during suspend empties the device VLAN filter table, so on
> resume virtnet_restore_up() writes the bitmap back to the device through
> the new virtnet_restore_vlans().
>
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index cb336f9cc5b39..2e854fd7f8b74 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
>
> [ ... ]
>
> > @@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_de=
vice *dev,
> >       __virtio16 *_vid __free(kfree) =3D NULL;
> >       struct scatterlist sg;
> >
> > +     clear_bit(vid, vi->active_vlans);
> > +
>
> [Severity: Low]
> Can a VLAN ID that is removed while the device is detached for suspend
> stay set in active_vlans?
>
> virtnet_freeze_down() calls netif_device_detach(). The device is only
> attached again at the end of virtnet_restore_up(). During that window the
> core never calls this callback:
>
> net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
>     ...
>         if (netif_device_present(dev))
>                 return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, =
vid);
>         else
>                 return -ENODEV;
> }
>
> __vlan_vid_del() still drops the VID from its list:
>
> net/8021q/vlan_core.c:__vlan_vid_del() {
>     ...
>         err =3D vlan_kill_rx_filter_info(dev, proto, vid);
>         if (err && dev->reg_state !=3D NETREG_UNREGISTERING)
>                 netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, v=
id);
>
>         list_del(&vid_info->list);
>         kfree(vid_info);
>     ...
> }
>
> A context that is not frozen could reach vlan_vid_del() during that
> window. One example is cleanup_net() on netns_wq unregistering a VLAN
> upper of the virtio NIC.
>
> If that happens, the clear_bit() in virtnet_vlan_rx_kill_vid() never
> runs. Would virtnet_restore_vlans() then send VIRTIO_NET_CTRL_VLAN_ADD fo=
r
> a VID that the stack no longer has configured? The bit would also stay
> set through later freeze/restore cycles until that VID is added and
> removed again.
>
> >       _vid =3D kzalloc_obj(*_vid);
> >       if (!_vid)
> >               return -ENOMEM;
> > @@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_de=
vice *vdev)
> >
> >  static int init_vqs(struct virtnet_info *vi);
> >
> > +static void virtnet_restore_vlans(struct virtnet_info *vi)
> > +{
> > +     unsigned int vid;
> > +
> > +     for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> > +             if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), =
vid)) {
> > +                     netdev_warn(vi->dev, "Failed to restore VLAN filt=
ers\n");
> > +                     return;
> > +             }
> > +     }
> > +}
>
> [Severity: Low]
> Does the error check in virtnet_restore_vlans() match what
> virtnet_vlan_rx_add_vid() returns?
>
> virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails.
> virtnet_send_command() can fail because of a device NAK, a
> virtqueue_add_sgs() failure or a broken cvq. In those cases the function
> only warns, then sets the bit and returns 0:
>
>         if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
>                                   VIRTIO_NET_CTRL_VLAN_ADD, &sg))
>                 dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
>         set_bit(vid, vi->active_vlans);
>         return 0;
>
> So "Failed to restore VLAN filters" is never printed for a device error.
>
> The new field comment also says "VLAN IDs in the device filter table".
> In practice the bitmap holds every VID the core asked for, including
> VIDs the device rejected.
>
> On -ENOMEM, the loop returns at the first failure. Would every VID after
> that one be left out of the table the reset just emptied, with nothing
> to retry it? Tagged frames for those VIDs would still be dropped after
> resume, which is the symptom this patch fixes.
>
> Should the loop continue past a failed VID? Or should the comment and
> the warning be changed to match what the code does?
>

I think the cacheline issue and printing a warning in this case worth
a new version. It would be great not needing to save the vlan in a
private virtio-net array but I think that's the best we can do.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!
