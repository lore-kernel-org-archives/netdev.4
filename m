Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363805;
	b=XHIB8kgY0NddkJiTcam+AqHnJjQabY71gHvRhSMHWi8h8APBLGufBnTczirk+J2PKuoH
	 KoNO6e+tkzKkjfaKLqJ+fwQoCZj/F3zOn3Fh4P4iA9QCBrznGlzG26MKFWQ6c3GH2ncN2
	 i1HI6gROiDJdzBC4sAuIbSyj5eXitMQSOACaw2qF0vkNxjGYID7JG2L4Ls1LyjBnPfXGt
	 TzlVf9N7JjFWfg1tzDsQME3DvtMeO6wW7eTHBKzIdugaOms6QqCyVyjYRgv+gGcbx8VRQ
	 B3veKsYj6dGaju8HSBKVMkmjWRqC2T/0BrlUQzMXP5vqrYHUb6uwH9MdZYOCdiwi0pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
	b=HqEVKzTbdwUPRrz9sZ3K8IzsSPnngzT5XGVjStd/F6x8a6hKJeFV0YxaUnKI3Ohi5Nmx
	 1iUKIhjOH0aprTb1zsngomw/+nr2EfbopgHHjVZe9u0iiGvb7IbGU0DDEbgacI5B8Bb7t
	 qiErje8J73NAaQoJUrkrTFvMBeedEtkr2nE/hpf2h0u0fMteCOeZs0SaUYOhkGeJ8rJjb
	 LYaHmiHB0FiXM86v59no1lO3OqvPGbYozXdZtY0f08ojFVyi5PYr3QCU3rFsoIgY1wryZ
	 nVtMkBjvBJa2sGdPR8S3xSxuF3U+gPKFpgBXVfXvQxoVC3xVPb/tpEqwP04dKLt1jlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WXFWxYgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FED0606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FED0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WXFWxYgw
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so12680701fa.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:43:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363803; cv=none;
        d=google.com; s=arc-20260327;
        b=nzAw9TaJppDYHz1qPcGUFAR4v2DdOodgGwhCZBJDE45IJkHRf9P+j2Lj1vQqFUkNrX
         j8zvNWut3p4LQ8wOv53mlzQGjNcLq1WdLbX0T4KdP09nOSl6vLY9D5uS1vU5MZFyvZXN
         kIX/3wqX9IKUZM4YN42qRJY4fGU8n8cVx0mZ/nBtMG4p3YeW/Bfe6dY9vmeRVal+N8ri
         DalntL9NuUITqCBtpMDyXYZsXTPkOyft93CEm6yP4iS6UIteqnzs0vF8Jk8i7Lohe842
         QKZ2nR70HDo2ft6ffmCmQ8yDGeGCbIegMvSCSWXoS96NpMduR1zsMZang3p9FnTjwSEQ
         mOeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        fh=ZPyV7STj78UOeffhMkVruHTo21VVKbofgHDXqV/1QnM=;
        b=BvhLEC8/jJo+B7FvSTsJvJckdgpP7BdR/kQVVB7Lamf/fIEeYLPci8Mob1n6O2d/Sy
         vLtTLYiV9+JdBSg5aQxW2azP0/mRg8cziJY6xRwQWO4MEuBiPB72OVy8fCsQAVMjN7A0
         qtTzi1qvUGXJCzRAMTmgiI34dbgV8cMilSiBqTCQXZdHGen/xIJMARAoYIFTx0hh4aEK
         +V+PfaQpOgOkbMBRqdN20h6VXZMj9tZZBzlvS/Iu7+iRt4QvQU4q3ui+NBjpisT1s6Op
         +DVhwDH5pVfwEFA398IoW7duwwf3Kv+bm/OqauV6Huc6FjXBp4z0eCsYgucNb1snNJbp
         h67g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797363803; x=1797968603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        b=WXFWxYgw/gRMEHPjfhgUQALA8HpNJpJRi0atJ8Gg8eveOgJXYatl6Cx/kg1B4thKPN
         bSNCNpq6XllncOfV7mwe6UjjBeS0MSNBuKDXiRMO6ohypwrQDJ4dKn97xTfYd/yO8A/P
         CsF/XfdnZ+mz/3zGNstdWZcY2ckEURYAGfbXrBYYIw1KvY/fsUrvUS3QD/IgdD+IFuv4
         dGK/IZTH5w1gVwRTYyN7t4oT6KmcMB06/+LYg09bLOK/xK4ldlgwoK3Ax1R26Ek5gbnS
         VNJAFJ2DBr0AuGBlveI2QpgkXfbp2GXGBFGzKvv19Tg700IPYVtZh8NCKiiprdutONnU
         MSBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363803; x=1797968603;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        b=BDEoEfPWbEjOZNR+6aw3T/3/Mkx9bhYM1xav9IlbzcWP4UmuGWvuDZkWzdqmhUno1U
         ArKuM47qgmtMB9AOp60CpWDZqKAAb5PW04LGONo8bmLym/w4AFplnfsKt5HYG5mVmC5z
         zp+9irG9nTBvFqYe/jNNcY+GDWACpJukRDtRfli1eye8l2r/8YIkVbNhoThDOFVjV+yi
         vAbeS6V2znFpfiRQCJZYhmLXZivkt+At7xz04jSJimUchMKWPXPGWu4ErhcB5UrD+HXu
         lTkwCKPNIggZ1bFzayAtZf/E9Gj2LDEtgqg5RpAJFmrDJaKgBUUVrBa7gqQg5ht25Tb8
         AnNQ==
