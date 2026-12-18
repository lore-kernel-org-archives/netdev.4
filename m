Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797626461;
	b=eBDJLfTr61CDdjxvHnf3okJmngGa3qm/Usifuu1clG1jUhQN0c8WJ4k9sGzcYtwDBaFy
	 y7qTF+ajHwMIegDxZAY7rmJmYajBji5Pyc8Uq61m+n6TguIZdNlaPSINSEtU7/flX06rU
	 fXxprX2npQRUHhJOutSLA0i/Drit8Zye4rtiSxQq2YcEbw6bPcZTiKQEqTaejCTIUU39f
	 TZrLQymxOZL30XbHPzz7ntOZ5DPRhI81IUKZ0ZIYJTn0wFaSBPMBFOEyad8EfyKM2/sEu
	 Mh/+FslzyDTwmrrq2WL4NKRo80H7NSxvEq7jUtpw8e/A5zlBn/Z12ijL2Yq2MYUDyuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
	b=LpaA0xXek13zD3IQPRmCdxih6Yjjs+kNaVp9ZimvAL4ZYtw5n6CNNe0RbDu8icZlT6iy
	 PzV+5xEaWuSnLBkOaOgY04bUZGiQdNck7A7DAdNrkLUJEqYaue4XzMnR11p4XnSf6rjeJ
	 aLIZYDVRFBmAre+4NxazSvaSR1pGbQPO10gbgxA5s030Ym5FVKrNRkXCyyDrdiWk8wz8k
	 mLw8V+HEl64lnNVrmUcpdYrqR+Ix+S1anX74NjkftLxkCxFF0dtECB+c6YepSzNRbBOrB
	 e3jgugNAn0iSUBGwEM29cVjrmu+h3/RpqVCIlozfSshyrWeC/1zs0VFILul7aQGl94g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Uo1XUqp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E35E606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E35E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uo1XUqp/
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so351150066b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:41:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797626459; cv=none;
        d=google.com; s=arc-20260327;
        b=l8X4XPen7VedKmvvBunLnku0wG8WadZ24HeEMz9TNjkjIFjWL+NWFsWra+Ka7KUxAX
         HXfHKRbUU3wcbYerr/6weA2qimXOmGEXtO4/JiUpjnSL+yb+qr7IKNoElUZAR4dZDqDm
         O+OrXVCz/pNm1RlJFzwxkdzoMROo1oWpoRvklqNa4utwJgmpIHVrjhaubNEIbp4+igmK
         2ifGJ8Iinz3M6IHw0z0/Yw2kEssNulOxNmePfiNjf9sw3WBTD6V44P30Np3yUUoSHt/u
         7gKgjZjST0wq9S69fiNASc/rh2Bm/AXbbbY+d9kj35umz3c9rjougl4fm+Ylr1k8GHLI
         Q2hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        fh=FVGqbhQu4k/pdEGBJ9rx3SMT6xmOVklbTQ54rY//kN4=;
        b=VIFyu0fJRHm9gzPZB5GfzJvn/crc6xorauRNUk9vNV4zbvgb4bSc0zapa2AkXLy/Er
         28+Wo1qoXoBUPkqtqlX8WoodbW2BdP8Lrsjcu3rMKXbvSegongqaMgFDOgtVNCGKve0S
         u366xxvKj2vGtrflkHWW1FIfn4j10n6KzmPIU2ixqvK/WTeegtKOCc8LSBLK1TIFNbHW
         XU9ysUVHQrm4idYizB93HHN1q+uGDQvM3NFUxmnGZp8qOVHwRod5rESj2id1eJ/MEYjN
         rkQLOyIeqrE7ZFfdkVBAhW9cYh/Dp8b4roDLUN0uw8ZJbM7y+8R4LWxJYlkppRkSN0Zl
         /hYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626459; x=1798231259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=Uo1XUqp/fVjZFkX6B8khEqtMGRJ+DNfB/BdNVrbezavM+aP+QOz5n8JEpwXxVY4c5P
         1Q5errrJgkx1UScOvSmDDp3wmaeU8WUvIuJMqiOMSBgrvS6vZmYJjcSkoe/1vchPlnL+
         T/Q5i/QbQ6mq1D5jomj+e91rpg0AgBWajmibt6jj96XtkSN46htHmeUlH0bhexLsA62t
         A6aEZI88SsR4p5WsL2s2w1lMMsWKKPR+bPVXKaziQnwC5+4xXlCCswb9Wr7fINOsg7Sv
         AOqDFsb5EZIEFkvKPo3O4WLfdPZ79IETbmwuCFFaC0rxfCcEKjs75m6QEGck8MsJqE6N
         jPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626459; x=1798231259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=afQqfT18wMjTHhr798TOoCDOb0WAU2a8aulkD6M98g15f5JBJoy3L4dEgbRu+0aqAf
         wManEUICh7VRbgUmPKICqgEb8ZDyzfWFP9iR0zdEtoWEE3HKA8/RnwQ95hssBm6VOHuE
         hnPNXvNFdddPZVr6hljKIi9GA8iQiNf5KpHTsjowjYF1nQqbi/v256aVKwPfPOjXPJSU
         TLJDzwlCiCatFRwAA9U+hUDSQ4fGnC0obOdbuV1+MIuvB3/XnhFO1NSJV7oc1p7h73Hs
         uLVk1jBV1e50iOiu4S3Q9vJR6PJApClpkdmE0aaYeIrSCQtHfhM2tKyEXBzS1t7uzG9Y
         ex3g==
