Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938530;
	b=2bj6DFRqY8DjKOQp7LooAJmBe7hnLYBvEwhQEdnRsI6VsIuJ6n1JSOCKz6FqPsPzzJlB
	 BIMJEz7AlExsvhmTqJnuoxerH34h5MGIJcL/f8mMIy2MOhEQ9v71I6h03ySyqYm6pV/j2
	 z+wjA5BGsmxL0aFw2p2yyDgkH2VVKTARJM2Q2O6qYqlKBp+T7/SNUecK4Ky3xqASHNPND
	 zX0tg2DIW+K2pOQ4KSWKbO/CtGzOJ1vioCw6FXap39ZWbIoLZxoTsT6RzmWp8VIKKep2R
	 0ruNQxwikq6oLLUf+WIHoR/qSGsVHQTxZmcOlHWus0ZpMlH66F6AjNKq+Skft0YIQQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
	b=n2Plv4jwJinzJwm4e+wJSvjVweY7rOroRBRQ++vrhwul26lmHzJN9E43nzOmk3AAkYKo
	 90mD7cS1g3zkY29f21Zsh5804e1RC4yV2wxozHlE29hDUOpEiuV6wsWYml//Tn2RySSt7
	 58KDmeIXyaaly7aw/SIDtl+8HDck3cbFYNCnn8rQ4VSzamxCCLd9bHakmVkYdDY1WeynK
	 KZck6Xxvd4j86Fe8PlWMRQG6+Wl41tdi/4BD6tEvvfmR+WP0c6uusuyEbZ4746OVfrCeG
	 BEdcCLHD39Ylo4cA6fgxMnTYjhfwWxfGOpYeyCOaVrpEhxXzdk7Y2Gt+FleV38qTw8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90146606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90146606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso6247696e87.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 23:48:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795938528; cv=none;
        d=google.com; s=arc-20260327;
        b=GCiqnijxKZ6LgP2scHnSAxcMICwqgxJTLObcKd3Bjljn3/BdE7XwdEU8J2gSPrW5Tc
         CLCGkTSZQurzps3J3HaXwQEU1ozuNvVel+1Pi8+KYySjKY39Im/gu3doM8LFODCeWaF3
         7QZDZU6CVcttxtVQjUD6pSTMEqnmlytaZWpP91FLnL6A6Q37XCEWwWusE4hKcPR74uru
         gjzrJWH1Mq5/sDBYLXavC+JrZREhWmtygJxXVaQ+BFkiw+T7fKHLT2/bf3lt4bEJEBY8
         looZjYAHQFaght7/M1q7evnHzz5wHQx7uY7FdytMyIWRFcxau/Eb0bkTkAoHm2yPgugN
         1AnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        fh=7aIRct/jlcS5KWqzJ0KmvUXSUOP4OthZhqbs+kRfhic=;
        b=CGv6kL+61D3ExACvZzEwmSc7R/MbJexpyizaggRntURdNnWS58XCU0JOwusrS5Bthv
         qbCH3UiiK2TPiiua9sN1YsePyYFL90B+yOQOSjX1u6CXdz9cIDqVgW2nPUng0BZ0RftB
         ilTdRfJxqk06MMDVtshd2RUJ3KEIFKNyCVwakyZ6JRLNAp+P4SlRn1GByCTNvi/zclYV
         jzlBpUBxBbrHOudmeemPWOIIbz61FMvYsml5QRaWySpZA8HISKEGzQEqfzOX1YlrruDb
         UXF4wTJm25TZIZGBmRP59aF/guioLNKdRVQmO5n1IPMvoGJuDLETW8/4d6huL0aqS4UK
         riwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938528; x=1796543328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=cNoo6naYfg1hk4XarwLMFXXKzDn/fKV5cLVBVHGB9D3ZMHRQva0n+iya7K8F3fMVCM
         eCdl65IVTFzWM5CzrrRAV2nl4b+FnGmz8OhaMz4V2t+mbhyt1m8CnLgsx9FcMa3S485P
         PJ1BgsFm5B6vuvq9iqjUIQtLzbElyCEUelLPTpmfR3oGpxGSwUXGUk9nqESPljZkBZo1
         lraMBM5Wbhu7AKth7hH/0lWBc/Dx6wuoFqkEv1uMnMyTfu7FNLyiURbV0d4CT2qaeN2j
         DvPQwWaKuF2JnGr/GGfo0gIbwCJ51VolarUwpewnN8+6QGGNAhmBzh2x336NLv1uR4e7
         wWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938528; x=1796543328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=OjoMIf+4BOB8wNRjeaApcU+T8QDcN9P/7fbnvI2oO+/HOEQzN+w+SKI8hgtuIswvIC
         iMAwyK1OVmmPQYOANy0AOXMg8RYJMckU8BA62427Yg5vIn6JbWCHhHixazxied0DdGgQ
         WnoNirMh8IcGV5URgnpHwqZsnXmAHxN9quwW9xnHCDcX3ZcHkN7tojNm94x//KjC9dqb
         LHujsbEEotau/5HmQ39bsNu7YnRKenpjiG8xHBXNHaQwyGZdL9BcR5FVcpYywsPaoawC
         tC6T9LOZbD5c5j6nyKqGoYds5r/nqFG1xsB9Do3v9ARLDvvB7nAb7K1KT//RedffYr5w
         QR8g==