X-Forwarded-Encrypted: i=1; AL+hErEsxfO+MCB4U6evDTTAo5HMxRV2Ify1HWrO4vk4F6ZUz/J2oCznEa/Icn+LDpoJgItBJMtjNuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyXwoq0gwNGxZsLU8TEaLp88Uh83QIMApF7K6OruBPFmUl5MqF
	hl0o9aocSJrie3SQHIQ/98HYbSnl/wE9hQCQPAThCZTrW0cqOcfJ7cRwd8FKvcms9pAYCGVOYkd
	74kmXLToOQBSAq9vIWbmqtp9xp+FxCCb0N17vWJE=
X-Gm-Gg: AZFdTZfcPCjTaMC/Lakc27NNdOj7GDiZBcE2AEyl38eKPCvYheEpAGI47raffQ/vTBE
	oHyzCxyWH+yA5Jl7blAEBQvQieNAikSD3e4bHoHJGU2BO0yEK02ZfVbwZUvrR20JwsU/8fE/nD/
	iXVK23c4YHA/yk2FnWIxvyiY1GoB1zeo+DLAvONCCLHgfozeD99lwU3cKHQX/h+ljgsyKClj2eg
	zF2gmuCYhmJjpMpy+tQ+sA4LIMgywNJ6ITwvwNlzie1w1M2b+gJlLbbu3M4t+HLAutc8Qbly/uT
	YzP32Z6yx6NcLTWbuj95WHhRklmlHRx9KX1HZIBFzJ2/Y3V4r76VDFC9WMV9KHqBwaF+7W0RDDj
	a86xUHJRmIhqIuUH5J+rDN0K50JVOOXfqAkYBKVRLs6R51UfuFAWNgALK+WxZ5FHzJWorL9Sh7S
	5a0GrSDkL0BCaIGFAWciS0ltVhv2mj3fW8zKNIfSduacE=
X-Received: by 2002:a05:6512:4205:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c54bfdae5cmr70826e87.42.1797363802949; Tue, 15 Dec 2026
 11:43:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215193751.1607768-1-rkolchmeyer@google.com>
In-Reply-To: <20261215193751.1607768-1-rkolchmeyer@google.com>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 15 Dec 2026 11:43:10 -0800
X-Gm-Features: Aa3M54o3jymCmsHZnlceaR3XMnMx1yyjYvzKprvVWOugI_V1fcSWIl3NdLLUJ_U
Message-ID: <CAJc0_fxND-sPpi-9APAQSTk=RX888-K0DCsYZ=OOWAkzBUozcw@mail.gmail.com>
Subject: Re: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on
 vport dealloc
To: rkolchmeyer@google.com, stable@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	emil.s.tantilov@intel.com, aleksander.lobakin@intel.com, 
	Kevin Berry <kpberry@google.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:37=E2=80=AFAM Robert Kolchmeyer
<rkolchmeyer@google.com> wrote:
>
> Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
> kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
> during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
> idpf_decfg_netdev() before unregister_netdev().
>
> Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
> race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():
>
>   CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
>   ----------------------------------       ---------------------------
>   idpf_initiate_soft_reset():
>     memcpy(new_vport, vport, ...)
>       // snapshots vport->rx_ptype_lkup
>     idpf_send_add_queues_msg() // sleeps
>                                            idpf_vport_dealloc():
>                                              idpf_decfg_netdev():
>                                                kfree(vport->rx_ptype_lkup=
)
>                                                vport->rx_ptype_lkup =3D N=
ULL
>                                                unregister_netdev() // blo=
cks on rtnl_lock
>     memcpy(vport, new_vport, ...)
>       // restores stale freed rx_ptype_lkup
>     rtnl_unlock()
>                                              unregister_netdev() returns
>                                              idpf_vport_rel():
>                                                kfree(vport->rx_ptype_lkup=
) // double-free!
>
> This causes either an immediate SLUB freelist double-free BUG_ON in
> idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading to
> delayed GPFs in unrelated callers.
>
> Remove the premature kfree(vport->rx_ptype_lkup) from
> idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
> idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() after
> unregister_netdev() has serialized and drained all netdev operations.
>
> Mainline is not affected because commit 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
> struct idpf_vport to the adapter level and removed both kfree() sites.
>
> Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
> Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> ---
> Note for stable maintainers:
> Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
> this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport"), which is not appropriate for
> stable backporting.
>
>  drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ---
>  1 file changed, 3 deletions(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index fd41d4bba8e7..ba9fa3c17752 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1050,9 +1050,6 @@ static void idpf_decfg_netdev(struct idpf_vport *vp=
ort)
>         struct idpf_adapter *adapter =3D vport->adapter;
>         u16 idx =3D vport->idx;
>
> -       kfree(vport->rx_ptype_lkup);
> -       vport->rx_ptype_lkup =3D NULL;
> -
>         if (test_and_clear_bit(IDPF_VPORT_REG_NETDEV,
>                                adapter->vport_config[idx]->flags)) {
>                 unregister_netdev(vport->netdev);
> --

+cc Intel/netdev maintainers and lists - apologies that this got
dropped from the initial mail.
