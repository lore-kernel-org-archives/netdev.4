Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633502;
	b=4JrSHLdmvdlPY3DcEf5sBklFuAZvB9AIkuy6ol8sKGF9qSHvuJyVdedofCqUH2oGziub
	 TeCYc2VixWj1a09QSejfA4w7hKb5CxOM4Y/Slil/6qPaluZ8HalwB3ILQVii2Rr2+1M0x
	 GkqZfY9dNJGXNLidqE1ibBo8VSNByy0lCpUbVBi4BfMP3ehwAiFZi2f/qYOewPia3I0aE
	 rTReS9STHyvEo7DbsjlqMztg3W5HthNpTKh1CEGDfmpZj3oeNfuyJmQqE6HSjWalnU78J
	 CqUwVguKVG2pG0yKq1ZOsiYm/LO5qVPhIqn7q2Zor2sGF6CQarTCP8qMPqNWH+7jRJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
	b=Nmwgqi/21fu9+IfDDj7fM2RQDN5DoO6zvqGaJ4m7R8BLU+Pa31GHSSwQ9D+wF4bJ8SQ6
	 gsclxdABjhnlxVJnizVU4ctYjeKkU1lyZLrEYpGcC4Jq7nNnJEgurctpKJx7QF3AfTyGn
	 Kps9sacALBSSgZp/T84RpsHT9CYJ5lhFtDS24CH/I9TG/jhhEG9vpkS9y1AAfci8lIn+p
	 U6Utfy4YiUigQAyS8IvRoqS9Zv3di8rQMkBW9/n4dXfsqDQNCFsdAZcWk0WHx4LN16EMw
	 x+LOAna/aoczN3BCLbNHkt2uv5tONq9EZA/FCkExTSlzJ222wUROnEq+gOftzwshveg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pa8SS1e7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FE6606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pa8SS1e7
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a192844so363589566b.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:38:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633501; cv=none;
        d=google.com; s=arc-20260327;
        b=BA3AWI36u5NugdkvAlw2gwq4+lFiZ4fNfUMyTVUN782avIUguIXKnTaOj8Pt9Xg+Kh
         VKfZJ3sC1StQZ2UQf0LQP5v8texf/RjACNUG7YLgaD0IqVIxwR3Q5vH+revohzT1OPj8
         8VWhO+Y5yrW1O4WZvJmsQhzufgpQzmoGobDxRKjpbXjh44rVxc5x1R3B/Piv5QeXElHb
         vL2Sqy5vLcQxicw6UZeK0QVNf6kGYJROYeNYkDsJD6qX4cX4hfx3etJEfekNJYVQphUm
         qExrDCYr8hcZluGqWdW2Ff8awK6GbHXyPj0QqT9w//1mOoj4qJ7HtByYv8WJsRb8nUag
         H5lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        fh=FVGqbhQu4k/pdEGBJ9rx3SMT6xmOVklbTQ54rY//kN4=;
        b=OBABZyQQ4aXiYkAjWkXAhZ0GhQo+51M9b+QVRnsFrADQSHhazhLSsjX0YNRDgNKYp8
         L6ddWRxnodlwaJkEusxhd6d5all3dWIqQQr7jVwRH6mYkQawpZEKpI2aUyVZF2RLrlxr
         Ev11t9BHlKMRT2YQ4gPz1sR9xBNSTD7svr+haS/Clc80YvT39AdamsOsiNmgtFs3pzSZ
         t0w+71gy/PDnRVoqlk4T4Zg4PtvBExh2gUnaRLeIIaGLsQyCIuCFWaBHuwPMdopBSpk/
         cE6wmuQ3palgqe/QRLWpUr+c5cIeSrU68aowQlrvxT3oaZ/HRJnzOqEL5XZeqsVC+do0
         jHZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797633501; x=1798238301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=Pa8SS1e7uvD2ZFac92pH7zPa49NpH/PkiZihOmavz5zMKptgIIKG4C2vzxCpnw3Tdn
         lNxR4htRCktS5ow8AXf/lceoZLGvpgQBxnUA1RNxXalk20l0/egmYwuswmcee34/rmNk
         Ujk3jPSEMZvl0J53f1Cpx0hFfgit/JXwxmhaZBo0EolHYKui901zquAzIUj7ZKtDhjgv
         y/EoP0+yP+g2njObTX23lK6u+iyuD5BOWLcAxe521uLH6WAS1t4MHObu711apRYznQKR
         lG0kjiwQUk5N0WbWi4WzMnyfifFzQDVPAvidrD74V1IGCZV0qGivrpx6Sq4vObjcUjkm
         LLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633501; x=1798238301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=oU2ZlJ9VNIOtEr/2+RrFUD6Bx+01dPwthXBizZjA0Dm3dT9cvvNO71m1zKEzZRkxq+
         DAl6UwpU2l00bZJYpNmLaCA3Gabk0LEkOoHqgb46QcCFwlXlijuaj9fcR28kVTl6PVmV
         p6Te3MrzWZ/iK5KZJOFnHy2FbqadLiayEw4z1xdQHMD7/D25bzkHXCOcQxQG84L6nMbG
         sPpKfl3wsKxNg4eU9CHD3SzlObACKoilguHAb86lS8Gp7kl9i3HelmjTLA6qVzUdZSEG
         FK9/ZmhQk+F5EweJ2tcvfYyCoKMziS1T8m0G1Jg0M74uSXM9SX/G3g1ihbHoMmLvpAm8
         ANSw==
