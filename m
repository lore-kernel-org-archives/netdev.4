Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599907;
	b=lyIwjdFCQhWAycAuANpA8E91f/uv1jdIqj2RP5bfxr5giGWaJa3oqZuyZXGhFzZYKV5G
	 kfhPY2FJ4L3UNDFIKcdldeD/tWnSkB9ChGOtjWTFjo5eeKW5InW2wmNVd4Mx6KdfkCkx8
	 jS68Ssa0dSG7bTGNIBvcLyLOL7FVTSa2ykwLy+0K2H4qq4/Ot8CUXXj8JSntdGFHP4CCC
	 I/ZStKesnygaHKiEIl19EnoX2T4fyPfUSBUuATyJPRu1mwQAF5U9jkjV5OJilPMBJGAJy
	 pSkF0D4vnuZudY3/4b2xSZdEfD/TWXL1Wl0g3OWEGJtvJRdUhUH34MH5UDTAVzPv4Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	b=MBJaeNEEaRxtEUzPollGrHKZJGkIM+/bfn+0f5tV8uSw76hX9Qvr1NGDUlL4NDDjieID
	 v73SrbdxZz6B6kSn8QpYYcBNBw2CS6MPZ7vGkcFiVxpd4dbZo76aBYW+Yj61rdCLkln4z
	 zyCs33AnrDrNVt/cALXvMENs2Z1Vq6nBMPd9gaQvadeXQbuwnvHqTtVc+kTivh2SIMZKL
	 kGsHnLPESPuvMuNv+GpPTDoWSrQ0U2Fmo/57JUTcQIrLAGUCAzDt9ZLlAql6JDX52bMPF
	 hfjiAFPaRMa9xcnLR4PFslJIumDRbD6d84wiWdV7xrgnbgLNISdYXFYCJ4zGiXq+5QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ktbhyzMg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3A9606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ktbhyzMg
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3E410401B9
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797599899;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=ktbhyzMgP6GODHzAPkkgN27JD/E5QSZwUb5FbQbSxRNzR/G0Xhoev1SkZTTYmBvlh
	 wHU4Fxm4owwXobXZv3Aesn54YUe5M+RvhdA649rVgPGlIDDMrSe1Inw5SzkEZujgc1
	 QvX9oDrmQG2Tu1cWUih61DjWFpcQenhUS4EfVcqL8HroDFRF/7DLxat+CR9Iw1u97e
	 pGUv+U74NE1VqPp5AUWUsTardjuCZohwN5hj+zJE9RmLjOrnaZXD523ZPavXs89EYo
	 mvlQYTch/EChyMLCXIcTe5tnDvNQy2jya1/JXVxTdNis5K2Hs+pg0vhh8heQaepR8q
	 cepOO80pz7F44A84wOaL0fcBSBPstSXjyehBBf1fwlb12DdWtJf792buhiwhU/codp
	 BV13ThE0v9rkovUWBgWlU/9TbFlF3GvLgP8KiJdn24ssI6lHvDB03ORvMMdIH04GKc
	 YF/cS/uMphVluoB9ZkbtV80G3SFS/45DpXquAN3IbeJ9eFt2ASMMIgZjyi2ltwPRnv
	 iYN99auDFpUSC8D/p6jG7SP0cF0BKz0mQ2e5nwUQiUyb8GpCvDp5TB1XH4hXrnBTUE
	 Wz29KKQ2YFgxdEFI3/Tnhufl+3vHE9JkGh9BZbgCzV1Ts8pYfCDkbPuMsYIjN9Ky5k
	 Lftwndha/sO35f6qmNraUUb8=
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1599052c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797599897; cv=none;
        d=google.com; s=arc-20260327;
        b=JVANX5SUh4FZ2J4AKzDpIufCzqMm/igGBqgGBwDsSFuh9d5434/mfO3ZJB7R1E5pi4
         2/dZnC9RWy3GMNhXYs8WukEr+RUrAsqJV1oDK9xo4pM0rTZajmDsVA9+yV4tdpmABoh3
         djEr882Wsu+E0CITtaxSlnfo44qMMf6N4dtXQAQLSeveHZuRokno2aAczQR4MC/ynSJz
         C/JWTy687psF1xfebrJqj/pQ2rql8xTICIOgvDrnFN2jGnG3ISEAQ6E6wpUeI4H37G73
         4Ah7nvU3LKZHM6qUOMNmrwyjrpalxF2NF+g+1Ov2pSFjHuOigK/2tKzBwjduW6K59KI4
         4ztA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        fh=ELP0pwOhiwJrx6VemMalcNtrW8pO7+PIEEWbRfbPG3g=;
        b=fpmUVnsK/gv20C3uAiHZgHizWlCcUK6htF6U66x6SoMW5WIrleACrTDhuocSytIA6N
         ounGl+cH5uvGHHNk6kczs84btSxRAfOLH7BxybiL83TzpIDLxyzJf/Cg9VMD4kMTwKWz
         AYmY1mWZzGa4ak8FEqCHpsegfez06fZ+LwxTurrHFZAJsgARkcyF+1uGRDWisPNsNVG9
         6/doWRvSKfawsV7GwQz8mTBzvX5ac2oWrAG20wRQktWekx47PVzy/rKFthgbvGRXW1tz
         VSLV9xZl8IcnrdDri3mlQ80P78B9TgBIDT6nGRlUPX1tuR9rfadpWmZGiSH/Yh5dbznP
         qH5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599897; x=1798204697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        b=dU8dqj1iMn1v+b7pSVcu0KzuoEOzNq899AtzgZRm1E4haPQ2i/Om+qDVdXhHOeBGjF
         /zA3kUxTpta0+/NzqIWt3VCRLrc9A/g6C/lZVpr9xlV2Aldg+BRLB8N7J4W5hYJbYWB1
         yszAz8Gu2ii2+ZI7tm2jFvvOQpGlyzWVNu1Qt1TSxLY8C7eabhL05cmbRli/itgQjWeo
         SKCW2yYaAqa4+DLBx3mu4IfeoI9w9zkPH1cBoBLHtF86tHrL+azIEevVRJTHyKH40Jwu
         lbVZdjyGwxyGlWgFNdo7xa7TB95cebt5f0T2j/M6aeNfcrJ59en031E57EWI4rouZUIa
         NHLw==
