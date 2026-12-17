Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533474;
	b=evJGmHR+il3AWInF6uAEr0lxSTCqDbUw1frzdoIOaiGIUEiRGOmHi/I9wMVhBqc1b/8V
	 r9gRb5h1aCfZ6qgvNwydspDt6cKFBI8VDC9/jmWXWpZJooliMiOt8XJATZ72b1bK+sCn8
	 nNIgpS0Is4XJG4vS5GySklM3oOzXhvxibgT0f1xmjalw47b/nNR1gpVFASkGaqYuSWPBz
	 BuHCzWC4CmeYJozMs+txOYQgkpctcH3g5baysFg+Gbj4JPaJJkCGEncVmSAM2XXgaMo5/
	 3THuirQFweM3SczT9CmHO6DPoo8x+cRKLH2T6F793K6FXlfnxEuYhSxwknovuXY2HhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f2CfNr7hb49mR3qC2fhvdhVW3F7YKNhEZxs41KwdZrg=;
	b=MyKHLsp9lfT4l6GWNnetLIayw9GHtt/yhWHGE1VTPBi6bX18v2bppH0tK1h+2rxLe6oQ
	 E8y2vLoSeT6meJR3qLAt/Ol+G8tJaWPSkS0crHVAaXXLXtYcteau9bDd6kJqnij6f0c5L
	 2mt1aYfbVR+8laM/BSjXduUViYDgg8uCsc/krzn1UKAMWp6tat2jTG8l+NIZeYc7IjiBl
	 Js8BF0WmtsxnhwOsavbc8JgWCoJZbBdqmz0Q2C+63PjrAr5eoVJIDLzYTWMYkuUHsw+8B
	 bR3KmChgwzaUKL8cAcNvt6Tfyxc9gDuBTo6QV9XOHl5GkXR5FtlnQuI6/OjprD4sr7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o6WvDJuM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE206606E162
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE206606E162
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o6WvDJuM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so525430b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:51:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533473; cv=none;
        d=google.com; s=arc-20260327;
        b=QG5ojXe06rcoUDzLGh1HTgxtgGGeYoXF1X51kH3tFs86l9EUoYQYq+nM1oJQ6GOcUG
         tbEz8qWLXwC2RY6jNrcoWxNFqauh5xp8NtXS/NlceVoIkYvj7nS48jB/SoZD9f8r5NlU
         GIRysnGcgG4Z5EzbZDrWmnA4U1UQaZgIJ0N7cmPBVqLAtDOogEZl9GsXgWaKpOfNZjah
         JBtfxXotT8Nk/v1Pq3jIboh7/szrtpmB5L49FkE6a1bm2JXMOQke0hv6gjV76SSXd6DH
         gig+MAoJQ8oQS2TjQRMbP6GUS6O74WXHbofYC3FRazS6XfpsXaWMgIA4B+CP7gta0di2
         syDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f2CfNr7hb49mR3qC2fhvdhVW3F7YKNhEZxs41KwdZrg=;
        fh=TtxFFWVOxX5bcfw7NWa8Y/aVpdDzjBvZ3nmuI9W4FUU=;
        b=XixgEdiAFkYjGyux5ICdp3A2KxDpGXJkcbAJwA2dMfmbJ/HgfMnrfkKxWEVfDgAp4R
         8XJKg2GW07rtQk7Wbvwy+SxZxXCs9gabt0Y4JoGh7G2KVcrN7W3k2KBzS+GJRZyJMr5m
         ZRWWDiQF34nzrqhh2J3JIzdZyGjLSSMZX4U4ZZ7zpN2rHwMchtihPRka3WHJgItZKT1G
         TO5Gkq0BGPDMzUgVeZ/yCdjYH/XHD2FZzp47Z+Q6agdliw9h6kJYnbqKDOnyag4k1/+G
         tGqZbAktaEiaoadMJxUM4nKN+drv666zK/7JSA/uYZkXECoina9bGzdzCltdA4q4xeEL
         lyyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797533473; x=1798138273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2CfNr7hb49mR3qC2fhvdhVW3F7YKNhEZxs41KwdZrg=;
        b=o6WvDJuMrCUGPsyx8geAkMUbbl2k613HKi05l1EaIZ/SJTLl1XkAIpzO7ArVjUi6Uh
         3nI2dCGMgyl0SX3iAy/p5pOxSVTYFgvMf90c5vRwqfc7c4FlsrVXhN6JlEKFwd0jjoMX
         xKWLc+0WqCGXaqhSi0a18K1p6+K4X6UMtTm8c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533473; x=1798138273;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2CfNr7hb49mR3qC2fhvdhVW3F7YKNhEZxs41KwdZrg=;
        b=c9TQvLJfHYzDJWxhxAPQrdsxgwWNfrpzmviUMfqb+FzUR9t6gAr9IoPiVsRP3XnQGH
         F7iBDhSW2D4U3CQSnmAXroUhVRwc3VHWIrSnEijQa73AK0O2Du6fbZE2kDP/cxXQDg67
         dy+z02G+ra1sfE0o+q/Dvt8joYtzLROFO7ZuZKNBkbohzz500SEKsrMDiIfPPi9mdEI/
         LkLZpLbVM9bEGg8UMLxY1jerifjtoUJeQuN2b6z2ZvN023mMkmk6ekd4fqtMWvPRc35+
         1jO7ZgrjdxoGWeJSgUiHgMWgcH6MKGU59FVtH4yxLKRlLMMwo9fuLE1vg1fpoWkP9P8c
         PHYg==