X-Gm-Message-State: AB4q+uF3jss5tw6xtv1ud40ZyNoP0rrv12UM25GTuDBXhGRVkjJsnVEv
	TSIESDjsJ+Ba63HHcahmzMHOo+IK7cZFASIpTOSKE0N2JPFe50tGPn/LGyrXW/Ivvb8VeGMmkCz
	Mjb4uJE2X7bM9lAqu4MxAqj+ExRayqWmeN6n+mHbx
X-Gm-Gg: AZFdTZcS78XE5HnhTySMNvNsNK3mE539vV8DTM7Qbnub7lcyDMc/9p9MUQd7GMhf0QA
	bBIZJ+hjCDrdUtk8Sbp5DqSF/de+VebmXjjvCbAeRKMhBG58VTfr1kZ1Pn+I7Rj03dXvSXvymli
	VP9lUZPCcEFlOschD+gYOPPXbiW/oLQNFqq14B1GqPOISeVJ9VrDTu+tVbMnf4/AdtCql3juX8Z
	oh6/sOojAHiNVT3bj3fcv/DBdR55mr/nOCSvrE3RR7ByTbdyhKVEB9JQvewKB6YkjtsHDw3GdX5
	+0ULIz3ZSjr7TEzzJno5yb4FqFsZEIAmb6wxRo6wxb5CpHClVVBZKlpYG98JQdnfGEKKzWehbH9
	UhQT+KkOTadhEmrsdDbL2NC2yH6CJGTsZU9PwsGdwjKQpufAx0AG3QaC4DTHICcxpIMTh7N6IPV
	ao252ATiqr6G1l
X-Received: by 2002:a17:907:2d87:b0:c52:bd88:642d with SMTP id
 a640c23a62f3a-c56bfb6d85fmr291381666b.22.1797633500459; Fri, 18 Dec 2026
 14:38:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology> <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
 <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
In-Reply-To: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 14:38:08 -0800
X-Gm-Features: Aa3M54p6g9ZKUF1CdR8Q0ygWBUIW7eA_H8ATJyLv1tuP87dJonVE7QMAqatzpyE
Message-ID: <CALuQH+XfxgszxL6DtGekQtCace0cs=HamAEKLo4TixjxMQoETg@mail.gmail.com>
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>, 
	Jacob Keller <jacob.e.keller@intel.com>, Jeroen de Borst <jeroendb@google.com>, 
	Kurt Kanzenbach <kurt@linutronix.de>, Praveen Kaligineedi <pkaligineedi@google.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, 
	Roger Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>, 
	Philippe Schenker <philippe.schenker@impulsing.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:22=E2=80=AFPM Graeme Smecher <gsmecher@t0.technol=
ogy> wrote:
>
> Hi Joshua,
>
> On 2026-12-18 13:40, Joshua Washington wrote:
> > On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.te=
chnology> wrote:
> >>
> >> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new pa=
ge
> >> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> >> copy is leaked. Free it.
> >>
> >> Compile-tested only.
> >>
> >> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path =
for AF_XDP zero-copy")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> >> ---
> >>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
> >>   1 file changed, 4 insertions(+)
> >>
> >> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/ne=
t/ethernet/google/gve/gve_rx_dqo.c
> >> index b4dbfb1ba39b0..d40aa660325ea 100644
> >> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, =
struct gve_rx_ring *rx,
> >>          err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
> >>          spin_unlock(&tx->dqo_tx.xdp_lock);
> >>
> >> +       /* With zero-copy, xdpf is a copy: free it */
> >> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER=
0)
> >
> > I think using the mem type here is a bit fragile. It is mostly
> > coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> > when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> > its own problems, as pointed out by Sashiko in v1. I have some fixes
> > prepared for those synchronization issues, but for the time being,
> > perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> > cleaner?
>
> You're right. tsnep already does this, and both gve and icssg should do
> the same. I'll switch over in v4. Are your synchronization fixes coming
> soon (and should I wait for them?)

Yes, the synchronization fixes are coming soon (there are actually two
series of GVE XDP fixes in the works), but you shouldn't wait for
them. Since this is already out for review and is touching some of the
same code, I'm waiting for it to be merged before sending anything up.

-- Josh

>
> best,
> Graeme