X-Forwarded-Encrypted: i=1; AL+hErHxzuvU98LaeQhnI/p+6xcigLD93BIq923tOULpq2TzMzU2nHOkuy/I3lZX1yBN4g6wlJpPPx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6+ZwYDUe9m7/DGV1odVXI6BWx7u15ISXGBJmmZiz9iGwN0Y5K
	/loGNXiL9fOc4BOgB07HftWYzsRY38acWeSj7J8t1Yw7ks6/C37sFMTPbA17UDQ6jfRmTkGFcpR
	G/xxiPZt3eNhbhHyfy6/CvlWeRYlozCk=
X-Gm-Gg: AZFdTZeqDetieGy0Xt1udLRbC1N24Pk3EiF7ffGgY+P1rXnKBRz68y7h70v/WOT6Yb8
	OGAvRhwQJlQF4ZsfKAh21BPnlKRIjfd1h6JUHj8ixMfUdOOCXouin6j/Z8T2XZH/GCKY1nMv2o4
	fBVTZhnfhkiwxkQoSVYWPQlnCBvngpswhYNV7sE0o0O7RQd1HISAUVR/9z4Xil+BwSBYA+R5AZ0
	gvuPVunGONTS432MrnuGFwtAT3/zOq44ZHErqhndJJ1AsTZWMUdm5btja9x9pZrn4HeiXfm+OKb
	gJu5n43+4F0aW8GG4eFt6UCvXnlHZrT7JVDGHPcqow4FzCcgp6jH2F5zbm6eBFS1hiXLAAAIGVT
	o92/vYtT9VsE3BT4Zj4u/BFL5tKh+YfPgepRnZdyNjld3bh0y29eVZ0vqBAmMb7yo7zB2Jgo4bD
	ptFtVd+6N1Aqg/6++pgfybqHkeaPtWLRAR7/DjahemnZR5j4ntdapY
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr2721667e87.27.1795938527546; Sat, 28 Nov 2026
 23:48:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145721.70868-5-tianx@yunsilicon.com>
In-Reply-To: <20261126145721.70868-5-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 15:48:09 +0800
X-Gm-Features: Aa3M54rD4o7CTbEBrj3m1yTyoyxz7ZtryOgpbGJpkO5AHRrBDGdTQ5jSyRQJnYU
Message-ID: <CAL+tcoAZrQsDOtDwb7LT6jBi8-ZeMM+5Fr8qhw5+j9QE4cwN3w@mail.gmail.com>
Subject: Re: [PATCH v2 04/11] net/xsc: query HCA capabilities and reset function
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wr=
ote:
>
> resources

Please say more than one word :)

I just saw you CC'd the kernel mailing list. Please trim it in the
next revision.

>
> Query the firmware HCA capabilities needed by the ethernet driver and
> reset the function resources during probe.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h | 18 +++++
>  .../net/ethernet/yunsilicon/xsc/pci/main.c    | 70 +++++++++++++++++++
>  2 files changed, 88 insertions(+)
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index a6f0149ed..1ffbc2daa 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -24,6 +24,18 @@
>  #define XSC_PAGE_SHIFT_4K              12
>  #define XSC_PAGE_SIZE_4K               (_AC(1, UL) << XSC_PAGE_SHIFT_4K)
>
> +struct xsc_caps {
> +       u32             max_cqes;
> +       u32             send_ds_num;
> +       u32             recv_ds_num;
> +       u8              log_max_qp_depth;
> +       u16             msix_base;
> +       u16             msix_num;
> +       u32             nic_caps;
> +};
> +
> +#define XSC_CAP_MAC_PORT_MASK                  GENMASK(15, 8)
> +
>  struct xsc_cmd;
>
>  struct xsc_core_device {
> @@ -33,6 +45,12 @@ struct xsc_core_device {
>         void __iomem            *bar;
>         int                     bar_num;
>
> +       u8                      mac_port;
> +       u8                      pcie_no;
> +       u8                      pf_id;
> +       u16                     glb_func_id;
> +
> +       struct xsc_caps         caps;
>         struct xsc_cmd          *cmd;
>  };
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net=
/ethernet/yunsilicon/xsc/pci/main.c
> index 9b08580f5..42c5a1bae 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -29,6 +29,63 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
>         return err;
>  }
>
> +static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
> +                                struct xsc_caps *caps)
> +{
> +       struct xsc_cmd_query_hca_cap_mbox_out *out;
> +       struct xsc_cmd_query_hca_cap_mbox_in in;
> +       int err;
> +
> +       out =3D kzalloc_obj(*out, GFP_KERNEL);
> +       if (!out)
> +               return -ENOMEM;
> +
> +       memset(&in, 0, sizeof(in));
> +       in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
> +       in.cpu_num =3D cpu_to_be16(num_online_cpus());
> +
> +       err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
> +       if (err)
> +               goto err_free;
> +
> +       xdev->glb_func_id =3D be32_to_cpu(out->hca_cap.glb_func_id);
> +
> +       caps->max_cqes =3D 1 << out->hca_cap.log_max_cq_sz;
> +       caps->send_ds_num =3D out->hca_cap.send_seg_num;
> +       caps->recv_ds_num =3D out->hca_cap.recv_seg_num;
> +
> +       caps->nic_caps =3D (caps->nic_caps & ~XSC_CAP_MAC_PORT_MASK) |

xdev/caps is allocated via kzalloc, so caps is already zeroed.

> +                        FIELD_PREP(XSC_CAP_MAC_PORT_MASK,
> +                                   out->hca_cap.mac_port & 0xff);

mac_port is an u8 field. 0xff should be dead code here?

Then 'xdev->mac_port =3D out->hca_cap.mac_port;' is fine.

Thanks,
Jason