X-Forwarded-Encrypted: i=1; AL+hErGMXUrf5Wk5af5nSeU5i2C1HOdkteIHIJlVfbJfNi7TUhbWVA/9VtUHeMwPfF6uGOe5rlBWW5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLK5obm3FiN3BUEBql5WriprMDCYeLMgm2VWhjZHWonBhhPriS
	G8F5n8xRgVOw9dcTd0RZXmE3WFO5BxD6BIXz29fWcPVWdaEBUOE04J6CdPiFVp7lP9zwv/Wb6dQ
	n0UZnJI01k2OJ5+IVxoLCmDqY/YC6QxYv8dEvr/2x
X-Gm-Gg: AZFdTZfNCeMR3zpxZ2ZFY59HymBrXSOgd7Lf2F2FQsL926CCu+wbjIOOkOzgO6kN8+F
	U6Skw8QfUboqmw/DLS8M7bqRJxruVDNi0Jf3E8xYwtczrhBpxzAyZtrU+vJozmkHVszHmJntM6d
	rlBKUVnawEW7eTUKdwp97j/830R+tgxneDYWU9pOEe5qphCb3lkZ4KmkzVuMzafRS9IPpZTupCq
	vfmTVQsWFFt4pZK1NZOmhsH3I1vZoS4NOnypzbW0XT3t0Dng2zLHEl+07Iopml52QZs6TpHLREh
	IiR995rcslOl9Ob0uMbf3H1Co9+YcE2FxDA76qBKAsVv6hx3v9aoWtOSBa61sT6KpDlUHnQRrNv
	UsC1oIVGgR5FQXdmOvv4i+lzhmM8J2594cxPhB6GorkV5dHwtJeyULlKx6jIEGgPrf7w7oOv+L0
	32gbCHWOsDT8CY4jaI3ORt6z2/rkA2hsczbem2wSYtCEqe/ujHhRqgs5RaQCVlEpSnZwsvFMALA
	r+vIANigMkeh5OESE8Vpyy8rIFj
X-Received: by 2002:a05:6a00:21cb:b0:8e9:296e:2a8 with SMTP id
 d2e1a72fcca58-8f21131e375mr2195380b3a.55.1797533473028; Thu, 17 Dec 2026
 10:51:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217160100.823430-1-edumazet@kernel.org>
In-Reply-To: <20261217160100.823430-1-edumazet@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 13:51:02 -0500
X-Gm-Features: Aa3M54qKOzWBbFclD3RC_8jB4SofeJb5l6uBvRxu3ROBVlDUr3Rbd1A2Slch9cg
Message-ID: <CAM0EoMkPej5Gube8sA0dNASrPxCGXeQL_tgAdAoP-C0NWCx63A@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: pie: do not let prob exceed MAX_PROB
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:10=E2=80=AFAM Eric Dumazet <edumazet@kernel.org>=
 wrote:
>
> Blamed commit changed MAX_PROB from U64_MAX to U64_MAX >> 8, but
> pie_calculate_probability() still relies on a u64 wrap to detect that
> vars->prob went over its maximum value.
>
> vars->prob can then grow up to 256 times MAX_PROB when the queue delay
> stays above the target. This has two effects:
>
> - tc -s qdisc reports a wrong probability for pie, because
>   pie_dump_stats() shifts vars->prob left by 8 bits.
>
> - Packets are dropped for a longer time after the congestion is over,
>   because vars->prob has to decay from a much higher value.
>
> Compare vars->prob to MAX_PROB instead.
>
> Discovered by an AI code review agent (Sashiko).
>
> Reproduced on a kernel without debugging changes, with pie or fq_pie
> under a 500kbit tbf on a dummy device: send 1 Mbit of traffic for 60
> seconds, then change the tbf rate to 10mbit and send 3.6 Mbit of
> traffic in 12 packet bursts.
>
> Before this patch, the probability reported for pie wrapped 5 times,
> and fq_pie dropped 132 packets in 4 seconds after the rate change.
> After this patch, there is no wrap, and fq_pie dropped 22 packets in
> 1.5 seconds. tc-testing pie and fq_pie tests pass.
>
> Fixes: 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows")
> Link: https://lore.kernel.org/netdev/179554612514.3135.481735752801004609=
7@kernel.org/
> Cc: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>

cheers,
jamal

>  net/sched/sch_pie.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
> index 6b1ac5c543f8e5a42c07fb7106f55bb8ee6343c8..4da93eb500901f7cfe00b6520=
61cf83f8794239a 100644
> --- a/net/sched/sch_pie.c
> +++ b/net/sched/sch_pie.c
> @@ -378,7 +378,7 @@ void pie_calculate_probability(struct pie_params *par=
ams, struct pie_vars *vars,
>
>         if (delta > 0) {
>                 /* prevent overflow */
> -               if (vars->prob < oldprob) {
> +               if (vars->prob > MAX_PROB) {
>                         WRITE_ONCE(vars->prob, MAX_PROB);
>                         /* Prevent normalization error. If probability is=
 at
>                          * maximum value already, we normalize it here, a=
nd
> --
> 2.53.0
>
