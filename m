Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404449;
	b=UuWOeEM8Q+sF11zvTR6ziTYOwJxxIfQZSdgU1lRuewAnT8kMVEocowISIdTxL4L6gH2n
	 JvgAdiZXvlFfqaGYJGUc+RYxrGvy/DqG6OeGL+jPu52QBh1cR1qpVW+EZh9wKaU4Beky2
	 eaApKRjr/AOnVitOane0IDowkf1kAEWBDnKLZcaDiz2/15+1yf/e7Ue/UDfJtIDeb5oDr
	 /llP1HIy8OCglqMjrPNQo7Y21M0vzgjaXe+aY6Kc6AqSo8u4MEbog7HYxucBDasN++mln
	 EZeM/FPZYhG6kq8ID3Vo98+NC+bkM8NF5UpkU3/FEcjEsvZBRUIJLTGbx7zdTF5oh/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
	b=zEH4eaflRMffV2Y5NEQagDbcuQQjWJ3HRAqk0OGqfuU4RQH/eZQSa5BE4xE21fD/NA1n
	 v3zUEmJguCLwB4rOrK/VBAHzoqjlICPJk3KuX7OVHlnsGd9iea0r5FXLWdOGwUZ1VPQGD
	 ID6bCBa45D5e0COiYk5vuWjHsRySW2uXs0iqGPKo6AaSABGGer0erpUy3KGaCG9RMTXRC
	 hR8GwPCCCaWzUvsYKexAhT/cXYWFOVJy45o8wx/I0arnNuJnMJZbgtcTRTDUaRlm+LjQ4
	 WuYJ8+SUtuxaabAkKWgcRgsvGucjAplemKsxYRqgc41ISW9J+yXthV86m9RG7rASwaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9E6606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3007128eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404448; cv=none;
        d=google.com; s=arc-20260327;
        b=nzV7p8fmOi+aZ8k1K8hb21yDVVRmD2kPgaDzwbMErx0j04rp6kC9GCf87GRhEVrcYV
         GnfYh/ZvkDrco9apQBPmM0iH9h6f2DysVZ4uKaj3sKjmXazIZKkgcVmvTVqSgPKtYHCl
         /y/hOJ2Hn2VwgPkxsUe5KHmUIariM7Vu+6mzk0uvfh1Ti9nyPlwKiCcQEUl2+7ZnZL4+
         SAHyhmjdO+ZyqY1Qg/p/EhbXRo0BpeEcADJ+0D2DQVOV2QVoaUwXrcICoFu/7k3gwQ1P
         0TZn418GlBpI0Ilk3cJlecFwv6F5IrokYSKJ6dZYOCEGpVLwunuWEbPevcq9zML45aDp
         rwoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        fh=pLTHNuy0UN/Jm+zf89IrTCEqWgiTzIo4j+H5/KsOim0=;
        b=aeMu0k3sAmApUECaneNdoZRO0xxkpGa2WhRr+f8vw1l31rYXRI2RoPjASX/1bS6vuN
         +nj9DTqvaVZI3L9pi2rs3C7JCDnYCVHrANxzcD2U8yVI1dKiLtA10GZxbkBGFE4CUvea
         MgTHV1CY+4/DOUIsFfzIACnlKznJdEd9YXUns+HFCZn89ZijIOZnYPdYO7sZGvJHbG2x
         zn7YC+1zSRT5nz0F84ks1vF/B7ovHixOort/FG/SHEocHWU5oJ8uawfbELDEdK0qWwCB
         YjxByPXHJQryqQ8Fi8LmeTBhdb4JP4Yb+6i7GXfZ1HROGtadqGGvZT7gHr4yVE29h9MO
         UAWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404448; x=1798009248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=F1qEZSqD1CVeCAwNO08WyJ0dQIdDdaLwLkKqhY+xduGxfSpb3ok7DTkUwk2jCKEe9x
         e/8hJvtCD7fDxCVV28nz05yz64m9mQ2dI4sDuEs4BP9dx906w/6sqH32Y+8fd6hejb8A
         BT3B0XPE4BNM+Z1nukKJgBzDBR3G/R8aI7xqhqTynBlqnEHgIGvrUMFtRgPyPK6jSGx8
         SV6Q99trklkhgp10bm8G/cXubbhINU2MCo6zBtCWfH9UeQ19TEStLbhDwTgzltr6q+tU
         jU4MZVVYP+FJW4800ADGHmNf7iXw0vE/vdfYvmCI2mQMWsBzPe6HyM2sWJSmQSZxxJ9I
         CMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404448; x=1798009248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=xkvDC4bbsOrm6UgNrxD2M7Ynlt4H+TbdSKmMqx0Ja3r/LZYyrj16ymB+Ubxrwbp+Mz
         cjbVV0Czz+aM4SfCWKIVLExcg52uwwinOxgZKF0PTVKkLfHdWGHDX0WWzKIU0zr/o6PK
         8HuDvqY9nNWmS1iKh5PwmMP1V5teXniVV3yc36fohv79t9AULR+FF94N2fwmvg3qftJr
         J1CA7QSeqAz47YFzjwxcYo5IEPtTY3iqoa1q480bty1rbO5dKb3fy5c6Zoljzwiv7Ng9
         ysMJaryuANXwsShxlI4xDuJTnVvWy3lwmWZmspDtHYxSBTzEBJ/Px957HidKopB2i40j
         FFxQ==