X-Gm-Message-State: AB4q+uGpgLbjgzUmoDfZ3thmArD0CeRBrTqD+rjXV0UH0LlftSX2ehN8
	QWIGaHBCbOIJ2Q24ke7QKc8yrGFESbCLH/76oefhN8uih5LwLqF57SApPn96rMZ3e77hYe/yEXH
	QyBAyg45e8N1DUygLVR0tUXft5NhNzSMylKZ6ac8OZ5QPogs1h17qiLamKLeW0mbivPsh7XZzBW
	WfiMsl+hqLAOj5FtmS8Wy6SYt8NbTSmWT5H1ztyU0+2t/8iQ78
X-Gm-Gg: AZFdTZdKwxqU+bIefdhLu2mw5YfqhCra7CwR0JYpA3VNkHqMpjA6CvgO1ysFC4dBIxs
	MLVDSE2cVprsnpPzI2HUtHuLz0MYwrNk0DNsN/4sa/XgCEEFw718mD0MfZjJp4eMTnslxa4JOBc
	f5jSmY8QyWHl3NuYfc0VGeNASMZ3FefgKhATArLgptWV9/FUv1u+0S5AxGv0JVHZbO319EDO+a5
	7Rc5v6Azjtrb6LWrXTmv4miZTSy9upgRUr4173RTgpJgmkh3REhG6taV/MzHGAXtqO2YRxlKVM0
	U7sjqH8Deh0O9VvIZ0xfdsoU3qFujhSXtlHeRWoqH4gABS9Tz9mbxQpqmfjdBed6lf8EK9wGiW7
	KQauI
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id a92af1059eb24-1bc08bcaa1fmr5055373c88.14.1797599897119;
        Fri, 18 Dec 2026 05:18:17 -0800 (PST)
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id
 a92af1059eb24-1bc08bcaa1fmr5055335c88.14.1797599896600; Fri, 18 Dec 2026
 05:18:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143152.1367868-1-poros@redhat.com> <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:18:04 +0800
