Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797902638;
	b=Do8p7L8WzHGtvn1IajLtU2uARHG+v4xiqSzqm09BAQsBI5nl9CESoqshHmQklyloLoPY
	 8GHU7kpfgFOk6JpO6OQi0IZJatZVLOuj3QT7s5bUVsluqq4xN/y4LL00BrmXeHErIOsdH
	 W3tgcvS5ZBi1NEETRwQfkYTd6oOY4jmlkwd+5heMMTwxSuMPQJMIVjsjoJSEVmCD7UWW7
	 ofD05S9UAoIvOsSwzX4X0X3Fejvb+GMCuTY/jltt+TA2yJfhIEZBrlRMlXKb5pEzrY3AA
	 scCCJR2zteaTR8nr72lW8Dw1M0NI78P0RX4r7ndevBiQlKk2T2k14T28/J/4Ic1Juqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
	b=hQ51HfcQU23+IY+jKXwBXpLeBINcikRWUrOwELpGQFgBIInq5tSD12ZjvNAiPEWeecCS
	 UesRwhT3vUvZCo/lv6PwrpZX/exGdLn2gB0HIme8S8MhvwYaL1C1ef4WXcaP3sL5Ebzlj
	 GeLvHz/4QCWr/yiXaI7vqgNbfmNa+KJNlR7xRq3N2WNKF8cWDsLrcMiq70uJ5OtDoVOzK
	 /K4ux7k1kgmwi9+tmOtggrijipKAa/d5C50MhxdbhJOHcMpP6qZ1bsfP4IhfGL6LixSzN
	 M9vLGa5HY7BZRX+oivuSKcUv7TAMlC2OE980BYFholKzz0Cp4x5IKpgqnxJwFusY39g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qRvHAl0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C52606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qRvHAl0/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so115270766b.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:23:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797902636; cv=none;
        d=google.com; s=arc-20260327;
        b=jKFQ92I7E2+TKBrYD7+rXV+TB0wFtfMboYXWSSGLwBpz9IV9qU5v1hZaOXB98Xd5Oo
         Gho3RBw1ShI+8mxdWTyXrG6wLEN/OEkMKM3nxvBUDTQplSAk82RMtBoxoRg9SC1Br7fN
         i4UXrkXVxWMpnMPi76aECdfPdybbVbtkjO03HaPZWGAf8ZiEZAyGQT5h7ryHNIFBMDPF
         R1EROQL0GINI8zO5YULIS+TaOzNx5v+V5HQocn2E/FX9lH/SsD9JtvawG106ZogGIZXp
         hpRKXYWu4KLiYsCQUIB9CKjdyfzmvmQNcaueVpgNt/4rIF690lpAmrKwYom0ka3iWFsK
         zG1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        fh=OQ7HZur+ZKs9imrH0VH4J1BBFYTAIgU30Z6wTJbYoa4=;
        b=AI9prjvOBOsPdUAPNuPzNR3WoPcXzNXh7amKIPqwkMUNcLqiKpg/+7HEbPi0sigb6L
         hNAF8S/rOrDKzyPBrA7ysy4083CDzFMiEvers+OXIiR+agjyN6UlbJFLsRiuVLVwP232
         alUrBy5bcsSGMslmNanAeoXb7cX0yUv7vPaNRDRZQn+eZ7IerAIfcI6qLBCMHFrJ7LHn
         4tSu2HEq1QS/wBum+HuRKpUa35cmhPUzjKHz5aysr6bYo3gNfrw8jfnB/IyImf6tsrFc
         kI2fgLDIC8uxWuuyQxvPv5DjpH6k/V+WeZEBgiNHtu026zIlJ7SyPHJEuNXxuE3b22qc
         AGuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797902636; x=1798507436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        b=qRvHAl0/NZaqAz8wQun+OLbVD1rAXnr/cPkcPtSqMSZhkRgXfNKq4K4aFhm19PVS1X
         zIdb/UwCQxdHgHeRACQMnTsU5W/J3awBg8GFWEOdD60MsBOhYQo6V720UHPrilnADijK
         VASVGzSKnXrdUEQR2KpIhWCWgNlwzUmhGKD0c3jYCz7vwgWItV8fj3b/dCcuQMRFLKH8
         rNpOq+FBEjms0Pw2U4VPJ6Ulas9tnIXWwoQI6hXnojxeGU4+I12i/EdFxPnU4vh8eH6o
         Hu6c+rvVIaKCco+eZZ3HwlkKW8JGx4tkyrFJvgMg2183/jTmnZDZFY/GKuD1Ny29aoN+
         PQig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902636; x=1798507436;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        b=CtF7thRgHm3FOIW8zfeWV2q93uhQ1dOdqm32KhdSE24p6cHMN/yavMKWYChg9rpxkc
         GqiUOmEfqMpkPANu/JyQjMmvWyiDuA3PXsBdZMui92+swWtVMOb7fhYzriiJ6M64ZqWi
         u63WLm2unWRwvEpDoaBR47XvqfUC8/ROlMITeI/hHEdWpsPjQD+slNdgdYi1KsX1FDNL
         MCUdThc4NDPgwROwiwBHv7IXLAtzJPlnUJoFhSkJuM6ktJSFu/mZNZTsRcv3dT7vHasN
         pXB0RinGvB1904scxP3fzAb7mCmR+Wbuqx6iIaOZP65sF2dS3Ggh0rIt/9UW8o6Nkxwr
         IyIA==