X-Forwarded-Encrypted: i=1; AL+hErEv4c3/pLuMASjfoZGnnyKEmmXGedYfgVd4s7xE+nmRaH+ED/ApFbrduqdLTY9mqXm12Smha8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxAGgLGxl+bTfBGz3uOLDjeirPORuA5fV6ESntTKCC1/KG8dHA
	JUTrYi+4XqNUh0BVbEdMZJ7gWFV0p8Wtk0h/JfpHhc6g6SaWq7UJriOPboHZWRXqrHWyMZcP1oR
	kOftidkN0IDA7tCqMogKjAJspg2B8wvU=
X-Gm-Gg: AZFdTZdOfFces58S51NrX5eILFblC88o1Mu+gw7Cbva6swkEmcnD99RHJ7XTWHVMVaf
	vvUbkWx6s3a/v0zs9IE+ZeR8eghkzwyI961WcxWnMHaaMMA0GqkkpKydkR1eyaZRnpGVROBcIjX
	nE9UAVks9K15lEfpUZBppQfXP3UfckhEv01DAJtYFGiVexwR2WSXVxIuXm9Eo1pQ8pqPSXVRckq
	yHub3uGv2DIaCMoC6ROQMDVQGgXBR2JVFY4nf+5OPCzMrfNSMxlQ17RLllEKYN70MvqJH7UOySu
	toXjmPJQ6/OWSAorVrmeU9+7xpqeAClZBMLFrIggQ89/p3dq59Xf1B1owOR7npDtFEhR5VBxrp6
	jVlgiDMKcSSTVa1/MZAB5bAvUVyLNyUCfawp6sIKJ69chmRIntS0MrwDimfpJGO1rlaX9/XPqYs
	9iyDhY2YhKO/UrEMCw
X-Received: by 2002:a05:7300:4306:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-38a543371ecmr2403625eec.27.1797404447821; Tue, 15 Dec 2026
 23:00:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
From: Elad Nachman <eladv6@gmail.com>
Date: Wed, 16 Dec 2026 09:00:36 +0200
X-Gm-Features: Aa3M54qs56EmOVKXM0K6e-yhdK_QK8Rfm5OlmaTuV8itv1tq8I-bd7YfN9c-rq4
Message-ID: <CACXF7qkL_a5RvTX+T3mREe4GGgGkA3DDdRcqbQkc8LQC7XfO8A@mail.gmail.com>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the hardware FIB table
 only once
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bin Yu <byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:27=E2=80=AFAM Shuo Qin <23159100078@stu.xidian.ed=
u.cn> wrote:
>Code review of prestera_router_hw_fini() showed that it calls
>rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
>on the same table. The latter calls the former again and accesses
>bucket storage that has already been freed.
>
>Remove the redundant rhashtable_destroy() call. Keep the first call
>so prestera_fib_node_destroy_ht_cb() still releases each FIB node.
>The nexthop group and neighbour tables have separate lifetimes.
>AI assisted with review and drafting. Compile-tested on x86_64 only.
>
>Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@ke=
rnel.org
>Fixes: 1e7313e83ef7 ("net: marvell: prestera: Add cleanup of allocated fib=
_nodes")
>Cc: stable@vger.kernel.org
>Co-developed-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
>---
> drivers/net/ethernet/marvell/prestera/prestera_router_hw.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/=
drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>index ccf6cf98920f2f5fbe93aae3b28e0c81610be37d..63d34468abe49760f7b587acc4=
66523f088c5ce9 100644
>--- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>+++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>@@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *s=
w)
>                                    prestera_fib_node_destroy_ht_cb, sw);
>        WARN_ON(!list_empty(&sw->router->vr_list));
>        WARN_ON(!list_empty(&sw->router->rif_entry_list));
>-       rhashtable_destroy(&sw->router->fib_ht);
>        rhashtable_destroy(&sw->router->nexthop_group_ht);
>        rhashtable_destroy(&sw->router->nh_neigh_ht);
> }
>--
>2.34.1
>

Reviewed-by: Elad Nachman <eladv6@gmail.com>