X-Gm-Message-State: AB4q+uGw8Dt4T9EyBuWGSXp81hehUS2QhrInAqIGcjcCc/OE6EMB1Xip
	5bDu6Z4eV9THCaFRRnBs7jcilFavJmJLT1009D44aweTfOjUClWD5DcMR/VLG4oJZdt9QpMYi8K
	P+qmIYq8gOuTnmBchXmtl1LRk7UQWwBor3lLuqM2b
X-Gm-Gg: AZFdTZdYDKLKYy47K3Y2k4yKkq+LtrFCLUtQ/sgZLAy+ajWVYXX3P+6fT7L1Gkcbh5M
	Xh6/u2reHc+ZcPUQEt3YVULQo6vUbbyxgkCHZxkA49+2TE92hhwbXc0K7vFqlCeqenPK8bfE6CM
	I/d++4rJVKFIm1YADfIzA6f60DjXksNcapSO695jQjmB+5pQRO8B6L9hUI3PD7UK6vihghwpNPt
	F9VKK29S+pgJDcEvOa41MKUmbKVQC/2rKdODmOg/n+qbyHsO8V9SBudD/RB+gh/0W0twigzTR7/
	rz8E4jj1CnguaYhoZmQrfBA7811XzYPNy4rfltPvdolBQHfnlXKAneFmi6vyJMIJSjSh8qB7pz9
	Y+lHw1mPPFNGq1OkAMKscnAEMLDbHIuEcLemjCS06UpKOJw3ZexScv2GIrtE=
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c56a3525c4cmr482539466b.12.1797626458753; Fri, 18 Dec 2026
 12:40:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology> <20261218202953.3275-17-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 12:40:45 -0800
X-Gm-Features: Aa3M54qdIF7fx0d8V-H2zA_N0CmSf-9iZ_qL1kn4ylGu54wzOKchSLAkl21lUu4
Message-ID: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..d40aa660325ea 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0)

I think using the mem type here is a bit fragile. It is mostly
coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
its own problems, as pointed out by Sashiko in v1. I have some fixes
prepared for those synchronization issues, but for the time being,
perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
cleaner?

> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> --
> 2.47.3
>


--=20

Joshua Washington | Software Engineer | joshwash@google.com | (414) 366-442=
3
