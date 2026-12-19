Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703072;
	b=W2rbECcwur2yWj/DAA0qS6xFhMEzLUkgSxfT9xgGcjlL8NFsQLq+gXF8WBHIUY1Z83Cr
	 wiBpW0Cv9Mj5yFXMqp+7VGzmCBbcKclQrswOAnZnANJBMrVmXOe6YeRo0hcNYG4tnzgj1
	 7k+mp9BHbP75czLTjzDxfgAap+THo8cTHOzTaRvmtSxxWZor233p5cXvg39TRzkH7GBRw
	 /pUOhdh9rtfezDwB2b+b58EqkZHibaOx1CPNAObqgzkKqFnPIKVhvefM7hFEkcTyovCwa
	 4tYYbKY6ZHbE6MrHr0B+89+B+wBBVO8N7PGvE1XzsDpA4CERKTEXByYCk/xLOSxv1IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A+ngEUTEKdaOQKxDvgJy/2HslK2aLMDJPn/w3bnq28w=;
	b=p0H+279qHOnU7+qX2qgBw45JpDO2KkZGhfNZnICLj/FzXTIzoZZDv86RBgQhAw80/NC0
	 X7++sddwt5SrcF2TNr2XIfdPHNkFd6BOQ+ocvb52yBdlA/SjPBXt+KDOQ8cN9SNennuT2
	 1EFDrHI+pEHorLhz76AKCn9fPmhleXHrB1/DUqjipYnQ0AS2LULvPZgauO+c0NRio6pnQ
	 Kw8DDgAPcQ/R1BjlbjkTzSPp5STa5DtOIUma8o6tY/ndirGNdLl+asTpPlq0C0yPKpHdN
	 tjFgOlUs4vEMqnNrtrC7JJfXWzjpar+UFprilNOKPh7M9hi4vrkI58cUo5Ky1uqpBdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P19ySqSO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E2A606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P19ySqSO
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1821868b3a.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:57:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797703071; cv=none;
        d=google.com; s=arc-20260327;
        b=BLO70DNWahu6F7wl98w6bZfse62ZVeA9m6CijpjeOICXCUmOxCfJLYzb4hC0Q2TFIx
         3JgJaryArhJxRJMy0o+3bC7kvIfW2dMKOIcBkmNTvLjmF/ml6rEDWHxpe1BMfeLpYb1V
         g30SglUXn4phsXEk5unxDosO+Q8xt7gUmZjy5uLPhuj3JEI5YVrNSn1pyQXs0DN15dPk
         mkZjAtzCB7sYpxi8lW4/OqBkKXPv+PmZVhlOfRYhg7bt2pCjUCi84E+hxMY+VcR4MtzP
         EOB7mbSThWjGEpoIA6C1VNYK17h4xUs5+blYR4e09F1CqILcxrorg98+5rjMJjmz5QGz
         K2Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A+ngEUTEKdaOQKxDvgJy/2HslK2aLMDJPn/w3bnq28w=;
        fh=2Wnikc5z7MPw5vAcFd2CvGZfTt2VSFlbWMDZcxjOsy8=;
        b=RJOQKN6XLRV2S7fhlT4w1SIafIimb1uBvNQUR/UBsdGp3srp6rmgEm5CC8tunpfuCg
         Q8tb0nSwC3n14igzLTn5tSl4OnXUh9I6VvcAjxlWKa3zNMGXFX2wNRxE1JHPO3zc9fmc
         8QWl2p9iAbEfHzC3z02AnCEwPy9RuOq6iI0cEy1ebT/aE277IhAlU7JaLU8vQrrfHfjX
         vG/W+Q+jvkdLjj1KPK4sK6J0CgutGeDyECauUVfFm7OjKaRr+auwVSqdsyH9ZFBdi1oa
         agZ+LgIG8GsCSJf4pdWegvQartmb+z8m3GFO2aR0pv8UM/3LGRhPuRfeutCAPdYkf119
         nStw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797703071; x=1798307871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A+ngEUTEKdaOQKxDvgJy/2HslK2aLMDJPn/w3bnq28w=;
        b=P19ySqSOkg+D78tAyhYiTfqNXHaAYHIi28k5yLQ+j/6BtbUendi7rl57ZdPkDNxexH
         mUetHCHKCtBvBT4d4ELTtVwdgY7f+5R7XTlrlL5lKP5kmDHfck6GT0jb1tdWSkTRBvts
         KrArFEYC5NYlxxijfoSZ4eFXzgyR9yiEB9mJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703071; x=1798307871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+ngEUTEKdaOQKxDvgJy/2HslK2aLMDJPn/w3bnq28w=;
        b=KmxQ4vdzvPMB6cPFvKvZsagjzKq9yeoTR6J/Ad+jBVe8sGkRN1xIyzuakwo1nJBRTo
         unQw9iS8B4h2fjqIblQJ0Jnt835mwbOrvI1ZHB+Gc1jwWGOFTYG5jL9Dpmy7MS8AaBHd
         W1CvviEFs+yJb2g70hUi2AwTBNGIU5sOusqgdcXlMXRmUwLouPL2AWaQ5tKVQ3WV3g4W
         DUAcMvdwsl0HRY69GppOKtyic43n2iFSEq2bA0EpSBgcpbpfjP52RaxYtugdQ+hwBYBw
         MIUJBLCJnMbgtyMjrJ0SNW97qgOVxAfLB4Aa/kBzmnpFpX50JM9Z0Ojp9qeRjvmFF1Am
         wUkw==