X-Gm-Message-State: AB4q+uHqTn82wQZZ9hD5vhOabYuxHvZT3i/af11nx1Zhee+7HA5s359H
	wAC+3XR2BbVHUKQXRgTDbywWYKSnUbNekdzc0ARfLzhbDrxPz58RJOip2uoGoo3j4LqWmm1vApN
	cKgHuPimpjh05W9T59+6YMSdkL/eIwETSEEqi3LlG
X-Gm-Gg: AZFdTZfV8FfHKz7kHrCObCqSk74hBfVNZA8qbH97lunJf7VDUo8QqivfbLvui+nJCwY
	7GCXTFRvKLw89MdsDofI/zApvXjUBzgMUKrQMonD0kzIcd3lPFYgm8ZOTveyk94lbM3+bdPr3ji
	G3HWUYAhcQ73VGMdtSYht2Sbcqe1l51Y+3WXQExpmuG96ee6R42vEDOOXK3LdJdK0OUlApvo1pQ
	OvJBKGdKnvVIbNr1/N45jxstG+bh1bCydIQjV/EVe6U/idzxoPYphunEdINSmF7Y+1OzuTM3bLR
	+dSaf2zY2/JspbNB78Bv4IKVAJ9+YJUTNhCE0g7bzid+AEj/3121j6ReaIWrjmpABfvoAw35mQB
	GMZP7qqJwir+bg9ehn7t+EQPRiS0ylW9mdcE9kGwWemRyfIPDYGxd5K6s2dVCj1ZW3EeAjEPnnr
	txJGT9lWXYog==
X-Received: by 2002:a17:907:2d92:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c59ea4957d8mr18378766b.0.1797902635690; Mon, 21 Dec 2026
 17:23:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221183927.15351-11-gsmecher@t0.technology> <20261221183927.15351-17-gsmecher@t0.technology>
In-Reply-To: <20261221183927.15351-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Mon, 21 Dec 2026 17:23:42 -0800
X-Gm-Features: Aa3M54pirvPWRH7HID_bEBq-maXVwpZgVadtepwIkM2CAqY1EFFfSw08_jOaTtM
Message-ID: <CALuQH+XU7o=bt6c1x8q9FmkVRtJaEhmYr-k4wdXkx7RmpbHksQ@mail.gmail.com>
Subject: Re: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy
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
	Philippe Schenker <philippe.schenker@impulsing.ch>, 
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:39=E2=80=AFAM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
> let the callers say which. Use that for the buff freed after a failed
> conversion too, instead of rx->xsk_pool, which is set before NAPI is
> stopped when a pool is enabled.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
Reviewed-by: Joshua Washington <joshwash@google.com>

> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..67d1a8a2d5776 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *na=
pi,
>  }
>
>  static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
> -                         struct xdp_buff *xdp)
> +                         struct xdp_buff *xdp, bool is_zc)
>  {
>         struct gve_tx_ring *tx;
>         struct xdp_frame *xdpf;
> @@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, stru=
ct gve_rx_ring *rx,
>
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
> -               if (rx->xsk_pool)
> +               if (is_zc)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && is_zc)
> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> @@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 xsk_buff_free(xdp);
>                 break;
>         case XDP_TX:
> -               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
> +               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
>                         goto err;
>                 break;
>         case XDP_REDIRECT:
> @@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 gve_free_buffer(rx, buf_state);
>                 break;
>         case XDP_TX:
> -               err =3D gve_xdp_tx_dqo(priv, rx, xdp);
> +               err =3D gve_xdp_tx_dqo(priv, rx, xdp, false);
>                 if (unlikely(err))
>                         goto err;
>                 gve_reuse_buffer(rx, buf_state);
> --
> 2.47.3
>

Thanks!
