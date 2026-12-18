Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586694;
	b=zSYWOXAvMXbsFso8Pp3wGBg7cfIHc5jqLQbMbvR7LOz0BuHFpU0nn+YfKumMEOAi8N3V
	 /d7dndKYM42bDtqh/Ad/uPIwQ3HnxT4NpcsTJNNKTtr4yGn8ROV6YU/OdVv/zxb/saO1L
	 gN9c3JtIDd6UkA+lkEzzB74gkIxbvwJzkeP9BrCEVDgltSdUfi3rTohkbhbzbbm5EV/t/
	 8EwBPc4q46u9Mz+vJW5RjzB5wy0WBB2tCNFnsAkQwJskILmk8DW68OiGPZZVm2toJuxFo
	 dd8eCje1gO0rM6ptDGY3yPBOYXFJEvyCG3bqJsiJh3gGU2m1R6tKUGmFe4G3PrFTBNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
	b=45vfHo4knyG5XqwpWKkMqtCiuPIxt0RYGJFp18WlvqMoB/ivT9Af6UVRaA1tlSPCeDwC
	 4XFZgj/4YDs6L38LVZ3hnU/HdQCh58KGYPxeMy8gYLFxUmsNR3YfcFah+4KH2lhhM0LiN
	 +VsKJvXezXkPeYzdWMnodpYKNUsh7BZf3PMnfqcJ5+U5ifytt8pmwTa+laxlr6FZ2Em6n
	 PA7X8Z0zcd2MPHBIa7v3acvSoJdVzaxj9NRh09/1XFhQyFF9e1bhk/GuRPb7/aPoe/EC/
	 y71XB0TBGFlOaJskKD0bE4yv3+j9lC1+TUJU2lsn+q2peTMLYeWCo88EHDD0RcL0g9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lUP4fhmQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74964606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74964606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=lUP4fhmQ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so236367b3a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586693; cv=none;
        d=google.com; s=arc-20260327;
        b=MUUNaxaHkhJ5d6+F/i8/cL85M2h2rHxvwTDA5CVJswjk27Sd7YdHoLkSTFOrgY+3vy
         CFBIES+bsyVADbSj1CoYSFR0Q4bwQV4tAuIhhI202B6tVFCR2kniPrxpDy8efb21MLfX
         Zlwtg1A+nv9oScC5VXsUWqbLXfI29nExM2UVk01kAXL2LOttluLwuKPrCQXDZ/WfZxd0
         GIfX7G+qXBBk7+/pfmyoYm+NY+Qoy7+UKjo9DKVs4+Q3+ibPN7KFklONZgo4NYvgkRNf
         hNnhPg2apwfbf7MEDR3TNeg1Axpb5DZwRqRLkjV7JYuv+nrfV6DspY3LTNjk74iTuByG
         g1EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        fh=bvcbmweuc6BW8nVyHBbLZShqF8Lf7x8sq5gkP2hvXXo=;
        b=jWF7KGhiKidlUtOcvH/zKbtRGoRAlaReb3NIW/xp3HxtKxZ0tBIBZj+nJZskNGJa3t
         xdnTYH3JBCqkpGJPrDs22MpCbXjZyCyc5QrYO05cExxBL59j/oW5linRzz8hTFoCTyY3
         78YSISu6GoI/FILHTnj0XdGxv5IuYjsbaov7EP+STYYYfzhwMZk4DIqFR7An7Kmy/Dk9
         t43F7jfdgDEQJQ8+7adVzttyYyttap9olY40rgLl/fL2t7a3epR+04rHtf+LgTY1nYmy
         SeqqjCMh2fj/mHgMdygT7tl9cwpIVEAclpfA+NmPsb1Gq6vhSCPZXcyC5yIpndDft6t3
         1fMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797586693; x=1798191493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        b=lUP4fhmQ7aulwmz2ZYICSFETQeEKWVzNC3dbfngBNz6Wj5vZa1P/7jQf6bSrGFetBX
         g+/UZ0W0tIdQTDT2zDh+qTDsj8L56kD1CK25x8je8zWpuNehDu/3NFbkfkdE0aOg/EEy
         R6/BMqMS89zUFehe/V4rBegZmHHtpETxez/fA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586693; x=1798191493;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4QYi/iMmyX5+l2UF3qra34kOfjJejSmPq7O3Bd+YzRg=;
        b=fjVw5zcydy43bAcelmwxEChdU4uMuETaGSBpG41yJvEDVSWZGSBqUJ8dKvkx+MLfO5
         eqV77/nPa8B9Vs30ZvwHIl9EAUb5KqmxVy/wEpKGOP6Yi5KCnsJYF+iuI/BO+4QG0L0y
         gwF2D4AquvD2G0j0HI3v0TZmAQ9A4t8fVXlCrtkgK7tzKH81BuWVtLA7XQxYs0cGF0lb
         dos/r9fCDSVDG5UVtful0mF02FoXBbJ7n+uUbvA7B8VDjPUsYLQc4O49QHm43NfV8vL0
         nZtHGiF/LBVtTNa/Nsk5zSdajjBFhgsrlQOH66C9xK7Q6XwCK2hR97fwSDglunxHbTUU
         qNoQ==