X-Forwarded-Encrypted: i=1; AL+hErGrmREfXhIbJn4C2j8AHzX4JUopnfHogLU+Q1EF867hNb8rK+SHO5QqfpEGRewVDZrPS4ltHmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ScFPdo7ml6gJo7xaNLq2p4kXgnI0WlVQ4+yIl8ZoNJKewjg+
	Ue9ymjtdV6ZoWhcu8TjNG8lRqfv2jTobRbjjNhErMoN9p3KFtQSZBUcJpSoQCqx54Pa/rMBaU/P
	ou+cuZzzcNzwO3HrBRY3fVWj2I+j+1BTez2DudVos
X-Gm-Gg: AZFdTZfJcEzMBJVKCvC0Db8htz4xoJLRGpjeGc+1SxsfIexYAU+w6QVXwKkZLFFQADK
	FF90FcqyxVkjfUhcJ5ULjtNrtRMzrTWte8Ua7IJMZE5AMpClFliKHJeN0C6Kr6EgTCRZoTAfa1W
	0aen/P1cz5PqQfLgLb8FpvF8PBaZB1gjYX2l1FJJ63UkDf4Qkw313Qt+gxR4T+wgb/JQd3lbm5i
	215mkFINwOs4mzT0mnSbL46AXYJhpWrwVaxfU47wnENa1jmHiJyflL3ofZ9fr/jht7E2RCuHZg8
	Of2yEDsqTh6A3OisR94qlcz9KK2BJ9N9sTq95Gf2wCjo0DB4InpeSF7KWnLyfcIsBdRfHq/BBxe
	TOBgwzP2rCvsDxMDvUBFi4AEA2ubpYbSldaU04h0g5nf++pIt/GeEB3zda409ALQZn1iGE79kgZ
	3lVP3AQOgjVqcQMr9C1KLoPNEfPqtmScVhInxq+Y4ypWEUdaLo2V9z7WQ5oBw+pH2R7quIo/kaB
	6+FhkFNSe2/f/tS56E8wbKFP74jlw==
X-Received: by 2002:a05:6a00:190c:b0:8ef:5962:8c4e with SMTP id
 d2e1a72fcca58-8f245c8b1b2mr1682192b3a.0.1797703071027; Sat, 19 Dec 2026
 09:57:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218052448.2344143-1-xy@heapracer.io>