X-Gm-Features: Aa3M54rF443CxrAYC9Gc_KwT-W7ta0RwHgmjWz9PKQ9FCawH2cqwVjtRr12GOZM
Message-ID: <CAJ6xRxWzvrpP4UzePG76rkKC62=wVEoj=YRQzBjJ-BxQCsd6aw@mail.gmail.com>
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Henry Tieman <henry.w.tieman@intel.com>, 
	Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, 
	Preethi Banala <preethi.banala@intel.com>, Kiran Patil <kiran.patil@intel.com>, 
	Dan Nowlin <dan.nowlin@intel.com>, Stephen Hemminger <stephen@networkplumber.org>, 
	intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>, 
	Ivan Vecera <ivecera@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Petr Oros <poros@redhat.com> wrote:
>
> A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
> ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
> port is gone from both the boost TCAM and the driver table. The
> udp_tunnel_nic core is never told about it and still considers the ports
> programmed, so the Rx tunnel offloads silently stop working after the
> reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
> inner headers are spread over all six Rx queues of the test port by
> RSS, after a CORER they all land in a single queue, the same as without
> the port. Removing the port later trips the WARN_ON() in
> ice_destroy_tunnel() because its table entry is no longer valid:
>
>   WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [i=
ce]
>   ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
>   ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 typ=
e vxlan: -5
>
> Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
> programs the ports again. A PF reset keeps the package and the table, so
> it is left alone, and so is a PF that fell back to Safe Mode because the
> package reload failed.
>
> Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
> udp_tunnel_nic state of the netdev from being freed by a concurrent
> unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
> remove rtnl_lock dependency") need it for the port table as well.
> The netdev is looked up only once RTNL is held, because it can be
> unregistered and released while the rebuild waits for the lock.
>
> i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
> port offloads after reset").
>
> Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v3:
> - take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
>   udp_tunnel_nic state against a concurrent unregistration of the
>   netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
>   rtnl_lock dependency") require it
> - look the netdev up only once RTNL is held, it can be unregistered
>   and released while the rebuild waits for the lock
> - skip the replay when the PF is in Safe Mode
> - commit message updated to match
> - dropped the Tested-by and Reviewed-by tags because the code changed
>
> v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com=
/
> v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com=
/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e793557..536251abb84e05 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>         if (vsi && vsi->netdev)
>                 netif_device_attach(vsi->netdev);
>
> +       if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)=
) {
> +               struct net_device *netdev;
> +
> +               /* The netdev can be unregistered while this waits for RT=
NL,
> +                * so look it up only once the lock is held.
> +                */
> +               rtnl_lock();
> +               netdev =3D vsi->netdev;
> +               if (netdev)
> +                       udp_tunnel_nic_reset_ntf(netdev);
> +               rtnl_unlock();
> +       }
> +

Hi Petr,

your patch and mine overlap =E2=80=94 Przemek suggested we agree on one cal=
l
site for all reset types.
May I ask to carry the replay in my series:
my v4 in that thread reworks the same spot in ice_rebuild(), and
the rework needs it =E2=80=94 the replay has to run right after the package
section, before the PF VSI rebuild.
I will split it into a new patch in v5.

https://lore.kernel.org/all/20261208080908.109246-1-aaron.ma@canonical.com/

Resend as text mode only, sorry.

Thanks,
Aaron

>         ice_update_pf_netdev_link(pf);
>
>         /* tell the firmware we are up */
> --
> 2.56.1
>