X-Gm-Message-State: AB4q+uGVUNqF02iIDr/ztZlA4+uJA0i2xP8UxGaxlBqt/jMb8AptI4M0
	Bb0bmFURFFYl/6rmqw/E5I/GnF1J2ifRdOe0mMfoSGTdr/nWxi9qtxqPKCR1VtzrLs1lOCLT+ys
	9iOyCPaQQ9YkIvbFEBRGnTNxLxwMzvH3LEP1yQBWk
X-Gm-Gg: AZFdTZeMQ3m/ve7LNtj/R/gvt01FLSqrWZVRi8iZdtURvfMTuQVatfij5bFK5z9hYm5
	+ErLzIPKUkEF2OQLHm9TW+Qc08qrxPO2pgwvrpNVqM9rJ0PQct7ds9lS5BPQaactHyOCRfIswFE
	0fvQ9amAwyYgmlpvsSXJN/wnxcJcZyoQgIpc0Af8z2ZJXFr8vO7bQVl3apaU3pCyUf3d8gGXrJQ
	9PR2g8TIRocy1WWYjdppHvJhTgYc7uaqxqhQ3dSBGfcFgARsuMvg1QN2Bybdu6x/JPRAnYOt7wO
	Bpac6vrryXVqB0a/s/XEKAj/W9AqH0KKevR/2twttZNLasHmQXpcyDQOAK/24qA95N6oQxZKN3C
	PgGTtAUBLBfVzWeJKnmJVqkaDGTAoFB9v7XbTDPXZcc6gj8qnm/TYgpIdM8DHXeiemqs146kNXs
	aP+EcGh1M6SWIwelDVA2m4AtRScBIZ6kS+tkTR0gGROZRz3CCXWercQdg3g76BnzhDOMBFinAyE
	OzDU1oMcD7dxeVKnTXUKbxJaVhH
X-Received: by 2002:a05:6a00:2308:b0:8e1:fe62:67d8 with SMTP id
 d2e1a72fcca58-8f187dfffaamr4122915b3a.10.1797586692415; Fri, 18 Dec 2026
 01:38:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225712.4006907-1-hawk@kernel.org> <20261217225712.4006907-2-hawk@kernel.org>
In-Reply-To: <20261217225712.4006907-2-hawk@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 18 Dec 2026 04:38:00 -0500
X-Gm-Features: Aa3M54o5uGI9CqokQjUOroHR-ZT_ikX9K78Qbtxuak-dyUtTPWoSG0CsJ8WwYXg
Message-ID: <CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to real_num_tx_queues
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	tianyi.gao@linux.dev, jiri@resnulli.us, willemb@google.com, ast@kernel.org, 
	daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, 
	simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de, 
	toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com, 
	alex.austin@amd.com, andy.moreton@amd.com, linux-net-drivers@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:57=E2=80=AFPM Jesper Dangaard Brouer <hawk@kernel=