In-Reply-To: <20261218052448.2344143-1-xy@heapracer.io>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 19 Dec 2026 12:57:39 -0500
X-Gm-Features: Aa3M54rlowhk0aHWmzr3tiHXIjv6x_g8yZYOZv0SGnh2AQOjSsU8j1luroazu18
Message-ID: <CAM0EoMk0qdr5if2fQSuJyMi2hv5ywX9hp_x9Q8m6zBtWuRprpA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: cls_api: erase block->ports using
 insert-time ifindex
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:24=E2=80=AFAM Xin Yi Hsu <xy@heapracer.io> wrote=
:
>
> tcf_block->ports is an xarray storing non-refcounted struct net_device
> pointers keyed by dev->ifindex. tcf_block_get_ext() inserts an entry
> using dev->ifindex, and tcf_block_put_ext() erases it using the current
> dev->ifindex.
>
> During a network namespace move, __dev_change_net_namespace() calls
> dev_shutdown() (dropping the device's Qdisc reference via qdisc_put())
> and then updates dev->ifindex to the new ifindex. If another reference
> to the ingress/clsact Qdisc is held across dev_shutdown() (for example
> by a concurrent unlocked filter request taking a Qdisc reference in
> __tcf_qdisc_find()), the Qdisc is destroyed and calls
> tcf_block_put_ext() only after dev->ifindex has changed.
>
> xa_erase(&block->ports, dev->ifindex) then targets the new ifindex
> instead of the original insertion key, leaving a stale net_device
> pointer in the shared block's ports xarray. Once the net_device is
> subsequently freed, walkers of block->ports such as
> tcf_blockcast_mirror() / tcf_blockcast_redir() dereference the freed
> net_device, causing a slab-use-after-free.
>
> Store the insertion-time ifindex in struct tcf_block_ext_info and pass
> it to xa_erase() in tcf_block_put_ext(). Because the Qdisc retains a
> net_device reference until after ops->destroy() completes in
> __qdisc_destroy(), the entry is erased before netdev_wait_allrefs_any()
> can release the net_device.
>
> This issue was discovered by an AI-assisted code review agent and
> validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
> without kernel modifications or error injection. A standalone reproducer
> is available and shared separately in private with the maintainers. The
> fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
> kernel; kernel selftests were not run.
>
> Fixes: 94e2557d086a ("net: sched: move block device tracking into tcf_blo=
ck_get/put_ext()")

Acked-by: Jamal Hadi Salim <jhs@mojatatu.com>

The patch looks good for what it is fixing. I am sure sashiko will
find something so you will have to fix, in which case cc:
stable@vger.kernel.org

cheers,
jamal

> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
> ---
>  include/net/pkt_cls.h | 1 +
>  net/sched/cls_api.c   | 6 ++----
>  2 files changed, 3 insertions(+), 4 deletions(-)
>
> diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
> index 9382405b2bab..99b0039175f3 100644
> --- a/include/net/pkt_cls.h
> +++ b/include/net/pkt_cls.h
> @@ -32,6 +32,7 @@ struct tcf_block_ext_info {
>         tcf_chain_head_change_t *chain_head_change;
>         void *chain_head_change_priv;
>         u32 block_index;
> +       int dev_ifindex;
>  };
>
>  struct tcf_qevent {
> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fe..87336583352f 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c
> @@ -1520,6 +1520,7 @@ int tcf_block_get_ext(struct tcf_block **p_block, s=
truct Qdisc *q,
>                         NL_SET_ERR_MSG(extack, "block dev insert failed")=
;
>                         goto err_dev_insert;
>                 }
> +               ei->dev_ifindex =3D dev->ifindex;
>         }
>
>         *p_block =3D block;
> @@ -1565,12 +1566,10 @@ EXPORT_SYMBOL(tcf_block_get);
>  void tcf_block_put_ext(struct tcf_block *block, struct Qdisc *q,
>                        struct tcf_block_ext_info *ei)
>  {
> -       struct net_device *dev =3D qdisc_dev(q);
> -
>         if (!block)
>                 return;
>         if (tcf_block_tracks_dev(block, ei))
> -               xa_erase(&block->ports, dev->ifindex);
> +               xa_erase(&block->ports, ei->dev_ifindex);
>         tcf_chain0_head_change_cb_del(block, ei);
>         tcf_block_owner_del(block, q, ei->binder_type);
>
> --
> 2.43.0