.org> wrote:
>
> dev_watchdog() checks every allocated TX queue, but only the active
> queues can stall traffic. On devices with many unused queues, each
> watchdog run does unnecessary work.
>
> A device has two TX queue counts:
>
>  - num_tx_queues: the queues allocated when the device is created.
>    This number does not change.
>  - real_num_tx_queues: the queues in use. The driver sets it, for
>    example on an ethtool channel change. It is never larger than
>    num_tx_queues.
>
> Several drivers allocate queues for their largest configuration, and
> use far fewer by default:
>
>  - mlx5 allocates 8 TX queues per channel, one per traffic class, plus
>    up to 256 queues for HTB offload on devices that support it.
>    Without traffic classes and HTB, it uses one queue per channel.
>    With 64 channels, it allocates at least 512 queues and uses 64.
>  - bnxt allocates 8 TX queues per interrupt vector, one per traffic
>    class. Without traffic classes, it uses one queue per channel.
>  - veth allocates num_possible_cpus() queues and uses 1, since commit
>    9d3684c24a52 ("veth: create by default nr_possible_cpus queues").
>
> dev_watchdog() runs every watchdog_timeo (5 seconds by default) on
> each device that has ndo_tx_timeout and carrier. It runs in timer
> softirq context, under tx_global_lock, and reads one mostly cold
> cacheline per allocated queue.
>
> The netstack sends skbs only to the first real_num_tx_queues queues.
> The core TX path (netdev_core_pick_tx(), netdev_cap_txqueue()) limits
> the queue index, and netif_set_real_num_tx_queues() flushes the qdiscs
> above the limit when it shrinks. A stopped queue there holds back no
> packets. If the driver raises real_num_tx_queues again, the next
> watchdog run checks the queue, and its old trans_start makes it time
> out.
>
> One exception: sfc EF10 and Siena with the non-default module parameter
> efx_separate_tx_channels=3D1. They map each core_txq to its channel
> number without subtracting tx_channel_offset, so the queues they stop
> are at or above real_num_tx_queues, and dev_watchdog() no longer sees
> them. That mapping is an existing sfc bug; ef100 subtracts the offset.
>
> Scan only the first real_num_tx_queues queues.
>
> Suggested-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machi=
ne
> Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
> ---
>  net/sched/sch_generic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> index d2e0d20f3ba1..2caff3468c38 100644
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
>                         unsigned long trans_start;
>                         unsigned long oldest_start =3D jiffies;
>
> -                       for (i =3D 0; i < dev->num_tx_queues; i++) {
> +                       for (i =3D 0; i < dev->real_num_tx_queues; i++) {
>                                 struct netdev_queue *txq;
>
>                                 txq =3D netdev_get_tx_queue(dev, i);

Probably already discussed - but why not just fix sfc driver?

--- a/drivers/net/ethernet/sfc/siena/tx.c
+++ b/drivers/net/ethernet/sfc/siena/tx.c
     @@ -350,7 +350,8 @@ void efx_siena_init_tx_queue_core_txq(struct
efx_tx_queue *tx_queue)
        /* Must be inverse of queue lookup in efx_siena_hard_start_xmit() *=
/
        tx_queue->core_txq =3D
          netdev_get_tx_queue(efx->net_dev,
     -            tx_queue->channel->channel +
     +            tx_queue->channel->channel -
     +            efx->tx_channel_offset +
                  ((tx_queue->type & EFX_TXQ_TYPE_HIGHPRI) ?
                   efx->n_tx_channels : 0));
      }

cheers,
jamal

> 2.43.0
>
